import 'category_model.dart';
import 'place_model.dart';

/// A category in the search results, with how many of its places match.
class CategoryMatch {
  const CategoryMatch({
    required this.category,
    required this.matchCount,
    this.byName = false,
  });

  final CategoryModel category;
  final int matchCount;

  /// True when the category's own name matched the query.
  final bool byName;

  factory CategoryMatch.fromJson(Map<String, dynamic> json) => CategoryMatch(
    category: CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
    matchCount: json['match_count'] as int,
    byName: json['by_name'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'category': category.toJson(),
    'match_count': matchCount,
    'by_name': byName,
  };
}

/// Search results (37:979): matching categories, then matching landmarks.
class SearchResultModel {
  const SearchResultModel({required this.categories, required this.places});

  final List<CategoryMatch> categories;
  final List<PlaceModel> places;

  bool get isEmpty => categories.isEmpty && places.isEmpty;

  factory SearchResultModel.fromJson(Map<String, dynamic> json) =>
      SearchResultModel(
        categories: (json['categories'] as List)
            .map((c) => CategoryMatch.fromJson(c as Map<String, dynamic>))
            .toList(),
        places: (json['places'] as List)
            .map((p) => PlaceModel.fromJson(p as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'categories': categories.map((c) => c.toJson()).toList(),
    'places': places.map((p) => p.toJson()).toList(),
  };
}
