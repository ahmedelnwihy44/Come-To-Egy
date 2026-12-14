/// Hotels (section 12) data: list cards, details, reviews and filters.
library;

/// Card badge style (Figma 82:6389): Top rated (accent), Historic (neutral),
/// Guest favourite (success).
enum HotelBadgeTone { accent, neutral, success }

class HotelBadge {
  const HotelBadge({required this.label, required this.tone});

  final String label;
  final HotelBadgeTone tone;

  factory HotelBadge.fromJson(Map<String, dynamic> json) => HotelBadge(
    label: json['label'] as String,
    tone: HotelBadgeTone.values.byName(json['tone'] as String),
  );

  Map<String, dynamic> toJson() => {'label': label, 'tone': tone.name};
}

/// Amenities the filters sheet can ask for (95:8162).
enum HotelAmenity { wifi, pool, restaurant, airportShuttle, parking }

/// "Location" chips in the filters sheet.
enum HotelLocationTag { nileView, nearLandmarks, beachfront, cityCentre }

/// Sort by (filters sheet and the list's sort link).
enum HotelSort { recommended, topRated, nearestCentre, mostReviewed }

/// Who the reviewer travelled with (Write a review, 85:6694).
enum TravelType { solo, couple, family, friends, business }

/// One hotel as shown on a Hotel Card.
class HotelModel {
  const HotelModel({
    required this.id,
    required this.name,
    required this.city,
    required this.area,
    required this.locationLine,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.stars,
    required this.tags,
    required this.recommendedRank,
    required this.distanceToCentreKm,
    this.badge,
    this.amenities = const {},
    this.locationTags = const {},
  });

  final String id;
  final String name;
  final String city;
  final String area;

  /// "Garden City, Cairo · 1.2 km to centre".
  final String locationLine;
  final String imageUrl;
  final double rating;
  final int reviewCount;

  /// Hotel class, 1 to 5 stars.
  final int stars;

  /// Grey pills under the location ("5-star", "Nile view", "Pool").
  final List<String> tags;

  /// Position in the backend's "Recommended" order (lower comes first).
  final int recommendedRank;
  final double distanceToCentreKm;
  final HotelBadge? badge;
  final Set<HotelAmenity> amenities;
  final Set<HotelLocationTag> locationTags;

  HotelModel copyWith({double? rating, int? reviewCount}) => HotelModel(
    id: id,
    name: name,
    city: city,
    area: area,
    locationLine: locationLine,
    imageUrl: imageUrl,
    rating: rating ?? this.rating,
    reviewCount: reviewCount ?? this.reviewCount,
    stars: stars,
    tags: tags,
    recommendedRank: recommendedRank,
    distanceToCentreKm: distanceToCentreKm,
    badge: badge,
    amenities: amenities,
    locationTags: locationTags,
  );

  factory HotelModel.fromJson(Map<String, dynamic> json) => HotelModel(
    id: json['id'] as String,
    name: json['name'] as String,
    city: json['city'] as String,
    area: json['area'] as String,
    locationLine: json['location_line'] as String,
    imageUrl: json['image_url'] as String,
    rating: (json['rating'] as num).toDouble(),
    reviewCount: json['review_count'] as int,
    stars: json['stars'] as int,
    tags: [for (final t in json['tags'] as List) t as String],
    recommendedRank: json['recommended_rank'] as int,
    distanceToCentreKm: (json['distance_to_centre_km'] as num).toDouble(),
    badge: json['badge'] == null
        ? null
        : HotelBadge.fromJson(json['badge'] as Map<String, dynamic>),
    amenities: {
      for (final a in json['amenities'] as List? ?? const [])
        HotelAmenity.values.byName(a as String),
    },
    locationTags: {
      for (final t in json['location_tags'] as List? ?? const [])
        HotelLocationTag.values.byName(t as String),
    },
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'city': city,
    'area': area,
    'location_line': locationLine,
    'image_url': imageUrl,
    'rating': rating,
    'review_count': reviewCount,
    'stars': stars,
    'tags': tags,
    'recommended_rank': recommendedRank,
    'distance_to_centre_km': distanceToCentreKm,
    'badge': badge?.toJson(),
    'amenities': [for (final a in amenities) a.name],
    'location_tags': [for (final t in locationTags) t.name],
  };
}

