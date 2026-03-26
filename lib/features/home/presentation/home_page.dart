import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/page_intro.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/teaching_preview_card.dart';
import '../../../data/models/continue_state.dart';
import '../../../data/models/teaching_bundle.dart';
import '../../../data/providers/app_providers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeBundle = ref.watch(homeBundleProvider);
    final continueState = ref.watch(continueStateProvider);
    final savedTeachings = ref.watch(savedTeachingsProvider);
    final journeys = ref.watch(journeysProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 120),
      children: [
        PageIntro(
          eyebrow: 'Wayfinder',
          title: 'Today',
          subtitle: 'One grounded teaching, one clear next step.',
          trailing: IconButton(
            style: IconButton.styleFrom(
              backgroundColor:
                  Theme.of(context).colorScheme.secondary.withValues(alpha: 0.12),
            ),
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.tune_rounded),
          ),
        ),
        const SizedBox(height: 24),
        homeBundle.when(
          data: (bundle) => bundle == null
              ? const EmptyState(
                  title: 'No teachings yet',
                  message:
                      'Load the seed content or connect Supabase to see your daily bundle.',
                )
              : _HomeBundleSection(bundle: bundle),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => ErrorState(message: error.toString()),
        ),
        const SizedBox(height: 24),
        continueState.when(
          data: (value) =>
              value == null ? const SizedBox.shrink() : _ContinueCard(state: value),
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => const SizedBox.shrink(),
        ),
        const SizedBox(height: 24),
        SectionHeader(
          title: 'Saved and recent',
          subtitle: 'Keep the useful ones close.',
          actionLabel: 'See all',
          onAction: () => context.push('/saved'),
        ),
        const SizedBox(height: 12),
        savedTeachings.when(
          data: (saved) {
            final available = saved
                .where((item) => item.teaching != null)
                .toList(growable: false);
            if (available.isEmpty) {
              return const EmptyState(
                title: 'Nothing saved yet',
                message:
                    'Save a teaching from Home, Guide, or Explore to revisit it here.',
              );
            }
            return Column(
              children: available
                  .take(3)
                  .map(
                    (savedTeaching) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TeachingPreviewCard(
                        teaching: savedTeaching.teaching!,
                        label: 'Saved',
                        onOpen: () => context.push(
                          '/teachings/${savedTeaching.teaching!.slug}',
                        ),
                      ),
                    ),
                  )
                  .toList(growable: false),
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => ErrorState(message: error.toString()),
        ),
        const SizedBox(height: 24),
        const SectionHeader(
          title: 'Journeys',
          subtitle: 'Small, ordered paths when one teaching is not enough.',
        ),
        const SizedBox(height: 12),
        journeys.when(
          data: (items) => Column(
            children: items
                .take(4)
                .map(
                  (journey) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppCard(
                      backgroundColor:
                          Theme.of(context).colorScheme.secondary.withValues(alpha: 0.08),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            journey.title,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(journey.description),
                          const SizedBox(height: 14),
                          Text(
                            '${journey.stepCount} steps · ${journey.estimatedMinutes ?? 5} minutes',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton(
                            onPressed: () => context.push('/journeys/${journey.slug}'),
                            child: const Text('Open journey'),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(growable: false),
          ),
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => ErrorState(message: error.toString()),
        ),
      ],
    );
  }
}

class _HomeBundleSection extends StatelessWidget {
  const _HomeBundleSection({required this.bundle});

  final TeachingBundle bundle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TeachingPreviewCard(
          teaching: bundle.primary,
          label: 'Today\'s wisdom',
          secondaryAction: () => context.push('/guide'),
          secondaryActionLabel: 'Guide me now',
          onOpen: () => context.push('/teachings/${bundle.primary.slug}'),
        ),
        const SizedBox(height: 12),
        AppCard(
          backgroundColor: theme.colorScheme.secondary.withValues(alpha: 0.07),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _InsightHeader(
                title: 'Interpretation',
                icon: Icons.menu_book_rounded,
              ),
              const SizedBox(height: 10),
              Text(bundle.primary.interpretation),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AppCard(
          backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _InsightHeader(
                title: 'Reflection',
                icon: Icons.lightbulb_outline_rounded,
              ),
              const SizedBox(height: 10),
              Text(bundle.primary.reflectionQuestion),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AppCard(
          backgroundColor: theme.colorScheme.secondary.withValues(alpha: 0.1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _InsightHeader(
                title: 'Tiny practice',
                icon: Icons.spa_outlined,
              ),
              const SizedBox(height: 10),
              Text(bundle.primary.practicePrompt),
            ],
          ),
        ),
        if (bundle.related != null) ...[
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Suggested follow-up',
            subtitle: 'Stay with the thread a little longer.',
          ),
          const SizedBox(height: 12),
          TeachingPreviewCard(
            teaching: bundle.related!,
            label: 'Related',
            onOpen: () => context.push('/teachings/${bundle.related!.slug}'),
          ),
        ],
        if (bundle.contrast != null) ...[
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Contrast perspective',
            subtitle: 'A different angle when the first one feels too narrow.',
          ),
          const SizedBox(height: 12),
          TeachingPreviewCard(
            teaching: bundle.contrast!,
            label: 'Contrast',
            onOpen: () => context.push('/teachings/${bundle.contrast!.slug}'),
          ),
        ],
      ],
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({required this.state});

  final ContinueState state;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Continue where you left off',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          Text(state.title, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 6),
          Text(state.subtitle),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: state.route == null ? null : () => context.push(state.route!),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
}

class _InsightHeader extends StatelessWidget {
  const _InsightHeader({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.secondary),
        const SizedBox(width: 8),
        Text(
          title,
          style: theme.textTheme.titleLarge,
        ),
      ],
    );
  }
}
