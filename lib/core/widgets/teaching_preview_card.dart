import 'package:flutter/material.dart';

import '../../data/models/enums.dart';
import '../../data/models/teaching.dart';
import 'app_card.dart';
import 'tag_chip_wrap.dart';

class TeachingPreviewCard extends StatelessWidget {
  const TeachingPreviewCard({
    super.key,
    required this.teaching,
    this.label,
    this.showFullContent = false,
    this.onOpen,
    this.onSave,
    this.secondaryAction,
    this.secondaryActionLabel,
  });

  final Teaching teaching;
  final String? label;
  final bool showFullContent;
  final VoidCallback? onOpen;
  final VoidCallback? onSave;
  final VoidCallback? secondaryAction;
  final String? secondaryActionLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeTags = teaching.tags
        .where((tag) => tag.tagType == TagType.theme)
        .map((tag) => tag.name)
        .toList(growable: false);
    final sourceLine = [
      teaching.source?.name,
      teaching.source?.workTitle,
    ].whereType<String>().where((value) => value.isNotEmpty).join(' / ');

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null) ...[
            Text(label!, style: theme.textTheme.labelLarge),
            const SizedBox(height: 10),
          ],
          if (sourceLine.isNotEmpty)
            Text(
              sourceLine,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.secondary,
              ),
            ),
          if (teaching.title != null && teaching.title!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(teaching.title!, style: theme.textTheme.titleLarge),
          ],
          const SizedBox(height: 14),
          Text(
            teaching.content,
            maxLines: showFullContent ? null : 5,
            overflow: showFullContent ? null : TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          TagChipWrap(tags: themeTags, limit: 4),
          if (onOpen != null || onSave != null || secondaryAction != null) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                if (onOpen != null)
                  ElevatedButton(
                    onPressed: onOpen,
                    child: const Text('Open'),
                  ),
                if (secondaryAction != null && secondaryActionLabel != null)
                  OutlinedButton(
                    onPressed: secondaryAction,
                    child: Text(secondaryActionLabel!),
                  ),
                if (onSave != null)
                  OutlinedButton(
                    onPressed: onSave,
                    child: const Text('Save'),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