/// What the Hotels list asks for. [city] null = All; empty sets = any.
class HotelFilters {
  const HotelFilters({
    this.sort = HotelSort.recommended,
    this.city,
    this.query = '',
    this.stars = const {},
    this.minRating,
    this.amenities = const {},
    this.locationTags = const {},
  });

  final HotelSort sort;
  final String? city;

  /// Free text from Search (name, city or area).
  final String query;
  final Set<int> stars;
  final double? minRating;
  final Set<HotelAmenity> amenities;
  final Set<HotelLocationTag> locationTags;

  /// Filters set in the sheet (sort, city chips and search don't count).
  int get sheetFilterCount =>
      stars.length +
      (minRating == null ? 0 : 1) +
      amenities.length +
      locationTags.length;

  HotelFilters copyWith({
    HotelSort? sort,
    String? Function()? city,
    String? query,
    Set<int>? stars,
    double? Function()? minRating,
    Set<HotelAmenity>? amenities,
    Set<HotelLocationTag>? locationTags,
  }) => HotelFilters(
    sort: sort ?? this.sort,
    city: city == null ? this.city : city(),
    query: query ?? this.query,
    stars: stars ?? this.stars,
    minRating: minRating == null ? this.minRating : minRating(),
    amenities: amenities ?? this.amenities,
    locationTags: locationTags ?? this.locationTags,
  );

  /// Keeps city and search; resets what the sheet sets.
  HotelFilters resetSheet() => HotelFilters(city: city, query: query);

  static const _stopWords = {'hotel', 'hotels', 'in', 'near', 'the'};

  bool matches(HotelModel h) {
    if (city != null && h.city != city) return false;
    if (stars.isNotEmpty && !stars.contains(h.stars)) return false;
    if (minRating != null && h.rating < minRating!) return false;
    if (!h.amenities.containsAll(amenities)) return false;
    if (!h.locationTags.containsAll(locationTags)) return false;
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    final haystack = '${h.name} ${h.city} ${h.area} ${h.tags.join(' ')}'
        .toLowerCase();
    // Every word must match somewhere ("nile view cairo").
    return q
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty && !_stopWords.contains(w))
        .every(haystack.contains);
  }
}

/// A row in the Amenities grid (83:6546).
enum AmenityIcon { wifi, pool, restaurant, plane, car, card }

class HotelAmenityItem {
  const HotelAmenityItem({required this.icon, required this.label});

  final AmenityIcon icon;
  final String label;

  factory HotelAmenityItem.fromJson(Map<String, dynamic> json) =>
      HotelAmenityItem(
        icon: AmenityIcon.values.byName(json['icon'] as String),
        label: json['label'] as String,
      );

  Map<String, dynamic> toJson() => {'icon': icon.name, 'label': label};
}

/// "Egyptian Museum · Tahrir · 7 min walk · 0.6 km". [placeId] opens Place
/// details when the landmark is in our database.
class NearbyLandmark {
  const NearbyLandmark({
    required this.name,
    required this.line,
    required this.distanceKm,
    required this.imageUrl,
    this.placeId,
  });

  final String name;
  final String line;
  final double distanceKm;
  final String imageUrl;
  final String? placeId;

  factory NearbyLandmark.fromJson(Map<String, dynamic> json) => NearbyLandmark(
    name: json['name'] as String,
    line: json['line'] as String,
    distanceKm: (json['distance_km'] as num).toDouble(),
    imageUrl: json['image_url'] as String,
    placeId: json['place_id'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'line': line,
    'distance_km': distanceKm,
    'image_url': imageUrl,
    'place_id': placeId,
  };
}

/// One community review of a hotel.
class HotelReview {
  const HotelReview({
    required this.id,
    required this.authorName,
    required this.country,
    required this.travelType,
    required this.date,
    required this.rating,
    required this.title,
    required this.text,
    this.photos = const [],
    this.helpfulCount = 0,
    this.isMine = false,
  });

  final String id;
  final String authorName;
  final String country;
  final TravelType travelType;
  final DateTime date;

