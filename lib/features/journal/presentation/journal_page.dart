import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/page_intro.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/teaching_preview_card.dart';
import '../../../data/providers/app_providers.dart';

class JournalPage extends ConsumerStatefulWidget {
  const JournalPage({super.key});

  @override
  ConsumerState<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends ConsumerState<JournalPage> {
  final TextEditingController _controller = TextEditingController();
  String? _selectedMood;
  bool _draftLoaded = false;
  bool _saving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final userId = await ref.read(currentUserIdProvider.future);
    final bundle = await ref.read(homeBundleProvider.future);
    if (userId == null || _controller.text.trim().isEmpty) {
      return;
    }
    setState(() => _saving = true);
    await ref.read(journalRepositoryProvider).saveEntry(
          userId: userId,
          body: _controller.text.trim(),
          prompt: bundle?.primary.reflectionQuestion,
          mood: _selectedMood,
          teachingId: bundle?.primary.id,
        );
    await ref.read(journalRepositoryProvider).writeDraft('');
    _controller.clear();
    ref.invalidate(journalEntriesProvider);
    ref.invalidate(moodInsightsProvider);
    setState(() => _saving = false);
  }

  @override
  Widget build(BuildContext context) {
    final bundle = ref.watch(homeBundleProvider);
    final entries = ref.watch(journalEntriesProvider);
    final insights = ref.watch(moodInsightsProvider);
    final saved = ref.watch(savedTeachingsProvider);
    final draft = ref.watch(journalDraftProvider);

    draft.whenData((value) {
      if (!_draftLoaded && (value?.isNotEmpty ?? false) && _controller.text.isEmpty) {
        _draftLoaded = true;
        _controller.text = value!;
      }
    });

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 120),
      children: [
        PageIntro(
          eyebrow: 'Reflection',
          title: 'Journal',
          subtitle: 'Write a little. Keep it honest and small.',
        ),
        const SizedBox(height: 24),
        bundle.when(
          data: (value) => AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Today\'s prompt',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Text(
                  value?.primary.reflectionQuestion ??
                      'What are you carrying that does not need to stay this tense?',
                ),
              ],
            ),
          ),
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => ErrorState(message: error.toString()),
        ),
        const SizedBox(height: 12),
        AppCard(
          backgroundColor: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.08),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Write', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                minLines: 7,
                maxLines: 10,
                onChanged: (value) {
                  ref.read(journalRepositoryProvider).writeDraft(value);
                },
                decoration: const InputDecoration(
                  hintText: 'What is true right now?',
                ),
              ),
              const SizedBox(height: 14),
              const SectionHeader(
                title: 'Mood tag',
                subtitle: 'Optional. Use one if you want this entry easier to find later.',
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: AppConstants.moodTags
                    .take(8)
                    .map(
                      (mood) => ChoiceChip(
                        selected: _selectedMood == mood,
                        label: Text(mood),
                        onSelected: (_) => setState(
                          () => _selectedMood = _selectedMood == mood ? null : mood,
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _saving ? null : _save,
                child: Text(_saving ? 'Saving...' : 'Save entry'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        insights.when(
          data: (value) {
            if (value.isEmpty) {
              return const SizedBox.shrink();
            }
            final top = value.entries.toList()
              ..sort((left, right) => right.value.compareTo(left.value));
            return AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lightweight insight',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text('Most frequent mood: ${top.first.key} (${top.first.value})'),
                ],
              ),
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => const SizedBox.shrink(),
        ),
        const SizedBox(height: 24),
        const SectionHeader(title: 'Recent entries'),
        const SizedBox(height: 12),
        entries.when(
          data: (items) {
            if (items.isEmpty) {
              return const AppCard(
                child: Text('Your recent entries will show up here.'),
              );
            }
            return Column(
              children: items
                  .take(6)
                  .map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (entry.mood != null) ...[
                              Text(
                                entry.mood!,
                                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                            Text(
                              entry.body,
                              maxLines: 5,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (entry.teaching != null) ...[
                              const SizedBox(height: 12),
                              TextButton(
                                onPressed: () =>
                                    context.push('/teachings/${entry.teaching!.slug}'),
                                child: const Text('Open linked teaching'),
                              ),
                            ],
                          ],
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
        SectionHeader(
          title: 'Saved teachings',
          actionLabel: 'See all',
          onAction: () => context.push('/saved'),
        ),
        const SizedBox(height: 12),
        saved.when(
          data: (items) {
            final available = items
                .where((item) => item.teaching != null)
                .toList(growable: false);
            if (available.isEmpty) {
              return const AppCard(
                child: Text('Save a teaching to keep it close to your writing.'),
              );
            }
            return Column(
              children: available
                  .take(2)
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TeachingPreviewCard(
                        teaching: item.teaching!,
                        onOpen: () => context.push('/teachings/${item.teaching!.slug}'),
                      ),
                    ),
                  )
                  .toList(growable: false),
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (error, stackTrace) => const SizedBox.shrink(),
        ),
      ],
    );
  }
}
