import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/web_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens a link written by a user in the browser, if it is the address of a web page.
Future<void> openWebLink(BuildContext context, String link) async {
  final webLink = parseWebLink(link);
  final isOpened =
      webLink != null &&
      await launchUrl(webLink, mode: LaunchMode.externalApplication);
  if (isOpened || !context.mounted) return;

  showMessage(context, 'Impossible d\'ouvrir ce lien.');
}

/// Copies a link, then tells the user how it went.
Future<void> copyLink(BuildContext context, String link) async {
  final isCopied = await copyToClipboard(link);
  if (!context.mounted) return;

  showMessage(
    context,
    isCopied ? 'Lien copié.' : 'Impossible de copier le lien.',
  );
}

/// Copies a text, and tells whether it worked. Some browsers refuse it when the tap of the user
/// is too old, for instance after waiting for the server.
Future<bool> copyToClipboard(String text) async {
  try {
    await Clipboard.setData(ClipboardData(text: text));
    return true;
  } on PlatformException {
    return false;
  }
}
