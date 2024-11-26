import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'bottom_sheet_handle.dart';

class SheetAppbar extends StatelessWidget
    implements PreferredSizeWidget, ObstructingPreferredSizeWidget {
  final bool asSliver;
  final PreferredSizeWidget? bottom;
  final String title;
  final double? height;
  final Color? backgroundColor;
  final List<Widget> actions;
  final bool showClose;
  final bool automaticallyImplyLeading;
  final double handleWidthFactor;
  final double handleTopMargin;
  final GestureTapCallback? onCloseTap;
  final TextEditingController? searchController;

  const SheetAppbar({
    super.key,
    required this.title,
    this.bottom,
    this.height,
    this.backgroundColor,
    this.actions = const [],
    this.showClose = true,
    this.automaticallyImplyLeading = false,
    this.handleWidthFactor = 0.16,
    this.handleTopMargin = 12,
    this.onCloseTap,
    this.searchController,
  }) : asSliver = false;

  const SheetAppbar.sliver({
    super.key,
    required this.title,
    this.bottom,
    this.height,
    this.backgroundColor,
    this.actions = const [],
    this.showClose = true,
    this.automaticallyImplyLeading = false,
    this.handleWidthFactor = 0.16,
    this.handleTopMargin = 6,
    this.onCloseTap,
    this.searchController,
  }) : asSliver = true;

  @override
  Widget build(BuildContext context) {
    ThemeData themeData = Theme.of(context);
    themeData = themeData.copyWith(
        // appBarTheme: themeData.appBarTheme.copyWith(
        //   backgroundColor: themeData.colorScheme.background, //or surface
        //   foregroundColor: themeData.colorScheme.onBackground,
        // ),
        );

    Widget titleWidget;
    bool enableSearch = searchController != null;

    if (enableSearch) {
      titleWidget = Row(
        children: [
          const Gap(16),
          // Expanded(
          //   child: CupertinoSearchTextField(
          //     controller: searchController,
          //     placeholder: '${StringKey.placeholderSearch.tr()} $title',
          //   ),
          // ),
          // TextButton(
          //   onPressed: () {
          //     Navigator.of(context).pop();
          //   },
          //   child: Text(StringKey.actionCancel.tr()),
          // )
        ],
      );
    } else {
      titleWidget = Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: themeData.colorScheme.onSurface,
                ),
          ),
          showClose && actions.isEmpty
              ? CloseButton(
                  onPressed: onCloseTap,
                  color: themeData.colorScheme.onSurface,
                )
              : const SizedBox.shrink(),
        ],
      );
    }

    if (asSliver) {
      return SliverAppBar(
        automaticallyImplyLeading: false,
        floating: false,
        snap: false,
        centerTitle: false,
        title: titleWidget,
        pinned: true,
        bottom: bottom,
        actions: actions,
      );
    }

    return Stack(
      children: [
        AppBar(
          automaticallyImplyLeading: automaticallyImplyLeading,
          centerTitle: false,
          toolbarHeight: kToolbarHeight,
          backgroundColor: backgroundColor,
          titleSpacing: enableSearch ? 0 : null,
          title: titleWidget,
          bottom: bottom,
          actions: actions,
        ),
        if (!enableSearch)
          Positioned(
            left: 0,
            right: 0,
            top: handleTopMargin,
            child: BottomSheetHandle(
              margin: EdgeInsets.zero,
              widthFactor: handleWidthFactor,
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? (kToolbarHeight));

  @override
  bool shouldFullyObstruct(BuildContext context) => true;
}
