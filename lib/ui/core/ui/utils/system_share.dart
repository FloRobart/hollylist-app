import 'package:hollylist_app/ui/core/ui/utils/system_share_device.dart'
    if (dart.library.js_interop) 'package:hollylist_app/ui/core/ui/utils/system_share_web.dart'
    as platform;

/// What happened once the user asked to share a link with the share menu of its device.
enum SystemShareResult {
  /// The menu was shown: the user chose an application, or closed it on purpose.
  shown,

  /// The menu could not be shown: the link must be given another way.
  failed,
}

/// Whether the device has a share menu: the one of Android, or the one of the browser.
/// The browsers of most computers, such as the ones of Linux, have none.
bool get isSystemShareAvailable => platform.isSystemShareAvailable;

/// Opens the share menu of the device, to send [link] with the application chosen by the user.
/// [title] names what is shared, [message] tells the receiver what the link is for.
Future<SystemShareResult> shareWithSystem({
  required String title,
  required String message,
  required String link,
}) {
  return platform.shareWithSystem(title: title, message: message, link: link);
}
