import 'user_model.dart';

/// Why a code was sent: confirming a new account or resetting a password.
enum OtpPurpose {
  signUp('sign_up'),
  resetPassword('reset_password');

  const OtpPurpose(this.value);
  final String value;

  static OtpPurpose fromJson(String value) =>
      OtpPurpose.values.firstWhere((p) => p.value == value);

  String toJson() => value;
}

/// Result of verifying a code. Sign-up returns the verified [user];
/// password reset returns a short-lived [resetToken].
class OtpVerificationResult {
  const OtpVerificationResult({this.user, this.resetToken});

  final UserModel? user;
  final String? resetToken;

  factory OtpVerificationResult.fromJson(Map<String, dynamic> json) =>
      OtpVerificationResult(
        user: json['user'] == null
            ? null
            : UserModel.fromJson(json['user'] as Map<String, dynamic>),
        resetToken: json['reset_token'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'user': user?.toJson(),
        'reset_token': resetToken,
      };
}
