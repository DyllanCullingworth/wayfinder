import 'package:flutter_test/flutter_test.dart';
import 'package:wayfinder/core/services/recommendation_engine.dart';
import 'package:wayfinder/data/models/catalog_snapshot.dart';
import 'package:wayfinder/data/models/enums.dart';
import 'package:wayfinder/data/models/source.dart';
import 'package:wayfinder/data/models/tag.dart';
import 'package:wayfinder/data/models/teaching.dart';
import 'package:wayfinder/data/models/user_history_snapshot.dart';

void main() {
  final source = Source(
    id: 'source:stoic',
    slug: 'stoic',
    name: 'Stoic',
  );
  final anxious = Tag(
    id: 'tag:anxious',
    name: 'anxious',
    tagType: TagType.mood,
  );
  final restful = Tag(
    id: 'tag:restless',
    name: 'restless',
    tagType: TagType.mood,
  );
  final gentleTone = Tag(
    id: 'tag:gentle',
    name: 'gentle',
    tagType: TagType.tone,
  );
  final clarityTheme = Tag(
    id: 'tag:clarity',
    name: 'clarity',
    tagType: TagType.theme,
  );

  Teaching teaching({
    required String id,
    required String slug,
    required List<Tag> tags,
  }) {
    return Teaching(
      id: id,
      sourceId: source.id,
      slug: slug,
      content: slug,
      contentType: ContentType.quote,
      interpretation: slug,
      reflectionQuestion: slug,
      practicePrompt: slug,
      lengthLabel: LengthLabel.short,
      difficultyLevel: DifficultyLevel.gentle,
      source: source,
      tags: tags,
    );
  }

  test('guide bundle favors exact mood matches', () {
    final engine = RecommendationEngine();
    final exact = teaching(
      id: '1',
      slug: 'exact',
      tags: [anxious, gentleTone, clarityTheme],
    );
    final loose = teaching(
      id: '2',
      slug: 'loose',
      tags: [restful, gentleTone],
    );

    final bundle = engine.selectGuideBundle(
      catalog: CatalogSnapshot(teachings: [exact, loose]),
      mood: 'anxious',
      tone: 'gentle',
    );

    expect(bundle?.primary.slug, 'exact');
  });

  test('daily bundle avoids recently surfaced teachings', () {
    final engine = RecommendationEngine();
    final recent = teaching(
      id: 'recent',
      slug: 'recent',
      tags: [clarityTheme, gentleTone],
    );
    final fresh = teaching(
      id: 'fresh',
      slug: 'fresh',
      tags: [clarityTheme, gentleTone],
    );

    final bundle = engine.selectDailyBundle(
      catalog: CatalogSnapshot(teachings: [recent, fresh]),
      history: const UserHistorySnapshot(
        recentDailyTeachingIds: {'recent'},
      ),
    );

    expect(bundle?.primary.slug, 'fresh');
  });
}
