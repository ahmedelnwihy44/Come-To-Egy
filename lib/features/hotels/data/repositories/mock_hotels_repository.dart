import '../../../../core/storage/app_preferences.dart';
import '../models/hotel_model.dart';
import 'hotels_repository.dart';
import 'mock_hotels_data.dart';

/// In-memory [HotelsRepository] over [MockHotelsData]. Every answer goes
/// through JSON, like a real response would.
///
/// With [prefs], recent searches and recently viewed hotels are kept on the
/// device across launches.
class MockHotelsRepository implements HotelsRepository {
  MockHotelsRepository({
    this.delay = const Duration(milliseconds: 300),
    this.failNextRequests = 0,
    DateTime Function()? clock,
    this.authorName = 'Sara A.',
    this.authorCountry = 'Egypt',
    AppPreferences? prefs,
  }) : _clock = clock ?? DateTime.now,
       _prefs = prefs,
       _recent = [
         ...prefs?.hotelRecentSearches ?? MockHotelsData.recentSearches,
       ],
       _viewed = [
         ...prefs?.hotelRecentlyViewed ?? MockHotelsData.recentlyViewed,
       ];

  final AppPreferences? _prefs;

  final Duration delay;
  final DateTime Function() _clock;

  /// Name and country shown on the user's own reviews.
  final String authorName;
  final String authorCountry;

  /// Fails the next n requests with a network error.
  int failNextRequests;

  final List<String> _recent;
  final List<String> _viewed;

  Future<void> _saveRecent() async =>
      _prefs?.setHotelRecentSearches(List.of(_recent));

  /// Reviews the user posted, per hotel, newest first.
  final Map<String, List<Review>> _posted = {};
  final Map<String, int> _helpful = {};
  int _counter = 0;

  Future<void> _request() async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (failNextRequests > 0) {
      failNextRequests--;
      throw const HotelsException(HotelsErrorKind.network);
    }
  }

  HotelModel _copy(HotelModel h) => HotelModel.fromJson(h.toJson());

  /// The hotel with the user's posted reviews counted in.
  HotelModel _withPosted(HotelModel h) {
    final posted = _posted[h.id] ?? const [];
    if (posted.isEmpty) return h;
    final total =
        h.rating * h.reviewCount + posted.fold(0, (s, r) => s + r.rating);
    final count = h.reviewCount + posted.length;
    return h.copyWith(
      rating: double.parse((total / count).toStringAsFixed(1)),
      reviewCount: count,
    );
  }

  List<HotelModel> _matching(HotelFilters filters) => [
    for (final h in MockHotelsData.hotels)
      if (filters.matches(h)) _withPosted(h),
  ];

  @override
  Future<List<HotelModel>> getHotels(HotelFilters filters) async {
    await _request();
    final list = _matching(filters);
    int byRank(HotelModel a, HotelModel b) =>
        a.recommendedRank.compareTo(b.recommendedRank);
    list.sort(
      (a, b) => switch (filters.sort) {
        HotelSort.recommended => byRank(a, b),
        HotelSort.topRated => b.rating.compareTo(a.rating),
        HotelSort.nearestCentre => a.distanceToCentreKm.compareTo(
          b.distanceToCentreKm,
        ),
        HotelSort.mostReviewed => b.reviewCount.compareTo(a.reviewCount),
      },
    );
    return [for (final h in list) _copy(h)];
  }

  @override
  Future<int> countHotels(HotelFilters filters) async {
    await _request();
    return _matching(filters).length;
  }

  @override
  Future<List<String>> getCities() async {
    await _request();
    return [...MockHotelsData.cities];
  }

  @override
  Future<List<String>> getPopularCities() async {
    await _request();
    return [...MockHotelsData.popularCities];
  }

  @override
  Future<HotelDetailsModel> getDetails(String hotelId) async {
    await _request();
    if (!MockHotelsData.hotels.any((h) => h.id == hotelId)) {
      throw const HotelsException(HotelsErrorKind.notFound);
    }
    final base = MockHotelsData.details(hotelId);
    final posted = _posted[hotelId] ?? const [];
    final reviews = [
      ...posted,
      for (final r in base.reviews)
        Review(
          id: r.id,
          authorName: r.authorName,
          country: r.country,
          travelType: r.travelType,
          date: r.date,
          rating: r.rating,
          title: r.title,
          text: r.text,
          photos: r.photos,
          helpfulCount: _helpful[r.id] ?? r.helpfulCount,
        ),
    ];
    final details = HotelDetailsModel(
      hotel: _withPosted(base.hotel),
      photos: base.photos,
      address: base.address,
      about: base.about,
      amenities: base.amenities,
      nearby: base.nearby,
      ratingShares: base.ratingShares,
      reviews: reviews,
      bookingUrl: base.bookingUrl,
      highlightTag: base.highlightTag,
    );
    return HotelDetailsModel.fromJson(details.toJson());
  }

  @override
  Future<List<String>> getRecentSearches() async {
    await _request();
    return [..._recent];
  }

  @override
  Future<void> addRecentSearch(String query) async {
    final q = query.trim();
    if (q.isEmpty) return;
    _recent
      ..removeWhere((r) => r.toLowerCase() == q.toLowerCase())
      ..insert(0, q);
    if (_recent.length > 10) _recent.removeRange(10, _recent.length);
    await _saveRecent();
  }

  @override
  Future<void> removeRecentSearch(String query) async {
    await _request();
    _recent.remove(query);
    await _saveRecent();
  }

  @override
  Future<void> clearRecentSearches() async {
    await _request();
    _recent.clear();
    await _saveRecent();
  }

  @override
  Future<List<HotelModel>> getRecentlyViewed() async {
    await _request();
    return [
      for (final id in _viewed) _copy(_withPosted(MockHotelsData.hotel(id))),
    ];
  }

  @override
  Future<void> markViewed(String hotelId) async {
    _viewed
      ..remove(hotelId)
      ..insert(0, hotelId);
    if (_viewed.length > 6) _viewed.removeRange(6, _viewed.length);
    await _prefs?.setHotelRecentlyViewed(List.of(_viewed));
  }

  @override
  Future<Review> postReview(String hotelId, ReviewDraft draft) async {
    await _request();
    final review = Review(
      id: 'mine_${++_counter}',
      authorName: authorName,
      country: authorCountry,
      travelType: draft.travelType,
      date: _clock(),
      rating: draft.rating,
      title: draft.title.trim(),
      text: draft.text.trim(),
      photos: draft.photos,
      isMine: true,
    );
    (_posted[hotelId] ??= []).insert(0, review);
    return Review.fromJson(review.toJson());
  }

  @override
  Future<int> setHelpful(String reviewId, {required bool helpful}) async {
    await _request();
    var current = _helpful[reviewId];
    if (current == null) {
      for (final h in MockHotelsData.hotels) {
        for (final r in MockHotelsData.details(h.id).reviews) {
          if (r.id == reviewId) current = r.helpfulCount;
        }
      }
    }
    final next = ((current ?? 0) + (helpful ? 1 : -1)).clamp(0, 1 << 30);
    _helpful[reviewId] = next;
    return next;
  }
}
