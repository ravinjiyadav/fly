import 'package:flutter/material.dart';

class BottomSheetHandle extends StatelessWidget {
  final EdgeInsets? margin;
  final double widthFactor;
  final Color? color;
  final double? height;

  const BottomSheetHandle({
    super.key,
    this.margin,
    this.widthFactor = 0.16,
    this.color,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        margin: margin ??
            const EdgeInsets.symmetric(
              vertical: 8,
            ),
        height: height ?? 4,
        decoration: BoxDecoration(
          color: color ?? Theme.of(context).dividerColor,
          borderRadius: BorderRadius.circular(2),
          border: Border.all(
            color: Colors.black12,
            width: 0.5,
          ),
        ),
      ),
    );
  }
}
