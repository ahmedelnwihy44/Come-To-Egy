import '../../../../core/models/review.dart';
import '../models/category_model.dart';
import '../models/home_data.dart';
import '../models/notification_model.dart';
import '../models/place_details_model.dart';
import '../models/place_filters.dart';
import '../models/place_model.dart';
import '../models/search_result_model.dart';

/// Period chips on Most searched (220:10481).
enum SearchPeriod { week, month, allTime }

/// Why a places request failed.
enum PlacesErrorKind { network, notFound, server }

class PlacesException implements Exception {
  const PlacesException(this.kind);

  final PlacesErrorKind kind;

  bool get isNetwork => kind == PlacesErrorKind.network;
  bool get isNotFound => kind == PlacesErrorKind.notFound;

  @override
  String toString() => 'PlacesException(${kind.name})';
}

/// Places, categories, search and notifications for the Home tab and every
/// screen it opens. Throws [PlacesException] on failure.
abstract class PlacesRepository {
  Future<HomeData> getHomeData();

  Future<List<CategoryModel>> getCategories();

  Future<CategoryModel> getCategory(String categoryId);

  /// Places in a category; [city] null = all cities.
  Future<List<PlaceModel>> getPlacesByCategory(
    String categoryId, {
    String? city,
  });

  Future<SearchResultModel> search(String query);

  Future<FilterOptions> getFilterOptions();

  /// Places that pass [filters], sorted by [PlaceFilters.sort].
  Future<List<PlaceModel>> filterPlaces(PlaceFilters filters);

  Future<int> countPlaces(PlaceFilters filters);

  Future<PlaceDetailsModel> getPlaceDetails(String placeId);

  /// Related places (345:11550): places near [placeId] and similar spots.
  Future<List<PlaceModel>> getRelatedPlaces(String placeId);

  /// Most searched (220:10481): the top places for [period], most searched
  /// first; each place's searchCount is for that period.
  Future<List<PlaceModel>> getMostSearched(SearchPeriod period);

  /// Posts the signed-in user's review of a place (271:10909).
  Future<Review> postPlaceReview(String placeId, ReviewDraft draft);

  /// Marks a place review helpful (or takes the vote back). Returns the new
  /// count.
  Future<int> setPlaceReviewHelpful(String reviewId, {required bool helpful});

  Future<List<NotificationModel>> getNotifications();

  Future<void> markNotificationRead(String id);

  Future<void> markAllNotificationsRead();

  /// Ids of saved (hearted) places and categories.
  Future<Set<String>> getSavedIds();

  Future<void> setSaved(String id, {required bool saved});
}
