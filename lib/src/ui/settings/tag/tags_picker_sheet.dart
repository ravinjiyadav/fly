import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/spacings.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/branding/widgets/sheet_appbar.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/extensions/string_extensions.dart';
import 'package:taskit/src/localization/app_strings.dart';
import 'package:taskit/src/providers/notifiers/tags_notifier.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

class TagsPicker {
  static Future<void> showAsDialog(
    BuildContext context, {
    required ValueChanged<Tag> onSelected,
    Tag? selected,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black87,
      builder: (BuildContext context) {
        return _TagsPickerDialog(
          selected: selected,
          onSelected: onSelected,
        );
      },
    );
  }

  static Future<void> showAsSheet(
    BuildContext context, {
    required ValueChanged<Tag> onSelected,
    Tag? selected,
  }) {
    return showCupertinoModalBottomSheet(
      context: context,
      builder: (context) {
        return _TagsPickerSheet(
          selected: selected,
          onSelected: onSelected,
        );
      },
    );
  }
}

class _TagsPickerSheet extends ConsumerWidget {
  const _TagsPickerSheet({
    this.selected,
    required this.onSelected,
  });

  final ValueChanged<Tag> onSelected;
  final Tag? selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tags = ref.watch(tagsProvider);

    return Scaffold(
      appBar: SheetAppbar(title: StringKey.titleTags.tr()),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: context.lgI,
          vertical: context.lgH,
        ),
        itemCount: tags.length,
        itemBuilder: (context, index) {
          final tag = tags[index];

          return AppListTile(
            dense: false,
            leading: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: tag.color.parseColor(),
              ),
            ),
            title: Text(tag.label),
            onTap: () {
              onSelected.call(tag);
              context.pop();
            },
            trailing: tag == selected ? const DcIcon(AppIcons.check) : null,
          );
        },
      ),
    );
  }
}

class _TagsPickerDialog extends ConsumerWidget {
  const _TagsPickerDialog({
    required this.onSelected,
    this.selected,
  });

  final ValueChanged<Tag> onSelected;
  final Tag? selected;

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
            onPressed: () => context.pop(),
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
                leading: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: tag.color.parseColor(),
                  ),
                ),
                title: Text(tag.label),
                onTap: () {
                  onSelected.call(tag);
                  context.pop();
                },
                trailing: tag == selected ? const DcIcon(AppIcons.check) : null,
              )
          ],
        ),
      ),
    );
  }
}
