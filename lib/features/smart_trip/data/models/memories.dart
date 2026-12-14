/// Trip memories (Figma section 10: 50:5396 all folders, 50:5510 trip
/// folder): photos the user adds to the places they visited.
library;

import 'trip_model.dart';

/// A photo in a trip folder. [imageUrl] is a URL from the API, a bundled
/// asset in mock data, or a `data:` URI for a photo just picked.
class MemoryPhoto {
  const MemoryPhoto({
    required this.id,
    required this.imageUrl,
    this.fromScan = false,
  });

  final String id;
  final String imageUrl;

  /// Taken with Scan: shows the "Scan" tag (50:5567).
  final bool fromScan;

  factory MemoryPhoto.fromJson(Map<String, dynamic> json) => MemoryPhoto(
    id: json['id'] as String,
    imageUrl: json['image_url'] as String,
    fromScan: json['from_scan'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'image_url': imageUrl,
    'from_scan': fromScan,
  };
}

/// A visited place in a trip folder and its photos.
class MemoryPlace {
  const MemoryPlace({
    required this.placeId,
    required this.name,
    required this.dayNumber,
    required this.date,
    required this.photos,
  });

  /// Id of the stop in the trip ([TrackPlace.id]).
  final String placeId;
  final String name;
  final int dayNumber;
  final DateTime date;
  final List<MemoryPhoto> photos;

  factory MemoryPlace.fromJson(Map<String, dynamic> json) => MemoryPlace(
    placeId: json['place_id'] as String,
    name: json['name'] as String,
    dayNumber: json['day_number'] as int,
    date: DateTime.parse(json['date'] as String),
    photos: [
      for (final p in json['photos'] as List)
        MemoryPhoto.fromJson(p as Map<String, dynamic>),
    ],
  );

  Map<String, dynamic> toJson() => {
    'place_id': placeId,
    'name': name,
    'day_number': dayNumber,
    'date': date.toIso8601String(),
    'photos': [for (final p in photos) p.toJson()],
  };
}

/// One trip folder (50:5510): its visited places in trip order.
class TripMemories {
  const TripMemories({
    required this.tripId,
    required this.tripName,
    required this.places,
  });

  final String tripId;
  final String tripName;
  final List<MemoryPlace> places;

  int get photoCount => places.fold(0, (sum, p) => sum + p.photos.length);

  /// Days with at least one visited place, for the day chips.
  List<int> get dayNumbers => {for (final p in places) p.dayNumber}.toList();

  factory TripMemories.fromJson(Map<String, dynamic> json) => TripMemories(
    tripId: json['trip_id'] as String,
    tripName: json['trip_name'] as String,
    places: [
      for (final p in json['places'] as List)
        MemoryPlace.fromJson(p as Map<String, dynamic>),
    ],
  );

  Map<String, dynamic> toJson() => {
    'trip_id': tripId,
    'trip_name': tripName,
    'places': [for (final p in places) p.toJson()],
  };
}

/// A trip folder card on Memories (50:5439).
class MemoryFolder {
  const MemoryFolder({
    required this.tripId,
    required this.name,
    required this.status,
    required this.photoCount,
    required this.placeCount,
    this.coverUrl,
  });

  final String tripId;
  final String name;
  final TripStatus status;

  /// Number of photos, and of places that have at least one.
  final int photoCount;
  final int placeCount;

  /// The first photo; null shows the empty cover with the image icon.
  final String? coverUrl;

  factory MemoryFolder.fromJson(Map<String, dynamic> json) => MemoryFolder(
    tripId: json['trip_id'] as String,
    name: json['name'] as String,
    status: TripStatus.values.byName(json['status'] as String),
    photoCount: json['photo_count'] as int,
    placeCount: json['place_count'] as int,
    coverUrl: json['cover_url'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'trip_id': tripId,
    'name': name,
    'status': status.name,
    'photo_count': photoCount,
    'place_count': placeCount,
    'cover_url': coverUrl,
  };
}

/// Memories (50:5396): My Discoveries and one folder per trip.
class MemoriesOverview {
  const MemoriesOverview({
    required this.discoveriesCount,
    required this.folders,
  });

  /// Scan photos that aren't part of a trip.
  final int discoveriesCount;
  final List<MemoryFolder> folders;

  factory MemoriesOverview.fromJson(Map<String, dynamic> json) =>
      MemoriesOverview(
        discoveriesCount: json['discoveries_count'] as int,
        folders: [
          for (final f in json['folders'] as List)
            MemoryFolder.fromJson(f as Map<String, dynamic>),
        ],
      );

  Map<String, dynamic> toJson() => {
    'discoveries_count': discoveriesCount,
    'folders': [for (final f in folders) f.toJson()],
  };
}
