import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wayfinder/core/services/local_cache_service.dart';
import 'package:wayfinder/core/services/recommendation_engine.dart';
import 'package:wayfinder/data/models/catalog_snapshot.dart';
import 'package:wayfinder/data/models/enums.dart';
import 'package:wayfinder/data/models/source.dart';
import 'package:wayfinder/data/models/tag.dart';
import 'package:wayfinder/data/models/teaching.dart';
import 'package:wayfinder/data/repositories/guide_repository.dart';
import 'package:wayfinder/data/repositories/journal_repository.dart';
import 'package:wayfinder/data/repositories/journeys_repository.dart';
import 'package:wayfinder/data/repositories/saved_repository.dart';
import 'package:wayfinder/data/repositories/teachings_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('local cache repositories', () {
    test('guide recent sessions return newest first offline', () async {
      SharedPreferences.setMockInitialValues({
        'guidance_sessions:local-anon': jsonEncode([
          {
            'id': 'guidance:1',
            'user_id': 'local-anon',
            'selected_mood': 'stuck',
            'selected_tone': 'gentle',
            'selected_depth': 'balanced',
            'returned_teaching_id': 'teaching:older',
            'created_at': '2026-03-25T10:00:00.000Z',
          },
          {
            'id': 'guidance:2',
            'user_id': 'local-anon',
            'selected_mood': 'anxious',
            'selected_tone': 'direct',
            'selected_depth': 'quick',
            'returned_teaching_id': 'teaching:newer',
            'created_at': '2026-03-26T10:00:00.000Z',
          },
        ]),
      });

      final cache = LocalCacheService();
      final repository = GuideRepository(
        null,
        cache,
        TeachingsRepository(null, cache),
        SavedRepository(null, cache),
        RecommendationEngine(),
      );

      final sessions = await repository.fetchRecentSessions('local-anon');

      expect(sessions, hasLength(2));
      expect(sessions.first.returnedTeachingId, 'teaching:newer');
      expect(sessions.last.returnedTeachingId, 'teaching:older');
    });

    test('journal entries return newest first offline', () async {
      SharedPreferences.setMockInitialValues({
        'journal:local-anon': jsonEncode([
          {
            'id': 'journal:1',
            'user_id': 'local-anon',
            'body': 'older',
            'created_at': '2026-03-25T10:00:00.000Z',
            'updated_at': '2026-03-25T10:00:00.000Z',
          },
          {
            'id': 'journal:2',
            'user_id': 'local-anon',
            'body': 'newer',
            'created_at': '2026-03-26T10:00:00.000Z',
            'updated_at': '2026-03-26T10:00:00.000Z',
          },
        ]),
      });

      final repository = JournalRepository(null, LocalCacheService());

      final entries = await repository.fetchEntries('local-anon', const CatalogSnapshot());

      expect(entries, hasLength(2));
      expect(entries.first.body, 'newer');
      expect(entries.last.body, 'older');
    });

    test('journey progress preserves original started time on update', () async {
      SharedPreferences.setMockInitialValues({
        'journey_progress:local-anon': jsonEncode([
          {
            'id': 'journey-progress:local-anon:stillness',
            'user_id': 'local-anon',
            'journey_id': 'stillness',
            'current_step': 1,
            'completed_step_count': 0,
            'started_at': '2026-03-20T09:00:00.000Z',
            'updated_at': '2026-03-20T09:00:00.000Z',
          },
        ]),
      });

      final repository = JourneysRepository(null, LocalCacheService());

      final progress = await repository.saveProgress(
        userId: 'local-anon',
        journeyId: 'stillness',
        currentStep: 2,
        completedStepCount: 1,
      );

      expect(progress.startedAt?.toUtc().toIso8601String(), '2026-03-20T09:00:00.000Z');
      expect(progress.currentStep, 2);
      expect(progress.completedStepCount, 1);
    });

    test('saved teachings return newest first offline', () async {
      SharedPreferences.setMockInitialValues({
        'saved:local-anon': jsonEncode([
          {
            'id': 'saved:1',
            'user_id': 'local-anon',
            'teaching_id': 'teaching:older',
            'created_at': '2026-03-25T10:00:00.000Z',
          },
          {
            'id': 'saved:2',
            'user_id': 'local-anon',
            'teaching_id': 'teaching:newer',
            'created_at': '2026-03-26T10:00:00.000Z',
          },
        ]),
      });

      final source = Source(id: 'source:stoic', slug: 'stoic', name: 'Stoic');
      final theme = Tag(id: 'tag:clarity', name: 'clarity', tagType: TagType.theme);
      final catalog = CatalogSnapshot(
        teachings: [
          Teaching(
            id: 'teaching:older',
            sourceId: source.id,
            slug: 'older',
            content: 'older',
            contentType: ContentType.quote,
            interpretation: 'older',
            reflectionQuestion: 'older',
            practicePrompt: 'older',
            lengthLabel: LengthLabel.short,
            difficultyLevel: DifficultyLevel.gentle,
            source: source,
            tags: [theme],
          ),
          Teaching(
            id: 'teaching:newer',
            sourceId: source.id,
            slug: 'newer',
            content: 'newer',
            contentType: ContentType.quote,
            interpretation: 'newer',
            reflectionQuestion: 'newer',
            practicePrompt: 'newer',
            lengthLabel: LengthLabel.short,
            difficultyLevel: DifficultyLevel.gentle,
            source: source,
            tags: [theme],
          ),
        ],
      );

      final repository = SavedRepository(null, LocalCacheService());

      final items = await repository.fetchSavedTeachings('local-anon', catalog);

      expect(items, hasLength(2));
      expect(items.first.teachingId, 'teaching:newer');
      expect(items.last.teachingId, 'teaching:older');
    });
  });
}
