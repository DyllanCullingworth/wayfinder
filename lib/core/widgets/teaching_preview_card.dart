import 'package:flutter/material.dart';

import '../../data/models/enums.dart';
import '../../data/models/teaching.dart';
import 'app_card.dart';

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
    final sourceLine = [
      teaching.source?.name,
      teaching.source?.workTitle,
    ].whereType<String>().where((value) => value.isNotEmpty).join(' / ');
    final metaLine = [
      teaching.source?.tradition,
      teaching.lengthLabel.displayName,
    ].whereType<String>().join(' · ');

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null)
            Text(
              label!,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.secondary,
                letterSpacing: 0.9,
              ),
            ),
          if (sourceLine.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              sourceLine,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.secondary,
              ),
            ),
          ],
          if (metaLine.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(metaLine, style: theme.textTheme.bodyMedium),
          ],
          if (teaching.title != null && teaching.title!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              teaching.title!,
              style: theme.textTheme.titleLarge?.copyWith(height: 1.15),
            ),
          ],
          const SizedBox(height: 14),
          Text(
            teaching.content,
            maxLines: showFullContent ? null : 5,
            overflow: showFullContent ? null : TextOverflow.ellipsis,
            style: theme.textTheme.bodyLarge,
          ),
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
