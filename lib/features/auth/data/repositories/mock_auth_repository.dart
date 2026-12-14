import '../models/auth_exception.dart';
import '../models/otp_models.dart';
import '../models/register_request.dart';
import '../models/user_model.dart';
import 'auth_repository.dart';

/// In-memory fake backend with network-like delays.
///
/// Test data:
/// * Existing account: demo@cometoegy.com / Password1 (phone +201012345678)
/// * Every OTP code is [otpCode] ("123456"); "000000" returns "code expired".
/// * Any email containing "offline" fails with a network error.
/// * Wrong password, unknown email, taken email and unknown reset account
///   return the matching [AuthErrorCode].
class MockAuthRepository implements AuthRepository {
  MockAuthRepository({this.delay = const Duration(milliseconds: 1200)});

  static const String otpCode = '123456';
  static const String _expiredCode = '000000';

  final Duration delay;

  final Map<String, _MockAccount> _accounts = {
    'demo@cometoegy.com': _MockAccount(
      password: 'Password1',
      user: const UserModel(
        id: 'u_demo',
        fullName: 'Sara Ahmed',
        email: 'demo@cometoegy.com',
        phone: '+201012345678',
        nationality: 'DE',
        isVerified: true,
      ),
    ),
  };
  final Map<String, String> _resetTokens = {}; // token -> email
  int _nextId = 1;

  Future<void> _network(String? email) async {
    await Future<void>.delayed(delay);
    if (email != null && email.toLowerCase().contains('offline')) {
      throw const AuthException(AuthErrorCode.network);
    }
  }

  String _key(String email) => email.trim().toLowerCase();

  _MockAccount? _findByEmailOrPhone(String destination) {
    final key = _key(destination);
    final digits = destination.replaceAll(RegExp(r'\D'), '');
    for (final entry in _accounts.entries) {
      if (entry.key == key) return entry.value;
      final phoneDigits = entry.value.user.phone?.replaceAll(RegExp(r'\D'), '');
      if (digits.isNotEmpty &&
          phoneDigits != null &&
          phoneDigits.endsWith(digits)) {
        return entry.value;
      }
    }
    return null;
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    await _network(email);
    final account = _accounts[_key(email)];
    if (account == null) throw const AuthException(AuthErrorCode.userNotFound);
    if (account.password != password) {
      throw const AuthException(AuthErrorCode.wrongPassword);
    }
    return account.user;
  }

  @override
  Future<UserModel> register(RegisterRequest request) async {
    await _network(request.email);
    final key = _key(request.email);
    if (_accounts.containsKey(key)) {
      throw const AuthException(AuthErrorCode.emailTaken);
    }
    final user = UserModel(
      id: 'u_${_nextId++}',
      fullName: request.fullName.trim(),
      email: key,
      phone: request.phone,
      nationality: request.nationality,
    );
    _accounts[key] = _MockAccount(password: request.password, user: user);
    return user;
  }

  @override
  Future<void> sendOtp({
    required String destination,
    required OtpPurpose purpose,
  }) async {
    await _network(destination);
    if (purpose == OtpPurpose.resetPassword &&
        _findByEmailOrPhone(destination) == null) {
      throw const AuthException(AuthErrorCode.accountNotFound);
    }
  }

  @override
  Future<OtpVerificationResult> verifyOtp({
    required String destination,
    required String code,
    required OtpPurpose purpose,
  }) async {
    await _network(destination);
    if (code == _expiredCode) {
      throw const AuthException(AuthErrorCode.otpExpired);
    }
    if (code != otpCode) throw const AuthException(AuthErrorCode.invalidOtp);

    final account = _findByEmailOrPhone(destination);
    if (account == null) {
      throw const AuthException(AuthErrorCode.accountNotFound);
    }

    switch (purpose) {
      case OtpPurpose.signUp:
        account.user = account.user.copyWith(isVerified: true);
        return OtpVerificationResult(user: account.user);
      case OtpPurpose.resetPassword:
        final token = 'reset_${DateTime.now().microsecondsSinceEpoch}';
        _resetTokens[token] = account.user.email;
        return OtpVerificationResult(resetToken: token);
    }
  }

  @override
  Future<void> resetPassword({
    required String resetToken,
    required String newPassword,
  }) async {
    await _network(null);
    final email = _resetTokens.remove(resetToken);
    if (email == null) throw const AuthException(AuthErrorCode.otpExpired);
    _accounts[email]!.password = newPassword;
  }
}

class _MockAccount {
  _MockAccount({required this.password, required this.user});

  String password;
  UserModel user;
}
