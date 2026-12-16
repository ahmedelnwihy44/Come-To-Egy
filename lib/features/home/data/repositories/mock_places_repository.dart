import '../../../../core/storage/app_preferences.dart';
import '../models/category_model.dart';
import '../models/home_data.dart';
import '../models/notification_model.dart';
import '../../../../core/models/review.dart';
import '../models/place_details_model.dart';
import '../models/place_filters.dart';
import '../models/place_model.dart';
import '../models/search_result_model.dart';
import 'mock_places_data.dart';
import 'places_repository.dart';
import '../../../../core/utils/data_text.dart';

/// Fake places API with network-like delays and realistic failures:
/// * searching for a query that contains "offline" fails like a lost
///   connection (handy to see the offline state by hand);
/// * an unknown place / category id fails with "not found";
/// * [failNextRequests] makes the next N calls fail with a network error.
/// Every response is round-tripped through JSON like a real one.
class MockPlacesRepository implements PlacesRepository {
  MockPlacesRepository({
    this.delay = const Duration(milliseconds: 700),
    this.failNextRequests = 0,
    DateTime Function()? clock,
    Set<String> savedIds = const {},
    AppPreferences? prefs,
  }) : _clock = clock ?? DateTime.now,
       _prefs = prefs,
       _savedIds = {...prefs?.savedPlaceIds ?? savedIds};

  /// Keeps the saved (heart) places on the device across launches.
  final AppPreferences? _prefs;

  static const int topRatedCount = 5;
  static const int mostSearchedCount = 5;
  static const int relatedCount = 3;
  static const String offlineQuery = 'offline';

  final Duration delay;
  int failNextRequests;
  final DateTime Function() _clock;

  final Set<String> _savedIds;
  final Set<String> _readNotificationIds = {};
  final Map<String, List<Review>> _postedReviews = {};
  final Map<String, int> _helpful = {};
  int _reviewCounter = 0;

  /// Related places page size (345:11550).
  static const int relatedPageCount = 6;

  /// Most searched page size (220:10481).
  static const int mostSearchedPageCount = 10;

  /// The signed-in user, as a review author (mock).
  static const String authorName = 'Sara A.';
  static const String authorCountry = 'Canada';
  List<NotificationModel>? _notifications;

  List<PlaceModel> get _places => MockPlacesData.places;
  List<CategoryModel> get _categories => MockPlacesData.categories;

  Future<void> _request() async {
    await Future<void>.delayed(delay);
    if (failNextRequests > 0) {
      failNextRequests--;
      throw const PlacesException(PlacesErrorKind.network);
    }
  }

  CategoryModel? _categoryById(String id) {
    for (final c in _categories) {
      if (c.id == id) return c;
    }
    return null;
  }

  PlaceModel? _placeById(String id) {
    for (final p in _places) {
      if (p.id == id) return p;
    }
    return null;
  }

  static PlaceModel _copyPlace(PlaceModel p) => PlaceModel.fromJson(p.toJson());
  static CategoryModel _copyCategory(CategoryModel c) =>
      CategoryModel.fromJson(c.toJson());

  static int _byPopularity(PlaceModel a, PlaceModel b) =>
      b.searchCount.compareTo(a.searchCount);

  static int _byRating(PlaceModel a, PlaceModel b) {
    final byRating = b.rating.compareTo(a.rating);
    return byRating != 0 ? byRating : b.reviewCount.compareTo(a.reviewCount);
  }

  @override
  Future<HomeData> getHomeData() async {
    await _request();
    final data = HomeData(
      topRated: ([..._places]..sort(_byRating)).take(topRatedCount).toList(),
      categories: MockPlacesData.homeCategoryIds
          .map((id) => _categoryById(id)!)
          .toList(),
      mostSearched: ([
        ..._places,
      ]..sort(_byPopularity)).take(mostSearchedCount).toList(),
    );
    return HomeData.fromJson(data.toJson());
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    await _request();
    return _categories.map(_copyCategory).toList();
  }

  @override
  Future<CategoryModel> getCategory(String categoryId) async {
    await _request();
    final category = _categoryById(categoryId);
    if (category == null) throw const PlacesException(PlacesErrorKind.notFound);
    return _copyCategory(category);
  }

