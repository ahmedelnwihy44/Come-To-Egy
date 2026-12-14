import 'package:url_launcher/url_launcher.dart';

/// External destinations (CLAUDE.md §8): Google Maps opens in the maps app,
/// web pages such as egymonuments.com open in an in-app browser view.
class ExternalLinks {
  ExternalLinks._();

  static Uri googleMapsSearch(String query) => Uri.https(
    'www.google.com',
    '/maps/search/',
    {'api': '1', 'query': query},
  );

  /// Returns false when nothing could open the link.
  static Future<bool> openMaps(String query) =>
      _open(googleMapsSearch(query), LaunchMode.externalApplication);

  static Future<bool> openWebPage(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return Future.value(false);
    return _open(uri, LaunchMode.inAppBrowserView);
  }

  static Future<bool> _open(Uri uri, LaunchMode mode) async {
    try {
      return await launchUrl(uri, mode: mode);
    } catch (_) {
      return false;
    }
  }
}
