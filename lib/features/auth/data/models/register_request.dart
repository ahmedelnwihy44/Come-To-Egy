/// Sign Up form payload (Figma 21:551 + confirm password, which is checked
/// on the device and not sent).
class RegisterRequest {
  const RegisterRequest({
    required this.fullName,
    required this.email,
    required this.password,
    required this.nationality,
    required this.phone,
  });

  final String fullName;
  final String email;
  final String password;

  /// ISO 3166-1 alpha-2 code, e.g. "DE".
  final String nationality;

  /// E.164 phone, e.g. "+4915123456789".
  final String phone;

  factory RegisterRequest.fromJson(Map<String, dynamic> json) => RegisterRequest(
        fullName: json['full_name'] as String,
        email: json['email'] as String,
        password: json['password'] as String,
        nationality: json['nationality'] as String,
        phone: json['phone'] as String,
      );

  Map<String, dynamic> toJson() => {
        'full_name': fullName,
        'email': email,
        'password': password,
        'nationality': nationality,
        'phone': phone,
      };
}
