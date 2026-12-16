import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/models/user_model.dart';

/// Small key-value settings kept on the device with shared_preferences:
/// the language, whether onboarding was seen, the remembered session,
/// settings toggles, interests, saved place ids and hotel search history.
///
/// Large data (trips, memories, scans) lives in Hive, see `LocalDatabase`.
/// A getter returns null when the value was never saved, so callers can
/// fall back to their defaults.
class AppPreferences {
  AppPreferences(this._prefs);

  final SharedPreferences _prefs;

  /// Opens the device preferences. Call once before `runApp`.
  static Future<AppPreferences> load() async =>
      AppPreferences(await SharedPreferences.getInstance());

  static const _language = 'language';
  static const _onboardingDone = 'onboarding_done';
  static const _sessionUser = 'session_user';
  static const _settings = 'settings';
  static const _interestIds = 'interest_ids';
  static const _savedPlaceIds = 'saved_place_ids';
  static const _hotelRecentSearches = 'hotel_recent_searches';
  static const _hotelRecentlyViewed = 'hotel_recently_viewed';

  /// Keys that belong to the signed-in user; cleared on Log out and
  /// Delete account. The language and onboarding stay.
  static const _userKeys = [
    _sessionUser,
    _settings,
    _interestIds,
    _savedPlaceIds,
    _hotelRecentSearches,
    _hotelRecentlyViewed,
  ];

  // Language ------------------------------------------------------------

  /// "en" or "ar"; null on first launch.
  String? get languageCode => _prefs.getString(_language);
  Future<void> setLanguageCode(String code) =>
      _prefs.setString(_language, code);

  // Onboarding ----------------------------------------------------------

  /// True once the user finished or skipped onboarding.
  bool get onboardingDone => _prefs.getBool(_onboardingDone) ?? false;
  Future<void> setOnboardingDone() => _prefs.setBool(_onboardingDone, true);

  // Session -------------------------------------------------------------

  /// The user kept signed in ("Remember me" or a verified sign up).
  UserModel? get sessionUser {
    final raw = _prefs.getString(_sessionUser);
    if (raw == null) return null;
    try {
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null; // Unreadable after an app update: sign in again.
    }
  }

  Future<void> saveSession(UserModel user) =>
      _prefs.setString(_sessionUser, jsonEncode(user.toJson()));
  Future<void> clearSession() => _prefs.remove(_sessionUser);

  // Settings toggles ----------------------------------------------------

  /// Notification and privacy toggles by setting name.
  Map<String, bool>? get settings {
    final raw = _prefs.getString(_settings);
    if (raw == null) return null;
    return (jsonDecode(raw) as Map<String, dynamic>).map(
      (k, v) => MapEntry(k, v as bool),
    );
  }

  Future<void> setSettings(Map<String, bool> values) =>
      _prefs.setString(_settings, jsonEncode(values));

  // Lists of ids and texts ---------------------------------------------

  Set<String>? get interestIds => _prefs.getStringList(_interestIds)?.toSet();
  Future<void> setInterestIds(Set<String> ids) =>
      _prefs.setStringList(_interestIds, ids.toList());

  Set<String>? get savedPlaceIds =>
      _prefs.getStringList(_savedPlaceIds)?.toSet();
  Future<void> setSavedPlaceIds(Set<String> ids) =>
      _prefs.setStringList(_savedPlaceIds, ids.toList());

  /// Newest first.
  List<String>? get hotelRecentSearches =>
      _prefs.getStringList(_hotelRecentSearches);
  Future<void> setHotelRecentSearches(List<String> queries) =>
      _prefs.setStringList(_hotelRecentSearches, queries);

  /// Hotel ids, newest first.
  List<String>? get hotelRecentlyViewed =>
      _prefs.getStringList(_hotelRecentlyViewed);
  Future<void> setHotelRecentlyViewed(List<String> ids) =>
      _prefs.setStringList(_hotelRecentlyViewed, ids);

  /// Forgets everything of the signed-in user (Log out, Delete account).
  Future<void> clearUserData() async {
    for (final key in _userKeys) {
      await _prefs.remove(key);
    }
  }
}
