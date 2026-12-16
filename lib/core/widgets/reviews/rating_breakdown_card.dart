import 'package:flutter/material.dart';

import '../../resources/colors.dart';
import '../../resources/dimens.dart';
import '../../resources/strings.dart';
import '../../resources/text_styles.dart';
import '../../utils/formatters.dart';
import '../rating_stars.dart';
import '../../utils/data_text.dart';

/// "4.7 ★★★★☆ 312 reviews" next to the 5→1 distribution bars.
class RatingSummaryCard extends StatelessWidget {
  const RatingSummaryCard({
    super.key,
    required this.rating,
    required this.reviewCount,
    required this.shares,
  });

  final double rating;
  final int reviewCount;

  /// Percent per star, 5 first.
  final List<int> shares;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: Row(
        spacing: AppSpacing.s16,
        children: [
          Column(
            spacing: AppSpacing.s4,
            children: [
              Text(
                Formatters.rating(rating),
                style: AppTextStyles.display32Bold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              RatingStars(value: rating.floor()),
              Text(
                tr(AppStrings.reviewsTotal(reviewCount)),
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
            ],
          ),
          Expanded(
            child: Column(
              spacing: AppSpacing.s6,
              children: [
                for (var i = 0; i < shares.length; i++)
                  _ShareBar(stars: 5 - i, percent: shares[i]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShareBar extends StatelessWidget {
  const _ShareBar({required this.stars, required this.percent});

  final int stars;
  final int percent;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          '${AppStrings.starsOutOfFive(stars)}: '
          '${AppStrings.percent(percent)}',
      excludeSemantics: true,
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          Text(
            tr('$stars'),
            style: AppTextStyles.caption12SemiBold.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.full),
              child: SizedBox(
                height: AppSizes.ratingBar,
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: ColoredBox(color: AppColors.lightBgSubtle),
                    ),
                    FractionallySizedBox(
                      alignment: AlignmentDirectional.centerStart,
                      widthFactor: (percent / 100).clamp(0.0, 1.0),
                      heightFactor: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.lightBgAccent,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            width: AppSizes.ratingShareWidth,
            child: Text(
              tr(AppStrings.percent(percent)),
              textAlign: TextAlign.end,
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
