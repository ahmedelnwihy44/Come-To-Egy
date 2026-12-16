import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/rating_stars.dart';
import '../reviews_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// Review posted (hotel 85:6865, place 271:11074): success icon, thanks, a
/// preview of the review, Back to hotel / place and See my reviews.
class ReviewPostedScreen extends StatelessWidget {
  const ReviewPostedScreen({super.key, required this.args});

  final ReviewPostedArgs args;

  @override
  Widget build(BuildContext context) {
    final review = args.review;
    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s32,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: AppSpacing.s16,
                      children: [
                        Container(
                          width: AppSizes.successHalo,
                          height: AppSizes.successHalo,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: AppColors.lightBgSuccessSubtle,
                            shape: BoxShape.circle,
                          ),
                          child: const AppIcon(
                            AppIcons.circleCheck,
                            size: AppSizes.iconSuccess,
                            color: AppColors.lightIconSuccess,
                          ),
                        ),
                        Semantics(
                          header: true,
                          child: Text(
                            AppStrings.thanksForReview,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.heading24Bold.copyWith(
                              color: AppColors.lightTextPrimary,
                            ),
                          ),
                        ),
                        Text(
                          tr(
                            AppStrings.reviewIsLive(
                              review.rating,
                              args.subject.name,
                            ),
                          ),
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body14Regular.copyWith(
                            color: AppColors.lightTextSecondary,
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppSpacing.s16),
                          decoration: BoxDecoration(
                            color: AppColors.lightBgSurface,
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                            border: Border.all(
                              color: AppColors.lightBorderDefault,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: AppSpacing.s6,
                            children: [
                              Row(
                                spacing: AppSpacing.s8,
                                children: [
                                  Expanded(
                                    child: Text(
                                      tr(review.title),
                                      style: AppTextStyles.body16SemiBold
                                          .copyWith(
                                            color: AppColors.lightTextPrimary,
                                          ),
                                    ),
                                  ),
                                  RatingStars(value: review.rating),
                                ],
                              ),
                              Text(
                                tr(review.text),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.body14Regular.copyWith(
                                  color: AppColors.lightTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s16,
                AppSpacing.s16,
                AppSpacing.s16,
                AppSpacing.s16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s12,
                children: [
                  AppButton(
                    label: args.subject.isHotel
                        ? AppStrings.backToHotel
                        : AppStrings.backToPlace,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  AppButton(
                    label: AppStrings.seeMyReviews,
                    type: AppButtonType.ghost,
                    onPressed: () => Navigator.of(
                      context,
                    ).pushReplacementNamed(RoutesManager.myReviews),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
