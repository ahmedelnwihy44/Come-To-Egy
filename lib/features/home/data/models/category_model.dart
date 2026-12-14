/// A landmark category (Category Tile 35:771, Mini Tile 109:11828,
/// Category details template 37:1233).
class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.name,
    required this.shortName,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.placeCount,
    required this.countLabel,
    required this.areasLabel,
    required this.cities,
  });

  final String id;

  /// Tile name, e.g. "Islamic & Religious".
  final String name;

  /// Mini tile / chip label, e.g. "Islamic".
  final String shortName;

  /// Category hero title, e.g. "Pharaonic Egypt".
  final String title;
  final String description;
  final String imageUrl;
  final int placeCount;

  /// Count with its unit from the backend, e.g. "32 places", "12 trips".
  final String countLabel;

  /// Where the places are, e.g. "Giza, Luxor, Aswan".
  final String areasLabel;

  /// City filter chips (after "All").
  final List<String> cities;

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json['id'] as String,
    name: json['name'] as String,
    shortName: json['short_name'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    imageUrl: json['image_url'] as String,
    placeCount: json['place_count'] as int,
    countLabel: json['count_label'] as String,
    areasLabel: json['areas_label'] as String,
    cities: (json['cities'] as List).cast<String>(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'short_name': shortName,
    'title': title,
    'description': description,
    'image_url': imageUrl,
    'place_count': placeCount,
    'count_label': countLabel,
    'areas_label': areasLabel,
    'cities': cities,
  };
}
