import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../app/router.dart';
import '../../core/services/app_config.dart';
import '../../core/services/local_cache_service.dart';
import '../../core/services/recommendation_engine.dart';
import '../models/app_bootstrap_state.dart';
import '../models/catalog_snapshot.dart';
import '../models/continue_state.dart';
import '../models/enums.dart';
import '../models/guidance_session.dart';
import '../models/journal_entry.dart';
import '../models/journey.dart';
import '../models/journey_progress.dart';
import '../models/journey_step.dart';
import '../models/saved_teaching.dart';
import '../models/teaching.dart';
import '../models/teaching_bundle.dart';
import '../models/user_preference.dart';
import '../repositories/auth_repository.dart';
import '../repositories/daily_wisdom_repository.dart';
import '../repositories/guide_repository.dart';
import '../repositories/journal_repository.dart';
import '../repositories/journeys_repository.dart';
import '../repositories/preferences_repository.dart';
import '../repositories/saved_repository.dart';
import '../repositories/teachings_repository.dart';

final appConfigProvider = Provider<AppConfig>(
  (ref) => throw UnimplementedError('AppConfig override is required.'),
);

final localCacheServiceProvider = Provider<LocalCacheService>(
  (ref) => LocalCacheService(),
);

final supabaseClientProvider = Provider<SupabaseClient?>((ref) {
  final config = ref.watch(appConfigProvider);
  if (!config.isConfigured) {
    return null;
  }
  return Supabase.instance.client;
});

final recommendationEngineProvider = Provider<RecommendationEngine>(
  (ref) => RecommendationEngine(),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(supabaseClientProvider)),
);

final teachingsRepositoryProvider = Provider<TeachingsRepository>(
  (ref) => TeachingsRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(localCacheServiceProvider),
  ),
);

final preferencesRepositoryProvider = Provider<PreferencesRepository>(
  (ref) => PreferencesRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(localCacheServiceProvider),
  ),
);

final savedRepositoryProvider = Provider<SavedRepository>(
  (ref) => SavedRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(localCacheServiceProvider),
  ),
);

final journalRepositoryProvider = Provider<JournalRepository>(
  (ref) => JournalRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(localCacheServiceProvider),
  ),
);

final journeysRepositoryProvider = Provider<JourneysRepository>(
  (ref) => JourneysRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(localCacheServiceProvider),
  ),
);

final dailyWisdomRepositoryProvider = Provider<DailyWisdomRepository>(
  (ref) => DailyWisdomRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(localCacheServiceProvider),
    ref.watch(teachingsRepositoryProvider),
    ref.watch(savedRepositoryProvider),
    ref.watch(recommendationEngineProvider),
  ),
);

final guideRepositoryProvider = Provider<GuideRepository>(
  (ref) => GuideRepository(
    ref.watch(supabaseClientProvider),
    ref.watch(localCacheServiceProvider),
    ref.watch(teachingsRepositoryProvider),
    ref.watch(savedRepositoryProvider),
    ref.watch(recommendationEngineProvider),
  ),
);

final appRouterProvider = Provider<GoRouter>((ref) {
  final bootstrap = ref.watch(bootstrapProvider);
  return buildRouter(
    isBootstrapping: bootstrap.isLoading,
    hasUser: bootstrap.asData?.value.userId != null,
    onboardingComplete: bootstrap.asData?.value.onboardingComplete ?? false,
  );
});

final bootstrapProvider = FutureProvider<AppBootstrapState>((ref) async {
  final config = ref.watch(appConfigProvider);
  final authRepository = ref.watch(authRepositoryProvider);
  final preferencesRepository = ref.watch(preferencesRepositoryProvider);
  final userId = await authRepository.ensureSignedIn();
  if (userId == null) {
    return AppBootstrapState(
      isConfigured: config.isConfigured,
      userId: null,
      onboardingComplete: false,
    );
  }
  final preferences = await preferencesRepository.getOrCreatePreferences(userId);
  return AppBootstrapState(
    isConfigured: config.isConfigured,
    userId: userId,
    onboardingComplete: preferences.onboardingComplete,
  );
});

final catalogProvider = FutureProvider<CatalogSnapshot>((ref) async {
  return ref.watch(teachingsRepositoryProvider).fetchCatalog();
});

final currentUserIdProvider = FutureProvider<String?>((ref) async {
  return (await ref.watch(bootstrapProvider.future)).userId;
});

final userPreferencesProvider = FutureProvider<UserPreference?>((ref) async {
  final userId = await ref.watch(currentUserIdProvider.future);
  if (userId == null) {
    return null;
  }
  return ref.watch(preferencesRepositoryProvider).getOrCreatePreferences(userId);
});

final homeBundleProvider = FutureProvider<TeachingBundle?>((ref) async {
  final userId = await ref.watch(currentUserIdProvider.future);
  if (userId == null) {
    return null;
  }
  final preferences = await ref.watch(userPreferencesProvider.future);
  return ref.watch(dailyWisdomRepositoryProvider).getTodayBundle(
        userId: userId,
        preferences: preferences,
      );
});

final savedTeachingsProvider = FutureProvider<List<SavedTeaching>>((ref) async {
  final userId = await ref.watch(currentUserIdProvider.future);
  final catalog = await ref.watch(catalogProvider.future);
  if (userId == null) {
    return const [];
  }
  return ref.watch(savedRepositoryProvider).fetchSavedTeachings(userId, catalog);
});

final journalEntriesProvider = FutureProvider<List<JournalEntry>>((ref) async {
  final userId = await ref.watch(currentUserIdProvider.future);
  final catalog = await ref.watch(catalogProvider.future);
  if (userId == null) {
    return const [];
  }
  return ref.watch(journalRepositoryProvider).fetchEntries(userId, catalog);
});

