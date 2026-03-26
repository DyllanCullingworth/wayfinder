import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/tag_chip_wrap.dart';
import '../../../core/widgets/teaching_preview_card.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/teaching.dart';
import '../../../data/providers/app_providers.dart';

class ExplorePage extends ConsumerStatefulWidget {
  const ExplorePage({super.key});

  @override
  ConsumerState<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends ConsumerState<ExplorePage> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _themes = <String>{};
  final Set<String> _moods = <String>{};
  final Set<String> _tones = <String>{};
  String? _sourceSlug;
  LengthLabel? _length;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matches(Teaching teaching) {
    final query = _searchController.text.trim().toLowerCase();
    final tagNames = teaching.tags.map((tag) => tag.name.toLowerCase()).toSet();
    final themeNames = teaching.tags
        .where((tag) => tag.tagType == TagType.theme)
        .map((tag) => tag.name.toLowerCase())
        .toSet();
    final moodNames = teaching.tags
        .where((tag) => tag.tagType == TagType.mood)
        .map((tag) => tag.name.toLowerCase())
        .toSet();
    final toneNames = teaching.tags
        .where((tag) => tag.tagType == TagType.tone)
        .map((tag) => tag.name.toLowerCase())
        .toSet();

    final matchesQuery = query.isEmpty ||
        teaching.content.toLowerCase().contains(query) ||
        (teaching.title?.toLowerCase().contains(query) ?? false) ||
        teaching.interpretation.toLowerCase().contains(query) ||
        tagNames.any((tag) => tag.contains(query));
    final matchesTheme = _themes.isEmpty || _themes.any(themeNames.contains);
    final matchesMood = _moods.isEmpty || _moods.any(moodNames.contains);
    final matchesTone = _tones.isEmpty || _tones.any(toneNames.contains);
    final matchesSource = _sourceSlug == null || teaching.source?.slug == _sourceSlug;
    final matchesLength = _length == null || teaching.lengthLabel == _length;

    return matchesQuery &&
        matchesTheme &&
        matchesMood &&
        matchesTone &&
        matchesSource &&
        matchesLength;
  }

  void _toggleFilter(Set<String> values, String item) {
    setState(() {
      if (!values.add(item)) {
        values.remove(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(catalogProvider);
    final journeys = ref.watch(journeysProvider);

    return catalog.when(
      data: (catalogData) {
        final filtered = catalogData.teachings.where(_matches).toList(growable: false);
        final themeOptions = catalogData.tagsForType(TagType.theme)
            .map((tag) => tag.name)
            .toList(growable: false);
        final moodOptions = catalogData.tagsForType(TagType.mood)
            .map((tag) => tag.name)
            .toList(growable: false);
        final toneOptions = catalogData.tagsForType(TagType.tone)
            .map((tag) => tag.name)
            .toList(growable: false);

        return ListView(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 120),
          children: [
            Text(
              'Explore',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Search, filter, and browse by theme, mood, source, tone, and length.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Search passages, interpretations, or tags',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 18),
            DropdownButtonFormField<String>(
              initialValue: _sourceSlug,
              decoration: const InputDecoration(labelText: 'Source'),
              items: [
                const DropdownMenuItem<String>(
                  value: null,
                  child: Text('All sources'),
                ),
                ...catalogData.sources.map(
                  (source) => DropdownMenuItem<String>(
                    value: source.slug,
                    child: Text(source.name),
                  ),
                ),
              ],
              onChanged: (value) => setState(() => _sourceSlug = value),
            ),
            const SizedBox(height: 18),
            DropdownButtonFormField<LengthLabel>(
              initialValue: _length,
              decoration: const InputDecoration(labelText: 'Length'),
              items: [
                const DropdownMenuItem<LengthLabel>(
                  value: null,
                  child: Text('Any length'),
                ),
                ...LengthLabel.values.map(
                  (length) => DropdownMenuItem<LengthLabel>(
                    value: length,
                    child: Text(length.displayName),
                  ),
                ),
              ],
              onChanged: (value) => setState(() => _length = value),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Theme'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: themeOptions
                  .map(
                    (option) => FilterChip(
                      selected: _themes.contains(option.toLowerCase()),
                      label: Text(option),
                      onSelected: (_) => _toggleFilter(_themes, option.toLowerCase()),
                    ),
                  )
                  .toList(growable: false),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Mood'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: moodOptions
                  .map(
                    (option) => FilterChip(
                      selected: _moods.contains(option.toLowerCase()),
                      label: Text(option),
                      onSelected: (_) => _toggleFilter(_moods, option.toLowerCase()),
                    ),
                  )
                  .toList(growable: false),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Tone'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: toneOptions
                  .map(
                    (option) => FilterChip(
                      selected: _tones.contains(option.toLowerCase()),
                      label: Text(option),
                      onSelected: (_) => _toggleFilter(_tones, option.toLowerCase()),
                    ),
                  )
                  .toList(growable: false),
            ),
            const SizedBox(height: 24),
            journeys.when(
              data: (journeyItems) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Journeys',
                    subtitle: 'Structured routes for returning to yourself.',
                  ),
                  const SizedBox(height: 10),
                  TagChipWrap(
                    tags: journeyItems.map((journey) => journey.title).toList(),
                    limit: 5,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
              loading: () => const SizedBox.shrink(),
              error: (error, stackTrace) => const SizedBox.shrink(),
            ),
            SectionHeader(
              title: 'Teachings',
              subtitle: '${filtered.length} match${filtered.length == 1 ? '' : 'es'}',
            ),
            const SizedBox(height: 12),
            if (filtered.isEmpty)
              const EmptyState(
                title: 'No matches',
                message: 'Try removing one or two filters to widen the field.',
              )
            else
              ...filtered.map(
                (teaching) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TeachingPreviewCard(
                    teaching: teaching,
                    onOpen: () => context.push('/teachings/${teaching.slug}'),
                  ),
                ),
              ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => ErrorState(message: error.toString()),
    );
  }
}
