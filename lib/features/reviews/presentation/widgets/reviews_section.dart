import 'package:flutter/material.dart';

import '../../../../core/models/review.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/reviews/rating_breakdown_card.dart';
import '../../../../core/widgets/reviews/report_sheets.dart';
import '../../../../core/widgets/reviews/review_card.dart';
import '../../../../core/widgets/reviews/review_filter_chips.dart';
import '../../../../core/widgets/reviews/review_labels.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/reviews_provider.dart';
import '../reviews_navigation.dart';

/// Opens Write a review and reloads the page once the review is posted.
Future<void> writeReview(BuildContext context, ReviewsController c) async {
  final posted = await openWriteReview(context, c.subject);
  if (posted) await c.reload();
}

/// Report this review (272:10861), then Thanks for reporting.
Future<void> reportReview(
  BuildContext context,
  ReviewsController c,
  Review review,
) => showReportSheet<ReviewReportReason>(
  context,
  title: AppStrings.reportReview,
  body: AppStrings.reportReviewBody,
  options: ReportOptions.review,
  onSubmit: (reason) => c.reportReview(review, reason),
);

/// Summary card, Write a review, filter chips and review cards (270:10731).
/// Details pages pass [limit] (the first few reviews); All reviews shows
/// every one.
class ReviewsBody extends StatelessWidget {
  const ReviewsBody({super.key, required this.controller, this.limit});

  final ReviewsController controller;
  final int? limit;

  Future<void> _helpful(BuildContext context, Review review) async {
    final ok = await controller.toggleHelpful(review);
    if (!ok && context.mounted) {
      showAppSnackBar(context, AppStrings.errorGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final c = controller;
        final isPlace = !c.subject.isHotel;
        final reviews = limit == null ? c.filtered : c.preview(limit!);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s12,
          children: [
            RatingSummaryCard(
              rating: c.rating,
              reviewCount: c.reviewCount,
              shares: c.shares,
            ),
            AppButton(
              label: AppStrings.writeReview,
              type: AppButtonType.secondary,
              leadingIcon: AppIcons.pencil,
              onPressed: () => writeReview(context, c),
            ),
            if (c.hasReviews)
              ReviewFilterChips(selected: c.filter, onChanged: c.setFilter),
            if (!c.hasReviews)
              StateMessage(
                icon: AppIcons.star,
                title: AppStrings.noReviewsTitle,
                message: AppStrings.noReviewsBody(hotel: c.subject.isHotel),
              )
            else if (reviews.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
                child: Text(
                  AppStrings.noReviewsInFilter,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body14Regular.copyWith(
                    color: AppColors.lightTextTertiary,
                  ),
                ),
              ),
            for (var i = 0; i < reviews.length; i++)
              ReviewCard(
                review: reviews[i],
                index: i,
                helpfulCount: c.helpfulCount(reviews[i]),
                isHelpful: c.isHelpful(reviews[i].id),
                onHelpful: () => _helpful(context, reviews[i]),
                // Places: report reviews and open photos on Visitor photo
                // (272:11124). Hotels keep the plain photo viewer.
                onReport: isPlace
                    ? () => reportReview(context, c, reviews[i])
                    : null,
                onPhotoTap: isPlace
                    ? (index) => openVisitorPhoto(
                        context,
                        reviews: c,
                        review: reviews[i],
                        index: index,
                      )
                    : null,
              ),
          ],
        );
      },
    );
  }
}

/// "Ratings & reviews · See all" and [ReviewsBody] on a details page.
class ReviewsSection extends StatelessWidget {
  const ReviewsSection({
    super.key,
    required this.controller,
    required this.limit,
  });

  final ReviewsController controller;
  final int limit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s12,
      children: [
        ListenableBuilder(
          listenable: controller,
          builder: (context, _) => SectionHeader(
            title: AppStrings.ratingsAndReviews,
            action: controller.hasReviews ? AppStrings.seeAll : null,
            onAction: controller.hasReviews
                ? () => openAllReviews(context, controller)
                : null,
          ),
        ),
        ReviewsBody(controller: controller, limit: limit),
      ],
    );
  }
}

/// Label used by All reviews' subtitle.
String reviewsSubtitle(ReviewSubject subject) => subject.isHotel
    ? AppStrings.whatGuestsSay(subject.name)
    : AppStrings.whatVisitorsSay(subject.name);
