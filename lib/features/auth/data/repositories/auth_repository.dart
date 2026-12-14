import '../models/otp_models.dart';
import '../models/register_request.dart';
import '../models/user_model.dart';

/// Auth backend contract. UI never uses this directly: AuthProvider does.
/// Every method throws [AuthException] on failure.
abstract class AuthRepository {
  Future<UserModel> login({
    required String email,
    required String password,
    bool rememberMe = false,
  });

  /// Creates an unverified account and sends a sign-up code to its phone.
  Future<UserModel> register(RegisterRequest request);

  /// Sends a code to an email or phone ([destination]).
  Future<void> sendOtp({
    required String destination,
    required OtpPurpose purpose,
  });

  Future<OtpVerificationResult> verifyOtp({
    required String destination,
    required String code,
    required OtpPurpose purpose,
  });

  Future<void> resetPassword({
    required String resetToken,
    required String newPassword,
  });
}
