import 'category_model.dart';
import 'place_model.dart';

/// Everything the Home tab (36:813) shows in one response.
class HomeData {
  const HomeData({
    required this.topRated,
    required this.categories,
    required this.mostSearched,
  });

  /// Top 5 places for the "Top rated in Egypt" banner, rank = index + 1.
  final List<PlaceModel> topRated;

  /// Category Mini Tiles row.
  final List<CategoryModel> categories;
  final List<PlaceModel> mostSearched;

  bool get isEmpty =>
      topRated.isEmpty && categories.isEmpty && mostSearched.isEmpty;

  factory HomeData.fromJson(Map<String, dynamic> json) => HomeData(
    topRated: _places(json['top_rated']),
    categories: (json['categories'] as List)
        .map((c) => CategoryModel.fromJson(c as Map<String, dynamic>))
        .toList(),
    mostSearched: _places(json['most_searched']),
  );

  Map<String, dynamic> toJson() => {
    'top_rated': topRated.map((p) => p.toJson()).toList(),
    'categories': categories.map((c) => c.toJson()).toList(),
    'most_searched': mostSearched.map((p) => p.toJson()).toList(),
  };

  static List<PlaceModel> _places(Object? list) => (list as List)
      .map((p) => PlaceModel.fromJson(p as Map<String, dynamic>))
      .toList();
}
