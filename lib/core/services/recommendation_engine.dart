import 'dart:math';

import 'package:collection/collection.dart';

import '../../data/models/catalog_snapshot.dart';
import '../../data/models/enums.dart';
import '../../data/models/teaching.dart';
import '../../data/models/teaching_bundle.dart';
import '../../data/models/user_history_snapshot.dart';
import '../../data/models/user_preference.dart';

class RecommendationEngine {
  RecommendationEngine({Random? random}) : _random = random ?? Random();

  final Random _random;

  static const Map<String, Set<String>> _moodSignalMap = {
    'overwhelmed': {'overwhelmed', 'tense', 'tired', 'restless'},
    'anxious': {'anxious', 'tense', 'fear', 'restless'},
    'stuck': {'stuck', 'searching', 'disconnected'},
    'restless': {'restless', 'tense', 'searching'},
    'disconnected': {'disconnected', 'lonely', 'tired', 'searching'},
    'seeking clarity': {'confused', 'searching', 'clarity'},
    'grieving': {'grieving', 'lonely', 'impermanence'},
    'angry': {'angry', 'tense', 'compassion'},
    'tense': {'tense', 'anxious', 'overwhelmed'},
    'needing courage': {'fear', 'stuck', 'action'},
    'needing surrender': {'surrender', 'overwhelmed', 'trust'},
  };

  static const Map<PreferredDepth, Set<LengthLabel>> _depthLengths = {
    PreferredDepth.quick: {LengthLabel.short},
    PreferredDepth.balanced: {LengthLabel.short, LengthLabel.medium},
    PreferredDepth.deep: {LengthLabel.medium, LengthLabel.long},
  };

  static const Map<PreferredDepth, Set<DifficultyLevel>> _depthDifficulty = {
    PreferredDepth.quick: {DifficultyLevel.gentle},
    PreferredDepth.balanced: {
      DifficultyLevel.gentle,
      DifficultyLevel.moderate,
    },
    PreferredDepth.deep: {
      DifficultyLevel.moderate,
      DifficultyLevel.challenging,
    },
  };

  TeachingBundle? selectGuideBundle({
    required CatalogSnapshot catalog,
    required String mood,
    String? tone,
    PreferredDepth? depth,
    String? theme,
    UserPreference? preferences,
    UserHistorySnapshot history = const UserHistorySnapshot(),
    Set<String> excludedTeachingIds = const {},
  }) {
    final candidates = catalog.teachings
        .where((teaching) => teaching.isActive)
        .where((teaching) => !excludedTeachingIds.contains(teaching.id))
        .toList(growable: false);
    if (candidates.isEmpty) {
      return null;
    }

    final scored = candidates
        .map(
          (teaching) => _ScoredTeaching(
            teaching: teaching,
            score: _scoreGuideTeaching(
              teaching,
              mood: mood,
              tone: tone,
              depth: depth,
              theme: theme,
              preferences: preferences,
              history: history,
            ),
          ),
        )
        .toList(growable: false)
      ..sort((left, right) => right.score.compareTo(left.score));

    final primary = _selectFromTopCluster(scored);
    if (primary == null) {
      return null;
    }

    return TeachingBundle(
      primary: primary,
      related: selectRelatedTeaching(
        catalog: catalog,
        primary: primary,
        excludedTeachingIds: {primary.id},
      ),
      contrast: selectContrastTeaching(catalog: catalog, primary: primary),
    );
  }

  TeachingBundle? selectDailyBundle({
    required CatalogSnapshot catalog,
    UserPreference? preferences,
    UserHistorySnapshot history = const UserHistorySnapshot(),
  }) {
    final candidates = catalog.teachings.where((teaching) => teaching.isActive);
    final scored = candidates
        .map(
          (teaching) => _ScoredTeaching(
            teaching: teaching,
            score: _scoreDailyTeaching(
              teaching,
              preferences: preferences,
              history: history,
            ),
          ),
        )
        .toList(growable: false)
      ..sort((left, right) => right.score.compareTo(left.score));

    final primary = _selectFromTopCluster(scored);
    if (primary == null) {
      return null;
    }

    return TeachingBundle(
      primary: primary,
      related: selectRelatedTeaching(
        catalog: catalog,
        primary: primary,
        excludedTeachingIds: {primary.id},
      ),
      contrast: selectContrastTeaching(catalog: catalog, primary: primary),
    );
  }

  Teaching? selectRelatedTeaching({
    required CatalogSnapshot catalog,
    required Teaching primary,
    Set<String> excludedTeachingIds = const {},
  }) {
    final explicit = catalog
        .relationshipsFrom(primary.id, type: RelationshipType.related)
        .map((relationship) => relationship.teaching)
        .nonNulls
        .where((teaching) => !excludedTeachingIds.contains(teaching.id))
        .toList(growable: false);
    if (explicit.isNotEmpty) {
      return explicit.first;
    }

    final themeMatches = _sharedTagFallback(
      catalog: catalog,
      primary: primary,
      type: TagType.theme,
      excludedTeachingIds: excludedTeachingIds,
    );
    if (themeMatches.isNotEmpty) {
      return themeMatches.first;
    }

    final moodMatches = _sharedTagFallback(
      catalog: catalog,
      primary: primary,
      type: TagType.mood,
      excludedTeachingIds: excludedTeachingIds,
    );
    return moodMatches.isNotEmpty ? moodMatches.first : null;
  }

