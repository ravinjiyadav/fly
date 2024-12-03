import 'package:flutter/material.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

class ChevronIcon extends StatelessWidget {
  const ChevronIcon({super.key, this.icon = AppIcons.downChevron});

  const ChevronIcon.right({super.key}) : icon = AppIcons.rightChevron;

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return DcIcon(icon);
  }
}
