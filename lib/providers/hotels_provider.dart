import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../core/services/photo_picker.dart';
import '../features/hotels/data/models/hotel_model.dart';
import '../features/hotels/data/repositories/hotels_repository.dart';

bool _isNetwork(Object e) => e is HotelsException && e.isNetwork;

/// Hotels tab, List (82:6389): city chips, search query, sheet filters.
class HotelsListProvider extends ChangeNotifier {
  HotelsListProvider(this._repository);

  final HotelsRepository _repository;

  LoadState _state = LoadState.initial;
  List<HotelModel> _hotels = const [];
  List<String> _cities = const [];
  HotelFilters _filters = const HotelFilters();
  bool _isNetworkError = false;
  int _request = 0;

  LoadState get state => _state;
  List<HotelModel> get hotels => _hotels;
  List<String> get cities => _cities;
  HotelFilters get filters => _filters;
  bool get isNetworkError => _isNetworkError;

  Future<void> ensureLoaded() async {
    if (_state == LoadState.initial) await load();
  }

  Future<void> load() async {
    final request = ++_request;
    _state = LoadState.loading;
    notifyListeners();
    try {
      if (_cities.isEmpty) _cities = await _repository.getCities();
      final hotels = await _repository.getHotels(_filters);
      if (request != _request) return;
      _hotels = hotels;
      _state = hotels.isEmpty ? LoadState.empty : LoadState.loaded;
    } catch (e) {
      if (request != _request) return;
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    notifyListeners();
  }

  Future<void> setCity(String? city) {
    if (city == _filters.city) return Future.value();
    _filters = _filters.copyWith(city: () => city);
    return load();
  }

  Future<void> setQuery(String query) {
    _filters = _filters.copyWith(query: query.trim());
    return load();
  }

  Future<void> clearQuery() => setQuery('');

  Future<void> applyFilters(HotelFilters filters) {
    _filters = filters;
    return load();
  }

  /// Empty-state action: keeps the city, drops search and sheet filters.
  Future<void> clearFilters() {
    _filters = HotelFilters(city: _filters.city, sort: _filters.sort);
    return load();
  }
}

/// Hotels Search (95:7997): recent searches, popular cities, recently viewed.
class HotelSearchProvider extends ChangeNotifier {
  HotelSearchProvider(this._repository);

  final HotelsRepository _repository;

  LoadState _state = LoadState.initial;
  List<String> _recent = const [];
  List<String> _popular = const [];
  List<HotelModel> _viewed = const [];
  bool _isNetworkError = false;

  LoadState get state => _state;
  List<String> get recent => _recent;
  List<String> get popularCities => _popular;
  List<HotelModel> get recentlyViewed => _viewed;
  bool get isNetworkError => _isNetworkError;

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      final results = await Future.wait([
        _repository.getRecentSearches(),
        _repository.getPopularCities(),
        _repository.getRecentlyViewed(),
      ]);
      _recent = results[0] as List<String>;
      _popular = results[1] as List<String>;
      _viewed = results[2] as List<HotelModel>;
      _state = LoadState.loaded;
    } catch (e) {
      _isNetworkError = _isNetwork(e);
      _state = LoadState.error;
    }
    notifyListeners();
  }

  /// Saves [query] as a recent search (shown first next time).
  Future<void> submit(String query) => _repository.addRecentSearch(query);

  /// Removes one recent search right away; puts it back if that fails.
  Future<bool> remove(String query) async {
    final before = _recent;
    _recent = [..._recent]..remove(query);
    notifyListeners();
    try {
      await _repository.removeRecentSearch(query);
      return true;
    } catch (_) {
      _recent = before;
      notifyListeners();
      return false;
    }
  }

  Future<bool> clearAll() async {
    final before = _recent;
    _recent = const [];
    notifyListeners();
    try {
      await _repository.clearRecentSearches();
      return true;
    } catch (_) {
      _recent = before;
      notifyListeners();
      return false;
    }
  }
}

/// Filters sheet (95:8162): live "Show 42 hotels" count.
class HotelFiltersProvider extends ChangeNotifier {
  HotelFiltersProvider(this._repository, {required HotelFilters initial})
    : _filters = initial {
    _recount();
  }

  final HotelsRepository _repository;

  HotelFilters _filters;
  int? _count;
  bool _isCounting = false;
  int _request = 0;
  bool _disposed = false;

  HotelFilters get filters => _filters;
  int? get count => _count;
  bool get isCounting => _isCounting;

  /// Nothing to show for 0 hotels; wait for the first count.
  bool get canApply => _count != null && _count! > 0;

  void _update(HotelFilters filters) {
    _filters = filters;
    notifyListeners();
    _recount();
  }

  Future<void> _recount() async {
    final request = ++_request;
    _isCounting = true;
    notifyListeners();
    try {
      final count = await _repository.countHotels(_filters);
      if (_disposed || request != _request) return;
      _count = count;
    } catch (_) {
      if (_disposed || request != _request) return;
      _count = null;
    }
    _isCounting = false;
    notifyListeners();
  }

  void retryCount() => _recount();

  void setSort(HotelSort sort) => _update(_filters.copyWith(sort: sort));

