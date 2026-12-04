/// Reads the link of a gift as the address of a web page, or returns null if it is not one.
/// Only web pages are opened: another kind of link could start an application of the device.
Uri? parseWebLink(String link) {
  final trimmedLink = link.trim();
  final hasScheme = trimmedLink.contains('://');
  final uri = Uri.tryParse(hasScheme ? trimmedLink : 'https://$trimmedLink');
  if (uri == null || !uri.host.contains('.')) return null;

  final isWebPage = uri.isScheme('https') || uri.isScheme('http');
  return isWebPage ? uri : null;
}
