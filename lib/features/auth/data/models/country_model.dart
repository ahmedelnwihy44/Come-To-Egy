/// Country for the Nationality picker and the phone country code.
class CountryModel {
  const CountryModel({
    required this.code,
    required this.name,
    required this.dialCode,
    required this.flag,
  });

  /// ISO 3166-1 alpha-2, e.g. "DE".
  final String code;
  final String name;

  /// e.g. "+49".
  final String dialCode;

  /// Emoji flag, e.g. "🇩🇪".
  final String flag;

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
        code: json['code'] as String,
        name: json['name'] as String,
        dialCode: json['dial_code'] as String,
        flag: json['flag'] as String,
      );

  Map<String, dynamic> toJson() => {
        'code': code,
        'name': name,
        'dial_code': dialCode,
        'flag': flag,
      };

  @override
  bool operator ==(Object other) => other is CountryModel && other.code == code;

  @override
  int get hashCode => code.hashCode;
}
