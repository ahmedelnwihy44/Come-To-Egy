import 'package:flutter/material.dart';

import '../../../core/models/review.dart';
import '../../../core/routes/routes_manager.dart';
import '../../../providers/reviews_provider.dart';

class WriteReviewArgs {
  const WriteReviewArgs(this.subject);

  final ReviewSubject subject;
}

class ReviewPostedArgs {
  const ReviewPostedArgs({required this.subject, required this.review});

  final ReviewSubject subject;
  final Review review;
}

/// All reviews (345:11407 / 351:11882) share the details page's reviews.
class AllReviewsArgs {
  const AllReviewsArgs(this.reviews);

  final ReviewsController reviews;
}

/// Visitor photo (272:11124): the photos of one review.
class VisitorPhotoArgs {
  const VisitorPhotoArgs({
    required this.reviews,
    required this.review,
    required this.initialIndex,
  });

  final ReviewsController reviews;
  final Review review;
  final int initialIndex;
}

/// Completes with true once the review was posted. Hides the bottom nav.
Future<bool> openWriteReview(
  BuildContext context,
  ReviewSubject subject,
) async {
  final result = await Navigator.of(
    context,
    rootNavigator: true,
  ).pushNamed(RoutesManager.writeReview, arguments: WriteReviewArgs(subject));
  return result == true;
}

Future<void> openAllReviews(BuildContext context, ReviewsController reviews) =>
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed(RoutesManager.allReviews, arguments: AllReviewsArgs(reviews));

Future<void> openVisitorPhoto(
  BuildContext context, {
  required ReviewsController reviews,
  required Review review,
  required int index,
}) => Navigator.of(context, rootNavigator: true).pushNamed(
  RoutesManager.visitorPhoto,
  arguments: VisitorPhotoArgs(
    reviews: reviews,
    review: review,
    initialIndex: index,
  ),
);
