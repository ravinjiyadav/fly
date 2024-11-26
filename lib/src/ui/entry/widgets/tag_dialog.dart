import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/providers/notifiers/tags_notifier.dart';

class TagDialog extends ConsumerWidget {
  const TagDialog({
    super.key,
    this.selected,
    required this.onSelected,
  });

  final Tag? selected;
  final ValueChanged<Tag> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tags = ref.watch(tagsProvider);

    return AlertDialog(
      titlePadding: const EdgeInsets.only(left: 16, right: 16, top: 8),
      contentPadding: const EdgeInsets.only(left: 8, right: 16, bottom: 16),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Tags', style: Theme.of(context).textTheme.bodyLarge),
          TextButton(
            onPressed: () {},
            child: const Text('Close'),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: [
            for (final tag in tags)
              AppListTile(
                dense: false,
                leading: SizedBox.square(
                  dimension: 16,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: tag.color.toColor,
                    ),
                  ),
                ),
                title: Text(
                  tag.label,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                trailing: selected != null && selected!.id == tag.id
                    ? const Icon(AppIcons.check, size: 20)
                    : null,
                onTap: () {
                  onSelected.call(tag);
                  Navigator.of(context).pop();
                },
              ),
          ],
        ),
      ),
    );
  }
}
