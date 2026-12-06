import 'package:hollylist_app/ui/core/ui/utils/system_share.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/* Handled by MainActivity.kt, which opens the share menu of Android */
const MethodChannel _shareChannel = MethodChannel(
  'fr.florobart.hollylist/share',
);
const String _shareTextMethod = 'shareText';

/// Only the Android application has a share menu: the other ones are not built.
bool get isSystemShareAvailable =>
    defaultTargetPlatform == TargetPlatform.android;

/// Opens the share menu of Android with the message, followed by the link.
Future<SystemShareResult> shareWithSystem({
  required String title,
  required String message,
  required String link,
}) async {
  if (!isSystemShareAvailable) return SystemShareResult.failed;

  try {
    await _shareChannel.invokeMethod<void>(_shareTextMethod, {
      'title': title,
      'text': '$message\n$link',
    });
    return SystemShareResult.shown;
  } on PlatformException {
    return SystemShareResult.failed;
  }
}
