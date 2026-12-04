import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/routing/routes.dart';

/// The link to send to the relatives. The page is reached through the "#" of the address, which the
/// browser never sends to the server: the token stays out of its logs.
String buildShareLink(String shareToken) {
  return '${AppConfig.appUrl}/#${AppRoutes.sharedWishlistOf(shareToken)}';
}
