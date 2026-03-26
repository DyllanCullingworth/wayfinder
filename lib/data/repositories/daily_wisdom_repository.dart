import 'package:collection/collection.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/local_cache_service.dart';
import '../../core/services/recommendation_engine.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/cache_row_sorting.dart';
import '../models/catalog_snapshot.dart';
import '../models/daily_surface.dart';
import '../models/enums.dart';
import '../models/teaching_bundle.dart';
import '../models/user_history_snapshot.dart';
import '../models/user_preference.dart';
import 'saved_repository.dart';
import 'teachings_repository.dart';

class DailyWisdomRepository {
  DailyWisdomRepository(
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

  Future<TeachingBundle?> getTodayBundle({
    required String userId,
    UserPreference? preferences,
  }) async {
    final catalog = await _teachingsRepository.fetchCatalog();
    if (catalog.isEmpty) {
      return null;
    }

    final today = DateTime.now();
    final surface = await _findSurfaceForToday(userId, today);
    if (surface != null) {
      final primary =
          catalog.teachingsById[surface.teachingId] ?? catalog.teachings.firstOrNull;
      if (primary == null) {
        return null;
      }
      return TeachingBundle(
        primary: primary,
        related: _engine.selectRelatedTeaching(
          catalog: catalog,
          primary: primary,
          excludedTeachingIds: {primary.id},
        ),
        contrast: _engine.selectContrastTeaching(catalog: catalog, primary: primary),
      );
    }

    final history = await _buildHistory(
      userId: userId,
      preferences: preferences,
      catalog: catalog,
    );
    final bundle = _engine.selectDailyBundle(
      catalog: catalog,
      preferences: preferences,
      history: history,
    );
    if (bundle == null) {
      return null;
    }

    await _persistSurface(
      userId: userId,
      teachingId: bundle.primary.id,
      date: today,
      type: SurfaceType.daily,
    );
    if (bundle.related != null) {
      await _persistSurface(
        userId: userId,
        teachingId: bundle.related!.id,
        date: today,
        type: SurfaceType.related,
      );
    }
    if (bundle.contrast != null) {
      await _persistSurface(
        userId: userId,
        teachingId: bundle.contrast!.id,
        date: today,
        type: SurfaceType.contrast,
      );
    }
    await _cache.writeJson('daily_bundle', bundle.toJson());
    return bundle;
  }

  Future<DailySurface?> _findSurfaceForToday(String userId, DateTime date) async {
    if (_client != null) {
      final response = await _client
          .from('daily_surfaces')
          .select()
          .eq('user_id', userId)
          .eq('surfaced_on', date.toIsoDate())
          .eq('surface_type', SurfaceType.daily.name)
          .maybeSingle();
      if (response == null) {
        return null;
      }
      return DailySurface.fromJson(Map<String, dynamic>.from(response));
    }

    final rows = await _cache.readJsonList('daily_surfaces:$userId');
    final match = rows.firstWhereOrNull(
      (row) =>
          row['surfaced_on'] == date.toIsoDate() &&
          row['surface_type'] == SurfaceType.daily.name,
    );
    return match == null ? null : DailySurface.fromJson(match);
  }

  Future<void> _persistSurface({
    required String userId,
    required String teachingId,
    required DateTime date,
    required SurfaceType type,
  }) async {
    final payload = {
      'user_id': userId,
      'teaching_id': teachingId,
      'surfaced_on': date.toIsoDate(),
      'surface_type': type.name,
    };

    if (_client != null) {
      await _client
          .from('daily_surfaces')
          .upsert(payload, onConflict: 'user_id,surfaced_on,surface_type');
      return;
    }

    final key = 'daily_surfaces:$userId';
    final rows = await _cache.readJsonList(key);
    final index = rows.indexWhere(
      (row) =>
          row['surfaced_on'] == date.toIsoDate() &&
          row['surface_type'] == type.name,
    );
    final json = {
      'id': 'surface:$userId:${date.toIsoDate()}:${type.name}',
      ...payload,
    };
    if (index >= 0) {
      rows[index] = json;
    } else {
      rows.add(json);
    }
    await _cache.writeJsonList(key, rows);
  }

  Future<UserHistorySnapshot> _buildHistory({
    required String userId,
    required UserPreference? preferences,
    required CatalogSnapshot catalog,
  }) async {
    final saved = await _savedRepository.fetchSavedTeachings(userId, catalog);
    final savedTeachings = saved.map((item) => item.teaching).nonNulls.toList();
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

    final recentDailyTeachingIds = <String>{};
    final recentGuideTeachingIds = <String>{};
    final recentViewedTeachingIds = <String>{};

    if (_client != null) {
      final recentSurfaces = List<Map<String, dynamic>>.from(
        (await _client
            .from('daily_surfaces')
            .select()
            .eq('user_id', userId)
            .order('surfaced_on', ascending: false)
            .limit(6)) as List<dynamic>,
      );
      recentDailyTeachingIds.addAll(
        recentSurfaces.map((row) => row['teaching_id'] as String),
      );

      final recentGuidance = List<Map<String, dynamic>>.from(
        (await _client
            .from('guidance_sessions')
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false)
            .limit(6)) as List<dynamic>,
      );
      recentGuideTeachingIds.addAll(
        recentGuidance
            .map((row) => row['returned_teaching_id'] as String?)
            .whereType<String>(),
      );

      final recentViews = List<Map<String, dynamic>>.from(
        (await _client
            .from('teaching_views')
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false)
            .limit(10)) as List<dynamic>,
      );
      recentViewedTeachingIds.addAll(
        recentViews.map((row) => row['teaching_id'] as String),
      );
    } else {
      final recentSurfaceRows = sortRowsByIsoFieldDesc(
        await _cache.readJsonList('daily_surfaces:$userId'),
        'surfaced_on',
      );
      recentDailyTeachingIds.addAll(
        recentSurfaceRows
            .map((row) => row['teaching_id'] as String)
            .take(6),
      );
      final recentGuidanceRows = sortRowsByIsoFieldDesc(
        await _cache.readJsonList('guidance_sessions:$userId'),
        'created_at',
      );
      recentGuideTeachingIds.addAll(
        recentGuidanceRows
            .map((row) => row['returned_teaching_id'] as String?)
            .whereType<String>()
            .take(6),
      );
      final recentViewRows = sortRowsByIsoFieldDesc(
        (await _cache.readJsonList('teaching_views'))
            .where((row) => row['user_id'] == userId),
        'created_at',
      );
      recentViewedTeachingIds.addAll(
        recentViewRows
            .map((row) => row['teaching_id'] as String)
            .take(10),
      );
    }

    return UserHistorySnapshot(
      recentDailyTeachingIds: recentDailyTeachingIds,
      recentGuideTeachingIds: recentGuideTeachingIds,
      recentViewedTeachingIds: recentViewedTeachingIds,
      savedTeachingIds: saved.map((item) => item.teachingId).toSet(),
      favoriteThemes: favoriteThemes,
      favoriteTraditions: favoriteTraditions,
      recentSourceIds: savedTeachings.map((teaching) => teaching.sourceId).take(4).toSet(),
    );
  }
}
