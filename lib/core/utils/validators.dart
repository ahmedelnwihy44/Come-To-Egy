import '../resources/strings.dart';

/// Form validators. Each returns an error message, or null when valid.
class Validators {
  Validators._();

  static const int minPasswordLength = 8;
  static const int minNameLength = 2;
  static const int minPhoneDigits = 6;
  static const int maxPhoneDigits = 15;

  static final RegExp _email = RegExp(
    r'^[\w.+-]+@[\w-]+(\.[\w-]+)*\.[A-Za-z]{2,}$',
  );
  static final RegExp _letter = RegExp(r'[A-Za-z]');
  static final RegExp _digit = RegExp(r'\d');
  static final RegExp _nonDigit = RegExp(r'\D');

  static bool isEmail(String value) => _email.hasMatch(value.trim());

  static bool isPhone(String value) {
    final digits = value.replaceAll(_nonDigit, '');
    return digits.length >= minPhoneDigits && digits.length <= maxPhoneDigits;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorEmailRequired;
    if (!isEmail(v)) return AppStrings.errorEmailInvalid;
    return null;
  }

  /// Login only checks presence; the server decides if it's right.
  static String? loginPassword(String? value) =>
      (value ?? '').isEmpty ? AppStrings.errorPasswordRequired : null;

  /// New passwords: at least 8 characters, letters and numbers.
  static String? newPassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return AppStrings.errorPasswordRequired;
    if (v.length < minPasswordLength) return AppStrings.errorPasswordShort;
    if (!_letter.hasMatch(v) || !_digit.hasMatch(v)) {
      return AppStrings.errorPasswordWeak;
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if ((value ?? '').isEmpty) return AppStrings.errorRequired;
    if (value != password) return AppStrings.errorPasswordMismatch;
    return null;
  }

  static String? fullName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorNameRequired;
    if (v.length < minNameLength) return AppStrings.errorNameShort;
    return null;
  }

  static String? phone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorPhoneRequired;
    if (!isPhone(v)) return AppStrings.errorPhoneInvalid;
    return null;
  }

  static String? emailOrPhone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorRequired;
    if (!isEmail(v) && !isPhone(v)) return AppStrings.errorEmailOrPhoneInvalid;
    return null;
  }

  static String? required(Object? value, String message) =>
      value == null || (value is String && value.trim().isEmpty)
      ? message
      : null;
}
