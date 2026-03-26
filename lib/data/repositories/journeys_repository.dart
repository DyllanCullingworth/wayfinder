import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/local_cache_service.dart';
import '../models/catalog_snapshot.dart';
import '../models/journey.dart';
import '../models/journey_progress.dart';
import '../models/journey_step.dart';

class JourneysRepository {
  JourneysRepository(
    this._client,
    this._cache,
  );

  final SupabaseClient? _client;
  final LocalCacheService _cache;

  Future<List<Journey>> fetchJourneys(CatalogSnapshot catalog) async {
    return catalog.journeys
        .map(
          (journey) => journey.copyWith(
            stepCount: catalog.stepsForJourney(journey.id).length,
          ),
        )
        .toList(growable: false);
  }

  List<JourneyStep> stepsForJourney(CatalogSnapshot catalog, String journeyId) {
    return catalog.stepsForJourney(journeyId);
  }

  Future<JourneyProgress?> fetchProgress({
    required String userId,
    required String journeyId,
  }) async {
    if (_client != null) {
      final response = await _client
          .from('journey_progress')
          .select()
          .eq('user_id', userId)
          .eq('journey_id', journeyId)
          .maybeSingle();
      if (response == null) {
        return null;
      }
      return JourneyProgress.fromJson(Map<String, dynamic>.from(response));
    }

    final rows = await _cache.readJsonList('journey_progress:$userId');
    for (final row in rows) {
      if (row['journey_id'] == journeyId) {
        return JourneyProgress.fromJson(row);
      }
    }
    return null;
  }

  Future<JourneyProgress> saveProgress({
    required String userId,
    required String journeyId,
    required int currentStep,
    required int completedStepCount,
    String? lastTeachingId,
    bool completed = false,
  }) async {
    final existing = await fetchProgress(userId: userId, journeyId: journeyId);
    final now = DateTime.now();
    final payload = {
      'user_id': userId,
      'journey_id': journeyId,
      'current_step': currentStep,
      'completed_step_count': completedStepCount,
      'last_teaching_id': lastTeachingId,
      'started_at': (existing?.startedAt ?? now).toIso8601String(),
      'updated_at': now.toIso8601String(),
      if (completed || existing?.completedAt != null)
        'completed_at': (completed ? now : existing!.completedAt!).toIso8601String(),
    };

    if (_client != null) {
      final response = await _client
          .from('journey_progress')
          .upsert(payload, onConflict: 'user_id,journey_id')
          .select()
          .single();
      return JourneyProgress.fromJson(Map<String, dynamic>.from(response));
    }

    final key = 'journey_progress:$userId';
    final rows = await _cache.readJsonList(key);
    final index = rows.indexWhere((row) => row['journey_id'] == journeyId);
    final json = {
      'id': 'journey-progress:$userId:$journeyId',
      ...payload,
    };
    if (index >= 0) {
      rows[index] = json;
    } else {
      rows.add(json);
    }
    await _cache.writeJsonList(key, rows);
    return JourneyProgress.fromJson(json);
  }
}
