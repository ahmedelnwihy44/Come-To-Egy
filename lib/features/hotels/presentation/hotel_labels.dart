import '../../../core/resources/images.dart';
import '../../../core/resources/strings.dart';
import '../../../core/widgets/app_badge.dart';
import '../data/models/hotel_model.dart';

/// Labels and icons for hotel enums (kept out of the models).
class HotelLabels {
  HotelLabels._();

  static String sort(HotelSort sort) => switch (sort) {
    HotelSort.recommended => AppStrings.sortRecommended,
    HotelSort.topRated => AppStrings.sortTopRated,
    HotelSort.nearestCentre => AppStrings.sortNearestCentre,
    HotelSort.mostReviewed => AppStrings.sortMostReviewed,
  };

  static String amenity(HotelAmenity amenity) => switch (amenity) {
    HotelAmenity.wifi => AppStrings.amenityWifi,
    HotelAmenity.pool => AppStrings.amenityPool,
    HotelAmenity.restaurant => AppStrings.amenityRestaurant,
    HotelAmenity.airportShuttle => AppStrings.amenityAirportShuttle,
    HotelAmenity.parking => AppStrings.amenityParking,
  };

  /// Chip icons in the filters sheet (95:8162).
  static String amenityFilterIcon(HotelAmenity amenity) => switch (amenity) {
    HotelAmenity.wifi => AppIcons.globe,
    HotelAmenity.pool => AppIcons.sun,
    HotelAmenity.restaurant => AppIcons.utensils,
    HotelAmenity.airportShuttle => AppIcons.plane,
    HotelAmenity.parking => AppIcons.car,
  };

  static String amenityIcon(AmenityIcon icon) => switch (icon) {
    AmenityIcon.wifi => AppIcons.globe,
    AmenityIcon.pool => AppIcons.sun,
    AmenityIcon.restaurant => AppIcons.utensils,
    AmenityIcon.plane => AppIcons.plane,
    AmenityIcon.car => AppIcons.car,
    AmenityIcon.card => AppIcons.creditCard,
  };

  static String location(HotelLocationTag tag) => switch (tag) {
    HotelLocationTag.nileView => AppStrings.locationNileView,
    HotelLocationTag.nearLandmarks => AppStrings.locationNearLandmarks,
    HotelLocationTag.beachfront => AppStrings.locationBeachfront,
    HotelLocationTag.cityCentre => AppStrings.locationCityCentre,
  };

  static String travelType(TravelType type) => switch (type) {
    TravelType.solo => AppStrings.travelSolo,
    TravelType.couple => AppStrings.travelCouple,
    TravelType.family => AppStrings.travelFamily,
    TravelType.friends => AppStrings.travelFriends,
    TravelType.business => AppStrings.travelBusiness,
  };

  static AppBadgeType badge(HotelBadgeTone tone) => switch (tone) {
    HotelBadgeTone.accent => AppBadgeType.accent,
    HotelBadgeTone.neutral => AppBadgeType.neutral,
    HotelBadgeTone.success => AppBadgeType.success,
  };

  /// Word for an average guest score ("4.7 Excellent").
  static String scoreWord(double rating) => switch (rating) {
    >= 4.5 => AppStrings.ratingExcellent,
    >= 4.0 => AppStrings.ratingVeryGood,
    >= 3.5 => AppStrings.ratingGood,
    >= 2.5 => AppStrings.ratingFair,
    _ => AppStrings.ratingPoor,
  };

  /// Word under the stars on Write a review ("Very good" for 4).
  static String starsWord(int stars) => switch (stars) {
    5 => AppStrings.ratingExcellent,
    4 => AppStrings.ratingVeryGood,
    3 => AppStrings.ratingGood,
    2 => AppStrings.ratingFair,
    1 => AppStrings.ratingPoor,
    _ => AppStrings.tapToRate,
  };
}
