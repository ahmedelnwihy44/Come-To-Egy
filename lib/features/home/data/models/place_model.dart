/// Things a visitor may filter on ("Good to know" in Filters, Figma 110:11989).
enum PlaceFeature { openNow, freeEntry, familyFriendly, wheelchair }

/// A landmark / attraction as shown on cards (Home, Category, Search).
class PlaceModel {
  const PlaceModel({
    required this.id,
    required this.name,
    required this.categoryIds,
    required this.city,
    required this.area,
    required this.rating,
    required this.reviewCount,
    this.searchCount = 0,
    this.imageUrl,
    this.statusLabel,
    this.features = const {},
  });

  final String id;
  final String name;

  /// First id is the main category (used for the details badge).
  final List<String> categoryIds;

  /// City used for the city chips, e.g. "Giza".
  final String city;

  /// Finer location shown on cards, e.g. "Luxor · West Bank".
  final String area;
  final double rating;
  final int reviewCount;

  /// How often the place was searched (Most searched rail).
  final int searchCount;

  /// Remote URL from the API, or a bundled asset path in mock data.
  /// Null means no photo yet: cards show the brand gradient placeholder.
  final String? imageUrl;

  /// Short status from the backend, e.g. "Open now", "Daily", "Year-round".
  final String? statusLabel;
  final Set<PlaceFeature> features;

  String get mainCategoryId => categoryIds.first;

  factory PlaceModel.fromJson(Map<String, dynamic> json) => PlaceModel(
    id: json['id'] as String,
    name: json['name'] as String,
    categoryIds: (json['category_ids'] as List).cast<String>(),
    city: json['city'] as String,
    area: json['area'] as String,
    rating: (json['rating'] as num).toDouble(),
    reviewCount: json['review_count'] as int,
    searchCount: json['search_count'] as int? ?? 0,
    imageUrl: json['image_url'] as String?,
    statusLabel: json['status_label'] as String?,
    features: ((json['features'] as List?) ?? const [])
        .map((f) => PlaceFeature.values.byName(f as String))
        .toSet(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category_ids': categoryIds,
    'city': city,
    'area': area,
    'rating': rating,
    'review_count': reviewCount,
    'search_count': searchCount,
    'image_url': imageUrl,
    'status_label': statusLabel,
    'features': features.map((f) => f.name).toList(),
  };
}
