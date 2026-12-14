import '../../../../core/services/location_service.dart';
import '../models/directions.dart';

enum DirectionsErrorKind { network, server }

class DirectionsException implements Exception {
  const DirectionsException(this.kind, [this.message]);

  final DirectionsErrorKind kind;
  final String? message;

  bool get isNetwork => kind == DirectionsErrorKind.network;

  @override
  String toString() => 'DirectionsException($kind, $message)';
}

/// Places and routes for Get directions. The real implementation calls the
/// backend, which asks a maps provider for the routes.
abstract class DirectionsRepository {
  /// A landmark or other known place by id.
  Future<DirectionsPoint> getPoint(String placeId);

  /// "My location" with a description of where [position] is.
  Future<DirectionsPoint> describeLocation(GeoPoint position);

  /// Places matching [query]. With [city] set, only that city.
  Future<List<DirectionsPoint>> searchPoints(String query, {String? city});

  /// Points the user picked before, newest first.
  Future<List<DirectionsPoint>> recentPoints();
  Future<void> addRecent(DirectionsPoint point);

  /// Saved places, for the "Saved" shortcut.
  Future<List<DirectionsPoint>> savedPoints();

  /// The user's hotel in [city], if known.
  Future<DirectionsPoint?> hotelIn(String city);

  /// The airport nearest to [near].
  Future<DirectionsPoint> nearestAirport(GeoPoint near);

  /// Ways to get from [from] to [to].
  Future<DirectionsResult> getRoutes(DirectionsPoint from, DirectionsPoint to);
}
