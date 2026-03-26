import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/page_intro.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/teaching_preview_card.dart';
import '../../../data/models/enums.dart';
import '../../../data/providers/app_providers.dart';

class GuidePage extends ConsumerStatefulWidget {
  const GuidePage({super.key});

  @override
  ConsumerState<GuidePage> createState() => _GuidePageState();
}

class _GuidePageState extends ConsumerState<GuidePage> {
  String _mood = AppConstants.guideMoodOptions.first;
  String? _tone = 'gentle';
  PreferredDepth _depth = PreferredDepth.balanced;

  Future<void> _saveCurrent() async {
    final userId = await ref.read(currentUserIdProvider.future);
    final current = ref.read(guideBundleControllerProvider).asData?.value;
    if (userId == null || current == null) {
      return;
    }
    await ref.read(savedRepositoryProvider).toggleSaved(
          userId: userId,
          teachingId: current.primary.id,
        );
    ref.invalidate(savedTeachingsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final guideState = ref.watch(guideBundleControllerProvider);
    final recentSessions = ref.watch(recentGuidanceSessionsProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 120),
      children: [
        PageIntro(
          eyebrow: 'Situational guidance',
          title: 'Guide',
          subtitle:
              'Tell the app how the moment feels, and let it answer with something specific.',
        ),
        const SizedBox(height: 24),
        AppCard(
          backgroundColor: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.08),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: 'How do you feel right now?',
                subtitle: 'Start with the state that feels closest, not the perfect label.',
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: AppConstants.guideMoodOptions
                    .map(
                      (option) => ChoiceChip(
                        selected: _mood == option,
                        label: Text(option),
                        onSelected: (_) => setState(() => _mood = option),
                      ),
                    )
                    .toList(growable: false),
              ),
              const SizedBox(height: 24),
              const SectionHeader(
                title: 'Tone',
                subtitle: 'Optional. Use it to shape how direct or spacious the response feels.',
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: ['gentle', 'direct', 'spacious', 'practical']
                    .map(
                      (option) => ChoiceChip(
                        selected: _tone == option,
                        label: Text(option),
                        onSelected: (_) => setState(
                          () => _tone = _tone == option ? null : option,
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
              const SizedBox(height: 24),
              const SectionHeader(
                title: 'Depth',
                subtitle: 'Quick keeps it light. Deep gives the teaching more room.',
              ),
              const SizedBox(height: 14),
              SegmentedButton<PreferredDepth>(
                segments: const [
                  ButtonSegment(
                    value: PreferredDepth.quick,
                    label: Text('Quick'),
                  ),
                  ButtonSegment(
                    value: PreferredDepth.balanced,
                    label: Text('Balanced'),
                  ),
                  ButtonSegment(
                    value: PreferredDepth.deep,
                    label: Text('Deep'),
                  ),
                ],
                selected: {_depth},
                onSelectionChanged: (value) => setState(() => _depth = value.first),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  ref.read(guideBundleControllerProvider.notifier).generate(
                        mood: _mood,
                        tone: _tone,
                        depth: _depth,
                      );
                },
                child: const Text('Guide me now'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        guideState.when(
          data: (bundle) {
            if (bundle == null) {
              return const SizedBox.shrink();
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TeachingPreviewCard(
                  teaching: bundle.primary,
                  label: 'Primary teaching',
                  showFullContent: true,
                  onOpen: () => context.push('/teachings/${bundle.primary.slug}'),
                ),
                const SizedBox(height: 12),
                AppCard(
                  backgroundColor:
                      Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Interpretation',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(bundle.primary.interpretation),
                      const SizedBox(height: 16),
                      Text(
                        'Reflection',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(bundle.primary.reflectionQuestion),
                      const SizedBox(height: 16),
                      Text(
                        'Practice',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(bundle.primary.practicePrompt),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          ElevatedButton(
                            onPressed: _saveCurrent,
                            child: const Text('Save'),
                          ),
                          OutlinedButton(
                            onPressed: () => context.push('/journal'),
                            child: const Text('Reflect now'),
                          ),
                          OutlinedButton(
                            onPressed: () => ref
                                .read(guideBundleControllerProvider.notifier)
                                .anotherOne(),
                            child: const Text('Another one'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (bundle.related != null) ...[
                  const SizedBox(height: 20),
                  TeachingPreviewCard(
                    teaching: bundle.related!,
                    label: 'Related',
                    onOpen: () => context.push('/teachings/${bundle.related!.slug}'),
                  ),
                ],
                if (bundle.contrast != null) ...[
                  const SizedBox(height: 12),
                  TeachingPreviewCard(
                    teaching: bundle.contrast!,
                    label: 'Contrast',
                    onOpen: () => context.push('/teachings/${bundle.contrast!.slug}'),
                  ),
                ],
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => ErrorState(message: error.toString()),
        ),
        const SizedBox(height: 24),
        recentSessions.when(
          data: (sessions) {
            if (sessions.isEmpty) {
              return const SizedBox.shrink();
            }
            return AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent sessions',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  ...sessions.take(4).map(
                        (session) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            '${session.selectedMood}${session.selectedTone == null ? '' : ' / ${session.selectedTone}'}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ),
                ],
              ),
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => const SizedBox.shrink(),
        ),
      ],
    );
  }
}
