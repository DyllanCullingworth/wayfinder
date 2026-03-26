import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/local_cache_service.dart';
import '../../core/utils/cache_row_sorting.dart';
import '../models/catalog_snapshot.dart';
import '../models/journal_entry.dart';

class JournalRepository {
  JournalRepository(
    this._client,
    this._cache,
  );

  final SupabaseClient? _client;
  final LocalCacheService _cache;

  Future<List<JournalEntry>> fetchEntries(
    String userId,
    CatalogSnapshot catalog,
  ) async {
    if (_client != null) {
      final rows = List<Map<String, dynamic>>.from(
        (await _client
            .from('journal_entries')
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false)) as List<dynamic>,
      );
      final teachingById = catalog.teachingsById;
      return rows
          .map(
            (row) => JournalEntry.fromJson({
              ...row,
              'teaching': teachingById[row['teaching_id'] as String?]?.toJson(),
            }),
          )
          .toList(growable: false);
    }

    final rows = sortRowsByIsoFieldDesc(
      await _cache.readJsonList('journal:$userId'),
      'created_at',
    );
    final teachingById = catalog.teachingsById;
    return rows
        .map(
          (row) => JournalEntry.fromJson({
            ...row,
            'teaching': teachingById[row['teaching_id'] as String?]?.toJson(),
          }),
        )
        .toList(growable: false);
  }

  Future<void> saveEntry({
    required String userId,
    required String body,
    String? prompt,
    String? mood,
    String? teachingId,
  }) async {
    final payload = {
      'user_id': userId,
      'body': body,
      'prompt': prompt,
      'mood': mood,
      'teaching_id': teachingId,
    };

    if (_client != null) {
      await _client.from('journal_entries').insert(payload);
      return;
    }

    final rows = await _cache.readJsonList('journal:$userId');
    rows.add({
      'id': 'journal:$userId:${rows.length + 1}',
      ...payload,
      'created_at': DateTime.now().toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    });
    await _cache.writeJsonList('journal:$userId', rows);
  }

  Future<void> writeDraft(String draft) async {
    await _cache.writeString('journal:draft', draft);
  }

  Future<String?> readDraft() => _cache.readString('journal:draft');

  Map<String, int> buildMoodInsights(List<JournalEntry> entries) {
    final counts = <String, int>{};
    for (final entry in entries) {
      final mood = entry.mood;
      if (mood == null || mood.isEmpty) {
        continue;
      }
      counts.update(mood, (value) => value + 1, ifAbsent: () => 1);
    }
    return counts;
  }
}
