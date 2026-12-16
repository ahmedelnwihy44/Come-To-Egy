import 'package:flutter/foundation.dart';

import '../core/resources/strings.dart';
import '../core/storage/app_preferences.dart';
import '../features/auth/data/models/auth_exception.dart';
import '../features/auth/data/models/countries.dart';
import '../features/auth/data/models/country_model.dart';
import '../features/auth/data/models/otp_models.dart';
import '../features/auth/data/models/register_request.dart';
import '../features/auth/data/models/user_model.dart';
import '../features/auth/data/repositories/auth_repository.dart';

/// Which part of the screen an error belongs to.
enum AuthErrorTarget { email, password, otp, emailOrPhone, general }

/// Auth state for Log In, Sign Up, Forgot password, OTP and New password.
/// Screens call these methods and read the state; they never see the repository.
///
/// With "Remember me" (or after a verified sign up) the user is saved on the
/// device ([AppPreferences]), so the next launch opens Home directly.
class AuthProvider extends ChangeNotifier {
  AuthProvider(this._repository, {AppPreferences? prefs})
    : _prefs = prefs,
      _user = prefs?.sessionUser;

  final AuthRepository _repository;
  final AppPreferences? _prefs;

  static const int otpLength = 6;
  static const Duration resendCooldown = Duration(seconds: 45);

  bool _isLoading = false;
  AuthException? _error;
  UserModel? _user;
  bool _rememberMe = false;
  String? _otpDestination;
  OtpPurpose? _otpPurpose;
  String? _resetToken;

  bool get isLoading => _isLoading;
  UserModel? get user => _user;

  /// True when a signed-in user is kept (from this launch or a saved one).
  bool get isSignedIn => _user != null;

  /// True once onboarding and Pick interests were passed on this device.
  bool get onboardingDone => _prefs?.onboardingDone ?? false;

  /// Called when Pick interests continues or is skipped, so the next
  /// launch opens Log in instead of onboarding.
  void markOnboardingDone() => _prefs?.setOnboardingDone();
  bool get rememberMe => _rememberMe;
  String? get otpDestination => _otpDestination;
  OtpPurpose? get otpPurpose => _otpPurpose;
  List<CountryModel> get countries => kCountries;
  CountryModel get defaultPhoneCountry => kCountries.first;

  bool get hasError => _error != null;
  bool get isNetworkError => _error?.code == AuthErrorCode.network;

  /// Where to show the current error.
  AuthErrorTarget? get errorTarget => switch (_error?.code) {
    null => null,
    AuthErrorCode.wrongPassword => AuthErrorTarget.password,
    AuthErrorCode.userNotFound ||
    AuthErrorCode.emailTaken => AuthErrorTarget.email,
    AuthErrorCode.invalidOtp || AuthErrorCode.otpExpired => AuthErrorTarget.otp,
    AuthErrorCode.accountNotFound => AuthErrorTarget.emailOrPhone,
    AuthErrorCode.network || AuthErrorCode.unknown => AuthErrorTarget.general,
  };

  /// User-facing text for the current error.
  String? get errorMessage => switch (_error?.code) {
    null => null,
    AuthErrorCode.wrongPassword => AppStrings.errorWrongPassword,
    AuthErrorCode.userNotFound => AppStrings.errorUserNotFound,
    AuthErrorCode.emailTaken => AppStrings.errorEmailTaken,
    AuthErrorCode.invalidOtp => AppStrings.errorInvalidOtp,
    AuthErrorCode.otpExpired => AppStrings.errorOtpExpired,
    AuthErrorCode.accountNotFound => AppStrings.errorAccountNotFound,
    AuthErrorCode.network => AppStrings.errorNetworkBody,
    AuthErrorCode.unknown => _error?.message ?? AppStrings.errorGeneric,
  };

  /// Error text if it belongs to [target], else null.
  String? errorFor(AuthErrorTarget target) =>
      errorTarget == target ? errorMessage : null;

  void clearError() {
    if (_error == null) return;
    _error = null;
    notifyListeners();
  }

  /// Forgets the signed-in user (Profile › Log out / Delete account).
  void logout() {
    _user = null;
    _prefs?.clearSession();
    _error = null;
    notifyListeners();
  }

  void setRememberMe(bool value) {
    _rememberMe = value;
    notifyListeners();
  }

  Future<bool> _run(Future<void> Function() action) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on AuthException catch (e) {
      _error = e;
      return false;
    } catch (e) {
      _error = AuthException(
        AuthErrorCode.unknown,
        message: kDebugMode ? '$e' : null,
      );
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> login({required String email, required String password}) =>
      _run(() async {
        _user = await _repository.login(
          email: email.trim(),
          password: password,
          rememberMe: _rememberMe,
        );
        final user = _user;
        if (_rememberMe && user != null) {
          await _prefs?.saveSession(user);
        } else {
          await _prefs?.clearSession();
        }
      });

  /// Creates the account, then sends the sign-up code to its phone.
  Future<bool> register(RegisterRequest request) => _run(() async {
    _user = await _repository.register(request);
    await _repository.sendOtp(
      destination: request.phone,
      purpose: OtpPurpose.signUp,
    );
    _otpDestination = request.phone;
    _otpPurpose = OtpPurpose.signUp;
  });

  /// Forgot password: sends a reset code to an email or phone.
  Future<bool> sendResetCode(String emailOrPhone) => _run(() async {
    final destination = emailOrPhone.trim();
    await _repository.sendOtp(
      destination: destination,
      purpose: OtpPurpose.resetPassword,
    );
    _otpDestination = destination;
    _otpPurpose = OtpPurpose.resetPassword;
  });

  Future<bool> resendOtp() => _run(() async {
    await _repository.sendOtp(
      destination: _otpDestination!,
      purpose: _otpPurpose!,
    );
  });

  Future<bool> verifyOtp(String code) => _run(() async {
    final result = await _repository.verifyOtp(
      destination: _otpDestination!,
      code: code,
      purpose: _otpPurpose!,
    );
    final user = result.user;
    if (user != null) {
      _user = user;
      // A new account stays signed in after its code is verified.
      if (_otpPurpose == OtpPurpose.signUp) await _prefs?.saveSession(user);
    }
    _resetToken = result.resetToken;
  });

  Future<bool> resetPassword(String newPassword) => _run(() async {
    await _repository.resetPassword(
      resetToken: _resetToken!,
      newPassword: newPassword,
    );
    _resetToken = null;
    _otpDestination = null;
    _otpPurpose = null;
  });
}
