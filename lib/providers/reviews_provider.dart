import 'package:flutter/foundation.dart';

import '../core/models/review.dart';
import '../core/services/photo_picker.dart';
import '../features/reviews/data/repositories/reports_repository.dart';

/// Ratings & reviews of one place or hotel: filter chips, Helpful votes and
/// reports. Owned by the details page's provider and shared with All
/// reviews (345:11407 / 351:11882), so votes match on both pages.
class ReviewsController extends ChangeNotifier {
  ReviewsController({
    required ReportsRepository reports,
    required Future<int> Function(String reviewId, bool helpful) sendHelpful,
    required Future<void> Function() reload,
  }) : _reports = reports,
       _sendHelpful = sendHelpful,
       _reload = reload;

  final ReportsRepository _reports;
  final Future<int> Function(String reviewId, bool helpful) _sendHelpful;
  final Future<void> Function() _reload;

  ReviewSubject? _subject;
  double _rating = 0;
  int _reviewCount = 0;
  List<int> _shares = const [];
  List<Review> _reviews = const [];
  ReviewFilter _filter = ReviewFilter.all;
  final Set<String> _helpful = {};
  final Map<String, int> _helpfulCounts = {};

  /// The place or hotel; set by [update] once the page has loaded.
  ReviewSubject get subject => _subject!;
  double get rating => _rating;
  int get reviewCount => _reviewCount;

  /// Percent per star, 5 first.
  List<int> get shares => _shares;
  List<Review> get reviews => _reviews;
  bool get hasReviews => _reviews.isNotEmpty;
  ReviewFilter get filter => _filter;

  /// Called by the owner after each (re)load.
  void update({
    required ReviewSubject subject,
    required double rating,
    required int reviewCount,
    required List<int> shares,
    required List<Review> reviews,
  }) {
    _subject = subject;
    _rating = rating;
    _reviewCount = reviewCount;
    _shares = shares;
    _reviews = reviews;
    _helpfulCounts.clear();
    notifyListeners();
  }

  /// Reloads the page after a review was posted.
  Future<void> reload() => _reload();

  List<Review> get filtered => [
    for (final r in _reviews)
      if (r.matches(_filter)) r,
  ];

  /// The first [count] reviews that pass the filter (details pages).
  List<Review> preview(int count) => filtered.take(count).toList();

  bool isHelpful(String reviewId) => _helpful.contains(reviewId);

  int helpfulCount(Review review) =>
      _helpfulCounts[review.id] ?? review.helpfulCount;

  void setFilter(ReviewFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  /// Flips "Helpful" right away; reverts and returns false if it fails.
  Future<bool> toggleHelpful(Review review) async {
    final helpful = !_helpful.contains(review.id);
    final before = helpfulCount(review);
    helpful ? _helpful.add(review.id) : _helpful.remove(review.id);
    _helpfulCounts[review.id] = before + (helpful ? 1 : -1);
    notifyListeners();
    try {
      _helpfulCounts[review.id] = await _sendHelpful(review.id, helpful);
      if (!_disposed) notifyListeners();
      return true;
    } catch (_) {
      helpful ? _helpful.remove(review.id) : _helpful.add(review.id);
      _helpfulCounts[review.id] = before;
      if (!_disposed) notifyListeners();
      return false;
    }
  }

  /// Report this review (272:10861). False when it could not be sent.
  Future<bool> reportReview(Review review, ReviewReportReason reason) async {
    try {
      await _reports.reportReview(review.id, reason);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Report this photo (272:11152). False when it could not be sent.
  Future<bool> reportPhoto(
    Review review,
    String photoUrl,
    PhotoReportReason reason,
  ) async {
    try {
      await _reports.reportPhoto(review.id, photoUrl, reason);
      return true;
    } catch (_) {
      return false;
    }
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Write a review: hotels (85:6694, with detail ratings) and places
/// (271:10909).
class WriteReviewProvider extends ChangeNotifier {
  WriteReviewProvider(this._picker, this.subject, this._submit);

  final PhotoPicker _picker;
  final ReviewSubject subject;
  final Future<Review> Function(ReviewDraft draft) _submit;

  static const int maxTextLength = 500;
  static const int maxTitleLength = 80;
  static const int maxPhotos = 10;

  /// Detail rating rows for hotels, in Figma order.
  static const List<String> detailKeys = [
    'cleanliness',
    'location',
    'staff',
    'value',
  ];

  int _rating = 0;
  final Map<String, int> _detailRatings = {for (final k in detailKeys) k: 0};
  TravelType? _travelType;
  String _title = '';
  String _text = '';
  final List<String> _photos = [];
  bool _isPosting = false;
  bool _isPicking = false;

  /// Hotels rate Cleanliness, Location, Staff and Value too.
  bool get hasDetailRatings => subject.isHotel;
  int get rating => _rating;
  int detailRating(String key) => _detailRatings[key] ?? 0;
  TravelType? get travelType => _travelType;
  String get title => _title;
  String get text => _text;
  List<String> get photos => List.unmodifiable(_photos);
  bool get isPosting => _isPosting;
  bool get canAddPhotos => _photos.length < maxPhotos && !_isPicking;

  /// Overall stars, who they travelled with, a title and some text.
  bool get canPost =>
      !_isPosting &&
      _rating > 0 &&
      _travelType != null &&
      _title.trim().isNotEmpty &&
      _text.trim().isNotEmpty;

  void setRating(int value) {
    _rating = value.clamp(1, 5);
    notifyListeners();
  }

  void setDetailRating(String key, int value) {
    _detailRatings[key] = value.clamp(1, 5);
    notifyListeners();
  }

  void setTravelType(TravelType type) {
    _travelType = type;
    notifyListeners();
  }

  void setTitle(String value) {
    _title = value;
    notifyListeners();
  }

  void setText(String value) {
    _text = value;
    notifyListeners();
  }

  /// Adds photos from the gallery, up to [maxPhotos]. Returns how many were
  /// left out because of the limit.
  Future<int> addPhotos() async {
    if (!canAddPhotos) return 0;
    _isPicking = true;
    notifyListeners();
    var skipped = 0;
    try {
      final picked = await _picker.pickPhotos();
      final room = maxPhotos - _photos.length;
      skipped = picked.length > room ? picked.length - room : 0;
      // A real upload returns URLs; the mock keeps the bytes inline.
      _photos.addAll([
        for (final p in picked.take(room))
          Uri.dataFromBytes(p.bytes, mimeType: p.mimeType).toString(),
      ]);
    } finally {
      _isPicking = false;
      notifyListeners();
    }
    return skipped;
  }

  void removePhoto(int index) {
    _photos.removeAt(index);
    notifyListeners();
  }

  /// Posts the review; null when it fails (the form stays as it is).
  Future<Review?> post() async {
    if (!canPost) return null;
    _isPosting = true;
    notifyListeners();
    try {
      return await _submit(
        ReviewDraft(
          rating: _rating,
          detailRatings: hasDetailRatings ? Map.of(_detailRatings) : const {},
          travelType: _travelType!,
          title: _title,
          text: _text,
          photos: List.of(_photos),
        ),
      );
    } catch (_) {
      return null;
    } finally {
      _isPosting = false;
      // The screen may already have moved on to Review posted.
      if (!_disposed) notifyListeners();
    }
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
