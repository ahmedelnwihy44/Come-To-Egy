/// Signed-in user, as returned by the auth API.
class UserModel {
  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.phone,
    this.nationality,
    this.isVerified = false,
  });

  final String id;
  final String fullName;
  final String email;

  /// E.164 phone, e.g. "+201012345678".
  final String? phone;

  /// ISO 3166-1 alpha-2 code, e.g. "DE".
  final String? nationality;
  final bool isVerified;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        fullName: json['full_name'] as String,
        email: json['email'] as String,
        phone: json['phone'] as String?,
        nationality: json['nationality'] as String?,
        isVerified: json['is_verified'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'email': email,
        'phone': phone,
        'nationality': nationality,
        'is_verified': isVerified,
      };

  UserModel copyWith({bool? isVerified}) => UserModel(
        id: id,
        fullName: fullName,
        email: email,
        phone: phone,
        nationality: nationality,
        isVerified: isVerified ?? this.isVerified,
      );
}
