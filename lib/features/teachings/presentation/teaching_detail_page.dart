import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/teaching_preview_card.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/teaching.dart';
import '../../../data/providers/app_providers.dart';

class TeachingDetailPage extends ConsumerStatefulWidget {
  const TeachingDetailPage({super.key, required this.slug});

  final String slug;

  @override
  ConsumerState<TeachingDetailPage> createState() => _TeachingDetailPageState();
}

class _TeachingDetailPageState extends ConsumerState<TeachingDetailPage> {
  bool _tracked = false;

  @override
  Widget build(BuildContext context) {
    final teachingAsync = ref.watch(teachingBySlugProvider(widget.slug));
    final catalogAsync = ref.watch(catalogProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Teaching')),
      body: teachingAsync.when(
        data: (teaching) {
          if (teaching == null) {
            return const Padding(
              padding: EdgeInsets.all(24),
              child: ErrorState(message: 'Teaching not found.'),
            );
          }

          if (!_tracked) {
            _tracked = true;
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              final userId = await ref.read(currentUserIdProvider.future);
              if (!mounted || userId == null) {
                return;
              }
              await ref.read(teachingsRepositoryProvider).recordTeachingView(
                    userId: userId,
                    teachingId: teaching.id,
                    context: ViewContext.detail,
                  );
            });
          }

          return catalogAsync.when(
            data: (catalog) {
              final relationships = catalog.relationshipsFrom(teaching.id);
              final related = relationships
                  .where((item) => item.relationshipType == RelationshipType.related)
                  .map((item) => item.teaching)
                  .whereType<Teaching>()
                  .toList(growable: false);
              final contrast = relationships
                  .where((item) => item.relationshipType == RelationshipType.contrast)
                  .map((item) => item.teaching)
                  .whereType<Teaching>()
                  .toList(growable: false);
              final deeper = relationships
                  .where((item) => item.relationshipType == RelationshipType.deeper)
                  .map((item) => item.teaching)
                  .whereType<Teaching>()
                  .toList(growable: false);

              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  TeachingPreviewCard(
                    teaching: teaching,
                    showFullContent: true,
                  ),
                  const SizedBox(height: 12),
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Interpretation',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(teaching.interpretation),
                        const SizedBox(height: 16),
                        Text(
                          'Reflection',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(teaching.reflectionQuestion),
                        const SizedBox(height: 16),
                        Text(
                          'Practice',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(teaching.practicePrompt),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (related.isNotEmpty) ...[
                    const SectionHeader(title: 'Related'),
                    const SizedBox(height: 12),
                    ...related.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TeachingPreviewCard(
                          teaching: item,
                          onOpen: () => context.pushReplacement(
                            '/teachings/${item.slug}',
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (contrast.isNotEmpty) ...[
                    const SectionHeader(title: 'Contrast'),
                    const SizedBox(height: 12),
                    ...contrast.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TeachingPreviewCard(
                          teaching: item,
                          onOpen: () => context.pushReplacement(
                            '/teachings/${item.slug}',
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (deeper.isNotEmpty) ...[
                    const SectionHeader(title: 'Go deeper'),
                    const SizedBox(height: 12),
                    ...deeper.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TeachingPreviewCard(
                          teaching: item,
                          onOpen: () => context.pushReplacement(
                            '/teachings/${item.slug}',
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => ErrorState(message: error.toString()),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => ErrorState(message: error.toString()),
      ),
    );
  }
}
