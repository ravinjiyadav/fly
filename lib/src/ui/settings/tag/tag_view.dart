import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/extensions/string_extensions.dart';

class TagView extends StatelessWidget {
  const TagView({super.key, required this.tag});

  final Tag tag;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: tag.color.parseColor(),
          ),
        ),
        const Gap(8),
        Text(tag.label),
      ],
    );
  }
}
