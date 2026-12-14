import 'dart:math' as math;

/// A position on the map.
class GeoPoint {
  const GeoPoint(this.lat, this.lng);

  final double lat;
  final double lng;

  /// Straight-line distance in km (haversine).
  double distanceKm(GeoPoint other) {
    const earthKm = 6371.0;
    double rad(double d) => d * math.pi / 180;
    final dLat = rad(other.lat - lat);
    final dLng = rad(other.lng - lng);
    final a =
        math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(lat)) *
            math.cos(rad(other.lat)) *
            math.pow(math.sin(dLng / 2), 2);
    return 2 * earthKm * math.asin(math.sqrt(a));
  }

  /// "30.0052,31.2301" for map links.
  String get latLng => '$lat,$lng';

  Map<String, dynamic> toJson() => {'lat': lat, 'lng': lng};

  factory GeoPoint.fromJson(Map<String, dynamic> json) => GeoPoint(
    (json['lat'] as num).toDouble(),
    (json['lng'] as num).toDouble(),
  );

  @override
  bool operator ==(Object other) =>
      other is GeoPoint && other.lat == lat && other.lng == lng;

  @override
  int get hashCode => Object.hash(lat, lng);
}

/// The user's position for Get directions (CLAUDE.md §7: ask in context).
abstract class LocationService {
  /// Current position, or null when location is off or not allowed.
  Future<GeoPoint?> currentPosition();

  /// Asks to turn location on (permission prompt or system settings).
  /// Returns true when it is on afterwards.
  Future<bool> requestEnable();
}

/// Stand-in until the `geolocator` package is added: a fixed position near
/// The Hanging Church, Old Cairo (Figma 104:10612).
class MockLocationService implements LocationService {
  MockLocationService({this.enabled = true, this.position = oldCairo});

  static const oldCairo = GeoPoint(30.0052, 31.2301);

  bool enabled;
  GeoPoint position;

  @override
  Future<GeoPoint?> currentPosition() async => enabled ? position : null;

  @override
  Future<bool> requestEnable() async {
    enabled = true;
    return true;
  }
}