  @override
  Future<List<PlaceModel>> getPlacesByCategory(
    String categoryId, {
    String? city,
  }) async {
    await _request();
    if (_categoryById(categoryId) == null) {
      throw const PlacesException(PlacesErrorKind.notFound);
    }
    return _places
        .where(
          (p) =>
              p.categoryIds.contains(categoryId) &&
              (city == null || p.city == city),
        )
        .map(_copyPlace)
        .toList();
  }

  @override
  Future<SearchResultModel> search(String query) async {
    await _request();
    final q = searchQuery(query);
    if (q.contains(offlineQuery)) {
      throw const PlacesException(PlacesErrorKind.network);
    }
    if (q.isEmpty) return const SearchResultModel(categories: [], places: []);

    final places =
        _places
            .where(
              (p) =>
                  searchText(p.name).contains(q) ||
                  searchText(p.area).contains(q) ||
                  searchText(p.city).contains(q),
            )
            .toList()
          ..sort(_byPopularity);

    final matches = <CategoryMatch>[];
    for (final c in _categories) {
      final byName =
          searchText(c.name).contains(q) ||
          searchText(c.title).contains(q) ||
          searchText(c.shortName).contains(q);
      final count = places.where((p) => p.categoryIds.contains(c.id)).length;
      if (byName || count > 0) {
        matches.add(
          CategoryMatch(category: c, matchCount: count, byName: byName),
        );
      }
    }
    // Categories named like the query first, then by number of matches.
    matches.sort((a, b) {
      if (a.byName != b.byName) return a.byName ? -1 : 1;
      return b.matchCount.compareTo(a.matchCount);
    });

    final result = SearchResultModel(categories: matches, places: places);
    return SearchResultModel.fromJson(result.toJson());
  }

  @override
  Future<FilterOptions> getFilterOptions() async {
    await _request();
    final options = FilterOptions(
      categories: MockPlacesData.filterCategoryIds
          .map((id) => _categoryById(id)!)
          .toList(),
      cities: MockPlacesData.filterCities,
      ratings: MockPlacesData.filterRatings,
    );
    return FilterOptions.fromJson(options.toJson());
  }

  List<PlaceModel> _filter(PlaceFilters filters) {
    final result = _places.where(filters.matches).toList();
    switch (filters.sort) {
      case PlaceSort.topRated:
        result.sort(_byRating);
      case PlaceSort.mostSearched:
        result.sort(_byPopularity);
      // No location in the mock: "Nearest to me" keeps the recommended order.
      case PlaceSort.recommended:
      case PlaceSort.nearest:
        break;
    }
    return result;
  }

  @override
  Future<List<PlaceModel>> filterPlaces(PlaceFilters filters) async {
    await _request();
    return _filter(filters).map(_copyPlace).toList();
  }

  @override
  Future<int> countPlaces(PlaceFilters filters) async {
    await _request();
    return _filter(filters).length;
  }

  @override
  Future<PlaceDetailsModel> getPlaceDetails(String placeId) async {
    await _request();
    final place = _placeById(placeId);
    if (place == null) throw const PlacesException(PlacesErrorKind.notFound);

    final extras = MockPlacesData.detailsExtras[placeId];
    final category = _categoryById(place.mainCategoryId);
    final List<RelatedPlace> related;
    if (extras != null) {
      related = extras.related
          .map(
            (r) => RelatedPlace(
              place: _placeById(r.placeId)!,
              tag: r.tag,
              priceLabel: r.priceLabel,
            ),
          )
          .toList();
    } else {
      related = _places
          .where(
            (p) =>
                p.id != placeId && p.categoryIds.contains(place.mainCategoryId),
          )
          .take(relatedCount)
          .map((p) => RelatedPlace(place: p, tag: p.area))
          .toList();
    }

    final details = PlaceDetailsModel(
      place: place,
      categoryBadge: extras?.categoryBadge ?? category?.name ?? '',
      eraBadge: extras?.eraBadge,
      locationLabel: extras?.locationLabel ?? place.area,
      mapsQuery: '${place.name}, ${place.city}, Egypt',
      ticketsUrl:
          MockPlacesData.ticketedCategories.contains(place.mainCategoryId)
          ? MockPlacesData.ticketsUrl
          : null,
      facts: extras?.facts ?? const [],
      overview: extras?.overview ?? category?.description,
      timeline: extras?.timeline ?? const [],
      related: related,
      ratingShares: MockPlaceReviews.shares(placeId, place.rating),
      reviews: [
        ...?_postedReviews[placeId],
        for (final r in MockPlaceReviews.reviews(placeId))
          _helpful.containsKey(r.id)
              ? Review.fromJson({
                  ...r.toJson(),
                  'helpful_count': _helpful[r.id],
                })
              : r,
      ],
    );
    return PlaceDetailsModel.fromJson(details.toJson());
  }

