import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:toastification/toastification.dart';

extension ContextExtensions on BuildContext {
  bool get isLandscape {
    final orientation = MediaQuery.of(this).orientation;
    return orientation == Orientation.landscape;
  }

  void showSnackBar({
    required String message,
    Widget? leading,
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(this).clearSnackBars();

    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        key: ValueKey(message),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: 16 + MediaQuery.of(this).padding.bottom,
        ),
        content: Row(
          children: [
            if (leading != null) ...[
              leading,
              const Gap(8),
            ],
            Flexible(child: Text(message)),
          ],
        ),
        action: action,
      ),
    );
  }

  void showErrorSnackBar({
    required String message,
    Widget? leading,
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(this).clearSnackBars();

    SnackBarAction? effectiveAction;
    if (action != null) {
      effectiveAction = SnackBarAction(
        label: action.label,
        onPressed: action.onPressed,
        textColor: Theme.of(this).colorScheme.error,
      );
    }
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        key: ValueKey(message),
        backgroundColor: Theme.of(this).colorScheme.errorContainer,
        behavior: SnackBarBehavior.floating,
        content: Row(
          children: [
            if (leading != null) ...[
              ColorFiltered(
                colorFilter: ColorFilter.mode(
                  Theme.of(this).colorScheme.error,
                  BlendMode.srcIn,
                ),
                child: leading,
              ),
              const Gap(8),
            ],
            Flexible(
              child: Text(
                message,
                style: Theme.of(this).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(this).colorScheme.onErrorContainer,
                    ),
              ),
            ),
          ],
        ),
        action: effectiveAction,
      ),
    );
  }

  void showSuccessToast({required String message}) {
    toastification.show(
      context: this,
      style: ToastificationStyle.flatColored,
      type: ToastificationType.success,
      title: Text(message),
      alignment: Alignment.bottomCenter,
      showProgressBar: false,
      autoCloseDuration: const Duration(seconds: 2),
    );
  }

  void showErrorToast(String message) {
    toastification.show(
      context: this,
      style: ToastificationStyle.flatColored,
      type: ToastificationType.error,
      title: Text(message),
      alignment: Alignment.bottomCenter,
      showProgressBar: false,
      autoCloseDuration: const Duration(seconds: 2),
    );
  }

  BorderRadius? cardBorderRadius() {
    final cardShapeBorder =
        Theme.of(this).cardTheme.shape as RoundedRectangleBorder?;
    final borderRadius =
        cardShapeBorder?.borderRadius.resolve(TextDirection.ltr);

    return borderRadius;
  }

  BorderRadius? elevatedButtonBorderRadius() {
    final buttonShapeProperty = Theme.of(this).elevatedButtonTheme.style?.shape;
    final defaultShape = buttonShapeProperty?.resolve({});

    if (defaultShape is RoundedRectangleBorder) {
      return defaultShape.borderRadius.resolve(TextDirection.ltr);
    }

    return null;
  }

  Radius? elevatedButtonRadius() {
    final buttonShapeProperty = Theme.of(this).elevatedButtonTheme.style?.shape;
    final defaultShape = buttonShapeProperty?.resolve({});

    if (defaultShape is RoundedRectangleBorder) {
      return defaultShape.borderRadius.resolve(TextDirection.ltr).bottomLeft;
    }

    return null;
  }

  double? cardElevation() {
    final cardTheme = Theme.of(this).cardTheme;
    return cardTheme.elevation;
  }

  Radius? cardRadius() {
    final cardShapeBorder =
        Theme.of(this).cardTheme.shape as RoundedRectangleBorder?;

    return cardShapeBorder?.borderRadius.resolve(TextDirection.ltr).topLeft;
  }

  BorderRadius? buttonRadius() {
    final shapeBorder =
        Theme.of(this).buttonTheme.shape as RoundedRectangleBorder?;
    return shapeBorder?.borderRadius.resolve(TextDirection.ltr);
  }
}
