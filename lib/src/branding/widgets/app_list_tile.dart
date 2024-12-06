import 'package:flutter/material.dart';

class AppListTile extends StatelessWidget {
  const AppListTile({
    super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.contentPadding,
    this.tileColor,
    this.shape,
    this.dense = true,
    this.horizontalTitleGap,
  });

  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool dense;
  final EdgeInsets? contentPadding;
  final Color? tileColor;
  final ShapeBorder? shape;
  final double? horizontalTitleGap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: dense,
      shape: shape,
      tileColor: tileColor,
      horizontalTitleGap: horizontalTitleGap ?? 12,
      visualDensity: const VisualDensity(horizontal: 0, vertical: -1),
      contentPadding:
          contentPadding ?? const EdgeInsets.only(left: 8, right: 8),
      leading: leading,
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      onTap: onTap,
    );
  }
}
