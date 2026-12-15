import '../../../../core/services/photo_picker.dart';
import '../models/profile_models.dart';

enum ProfileErrorKind { network, server, wrongPassword, emailTaken }

class ProfileException implements Exception {
  const ProfileException(this.kind, [this.message]);

  final ProfileErrorKind kind;
  final String? message;

  bool get isNetwork => kind == ProfileErrorKind.network;

  @override
  String toString() => 'ProfileException($kind, $message)';
}

/// Profile (section 13): the account, its settings, the user's reviews and
/// discoveries, interests and the help centre. Saved places and hotels use
/// the places and hotels repositories (their saved ids).
abstract class ProfileRepository {
  Future<UserProfile> getProfile();

  /// Saves the Edit profile form; returns the stored profile.
  Future<UserProfile> updateProfile(UserProfile profile);

  /// Uploads a new profile photo; returns its URL.
  Future<String> uploadPhoto(PickedPhoto photo);

  /// Throws [ProfileErrorKind.wrongPassword] when [current] is wrong.
  Future<void> changePassword({
    required String current,
    required String newPassword,
  });

  Future<Map<SettingKey, bool>> getSettings();
  Future<void> setSetting(SettingKey key, bool value);

  /// Ids of the interests picked in onboarding or My interests.
  Future<Set<String>> getInterestIds();
  Future<void> saveInterestIds(Set<String> ids);

  /// Newest first.
  Future<List<MyReview>> getMyReviews();
  Future<void> deleteReview(String reviewId);

  /// Restores a review removed with [deleteReview] (Undo).
  Future<void> restoreReview(MyReview review);

  /// Newest first.
  Future<List<Discovery>> getDiscoveries();

  Future<HelpInfo> getHelpInfo();

  Future<void> logout();

  /// Removes the account and everything in it.
  Future<void> deleteAccount();
}
