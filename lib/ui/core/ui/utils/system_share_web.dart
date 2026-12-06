import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:hollylist_app/ui/core/ui/utils/system_share.dart';
import 'package:web/web.dart' as web;

/* Name of the error of the browser when the user closes its share menu without choosing anything */
const String _cancelledByUserError = 'AbortError';

/// The browsers of the phones have a share menu (Web Share API), most browsers of computers don't.
bool get isSystemShareAvailable => web.window.navigator.has('share');

/// Opens the share menu of the browser. It must be called right after a tap of the user:
/// the browser refuses to open it otherwise.
Future<SystemShareResult> shareWithSystem({
  required String title,
  required String message,
  required String link,
}) async {
  if (!isSystemShareAvailable) return SystemShareResult.failed;

  final shareData = web.ShareData(title: title, text: message, url: link);

  try {
    await web.window.navigator.share(shareData).toDart;
    return SystemShareResult.shown;
  } catch (error) {
    return _isCancelledByUser(error)
        ? SystemShareResult.shown
        : SystemShareResult.failed;
  }
}

/// Whether the browser refused because the user closed its menu, which is not a failure.
/// The error is a DOMException of the browser, written as "AbortError: …" by its toString,
/// the same way whether the application is compiled to JavaScript or to WebAssembly.
bool _isCancelledByUser(Object error) {
  return error.toString().startsWith(_cancelledByUserError);
}
