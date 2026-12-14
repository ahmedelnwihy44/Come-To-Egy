/// Where a scan photo went (badge on Recent scans, 76:6167).
enum ScanSaveStatus { savedToTrip, discoveries, notSaved }

/// One recognized scan: the photo, what it is and where it was saved.
/// Scans stay on Recent scans for 30 days.
class ScanRecord {
  const ScanRecord({
    required this.id,
    required this.placeId,
    required this.name,
    required this.locationLabel,
    required this.city,
    required this.photoUrl,
    required this.matchPercent,
    required this.scannedAt,
    this.hostPlaceId,
    this.status = ScanSaveStatus.notSaved,
    this.tripId,
    this.tripName,
    this.dayNumber,
  });

  final String id;

  /// The landmark or artifact in our database.
  final String placeId;
  final String name;

  /// "Grand Egyptian Museum", "Luxor · West Bank".
  final String locationLabel;
  final String city;

  /// The user's photo (an upload URL; data URI in the mock).
  final String photoUrl;

  /// "Recognized · 98% match".
  final int matchPercent;
  final DateTime scannedAt;

  /// For an artifact, the museum or site that shows it (the place a trip
  /// can contain), e.g. the Golden Mask → Grand Egyptian Museum.
  final String? hostPlaceId;

  final ScanSaveStatus status;

  /// Set when [status] is [ScanSaveStatus.savedToTrip].
  final String? tripId;
  final String? tripName;
  final int? dayNumber;

  /// The ids a trip stop can match: the place itself and its host.
  List<String> get tripPlaceIds => [placeId, ?hostPlaceId];

  ScanRecord copyWith({
    ScanSaveStatus? status,
    String? tripId,
    String? tripName,
    int? dayNumber,
  }) => ScanRecord(
    id: id,
    placeId: placeId,
    name: name,
    locationLabel: locationLabel,
    city: city,
    photoUrl: photoUrl,
    matchPercent: matchPercent,
    scannedAt: scannedAt,
    hostPlaceId: hostPlaceId,
    status: status ?? this.status,
    tripId: tripId ?? this.tripId,
    tripName: tripName ?? this.tripName,
    dayNumber: dayNumber ?? this.dayNumber,
  );

  factory ScanRecord.fromJson(Map<String, dynamic> json) => ScanRecord(
    id: json['id'] as String,
    placeId: json['place_id'] as String,
    name: json['name'] as String,
    locationLabel: json['location_label'] as String,
    city: json['city'] as String,
    photoUrl: json['photo_url'] as String,
    matchPercent: json['match_percent'] as int,
    scannedAt: DateTime.parse(json['scanned_at'] as String),
    hostPlaceId: json['host_place_id'] as String?,
    status: ScanSaveStatus.values.byName(json['status'] as String),
    tripId: json['trip_id'] as String?,
    tripName: json['trip_name'] as String?,
    dayNumber: json['day_number'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'place_id': placeId,
    'name': name,
    'location_label': locationLabel,
    'city': city,
    'photo_url': photoUrl,
    'match_percent': matchPercent,
    'scanned_at': scannedAt.toIso8601String(),
    'host_place_id': hostPlaceId,
    'status': status.name,
    'trip_id': tripId,
    'trip_name': tripName,
    'day_number': dayNumber,
  };
}
