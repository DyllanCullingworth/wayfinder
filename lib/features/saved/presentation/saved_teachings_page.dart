import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/teaching_preview_card.dart';
import '../../../data/providers/app_providers.dart';

class SavedTeachingsPage extends ConsumerWidget {
  const SavedTeachingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(savedTeachingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Saved teachings')),
      body: saved.when(
        data: (items) {
          final available = items
              .where((item) => item.teaching != null)
              .toList(growable: false);
          if (available.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(24),
              child: EmptyState(
                title: 'Nothing saved yet',
                message: 'Save teachings to build a quiet library of the ones that help.',
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(24),
            itemCount: available.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final teaching = available[index].teaching!;
              return TeachingPreviewCard(
                teaching: teaching,
                onOpen: () => context.push('/teachings/${teaching.slug}'),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => ErrorState(message: error.toString()),
      ),
    );
  }
}
