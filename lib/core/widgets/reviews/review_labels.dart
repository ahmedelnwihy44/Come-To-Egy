import '../../models/review.dart';
import '../../resources/images.dart';
import '../../resources/strings.dart';

/// Labels and icons for the review enums (kept out of the models).
class ReviewLabels {
  ReviewLabels._();

  static String travelType(TravelType type) => switch (type) {
    TravelType.solo => AppStrings.travelSolo,
    TravelType.couple => AppStrings.travelCouple,
    TravelType.family => AppStrings.travelFamily,
    TravelType.friends => AppStrings.travelFriends,
    TravelType.business => AppStrings.travelBusiness,
  };

  static String filter(ReviewFilter filter) => switch (filter) {
    ReviewFilter.all => AppStrings.all,
    ReviewFilter.withPhotos => AppStrings.filterWithPhotos,
    ReviewFilter.couples => AppStrings.filterCouples,
    ReviewFilter.families => AppStrings.filterFamilies,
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

/// One option in a report sheet: icon, title and a line under it.
class ReportOption<T> {
  const ReportOption(this.value, this.icon, this.title, this.body);

  final T value;
  final String icon;
  final String title;
  final String body;
}

class ReportOptions {
  ReportOptions._();

  /// Report this review (272:10861).
  static const List<ReportOption<ReviewReportReason>> review = [
    ReportOption(
      ReviewReportReason.offensive,
      AppIcons.triangleAlert,
      AppStrings.reasonOffensive,
      AppStrings.reasonOffensiveBody,
    ),
    ReportOption(
      ReviewReportReason.spam,
      AppIcons.ban,
      AppStrings.reasonSpamReview,
      AppStrings.reasonSpamReviewBody,
    ),
    ReportOption(
      ReviewReportReason.wrongPhoto,
      AppIcons.image,
      AppStrings.reasonWrongPhoto,
      AppStrings.reasonWrongPhotoBody,
    ),
    ReportOption(
      ReviewReportReason.other,
      AppIcons.messageSquare,
      AppStrings.reasonOther,
      AppStrings.reasonOtherBody,
    ),
  ];

  /// Report this photo (272:11152).
  static const List<ReportOption<PhotoReportReason>> photo = [
    ReportOption(
      PhotoReportReason.notThisPlace,
      AppIcons.mapPin,
      AppStrings.reasonNotThisPlace,
      AppStrings.reasonNotThisPlaceBody,
    ),
    ReportOption(
      PhotoReportReason.inappropriate,
      AppIcons.triangleAlert,
      AppStrings.reasonInappropriate,
      AppStrings.reasonInappropriateBody,
    ),
    ReportOption(
      PhotoReportReason.spam,
      AppIcons.ban,
      AppStrings.reasonSpamPhoto,
      AppStrings.reasonSpamPhotoBody,
    ),
    ReportOption(
      PhotoReportReason.other,
      AppIcons.messageSquare,
      AppStrings.reasonOther,
      AppStrings.reasonOtherBody,
    ),
  ];
}
