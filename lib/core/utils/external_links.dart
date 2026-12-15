import 'package:url_launcher/url_launcher.dart';

import '../services/location_service.dart';

/// How Google Maps should route (section 14).
enum MapsTravelMode { transit, driving }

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

  /// Directions in Google Maps. A null [origin] starts from the user's
  /// position.
  static Uri googleMapsDirections({
    GeoPoint? origin,
    required GeoPoint destination,
    MapsTravelMode? mode,
  }) => Uri.https('www.google.com', '/maps/dir/', {
    'api': '1',
    'origin': ?origin?.latLng,
    'destination': destination.latLng,
    'travelmode': ?mode?.name,
  });

  static Future<bool> openDirections({
    GeoPoint? origin,
    required GeoPoint destination,
    MapsTravelMode? mode,
  }) => _open(
    googleMapsDirections(origin: origin, destination: destination, mode: mode),
    LaunchMode.externalApplication,
  );

  /// Uber universal link: opens the app (or m.uber.com) with the drop-off.
  static Uri uberRide({
    GeoPoint? pickup,
    required GeoPoint dropoff,
    required String dropoffName,
  }) => Uri.https('m.uber.com', '/ul/', {
    'action': 'setPickup',
    if (pickup == null) 'pickup': 'my_location',
    'pickup[latitude]': ?pickup?.lat.toString(),
    'pickup[longitude]': ?pickup?.lng.toString(),
    'dropoff[latitude]': dropoff.lat.toString(),
    'dropoff[longitude]': dropoff.lng.toString(),
    'dropoff[nickname]': dropoffName,
  });

  static Future<bool> openUber({
    GeoPoint? pickup,
    required GeoPoint dropoff,
    required String dropoffName,
  }) => _open(
    uberRide(pickup: pickup, dropoff: dropoff, dropoffName: dropoffName),
    LaunchMode.externalApplication,
  );

  /// Careem has no public link with a destination: opens the app, or its
  /// store page when it is not installed.
  static final careemApp = Uri.parse('careem://');
  static final careemStore = Uri.https(
    'play.google.com',
    '/store/apps/details',
    {'id': 'com.careem.acma'},
  );

  static Future<bool> openCareem() async =>
      await _open(careemApp, LaunchMode.externalApplication) ||
      await _open(careemStore, LaunchMode.externalApplication);

  /// Mail and phone links (Help centre: support email, hotline 126).
  static Future<bool> openUri(Uri uri) =>
      _open(uri, LaunchMode.externalApplication);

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
