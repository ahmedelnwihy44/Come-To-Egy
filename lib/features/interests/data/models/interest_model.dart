/// A travel interest category (Pick interests, Figma 24:809).
class InterestModel {
  const InterestModel({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  final String id;
  final String name;

  /// Remote URL from the API, or a bundled asset path in mock data.
  final String imageUrl;

  factory InterestModel.fromJson(Map<String, dynamic> json) => InterestModel(
        id: json['id'] as String,
        name: json['name'] as String,
        imageUrl: json['image_url'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'image_url': imageUrl,
      };
}