  /// Overall stars, 1 to 5.
  final int rating;
  final String title;
  final String text;
  final List<String> photos;
  final int helpfulCount;
  final bool isMine;

  /// "LM" for "Lena M.".
  String get initials {
    final parts = authorName
        .replaceAll('.', '')
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    final first = parts.first[0];
    final second = parts.length > 1 ? parts[1][0] : '';
    return (first + second).toUpperCase();
  }

  factory HotelReview.fromJson(Map<String, dynamic> json) => HotelReview(
    id: json['id'] as String,
    authorName: json['author_name'] as String,
    country: json['country'] as String,
    travelType: TravelType.values.byName(json['travel_type'] as String),
    date: DateTime.parse(json['date'] as String),
    rating: json['rating'] as int,
    title: json['title'] as String,
    text: json['text'] as String,
    photos: [for (final p in json['photos'] as List? ?? const []) p as String],
    helpfulCount: json['helpful_count'] as int? ?? 0,
    isMine: json['is_mine'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'author_name': authorName,
    'country': country,
    'travel_type': travelType.name,
    'date': date.toIso8601String(),
    'rating': rating,
    'title': title,
    'text': text,
    'photos': photos,
    'helpful_count': helpfulCount,
    'is_mine': isMine,
  };
}

/// Hotel details page (83:6546).
class HotelDetailsModel {
  const HotelDetailsModel({
    required this.hotel,
    required this.photos,
    required this.address,
    required this.about,
    required this.amenities,
    required this.nearby,
    required this.ratingShares,
    required this.reviews,
    required this.bookingUrl,
    this.highlightTag,
  });

  final HotelModel hotel;

  /// Gallery photos, the card photo first.
  final List<String> photos;

  /// "Corniche El Nil, Garden City · Cairo" (opens Google Maps).
  final String address;
  final String about;
  final List<HotelAmenityItem> amenities;
  final List<NearbyLandmark> nearby;

  /// Percent of reviews per star, index 0 = 5 stars … 4 = 1 star.
  final List<int> ratingShares;
  final List<HotelReview> reviews;

  /// The hotel's Booking.com page (opened in the browser).
  final String bookingUrl;

  /// The second badge after the class ("Nile view").
  final String? highlightTag;

  String get mapsQuery => '${hotel.name}, ${hotel.city}';

  factory HotelDetailsModel.fromJson(Map<String, dynamic> json) =>
      HotelDetailsModel(
        hotel: HotelModel.fromJson(json['hotel'] as Map<String, dynamic>),
        photos: [for (final p in json['photos'] as List) p as String],
        address: json['address'] as String,
        about: json['about'] as String,
        amenities: [
          for (final a in json['amenities'] as List)
            HotelAmenityItem.fromJson(a as Map<String, dynamic>),
        ],
        nearby: [
          for (final n in json['nearby'] as List)
            NearbyLandmark.fromJson(n as Map<String, dynamic>),
        ],
        ratingShares: [for (final s in json['rating_shares'] as List) s as int],
        reviews: [
          for (final r in json['reviews'] as List)
            HotelReview.fromJson(r as Map<String, dynamic>),
        ],
        bookingUrl: json['booking_url'] as String,
        highlightTag: json['highlight_tag'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'hotel': hotel.toJson(),
    'photos': photos,
    'address': address,
    'about': about,
    'amenities': [for (final a in amenities) a.toJson()],
    'nearby': [for (final n in nearby) n.toJson()],
    'rating_shares': ratingShares,
    'reviews': [for (final r in reviews) r.toJson()],
    'booking_url': bookingUrl,
    'highlight_tag': highlightTag,
  };
}

/// What Write a review sends (85:6694).
class ReviewDraft {
  const ReviewDraft({
    required this.rating,
    required this.detailRatings,
    required this.travelType,
    required this.title,
    required this.text,
    this.photos = const [],
  });

  final int rating;

  /// Cleanliness, Location, Staff, Value for money (0 = not rated).
  final Map<String, int> detailRatings;
  final TravelType travelType;
  final String title;
  final String text;

  /// Photo URLs (data: URIs until the upload API exists).
  final List<String> photos;
}
