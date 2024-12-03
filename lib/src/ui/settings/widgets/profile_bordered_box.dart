import 'package:flutter/material.dart';
import 'package:taskit/src/branding/widgets/bordered_box.dart';

class ProfileBorderedBox extends StatelessWidget {
  const ProfileBorderedBox({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BorderedBox(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        child: child,
      ),
    );
  }
}
