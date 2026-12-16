import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import '../utils/formatters.dart';
import 'app_icon.dart';
import '../utils/data_text.dart';

/// Rating Summary: filled star (icon/rating) + "4.9" + "(48.2k reviews)".
/// [showReviewsWord] false gives the short "(31.5k)" used on vertical cards.
class RatingSummary extends StatelessWidget {
  const RatingSummary({
    super.key,
    required this.rating,
    required this.reviewCount,
    this.showReviewsWord = true,
  });

  final double rating;
  final int reviewCount;
  final bool showReviewsWord;

  @override
  Widget build(BuildContext context) {
    final count = Formatters.compactCount(reviewCount);
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s4,
      children: [
        const AppIcon(
          AppIcons.starFilled,
          size: AppSizes.iconSm,
          color: AppColors.lightIconRating,
        ),
        Text(
          Formatters.rating(rating),
          style: AppTextStyles.body14SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Flexible(
          child: Text(
            tr(
              showReviewsWord
                  ? AppStrings.reviewsCount(count)
                  : AppStrings.countInBrackets(count),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption12Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
