import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';

import '../app_colors.dart';

class BorderedBox extends StatelessWidget {
  const BorderedBox({
    super.key,
    required this.child,
    this.margin,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsets? margin;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.fromBorderSide(
          BorderSide(
            width: 1,
            color: borderColor ?? AppColors.transactionBorderColor.darken(10),
          ),
        ),
      ),
      child: child,
    );
  }
}
