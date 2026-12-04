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

/// Copies a link, then tells the user it is done.
Future<void> copyLink(BuildContext context, String link) async {
  await Clipboard.setData(ClipboardData(text: link));
  if (!context.mounted) return;

  showMessage(context, 'Lien copié.');
}
