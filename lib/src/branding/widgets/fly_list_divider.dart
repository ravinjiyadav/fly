import 'package:flutter/material.dart';

class FlyListDivider extends StatelessWidget {
  const FlyListDivider({super.key, this.indent = 64});

  const FlyListDivider.profile({super.key}) : indent = 56;

  final double indent;

  @override
  Widget build(BuildContext context) {
    return Divider(indent: indent, height: 8);
  }
}
