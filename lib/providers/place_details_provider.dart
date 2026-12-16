import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../core/models/review.dart';
import '../features/home/data/models/place_details_model.dart';
import '../features/home/data/repositories/places_repository.dart';
import '../features/reviews/data/repositories/reports_repository.dart';
import 'reviews_provider.dart';

/// Place details (126:9827 / 126:10063). Scoped to its route, so a related
/// place opened on top keeps its own state.
class PlaceDetailsProvider extends ChangeNotifier {
  PlaceDetailsProvider(
    this._repository,
    this.placeId, {
    required ReportsRepository reports,
  }) {
    reviews = ReviewsController(
      reports: reports,
      sendHelpful: (id, helpful) =>
          _repository.setPlaceReviewHelpful(id, helpful: helpful),
      reload: refresh,
    );
  }

  final PlacesRepository _repository;
  final String placeId;

  /// Ratings & reviews (270:10731), shared with All reviews (345:11407).
  late final ReviewsController reviews;

  /// Reviews shown on the page before "See all" (270:10770).
  static const int reviewsPreview = 2;

  LoadState _state = LoadState.initial;
  PlaceDetailsModel? _details;
  bool _isNetworkError = false;
  bool _isNotFound = false;
  bool _overviewExpanded = false;

  LoadState get state => _state;
  PlaceDetailsModel? get details => _details;
  bool get isNetworkError => _isNetworkError;
  bool get isNotFound => _isNotFound;
  bool get overviewExpanded => _overviewExpanded;

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _details = await _repository.getPlaceDetails(placeId);
      _syncReviews();
      _state = LoadState.loaded;
    } on PlacesException catch (e) {
      _isNetworkError = e.isNetwork;
      _isNotFound = e.isNotFound;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _isNotFound = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  /// Reloads after posting a review, keeping the page on screen.
  Future<void> refresh() async {
    try {
      _details = await _repository.getPlaceDetails(placeId);
      _syncReviews();
      _state = LoadState.loaded;
      notifyListeners();
    } catch (_) {
      // Keep the current page.
    }
  }

  void _syncReviews() {
    final d = _details!;
    reviews.update(
      subject: ReviewSubject(
        kind: ReviewSubjectKind.place,
        id: d.place.id,
        name: d.place.name,
        subtitle: d.locationLabel,
        imageUrl: d.place.imageUrl ?? '',
      ),
      rating: d.place.rating,
      reviewCount: d.place.reviewCount,
      shares: d.ratingShares,
      reviews: d.reviews,
    );
  }

  void toggleOverview() {
    _overviewExpanded = !_overviewExpanded;
    notifyListeners();
  }

  @override
  void dispose() {
    reviews.dispose();
    super.dispose();
  }
}
