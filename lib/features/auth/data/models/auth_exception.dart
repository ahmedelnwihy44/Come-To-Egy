/// Error codes the auth API can return. UI text for each lives in
/// AppStrings (mapped in AuthProvider), so the API only sends the code.
enum AuthErrorCode {
  wrongPassword('wrong_password'),
  userNotFound('user_not_found'),
  emailTaken('email_taken'),
  invalidOtp('invalid_otp'),
  otpExpired('otp_expired'),
  accountNotFound('account_not_found'),
  network('network'),
  unknown('unknown');

  const AuthErrorCode(this.value);
  final String value;

  static AuthErrorCode fromJson(String? value) => AuthErrorCode.values.firstWhere(
        (c) => c.value == value,
        orElse: () => AuthErrorCode.unknown,
      );
}

class AuthException implements Exception {
  const AuthException(this.code, {this.message});

  final AuthErrorCode code;

  /// Optional server message, used only when there's no local text.
  final String? message;

  factory AuthException.fromJson(Map<String, dynamic> json) => AuthException(
        AuthErrorCode.fromJson(json['code'] as String?),
        message: json['message'] as String?,
      );

  Map<String, dynamic> toJson() => {'code': code.value, 'message': message};

  @override
  String toString() => 'AuthException(${code.value}${message == null ? '' : ': $message'})';
}
