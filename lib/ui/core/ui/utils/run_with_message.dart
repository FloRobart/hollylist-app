import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:flutter/material.dart';

/// Runs an action on the server, then tells the user how it went. With [onCancel], the message
/// lets the user undo the action.
Future<void> runWithMessage(
  BuildContext context,
  Future<Object?> Function() action, {
  required String message,
  Future<Object?> Function()? onCancel,
}) async {
  try {
    await action();
    if (!context.mounted) return;
    showMessage(
      context,
      message,
      action: onCancel == null
          ? null
          : SnackBarAction(label: 'Annuler', onPressed: onCancel),
    );
  } catch (error) {
    if (!context.mounted) return;
    showMessage(context, describeError(error));
  }
}

/// Closes a sheet, then runs an action of the page below it.
void closeSheetThen(BuildContext sheetContext, VoidCallback action) {
  Navigator.of(sheetContext).pop();
  action();
}
