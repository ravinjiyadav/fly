import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taskit/src/localization/store/localization_extension.dart';
import 'package:taskit/src/localization/store/string_key.dart';

Future<bool?> showDeleteConfirmationDialog({
  required BuildContext context,
  required String title,
  required String content,
  String? cancelButtonText,
  String? confirmButtonText,
  VoidCallback? onCancel,
  VoidCallback? onConfirm,
}) {
  return showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return Theme.of(context).platform == TargetPlatform.iOS
          ? CupertinoAlertDialog(
              title: Text(title),
              content: Text(content),
              actions: <Widget>[
                CupertinoDialogAction(
                  onPressed: () {
                    Navigator.of(context).pop(false);
                    if (onCancel != null) onCancel();
                  },
                  child: Text(cancelButtonText ?? StringKey.actionCancel.tr()),
                ),
                CupertinoDialogAction(
                  isDestructiveAction: true,
                  onPressed: () {
                    Navigator.of(context).pop(true);
                    if (onConfirm != null) onConfirm();
                  },
                  child: Text(confirmButtonText ?? StringKey.actionDelete.tr()),
                ),
              ],
            )
          : AlertDialog(
              title: Text(title),
              content: Text(content),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(false);
                    if (onCancel != null) onCancel();
                  },
                  child: Text(cancelButtonText ?? StringKey.actionCancel.tr()),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(true);
                    if (onConfirm != null) onConfirm();
                  },
                  child: Text(confirmButtonText ?? StringKey.actionDelete.tr()),
                ),
              ],
            );
    },
  );
}
