/// Profile (section 13) data: the user's account, settings, reviews,
/// discoveries and the help centre.
library;

import '../../../../core/utils/data_text.dart';

/// The signed-in user's profile (Figma 87:6854, Edit profile 88:7041).
class UserProfile {
  const UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    this.phone,
    this.countryCode,
    this.dateOfBirth,
    this.photoUrl,
  });

  final String id;
  final String fullName;
  final String email;

  /// As typed, e.g. "+44 7700 900123".
  final String? phone;

  /// ISO 3166-1 alpha-2, e.g. "GB".
  final String? countryCode;
  final DateTime? dateOfBirth;

  /// Upload URL (a data URI in the mock).
  final String? photoUrl;

  /// "SA" for "Sara Ahmed" (from the name as shown, so Arabic in Arabic).
  String get initials {
    final parts = tr(fullName).trim().split(RegExp(r'\s+'));
    final letters = parts
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase());
    // Arabic initials are spaced, as in the Arabic Figma ("س أ").
    final arabic = RegExp('[\u0600-\u06FF]').hasMatch(parts.first);
    return letters.join(arabic ? ' ' : '');
  }

  UserProfile copyWith({
    String? fullName,
    String? email,
    String? Function()? phone,
    String? Function()? countryCode,
    DateTime? Function()? dateOfBirth,
    String? Function()? photoUrl,
  }) => UserProfile(
    id: id,
    fullName: fullName ?? this.fullName,
    email: email ?? this.email,
    phone: phone != null ? phone() : this.phone,
    countryCode: countryCode != null ? countryCode() : this.countryCode,
    dateOfBirth: dateOfBirth != null ? dateOfBirth() : this.dateOfBirth,
    photoUrl: photoUrl != null ? photoUrl() : this.photoUrl,
  );

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    id: json['id'] as String,
    fullName: json['full_name'] as String,
    email: json['email'] as String,
    phone: json['phone'] as String?,
    countryCode: json['country'] as String?,
    dateOfBirth: json['date_of_birth'] == null
        ? null
        : DateTime.parse(json['date_of_birth'] as String),
    photoUrl: json['photo_url'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'full_name': fullName,
    'email': email,
    'phone': phone,
    'country': countryCode,
    'date_of_birth': dateOfBirth?.toIso8601String(),
    'photo_url': photoUrl,
  };
}

/// App language (Profile › Language: EN | عربي).
enum AppLanguage { english, arabic }

/// Notification settings (89:7600) and Privacy (89:7798) toggles. Each key
/// is one row; the backend stores them as a flat map.
enum SettingKey {
  // Notifications · Smart Trip
  tripReminders,
  budgetAlerts,
  midnightSummary,
  // Notifications · Community
  reviewReplies,
  savedPlaces,
  // Notifications · Other
  hotelDeals,
  emailUpdates,
  // Privacy · My profile
  showNameOnReviews,
  showCountry,
  publicReviewPhotos,
  // Privacy · Data & permissions
  locationAccess,
  cameraAccess,
  keepScanHistory,
}

/// What a review in My reviews is about.
enum ReviewTarget { landmark, hotel }

/// One of the user's own reviews (My reviews, 88:7304).
class MyReview {
  const MyReview({
    required this.id,
    required this.target,
    required this.targetId,
    required this.targetName,
    required this.targetImageUrl,
    required this.date,
    required this.rating,
    required this.title,
    required this.text,
    this.photos = const [],
    this.helpfulCount = 0,
  });

  final String id;
  final ReviewTarget target;

  /// Place id or hotel id.
  final String targetId;
  final String targetName;
  final String targetImageUrl;
  final DateTime date;
  final int rating;
  final String title;
  final String text;
  final List<String> photos;
  final int helpfulCount;

  factory MyReview.fromJson(Map<String, dynamic> json) => MyReview(
    id: json['id'] as String,
    target: ReviewTarget.values.byName(json['target'] as String),
    targetId: json['target_id'] as String,
    targetName: json['target_name'] as String,
    targetImageUrl: json['target_image_url'] as String,
    date: DateTime.parse(json['date'] as String),
    rating: json['rating'] as int,
    title: json['title'] as String,
    text: json['text'] as String,
    photos: (json['photos'] as List).cast<String>(),
    helpfulCount: json['helpful_count'] as int,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'target': target.name,
    'target_id': targetId,
    'target_name': targetName,
    'target_image_url': targetImageUrl,
    'date': date.toIso8601String(),
    'rating': rating,
    'title': title,
    'text': text,
    'photos': photos,
    'helpful_count': helpfulCount,
  };
}

/// A Scan photo saved outside any trip (My Discoveries, 88:7577).
class Discovery {
  const Discovery({
    required this.id,
    required this.name,
    required this.city,
    required this.photoUrl,
    required this.scannedAt,
  });

  final String id;
  final String name;
  final String city;
  final String photoUrl;
  final DateTime scannedAt;

  factory Discovery.fromJson(Map<String, dynamic> json) => Discovery(
    id: json['id'] as String,
    name: json['name'] as String,
    city: json['city'] as String,
    photoUrl: json['photo_url'] as String,
    scannedAt: DateTime.parse(json['scanned_at'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'city': city,
    'photo_url': photoUrl,
    'scanned_at': scannedAt.toIso8601String(),
  };
}

/// One question in the Help centre (89:7918).
class FaqItem {
  const FaqItem({
    required this.id,
    required this.question,
    required this.answer,
  });

  final String id;
  final String question;
  final String answer;

  factory FaqItem.fromJson(Map<String, dynamic> json) => FaqItem(
    id: json['id'] as String,
    question: json['question'] as String,
    answer: json['answer'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'question': question,
    'answer': answer,
  };
}

/// Help centre contacts and app version.
class HelpInfo {
  const HelpInfo({
    required this.faqs,
    required this.supportEmail,
    required this.hotline,
    required this.appVersion,
  });

  final List<FaqItem> faqs;
  final String supportEmail;

  /// Tourist police, "126".
  final String hotline;
  final String appVersion;
}
