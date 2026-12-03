import 'package:flutter/material.dart';

/* Long enough to read the message and decide, without covering the bottom of the page for too long */
const Duration _durationWithAction = Duration(seconds: 8);
const Duration _durationWithoutAction = Duration(seconds: 4);

/// Shows a message at the bottom of the screen, if the widget is still displayed.
void showMessage(
  BuildContext context,
  String message, {
  SnackBarAction? action,
}) {
  if (!context.mounted) return;

  final hasAction = action != null;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        duration: hasAction ? _durationWithAction : _durationWithoutAction,

        /* By default, a message with an action never disappears */
        persist: false,
        showCloseIcon: hasAction,
      ),
    );
}
