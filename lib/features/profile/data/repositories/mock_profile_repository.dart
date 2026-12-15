import '../../../../core/services/photo_picker.dart';
import '../models/profile_models.dart';
import 'mock_profile_data.dart';
import 'profile_repository.dart';

/// In-memory [ProfileRepository] with the Figma sample data. Every answer
/// goes through JSON like a real API response.
class MockProfileRepository implements ProfileRepository {
  MockProfileRepository({
    this.delay = const Duration(milliseconds: 300),
    this.failNextRequests = 0,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now {
    _reviews = MockProfileData.reviews(_clock());
  }

  final Duration delay;
  int failNextRequests;
  final DateTime Function() _clock;

  UserProfile _profile = MockProfileData.profile;
  String _password = MockProfileData.password;
  final Map<SettingKey, bool> _settings = {...MockProfileData.settings};
  Set<String> _interestIds = {...MockProfileData.interestIds};
  late List<MyReview> _reviews;
  bool _deleted = false;

  /// For tests.
  bool get isDeleted => _deleted;

  Future<void> _request() async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (failNextRequests > 0) {
      failNextRequests--;
      throw const ProfileException(ProfileErrorKind.network);
    }
  }

  UserProfile _copy(UserProfile p) => UserProfile.fromJson(p.toJson());

  @override
  Future<UserProfile> getProfile() async {
    await _request();
    return _copy(_profile);
  }

  @override
  Future<UserProfile> updateProfile(UserProfile profile) async {
    await _request();
    _profile = _copy(profile);
    return _copy(_profile);
  }

  @override
  Future<String> uploadPhoto(PickedPhoto photo) async {
    await _request();
    return Uri.dataFromBytes(photo.bytes, mimeType: photo.mimeType).toString();
  }

  @override
  Future<void> changePassword({
    required String current,
    required String newPassword,
  }) async {
    await _request();
    if (current != _password) {
      throw const ProfileException(ProfileErrorKind.wrongPassword);
    }
    _password = newPassword;
  }

  @override
  Future<Map<SettingKey, bool>> getSettings() async {
    await _request();
    return {..._settings};
  }

  @override
  Future<void> setSetting(SettingKey key, bool value) async {
    await _request();
    _settings[key] = value;
  }

  @override
  Future<Set<String>> getInterestIds() async {
    await _request();
    return {..._interestIds};
  }

  @override
  Future<void> saveInterestIds(Set<String> ids) async {
    await _request();
    _interestIds = {...ids};
  }

  @override
  Future<List<MyReview>> getMyReviews() async {
    await _request();
    final list = [..._reviews]..sort((a, b) => b.date.compareTo(a.date));
    return list.map((r) => MyReview.fromJson(r.toJson())).toList();
  }

  @override
  Future<void> deleteReview(String reviewId) async {
    await _request();
    _reviews.removeWhere((r) => r.id == reviewId);
  }

  @override
  Future<void> restoreReview(MyReview review) async {
    await _request();
    if (_reviews.every((r) => r.id != review.id)) _reviews.add(review);
  }

  @override
  Future<List<Discovery>> getDiscoveries() async {
    await _request();
    final list = MockProfileData.discoveries(_clock())
      ..sort((a, b) => b.scannedAt.compareTo(a.scannedAt));
    return list.map((d) => Discovery.fromJson(d.toJson())).toList();
  }

  @override
  Future<HelpInfo> getHelpInfo() async {
    await _request();
    final help = MockProfileData.help;
    return HelpInfo(
      faqs: help.faqs.map((f) => FaqItem.fromJson(f.toJson())).toList(),
      supportEmail: help.supportEmail,
      hotline: help.hotline,
      appVersion: help.appVersion,
    );
  }

  @override
  Future<void> logout() async {
    await _request();
  }

  @override
  Future<void> deleteAccount() async {
    await _request();
    _deleted = true;
  }
}
