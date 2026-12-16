/// Community reviews, shared by places (6c, 270:10731) and hotels (83:6546).
library;

import '../utils/data_text.dart';

/// What is being reviewed.
enum ReviewSubjectKind { place, hotel }

/// The place or hotel a review is about, as shown on Write a review
/// (thumb, name, "Giza Plateau · Giza") and Review posted.
class ReviewSubject {
  const ReviewSubject({
    required this.kind,
    required this.id,
    required this.name,
    required this.subtitle,
    required this.imageUrl,
  });

  final ReviewSubjectKind kind;
  final String id;
  final String name;
  final String subtitle;
  final String imageUrl;

  bool get isHotel => kind == ReviewSubjectKind.hotel;
}

/// Who the reviewer travelled with (Write a review, 85:6694 / 271:10909).
enum TravelType { solo, couple, family, friends, business }

/// Review filter chips: All, With photos, Couples, Families.
enum ReviewFilter { all, withPhotos, couples, families }

/// One community review of a place or a hotel.
class Review {
  const Review({
    required this.id,
    required this.authorName,
    required this.country,
    required this.travelType,
    required this.date,
    required this.rating,
    required this.title,
    required this.text,
    this.photos = const [],
    this.helpfulCount = 0,
    this.isMine = false,
  });

  final String id;
  final String authorName;
  final String country;
  final TravelType travelType;
  final DateTime date;

  /// Overall stars, 1 to 5.
  final int rating;
  final String title;
  final String text;
  final List<String> photos;
  final int helpfulCount;
  final bool isMine;

  /// "LM" for "Lena M." (from the name as shown, so Arabic in Arabic).
  String get initials {
    final parts = tr(authorName)
        .replaceAll('.', '')
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    final first = parts.first[0];
    final second = parts.length > 1 ? parts[1][0] : '';
    // Arabic initials are spaced, as in the Arabic Figma ("س أ").
    final arabic = RegExp('[\u0600-\u06FF]').hasMatch(first);
    return arabic ? '$first $second'.trim() : (first + second).toUpperCase();
  }

  bool matches(ReviewFilter filter) => switch (filter) {
    ReviewFilter.all => true,
    ReviewFilter.withPhotos => photos.isNotEmpty,
    ReviewFilter.couples => travelType == TravelType.couple,
    ReviewFilter.families => travelType == TravelType.family,
  };

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json['id'] as String,
    authorName: json['author_name'] as String,
    country: json['country'] as String,
    travelType: TravelType.values.byName(json['travel_type'] as String),
    date: DateTime.parse(json['date'] as String),
    rating: json['rating'] as int,
    title: json['title'] as String,
    text: json['text'] as String,
    photos: [for (final p in json['photos'] as List? ?? const []) p as String],
    helpfulCount: json['helpful_count'] as int? ?? 0,
    isMine: json['is_mine'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'author_name': authorName,
    'country': country,
    'travel_type': travelType.name,
    'date': date.toIso8601String(),
    'rating': rating,
    'title': title,
    'text': text,
    'photos': photos,
    'helpful_count': helpfulCount,
    'is_mine': isMine,
  };
}

/// What Write a review sends.
class ReviewDraft {
  const ReviewDraft({
    required this.rating,
    this.detailRatings = const {},
    required this.travelType,
    required this.title,
    required this.text,
    this.photos = const [],
  });

  final int rating;

  /// Hotels only: Cleanliness, Location, Staff, Value for money
  /// (0 = not rated). Empty for places.
  final Map<String, int> detailRatings;
  final TravelType travelType;
  final String title;
  final String text;

  /// Photo URLs (data: URIs until the upload API exists).
  final List<String> photos;
}

/// Why a review is reported (Report this review, 272:10861).
enum ReviewReportReason { offensive, spam, wrongPhoto, other }

/// Why a visitor photo is reported (Report this photo, 272:11152).
enum PhotoReportReason { notThisPlace, inappropriate, spam, other }
