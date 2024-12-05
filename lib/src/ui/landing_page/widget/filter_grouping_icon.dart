import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/models/filters/view_options.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:taskit/src/providers/notifiers/view_options_notifier.dart';
import 'package:taskit/src/ui/landing_page/filter/filter_sheet.dart';
import 'package:taskit/src/utils/recase.dart';

class FilterGroupingIcon extends ConsumerWidget {
  const FilterGroupingIcon({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedColor = Theme.of(context).colorScheme.secondary;
    final viewOptions = ref.watch(viewOptionsProvider);


    return Badge(
      alignment: const Alignment(0.7, -0.7),
      isLabelVisible: viewOptions != const ViewOptions(),
      child: IconButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (_) {
              return const FilterSheet();
            },
          );
        },
        icon: const Icon(AppIcons.filterGroup),
      ),
    );

    return MenuAnchor(
      alignmentOffset: const Offset(-98, 1),
      builder: (context, controller, child) {
        return Badge(
          alignment: const Alignment(0.7, -0.7),
          isLabelVisible: viewOptions.groupBy != EntryGroup.none,
          child: IconButton(
            onPressed: () {
              if (controller.isOpen) {
                controller.close();
              } else {
                controller.open();
              }
            },
            icon: const Icon(AppIcons.filterGroup),
          ),
        );
      },
      menuChildren: [
        Container(
          margin: const EdgeInsets.only(right: 36),
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Grouping',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const Divider(),
        for (final option in EntryGroup.values)
          MenuItemButton(
            onPressed: () {
              ref.read(viewOptionsProvider.notifier).groupBy = option;
            },
            leadingIcon: Icon(
              option.toIconData(),
              size: 20,
              color: option == viewOptions.groupBy ? selectedColor : null,
            ),
            child: Text(
              option.name.titleCase,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: option == viewOptions.groupBy ? selectedColor : null,
                  ),
            ),
          ),
      ],
    );
  }
}
