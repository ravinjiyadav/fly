import 'package:flutter/material.dart';
import 'package:taskit/src/branding/spacings.dart';

class NoElevationCard extends StatelessWidget {
  const NoElevationCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final lgInset = context.lgI;
    final medInset = context.medI;
    return Card(
      elevation: 0,
      margin: EdgeInsets.symmetric(horizontal: lgInset),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: medInset,
          vertical: medInset,
        ),
        child: child,
      ),
    );
  }
}
