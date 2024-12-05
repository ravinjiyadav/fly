import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/spacings.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/branding/widgets/sheet_appbar.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/constants/entry_group.dart';
import 'package:taskit/src/data/constants/sort_by.dart';
import 'package:taskit/src/data/constants/sort_order.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';
import 'package:taskit/src/providers/notifiers/tags_notifier.dart';
import 'package:taskit/src/providers/notifiers/view_options_notifier.dart';
import 'package:taskit/src/ui/landing_page/filter/assignee_filters.dart';
import 'package:taskit/src/utils/recase.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

class FilterSheet extends ConsumerWidget {
  const FilterSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedColor = Theme.of(context).colorScheme.secondary;
    final viewOptions = ref.watch(viewOptionsProvider);
    final tags = ref.watch(tagsProvider);

    return Material(
      child: CustomScrollView(
        shrinkWrap: true,
        slivers: [
          const SheetAppbar.sliver(title: 'Sorting & Filters'),
          const SliverToBoxAdapter(child: Divider(height: 1)),
          SliverPadding(
            padding: const EdgeInsets.only(left: 16, right: 8),
            sliver: SliverList.list(
              children: [
                const Gap(16),
                AppListTile(
                  dense: false,
                  title: const Text('Grouping'),
                  trailing: MenuAnchor(
                    alignmentOffset: const Offset(-56, 0),
                    builder: (context, controller, child) {
                      return TextButton.icon(
                        onPressed: () {
                          if (controller.isOpen) {
                            controller.close();
                          } else {
                            controller.open();
                          }
                        },
                        icon: DcIcon(viewOptions.groupBy.toIconData()),
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(viewOptions.groupBy.name.titleCase),
                            const Gap(4),
                            const DcIcon(AppIcons.upDownChevron),
                          ],
                        ),
                      );
                    },
                    menuChildren: [
                      for (final option in EntryGroup.values)
                        MenuItemButton(
                          onPressed: () {
                            ref.read(viewOptionsProvider.notifier).groupBy =
                                option;
                          },
                          leadingIcon: DcIcon(
                            option.toIconData(),
                            color: option == viewOptions.groupBy
                                ? selectedColor
                                : null,
                          ),
                          child: Text(
                            option.name.titleCase,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: option == viewOptions.groupBy
                                      ? selectedColor
                                      : null,
                                ),
                          ),
                        ),
                    ],
                  ),
                ),
                const Gap(8),
                AppListTile(
                  dense: false,
                  title: const Text('Sort By'),
                  trailing: MenuAnchor(
                    alignmentOffset: const Offset(-56, 0),
                    builder: (context, controller, child) {
                      return TextButton(
                        onPressed: () {
                          if (controller.isOpen) {
                            controller.close();
                          } else {
                            controller.open();
                          }
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(viewOptions.sortBy.name.titleCase),
                            const Gap(4),
                            const DcIcon(AppIcons.upDownChevron),
                          ],
                        ),
                      );
                    },
                    menuChildren: [
                      for (final option in SortBy.values)
                        MenuItemButton(
                          onPressed: () {
                            ref.read(viewOptionsProvider.notifier).sortBy =
                                option;
                          },
                          child: Text(
                            option.name.titleCase,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: option == viewOptions.sortBy
                                      ? selectedColor
                                      : null,
                                ),
                          ),
                        ),
                    ],
                  ),
                ),
                const Gap(8),
                AppListTile(
                  dense: false,
                  title: const Text('Sort Order'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          onPressed: () {
                            ref.read(viewOptionsProvider.notifier).sortOrder =
                                SortOrder.asc;
                          },
                          icon: DcIcon(
                            AppIcons.asc,
                            color: viewOptions.sortOrder == SortOrder.asc
                                ? Theme.of(context).colorScheme.secondary
                                : null,
                          )),
                      IconButton(
                        onPressed: () {
                          ref.read(viewOptionsProvider.notifier).sortOrder =
                              SortOrder.desc;
                        },
                        icon: DcIcon(
                          AppIcons.desc,
                          color: viewOptions.sortOrder == SortOrder.desc
                              ? Theme.of(context).colorScheme.secondary
                              : null,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    'Emoticons',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    for (final emoticon in Emoticon.values)
                      IconButton(
                        isSelected: viewOptions.filter.emoticon.options
                            .contains(emoticon),
                        selectedIcon: DcIcon(
                          emoticon.toIcon(),
                          color: Theme.of(context).colorScheme.secondary,
                          size: 32,
                        ),
                        onPressed: () {
                          ref
                              .read(viewOptionsProvider.notifier)
                              .updateEmoticon(emoticon);
                        },
                        icon: DcIcon(
                          emoticon.toIcon(),
                          size: 32,
                        ),
                      )
                  ],
                ),
                const Gap(8),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    'Tags',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final tag in tags)
                      ChoiceChip(
                        label: Text(tag.label),
                        selected: viewOptions.filter.tag.options.contains(tag),
                        onSelected: (bool flag) {
                          ref
                              .read(viewOptionsProvider.notifier)
                              .updateTags(tag);
                        },
                      ),
                  ],
                ),
                const Gap(8),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: AssigneeFilters(),
          ),
          const SliverGap(16),
          SliverToBoxAdapter(
            child: Center(
              child: TextButton(
                style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error),
                onPressed: () {
                  ref.read(viewOptionsProvider.notifier).reset();
                },
                child: const Text('Reset Filters'),
              ),
            ),
          ),
          SliverGap(context.bottomGap * 3),
        ],
      ),
    );
  }
}
