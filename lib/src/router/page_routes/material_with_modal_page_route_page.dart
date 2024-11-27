import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class MaterialWithModalsPageRoutePage<T> extends Page<T> {
  const MaterialWithModalsPageRoutePage({
    required this.child,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
  });

  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) {
    return MaterialWithModalsPageRoute(
      settings: this,
      builder: (context) => child,
    );
  }
}
