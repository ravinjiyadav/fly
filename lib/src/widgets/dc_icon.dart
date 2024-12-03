import 'package:flutter/material.dart';

class DcIcon extends StatelessWidget {
  const DcIcon(
    this.icon, {
    super.key,
    this.color,
    this.size = 20,
  }) : filled = false;

  const DcIcon.filled(
    this.icon, {
    super.key,
    this.color,
    this.size = 20,
  }) : filled = true;

  final IconData icon;
  final Color? color;
  final bool filled;
  final double size;

  @override
  Widget build(BuildContext context) {
    final child = Icon(
      icon,
      size: size,
      color: color,
    );

    if (filled) {
      return Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerLow,
          shape: BoxShape.circle,
        ),
        child: child,
      );
    }

    return child;
  }
}
