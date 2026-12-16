import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/reviews_provider.dart';
import '../widgets/reviews_section.dart';
import '../../../../core/utils/data_text.dart';

/// Ratings & reviews, all of them: place (345:11407) and hotel (351:11882).
/// "Pyramids of Giza · what visitors say", the summary card, Write a
/// review, filter chips and every review.
class AllReviewsScreen extends StatelessWidget {
  const AllReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reviews = context.read<ReviewsController>();
    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.ratingsAndReviews),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          0,
          AppSpacing.s16,
          AppSpacing.s24,
        ),
        children: [
          Text(
            tr(reviewsSubtitle(reviews.subject)),
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.s16),
          ReviewsBody(controller: reviews),
        ],
      ),
    );
  }
}