  Teaching? selectContrastTeaching({
    required CatalogSnapshot catalog,
    required Teaching primary,
  }) {
    final explicit = catalog
        .relationshipsFrom(primary.id, type: RelationshipType.contrast)
        .map((relationship) => relationship.teaching)
        .nonNulls
        .toList(growable: false);
    return explicit.firstOrNull;
  }

  int _scoreGuideTeaching(
    Teaching teaching, {
    required String mood,
    String? tone,
    PreferredDepth? depth,
    String? theme,
    UserPreference? preferences,
    required UserHistorySnapshot history,
  }) {
    var score = 0;
    final moodTags = _tagNames(teaching, TagType.mood);
    final themeTags = _tagNames(teaching, TagType.theme);
    final toneTags = _tagNames(teaching, TagType.tone);
    final signals = _moodSignalMap[mood.toLowerCase()] ?? {mood.toLowerCase()};

    if (moodTags.contains(mood.toLowerCase()) || themeTags.contains(mood.toLowerCase())) {
      score += 10;
    } else if (signals.any(moodTags.contains) || signals.any(themeTags.contains)) {
      score += 6;
    }

    if (tone != null && tone.isNotEmpty && toneTags.contains(tone.toLowerCase())) {
      score += 5;
    }

    if (depth != null) {
      final matchingLength = _depthLengths[depth]?.contains(teaching.lengthLabel) ?? false;
      final matchingDifficulty =
          _depthDifficulty[depth]?.contains(teaching.difficultyLevel) ?? false;
      if (matchingLength && matchingDifficulty) {
        score += 4;
      }
    }

    final requestedTheme = theme?.toLowerCase();
    if (requestedTheme != null && themeTags.contains(requestedTheme)) {
      score += 4;
    }

    final favoriteThemes =
        preferences?.favoriteThemes.map((theme) => theme.toLowerCase()).toSet() ?? const {};
    if (favoriteThemes.any(themeTags.contains)) {
      score += 2;
    }

    final tradition = teaching.source?.tradition?.toLowerCase();
    if (tradition != null && history.favoriteTraditions.contains(tradition)) {
      score += 2;
    }
    if (history.recentSourceIds.contains(teaching.sourceId)) {
      score += 1;
    }

    if (history.recentDailyTeachingIds.contains(teaching.id)) {
      score -= 8;
    }
    if (history.recentGuideTeachingIds.contains(teaching.id)) {
      score -= 10;
    }
    if (history.recentViewedTeachingIds.contains(teaching.id)) {
      score -= 4;
    }
    if (history.savedTeachingIds.contains(teaching.id)) {
      score -= 2;
    }

    return score;
  }

  int _scoreDailyTeaching(
    Teaching teaching, {
    UserPreference? preferences,
    required UserHistorySnapshot history,
  }) {
    var score = 0;
    final toneTags = _tagNames(teaching, TagType.tone);
    final themeTags = _tagNames(teaching, TagType.theme);

    final preferredTone = preferences?.preferredTone?.toLowerCase();
    if (preferredTone != null && toneTags.contains(preferredTone)) {
      score += 3;
    }

    final tradition = teaching.source?.tradition?.toLowerCase();
    if (tradition != null && history.favoriteTraditions.contains(tradition)) {
      score += 2;
    }
    if (history.favoriteThemes.any(themeTags.contains)) {
      score += 2;
    }

    if (history.recentDailyTeachingIds.contains(teaching.id)) {
      score -= 9;
    }
    if (history.recentGuideTeachingIds.contains(teaching.id)) {
      score -= 3;
    }
    if (history.recentViewedTeachingIds.contains(teaching.id)) {
      score -= 2;
    }
    if (history.savedTeachingIds.contains(teaching.id)) {
      score -= 1;
    }

    return score;
  }

  Teaching? _selectFromTopCluster(List<_ScoredTeaching> scored) {
    if (scored.isEmpty) {
      return null;
    }
    final topScore = scored.first.score;
    final cluster = scored
        .where((entry) => entry.score >= topScore - 2)
        .take(6)
        .toList(growable: false);
    if (cluster.isEmpty) {
      return scored.first.teaching;
    }
    return cluster[_random.nextInt(cluster.length)].teaching;
  }

  List<Teaching> _sharedTagFallback({
    required CatalogSnapshot catalog,
    required Teaching primary,
    required TagType type,
    Set<String> excludedTeachingIds = const {},
  }) {
    final tagNames = _tagNames(primary, type);
    if (tagNames.isEmpty) {
      return const [];
    }

    final matches = catalog.teachings
        .where((teaching) => teaching.id != primary.id)
        .where((teaching) => !excludedTeachingIds.contains(teaching.id))
        .map(
          (teaching) => _ScoredTeaching(
            teaching: teaching,
            score: _tagNames(teaching, type).intersection(tagNames).length,
          ),
        )
        .where((entry) => entry.score > 0)
        .toList(growable: false)
      ..sort((left, right) => right.score.compareTo(left.score));

    return matches.map((entry) => entry.teaching).toList(growable: false);
  }

  Set<String> _tagNames(Teaching teaching, TagType type) {
    return teaching.tags
        .where((tag) => tag.tagType == type)
        .map((tag) => tag.name.toLowerCase())
        .toSet();
  }
}

class _ScoredTeaching {
  const _ScoredTeaching({
    required this.teaching,
    required this.score,
  });

  final Teaching teaching;
  final int score;
}
