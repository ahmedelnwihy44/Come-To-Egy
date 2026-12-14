import '../models/hotel_model.dart';

enum HotelsErrorKind { network, server, notFound }

class HotelsException implements Exception {
  const HotelsException(this.kind, [this.message]);

  final HotelsErrorKind kind;
  final String? message;

  bool get isNetwork => kind == HotelsErrorKind.network;
  bool get isNotFound => kind == HotelsErrorKind.notFound;

  @override
  String toString() => 'HotelsException($kind, $message)';
}

/// Hotels (section 12): list, search, details, reviews. Booking itself
/// happens on Booking.com.
abstract class HotelsRepository {
  /// Hotels matching [filters], in the requested order.
  Future<List<HotelModel>> getHotels(HotelFilters filters);

  /// How many hotels [filters] would show ("Show 42 hotels").
  Future<int> countHotels(HotelFilters filters);

  /// City chips on the list (All is added by the UI).
  Future<List<String>> getCities();

  /// Popular cities on Search (95:7997).
  Future<List<String>> getPopularCities();

  Future<HotelDetailsModel> getDetails(String hotelId);

  /// Newest first.
  Future<List<String>> getRecentSearches();
  Future<void> addRecentSearch(String query);
  Future<void> removeRecentSearch(String query);
  Future<void> clearRecentSearches();

  /// Hotels the user opened lately, newest first.
  Future<List<HotelModel>> getRecentlyViewed();
  Future<void> markViewed(String hotelId);

  /// Posts the signed-in user's review and returns it as shown on the page.
  Future<HotelReview> postReview(String hotelId, ReviewDraft draft);

  /// Marks a review helpful (or takes the vote back). Returns the new count.
  Future<int> setHelpful(String reviewId, {required bool helpful});
}
