import 'package:flutter/material.dart';

class TagChipWrap extends StatelessWidget {
  const TagChipWrap({
    super.key,
    required this.tags,
    this.limit,
  });

  final List<String> tags;
  final int? limit;

  @override
  Widget build(BuildContext context) {
    final visible = limit == null ? tags : tags.take(limit!).toList();
    if (visible.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: visible
          .map(
            (tag) => Chip(
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              label: Text(tag),
            ),
          )
          .toList(growable: false),
    );
  }
}
