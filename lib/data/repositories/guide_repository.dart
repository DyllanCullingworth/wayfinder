import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/local_cache_service.dart';
import '../../core/services/recommendation_engine.dart';
import '../../core/utils/cache_row_sorting.dart';
import '../models/catalog_snapshot.dart';
import '../models/enums.dart';
import '../models/guidance_session.dart';
import '../models/teaching_bundle.dart';
import '../models/user_history_snapshot.dart';
import '../models/user_preference.dart';
import 'saved_repository.dart';
import 'teachings_repository.dart';

class GuideRepository {
  GuideRepository(
    this._client,
    this._cache,
    this._teachingsRepository,
    this._savedRepository,
    this._engine,
  );

  final SupabaseClient? _client;
  final LocalCacheService _cache;
  final TeachingsRepository _teachingsRepository;
  final SavedRepository _savedRepository;
  final RecommendationEngine _engine;

  Future<TeachingBundle?> guide({
    required String userId,
    required String mood,
    String? tone,
    PreferredDepth? depth,
    String? theme,
    UserPreference? preferences,
    Set<String> excludedTeachingIds = const {},
  }) async {
    final catalog = await _teachingsRepository.fetchCatalog();
    if (catalog.isEmpty) {
      return null;
    }

    final history = await _buildHistory(
      userId: userId,
      preferences: preferences,
      catalog: catalog,
    );
    final bundle = _engine.selectGuideBundle(
      catalog: catalog,
      mood: mood,
      tone: tone,
      depth: depth,
      theme: theme,
      preferences: preferences,
      history: history,
      excludedTeachingIds: excludedTeachingIds,
    );
    if (bundle == null) {
      return null;
    }

    await _persistSession(
      userId: userId,
      mood: mood,
      tone: tone,
      depth: depth,
      teachingId: bundle.primary.id,
    );
    await _teachingsRepository.recordTeachingView(
      userId: userId,
      teachingId: bundle.primary.id,
      context: ViewContext.guide,
    );
    await _cache.writeJson('guide_bundle', bundle.toJson());
    return bundle;
  }

  Future<List<GuidanceSession>> fetchRecentSessions(String userId) async {
    if (_client != null) {
      final rows = List<Map<String, dynamic>>.from(
        (await _client
            .from('guidance_sessions')
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false)
            .limit(8)) as List<dynamic>,
      );
      return rows.map(GuidanceSession.fromJson).toList(growable: false);
    }

    final rows = sortRowsByIsoFieldDesc(
      await _cache.readJsonList('guidance_sessions:$userId'),
      'created_at',
    );
    return rows.map(GuidanceSession.fromJson).toList(growable: false);
  }

  Future<void> _persistSession({
    required String userId,
    required String mood,
    String? tone,
    PreferredDepth? depth,
    required String teachingId,
  }) async {
    final payload = {
      'user_id': userId,
      'selected_mood': mood,
      'selected_tone': tone,
      'selected_depth': depth?.name,
      'returned_teaching_id': teachingId,
    };

    if (_client != null) {
      await _client.from('guidance_sessions').insert(payload);
      return;
    }

    final key = 'guidance_sessions:$userId';
    final rows = await _cache.readJsonList(key);
    rows.add({
      'id': 'guidance:$userId:${rows.length + 1}',
      ...payload,
      'created_at': DateTime.now().toIso8601String(),
    });
    await _cache.writeJsonList(key, rows);
  }

  Future<UserHistorySnapshot> _buildHistory({
    required String userId,
    required UserPreference? preferences,
    required CatalogSnapshot catalog,
  }) async {
    final saved = await _savedRepository.fetchSavedTeachings(userId, catalog);
    final savedTeachings = saved.map((item) => item.teaching).nonNulls.toList();

    final recentGuideIds = <String>{};
    final recentDailyIds = <String>{};
    final recentViewedIds = <String>{};

    if (_client != null) {
      recentGuideIds.addAll(
        List<Map<String, dynamic>>.from(
          (await _client
              .from('guidance_sessions')
              .select()
              .eq('user_id', userId)
              .order('created_at', ascending: false)
              .limit(8)) as List<dynamic>,
        )
            .map((row) => row['returned_teaching_id'] as String?)
            .whereType<String>(),
      );
      recentDailyIds.addAll(
        List<Map<String, dynamic>>.from(
          (await _client
              .from('daily_surfaces')
              .select()
              .eq('user_id', userId)
              .order('surfaced_on', ascending: false)
              .limit(4)) as List<dynamic>,
        ).map((row) => row['teaching_id'] as String),
      );
      recentViewedIds.addAll(
        List<Map<String, dynamic>>.from(
          (await _client
              .from('teaching_views')
              .select()
              .eq('user_id', userId)
              .order('created_at', ascending: false)
              .limit(10)) as List<dynamic>,
        ).map((row) => row['teaching_id'] as String),
      );
    } else {
      final recentGuideRows = sortRowsByIsoFieldDesc(
        await _cache.readJsonList('guidance_sessions:$userId'),
        'created_at',
      );
      recentGuideIds.addAll(
        recentGuideRows
            .map((row) => row['returned_teaching_id'] as String?)
            .whereType<String>()
            .take(8),
      );
      final recentSurfaceRows = sortRowsByIsoFieldDesc(
        await _cache.readJsonList('daily_surfaces:$userId'),
        'surfaced_on',
      );
      recentDailyIds.addAll(
        recentSurfaceRows
            .map((row) => row['teaching_id'] as String)
            .take(4),
      );
      final recentViewRows = sortRowsByIsoFieldDesc(
        (await _cache.readJsonList('teaching_views'))
            .where((row) => row['user_id'] == userId),
        'created_at',
      );
      recentViewedIds.addAll(
        recentViewRows
            .map((row) => row['teaching_id'] as String)
            .take(10),
      );
    }

    final favoriteThemes = savedTeachings
        .expand((teaching) => teaching.tags)
        .where((tag) => tag.tagType == TagType.theme)
        .map((tag) => tag.name.toLowerCase())
        .toSet()
      ..addAll(
        preferences?.favoriteThemes.map((theme) => theme.toLowerCase()) ?? const {},
      );

    final favoriteTraditions = savedTeachings
        .map((teaching) => teaching.source?.tradition?.toLowerCase())
        .whereType<String>()
        .toSet()
      ..addAll(
        preferences?.favoriteTraditions.map((tradition) => tradition.toLowerCase()) ??
            const {},
      );

    return UserHistorySnapshot(
      recentDailyTeachingIds: recentDailyIds,
      recentGuideTeachingIds: recentGuideIds,
      recentViewedTeachingIds: recentViewedIds,
      savedTeachingIds: saved.map((item) => item.teachingId).toSet(),
      favoriteThemes: favoriteThemes,
      favoriteTraditions: favoriteTraditions,
      recentSourceIds: savedTeachings.map((teaching) => teaching.sourceId).take(4).toSet(),
    );
  }
}