  @override
  Future<List<PlaceModel>> getRelatedPlaces(String placeId) async {
    await _request();
    final place = _placeById(placeId);
    if (place == null) throw const PlacesException(PlacesErrorKind.notFound);
    final ids = <String>{
      for (final r
          in MockPlacesData.detailsExtras[placeId]?.related ??
              const <RelatedRef>[])
        r.placeId,
      // Same city first, then the same category, best rated first.
      for (final p in [..._places]..sort(_byRating))
        if (p.city == place.city) p.id,
      for (final p in [..._places]..sort(_byRating))
        if (p.categoryIds.contains(place.mainCategoryId)) p.id,
    }..remove(placeId);
    return [
      for (final id in ids.take(relatedPageCount)) _copyPlace(_placeById(id)!),
    ];
  }

  @override
  Future<List<PlaceModel>> getMostSearched(SearchPeriod period) async {
    await _request();
    // Mock: the same order for every period, with bigger totals.
    final factor = switch (period) {
      SearchPeriod.week => 1,
      SearchPeriod.month => 4,
      SearchPeriod.allTime => 48,
    };
    final sorted = [..._places]..sort(_byPopularity);
    return [
      for (final p in sorted.take(mostSearchedPageCount))
        PlaceModel.fromJson({
          ...p.toJson(),
          'search_count': p.searchCount * factor,
        }),
    ];
  }

  @override
  Future<Review> postPlaceReview(String placeId, ReviewDraft draft) async {
    await _request();
    if (_placeById(placeId) == null) {
      throw const PlacesException(PlacesErrorKind.notFound);
    }
    final review = Review(
      id: 'my_place_review_${++_reviewCounter}',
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
    (_postedReviews[placeId] ??= []).insert(0, review);
    return Review.fromJson(review.toJson());
  }

  @override
  Future<int> setPlaceReviewHelpful(
    String reviewId, {
    required bool helpful,
  }) async {
    await _request();
    var current = _helpful[reviewId];
    if (current == null) {
      for (final p in _places) {
        for (final r in MockPlaceReviews.reviews(p.id)) {
          if (r.id == reviewId) current = r.helpfulCount;
        }
      }
    }
    final next = ((current ?? 0) + (helpful ? 1 : -1)).clamp(0, 1 << 30);
    _helpful[reviewId] = next;
    return next;
  }

  List<NotificationModel> get _notificationList =>
      _notifications ??= MockPlacesData.notifications(_clock());

  @override
  Future<List<NotificationModel>> getNotifications() async {
    await _request();
    return _notificationList
        .map(
          (n) => _readNotificationIds.contains(n.id)
              ? n.copyWith(isRead: true)
              : n,
        )
        .map((n) => NotificationModel.fromJson(n.toJson()))
        .toList();
  }

  @override
  Future<void> markNotificationRead(String id) async {
    await _request();
    _readNotificationIds.add(id);
  }

  @override
  Future<void> markAllNotificationsRead() async {
    await _request();
    _readNotificationIds.addAll(_notificationList.map((n) => n.id));
  }

  @override
  Future<Set<String>> getSavedIds() async {
    await _request();
    return {..._savedIds};
  }

  @override
  Future<void> setSaved(String id, {required bool saved}) async {
    await _request();
    saved ? _savedIds.add(id) : _savedIds.remove(id);
    await _prefs?.setSavedPlaceIds(_savedIds);
  }
}
