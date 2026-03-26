import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/local_cache_service.dart';
import '../../core/utils/cache_row_sorting.dart';
import '../models/catalog_snapshot.dart';
import '../models/saved_teaching.dart';

class SavedRepository {
  SavedRepository(
    this._client,
    this._cache,
  );

  final SupabaseClient? _client;
  final LocalCacheService _cache;

  Future<List<SavedTeaching>> fetchSavedTeachings(
    String userId,
    CatalogSnapshot catalog,
  ) async {
    if (_client != null) {
      final rows = List<Map<String, dynamic>>.from(
        (await _client
            .from('saved_teachings')
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false)) as List<dynamic>,
      );
      final teachingById = catalog.teachingsById;
      return rows
          .map(
            (row) => SavedTeaching.fromJson({
              ...row,
              'teaching': teachingById[row['teaching_id'] as String]?.toJson(),
            }),
          )
          .toList(growable: false);
    }

    final rows = sortRowsByIsoFieldDesc(
      await _cache.readJsonList('saved:$userId'),
      'created_at',
    );
    final teachingById = catalog.teachingsById;
    return rows
        .map(
          (row) => SavedTeaching.fromJson({
            ...row,
            'teaching': teachingById[row['teaching_id'] as String]?.toJson(),
          }),
        )
        .toList(growable: false);
  }

  Future<void> toggleSaved({
    required String userId,
    required String teachingId,
  }) async {
    if (_client != null) {
      final existing = await _client
          .from('saved_teachings')
          .select()
          .eq('user_id', userId)
          .eq('teaching_id', teachingId)
          .maybeSingle();
      if (existing != null) {
        await _client
            .from('saved_teachings')
            .delete()
            .eq('user_id', userId)
            .eq('teaching_id', teachingId);
      } else {
        await _client.from('saved_teachings').insert({
          'user_id': userId,
          'teaching_id': teachingId,
        });
      }
      return;
    }

    final key = 'saved:$userId';
    final rows = await _cache.readJsonList(key);
    final existingIndex =
        rows.indexWhere((row) => row['teaching_id'] == teachingId);
    if (existingIndex >= 0) {
      rows.removeAt(existingIndex);
    } else {
      rows.add({
        'id': 'saved:$userId:$teachingId',
        'user_id': userId,
        'teaching_id': teachingId,
        'created_at': DateTime.now().toIso8601String(),
      });
    }
    await _cache.writeJsonList(key, rows);
  }
}
