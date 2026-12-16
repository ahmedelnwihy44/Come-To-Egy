import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/hotels/data/models/hotel_model.dart';
import '../features/hotels/data/repositories/hotels_repository.dart';
import '../features/reviews/data/repositories/reports_repository.dart';
import 'reviews_provider.dart';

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

/// Hotel details (83:6546).
class HotelDetailsProvider extends ChangeNotifier {
  HotelDetailsProvider(
    this._repository,
    this.hotelId, {
    required ReportsRepository reports,
  }) {
    reviews = ReviewsController(
      reports: reports,
      sendHelpful: (id, helpful) =>
          _repository.setHelpful(id, helpful: helpful),
      reload: refresh,
    );
  }

  final HotelsRepository _repository;
  final String hotelId;

  /// Ratings & reviews, shared with All reviews (351:11882).
  late final ReviewsController reviews;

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

  LoadState get state => _state;
  HotelDetailsModel? get details => _details;
  bool get isNetworkError => _isNetworkError;
  bool get isNotFound => _isNotFound;
  bool get aboutExpanded => _aboutExpanded;
  bool get amenitiesExpanded => _amenitiesExpanded;
  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _details = await _repository.getDetails(hotelId);
      _syncReviews();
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
      _syncReviews();
      _state = LoadState.loaded;
      notifyListeners();
    } catch (_) {
      // Keep the current page.
    }
  }

  void _syncReviews() {
    final d = _details!;
    final hotel = d.hotel;
    reviews.update(
      subject: ReviewSubject(
        kind: ReviewSubjectKind.hotel,
        id: hotel.id,
        name: hotel.name,
        subtitle: hotel.area == hotel.city
            ? hotel.city
            : '${hotel.area} · ${hotel.city}',
        imageUrl: hotel.imageUrl,
      ),
      rating: hotel.rating,
      reviewCount: hotel.reviewCount,
      shares: d.ratingShares,
      reviews: d.reviews,
    );
  }

  @override
  void dispose() {
    reviews.dispose();
    super.dispose();
  }

  void toggleAbout() {
    _aboutExpanded = !_aboutExpanded;
    notifyListeners();
  }

  void toggleAmenities() {
    _amenitiesExpanded = !_amenitiesExpanded;
    notifyListeners();
  }
}
