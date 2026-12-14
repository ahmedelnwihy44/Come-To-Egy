import 'category_model.dart';
import 'place_model.dart';

enum PlaceSort { recommended, topRated, nearest, mostSearched }

/// Filters sheet selection (Figma 110:11989).
class PlaceFilters {
  const PlaceFilters({
    this.sort = PlaceSort.recommended,
    this.categoryIds = const {},
    this.minRating,
    this.cities = const {},
    this.features = const {},
  });

  final PlaceSort sort;

  /// Empty = all categories.
  final Set<String> categoryIds;

  /// Null = any rating.
  final double? minRating;

  /// Empty = all cities.
  final Set<String> cities;
  final Set<PlaceFeature> features;

  bool get isDefault =>
      sort == PlaceSort.recommended &&
      categoryIds.isEmpty &&
      minRating == null &&
      cities.isEmpty &&
      features.isEmpty;

  PlaceFilters copyWith({
    PlaceSort? sort,
    Set<String>? categoryIds,
    double? Function()? minRating,
    Set<String>? cities,
    Set<PlaceFeature>? features,
  }) => PlaceFilters(
    sort: sort ?? this.sort,
    categoryIds: categoryIds ?? this.categoryIds,
    minRating: minRating != null ? minRating() : this.minRating,
    cities: cities ?? this.cities,
    features: features ?? this.features,
  );

  /// Whether [place] passes every filter (sort is applied separately).
  bool matches(PlaceModel place) =>
      (categoryIds.isEmpty || place.categoryIds.any(categoryIds.contains)) &&
      (minRating == null || place.rating >= minRating!) &&
      (cities.isEmpty || cities.contains(place.city)) &&
      features.every(place.features.contains);

  factory PlaceFilters.fromJson(Map<String, dynamic> json) => PlaceFilters(
    sort: PlaceSort.values.byName(json['sort'] as String),
    categoryIds: ((json['category_ids'] as List?) ?? const [])
        .cast<String>()
        .toSet(),
    minRating: (json['min_rating'] as num?)?.toDouble(),
    cities: ((json['cities'] as List?) ?? const []).cast<String>().toSet(),
    features: ((json['features'] as List?) ?? const [])
        .map((f) => PlaceFeature.values.byName(f as String))
        .toSet(),
  );

  Map<String, dynamic> toJson() => {
    'sort': sort.name,
    'category_ids': categoryIds.toList(),
    'min_rating': minRating,
    'cities': cities.toList(),
    'features': features.map((f) => f.name).toList(),
  };
}

/// Chip choices for the Filters sheet, from the backend.
class FilterOptions {
  const FilterOptions({
    required this.categories,
    required this.cities,
    required this.ratings,
  });

  final List<CategoryModel> categories;
  final List<String> cities;

  /// Minimum ratings offered after "Any", e.g. 4.0, 4.5.
  final List<double> ratings;

  factory FilterOptions.fromJson(Map<String, dynamic> json) => FilterOptions(
    categories: (json['categories'] as List)
        .map((c) => CategoryModel.fromJson(c as Map<String, dynamic>))
        .toList(),
    cities: (json['cities'] as List).cast<String>(),
    ratings: (json['ratings'] as List)
        .map((r) => (r as num).toDouble())
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'categories': categories.map((c) => c.toJson()).toList(),
    'cities': cities,
    'ratings': ratings,
  };
}
