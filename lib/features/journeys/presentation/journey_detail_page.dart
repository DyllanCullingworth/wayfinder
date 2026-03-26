import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/teaching_preview_card.dart';
import '../../../data/providers/app_providers.dart';

class JourneyDetailPage extends ConsumerWidget {
  const JourneyDetailPage({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final journeyAsync = ref.watch(journeyBySlugProvider(slug));

    return Scaffold(
      appBar: AppBar(title: const Text('Journey')),
      body: journeyAsync.when(
        data: (journey) {
          if (journey == null) {
            return const Padding(
              padding: EdgeInsets.all(24),
              child: ErrorState(message: 'Journey not found.'),
            );
          }

          final stepsAsync = ref.watch(journeyStepsProvider(journey.id));
          final progressAsync = ref.watch(journeyProgressProvider(journey.id));

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      journey.title,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(journey.description),
                    const SizedBox(height: 12),
                    Text(
                      '${journey.stepCount} steps / ${journey.estimatedMinutes ?? 5} minutes',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              progressAsync.when(
                data: (progress) => AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Progress',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        progress == null
                            ? 'Not started yet'
                            : 'Step ${progress.currentStep} / ${progress.completedStepCount} completed',
                      ),
                    ],
                  ),
                ),
                loading: () => const SizedBox.shrink(),
                error: (error, stackTrace) => const SizedBox.shrink(),
              ),
              const SizedBox(height: 16),
              stepsAsync.when(
                data: (steps) => Column(
                  children: steps
                      .map(
                        (step) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: AppCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Step ${step.stepNumber}'
                                  '${step.stepTitle == null ? '' : ' / ${step.stepTitle}'}',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                if (step.prompt != null) ...[
                                  const SizedBox(height: 8),
                                  Text(step.prompt!),
                                ],
                                if (step.teaching != null) ...[
                                  const SizedBox(height: 12),
                                  TeachingPreviewCard(
                                    teaching: step.teaching!,
                                    onOpen: () => context.push(
                                      '/teachings/${step.teaching!.slug}',
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  ElevatedButton(
                                    onPressed: () async {
                                      final userId =
                                          await ref.read(currentUserIdProvider.future);
                                      if (userId == null) {
                                        return;
                                      }
                                      await ref.read(journeysRepositoryProvider).saveProgress(
                                            userId: userId,
                                            journeyId: journey.id,
                                            currentStep:
                                                step.stepNumber + 1 > steps.length
                                                    ? steps.length
                                                    : step.stepNumber + 1,
                                            completedStepCount: step.stepNumber,
                                            lastTeachingId: step.teachingId,
                                            completed: step.stepNumber >= steps.length,
                                          );
                                      ref.invalidate(journeyProgressProvider(journey.id));
                                      ref.invalidate(continueStateProvider);
                                    },
                                    child: const Text('Mark step complete'),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      )
                      .toList(growable: false),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stackTrace) => ErrorState(message: error.toString()),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => ErrorState(message: error.toString()),
      ),
    );
  }
}