  /// null = Any.
  void toggleStars(int? stars) {
    if (stars == null) return _update(_filters.copyWith(stars: const {}));
    final next = {..._filters.stars};
    next.contains(stars) ? next.remove(stars) : next.add(stars);
    _update(_filters.copyWith(stars: next));
  }

  void setMinRating(double? rating) =>
      _update(_filters.copyWith(minRating: () => rating));

  void toggleAmenity(HotelAmenity amenity) {
    final next = {..._filters.amenities};
    next.contains(amenity) ? next.remove(amenity) : next.add(amenity);
    _update(_filters.copyWith(amenities: next));
  }

  void toggleLocation(HotelLocationTag tag) {
    final next = {..._filters.locationTags};
    next.contains(tag) ? next.remove(tag) : next.add(tag);
    _update(_filters.copyWith(locationTags: next));
  }

  void reset() => _update(_filters.resetSheet());

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Review filter chips on Hotel details.
enum ReviewFilter { all, withPhotos, couples, families }

/// Hotel details (83:6546).
class HotelDetailsProvider extends ChangeNotifier {
  HotelDetailsProvider(this._repository, this.hotelId);

  final HotelsRepository _repository;
  final String hotelId;

  /// Reviews shown before "See all".
  static const int reviewsPreview = 3;

  /// Amenities shown before "See all".
  static const int amenitiesPreview = 6;

  LoadState _state = LoadState.initial;
  HotelDetailsModel? _details;
  bool _isNetworkError = false;
  bool _isNotFound = false;
  bool _aboutExpanded = false;
  bool _amenitiesExpanded = false;
  bool _allReviews = false;
  ReviewFilter _reviewFilter = ReviewFilter.all;
  final Set<String> _helpful = {};
  final Map<String, int> _helpfulCounts = {};

  LoadState get state => _state;
  HotelDetailsModel? get details => _details;
  bool get isNetworkError => _isNetworkError;
  bool get isNotFound => _isNotFound;
  bool get aboutExpanded => _aboutExpanded;
  bool get amenitiesExpanded => _amenitiesExpanded;
  bool get showAllReviews => _allReviews;
  ReviewFilter get reviewFilter => _reviewFilter;

  bool isHelpful(String reviewId) => _helpful.contains(reviewId);

  int helpfulCount(HotelReview review) =>
      _helpfulCounts[review.id] ?? review.helpfulCount;

  List<HotelReview> get filteredReviews {
    final all = _details?.reviews ?? const <HotelReview>[];
    return [
      for (final r in all)
        if (switch (_reviewFilter) {
          ReviewFilter.all => true,
          ReviewFilter.withPhotos => r.photos.isNotEmpty,
          ReviewFilter.couples => r.travelType == TravelType.couple,
          ReviewFilter.families => r.travelType == TravelType.family,
        })
          r,
    ];
  }

  List<HotelReview> get visibleReviews {
    final list = filteredReviews;
    return _allReviews || list.length <= reviewsPreview
        ? list
        : list.sublist(0, reviewsPreview);
  }

  bool get hasMoreReviews =>
      !_allReviews && filteredReviews.length > reviewsPreview;

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _details = await _repository.getDetails(hotelId);
      _state = LoadState.loaded;
      _repository.markViewed(hotelId).ignore();
    } on HotelsException catch (e) {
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
      _details = await _repository.getDetails(hotelId);
      _helpfulCounts.clear();
      _state = LoadState.loaded;
      notifyListeners();
    } catch (_) {
      // Keep the current page.
    }
  }

  void toggleAbout() {
    _aboutExpanded = !_aboutExpanded;
    notifyListeners();
  }

  void toggleAmenities() {
    _amenitiesExpanded = !_amenitiesExpanded;
    notifyListeners();
  }

  void toggleAllReviews() {
    _allReviews = !_allReviews;
    notifyListeners();
  }

  void setReviewFilter(ReviewFilter filter) {
    _reviewFilter = filter;
    notifyListeners();
  }

  /// Flips "Helpful" right away; reverts and returns false if it fails.
  Future<bool> toggleHelpful(HotelReview review) async {
    final helpful = !_helpful.contains(review.id);
    final before = helpfulCount(review);
    helpful ? _helpful.add(review.id) : _helpful.remove(review.id);
    _helpfulCounts[review.id] = before + (helpful ? 1 : -1);
    notifyListeners();
    try {
      _helpfulCounts[review.id] = await _repository.setHelpful(
        review.id,
        helpful: helpful,
      );
      notifyListeners();
      return true;
    } catch (_) {
      helpful ? _helpful.remove(review.id) : _helpful.add(review.id);
      _helpfulCounts[review.id] = before;
      notifyListeners();
      return false;
    }
  }
}

/// Write a review (85:6694).
class WriteReviewProvider extends ChangeNotifier {
  WriteReviewProvider(this._repository, this._picker, this.hotel);

  final HotelsRepository _repository;
  final PhotoPicker _picker;
  final HotelModel hotel;

  static const int maxTextLength = 500;
  static const int maxTitleLength = 80;
  static const int maxPhotos = 10;

  /// Detail rating rows, in Figma order.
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
  Future<HotelReview?> post() async {
    if (!canPost) return null;
    _isPosting = true;
    notifyListeners();
    try {
      return await _repository.postReview(
        hotel.id,
        ReviewDraft(
          rating: _rating,
          detailRatings: Map.of(_detailRatings),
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