final journalDraftProvider = FutureProvider<String?>((ref) async {
  return ref.watch(journalRepositoryProvider).readDraft();
});

final moodInsightsProvider = FutureProvider<Map<String, int>>((ref) async {
  final entries = await ref.watch(journalEntriesProvider.future);
  return ref.watch(journalRepositoryProvider).buildMoodInsights(entries);
});

final journeysProvider = FutureProvider<List<Journey>>((ref) async {
  final catalog = await ref.watch(catalogProvider.future);
  return ref.watch(journeysRepositoryProvider).fetchJourneys(catalog);
});

final recentGuidanceSessionsProvider =
    FutureProvider<List<GuidanceSession>>((ref) async {
  final userId = await ref.watch(currentUserIdProvider.future);
  if (userId == null) {
    return const [];
  }
  return ref.watch(guideRepositoryProvider).fetchRecentSessions(userId);
});

final continueStateProvider = FutureProvider<ContinueState?>((ref) async {
  final userId = await ref.watch(currentUserIdProvider.future);
  if (userId == null) {
    return null;
  }
  final catalog = await ref.watch(catalogProvider.future);
  final journeys = await ref.watch(journeysProvider.future);
  final journeysRepository = ref.watch(journeysRepositoryProvider);

  for (final journey in journeys) {
    final progress = await journeysRepository.fetchProgress(
      userId: userId,
      journeyId: journey.id,
    );
    if (progress != null && progress.completedAt == null) {
      return ContinueState(
        type: ContinueStateType.journey,
        title: journey.title,
        subtitle: 'Continue with step ${progress.currentStep}',
        route: '/journeys/${journey.slug}',
        journeyProgress: progress,
      );
    }
  }

  final recentGuidance = await ref.watch(recentGuidanceSessionsProvider.future);
  final recentTeaching = recentGuidance
      .map((session) => catalog.teachingsById[session.returnedTeachingId])
      .whereType<Teaching>()
      .firstOrNull;
  if (recentTeaching != null) {
    return ContinueState(
      type: ContinueStateType.guide,
      title: recentTeaching.title ?? recentTeaching.source?.name ?? 'Guidance',
      subtitle: 'Pick up your recent guide result',
      route: '/teachings/${recentTeaching.slug}',
      teaching: recentTeaching,
    );
  }

  final recentJournalEntries = await ref.watch(journalEntriesProvider.future);
  final linkedTeaching =
      recentJournalEntries.map((entry) => entry.teaching).whereType<Teaching>().firstOrNull;
  if (linkedTeaching != null) {
    return ContinueState(
      type: ContinueStateType.journal,
      title: linkedTeaching.title ?? linkedTeaching.source?.name ?? 'Reflection',
      subtitle: 'Return to the teaching you wrote about',
      route: '/teachings/${linkedTeaching.slug}',
      teaching: linkedTeaching,
    );
  }

  return null;
});

final teachingBySlugProvider = FutureProvider.family<Teaching?, String>(
  (ref, slug) => ref.watch(teachingsRepositoryProvider).fetchTeachingBySlug(slug),
);

final journeyBySlugProvider = FutureProvider.family<Journey?, String>(
  (ref, slug) async {
    final journeys = await ref.watch(journeysProvider.future);
    for (final journey in journeys) {
      if (journey.slug == slug) {
        return journey;
      }
    }
    return null;
  },
);

final journeyStepsProvider = FutureProvider.family<List<JourneyStep>, String>(
  (ref, journeyId) async {
    final catalog = await ref.watch(catalogProvider.future);
    return ref.watch(journeysRepositoryProvider).stepsForJourney(catalog, journeyId);
  },
);

final journeyProgressProvider = FutureProvider.family<JourneyProgress?, String>(
  (ref, journeyId) async {
    final userId = await ref.watch(currentUserIdProvider.future);
    if (userId == null) {
      return null;
    }
    return ref.watch(journeysRepositoryProvider).fetchProgress(
          userId: userId,
          journeyId: journeyId,
        );
  },
);

final guideBundleControllerProvider =
    AsyncNotifierProvider<GuideBundleController, TeachingBundle?>(
  GuideBundleController.new,
);

class GuideBundleController extends AsyncNotifier<TeachingBundle?> {
  final Set<String> _excludedIds = <String>{};
  String? _lastMood;
  String? _lastTone;
  PreferredDepth? _lastDepth;
  String? _lastTheme;

  @override
  Future<TeachingBundle?> build() async => null;

  Future<void> generate({
    required String mood,
    String? tone,
    PreferredDepth? depth,
    String? theme,
    bool resetExcluded = true,
  }) async {
    final userId = await ref.read(currentUserIdProvider.future);
    if (userId == null) {
      state = const AsyncData(null);
      return;
    }
    if (resetExcluded) {
      _excludedIds.clear();
    }
    _lastMood = mood;
    _lastTone = tone;
    _lastDepth = depth;
    _lastTheme = theme;
    state = const AsyncLoading();
    final preferences = await ref.read(userPreferencesProvider.future);
    final bundle = await ref.read(guideRepositoryProvider).guide(
          userId: userId,
          mood: mood,
          tone: tone,
          depth: depth,
          theme: theme,
          preferences: preferences,
          excludedTeachingIds: _excludedIds,
        );
    state = AsyncData(bundle);
  }

  Future<void> anotherOne() async {
    final current = state.asData?.value;
    if (current != null) {
      _excludedIds.add(current.primary.id);
    }
    if (_lastMood == null) {
      return;
    }
    await generate(
      mood: _lastMood!,
      tone: _lastTone,
      depth: _lastDepth,
      theme: _lastTheme,
      resetExcluded: false,
    );
  }
}
