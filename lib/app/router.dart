import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/app_shell_scaffold.dart';
import '../features/auth/presentation/splash_page.dart';
import '../features/explore/presentation/explore_page.dart';
import '../features/guide/presentation/guide_page.dart';
import '../features/home/presentation/home_page.dart';
import '../features/journal/presentation/journal_page.dart';
import '../features/journeys/presentation/journey_detail_page.dart';
import '../features/onboarding/presentation/onboarding_page.dart';
import '../features/saved/presentation/saved_teachings_page.dart';
import '../features/settings/presentation/settings_page.dart';
import '../features/teachings/presentation/teaching_detail_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter buildRouter({
  required bool isBootstrapping,
  required bool hasUser,
  required bool onboardingComplete,
}) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    redirect: (context, state) {
      final location = state.uri.path;
      final isSplash = location == '/splash';
      final isOnboarding = location == '/onboarding';

      if (isBootstrapping) {
        return isSplash ? null : '/splash';
      }

      if (!hasUser) {
        return isSplash ? null : '/splash';
      }

      if (!onboardingComplete) {
        return isOnboarding ? null : '/onboarding';
      }

      if (isSplash || isOnboarding) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShellScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/guide',
                name: 'guide',
                builder: (context, state) => const GuidePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/explore',
                name: 'explore',
                builder: (context, state) => const ExplorePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/journal',
                name: 'journal',
                builder: (context, state) => const JournalPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/teachings/:slug',
        name: 'teaching-detail',
        builder: (context, state) {
          final slug = state.pathParameters['slug'] ?? '';
          return TeachingDetailPage(slug: slug);
        },
      ),
      GoRoute(
        path: '/journeys/:slug',
        name: 'journey-detail',
        builder: (context, state) {
          final slug = state.pathParameters['slug'] ?? '';
          return JourneyDetailPage(slug: slug);
        },
      ),
      GoRoute(
        path: '/saved',
        name: 'saved',
        builder: (context, state) => const SavedTeachingsPage(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
