import 'package:flutter/material.dart';

import '../../models/review.dart';
import '../../resources/colors.dart';
import '../../resources/dimens.dart';
import '../../resources/images.dart';
import '../../resources/strings.dart';
import '../../resources/text_styles.dart';
import '../../utils/formatters.dart';
import '../app_badge.dart';
import '../app_icon.dart';
import '../photo_viewer.dart';
import '../place_image.dart';
import '../rating_stars.dart';
import 'review_labels.dart';
import '../../utils/data_text.dart';

/// Review card (hotel 83:6786, place 270:10771): initials avatar, name,
/// "Country · Couple · Nov 2026", stars, title, text, photos, "Helpful (24)"
/// and, for places, a Report link.
class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.review,
    required this.index,
    required this.helpfulCount,
    required this.isHelpful,
    required this.onHelpful,
    this.onReport,
    this.onPhotoTap,
  });

  final Review review;

  /// Position in the list; picks the avatar colours like the design.
  final int index;
  final int helpfulCount;
  final bool isHelpful;
  final VoidCallback onHelpful;

  /// Shows the Report link (places, 270:10857).
  final VoidCallback? onReport;

  /// Opens a photo; the default is the full-screen photo viewer.
  final ValueChanged<int>? onPhotoTap;

  static const List<(Color, Color)> _avatarColors = [
    (AppColors.lightBgBrandSubtle, AppColors.lightTextBrand),
    (AppColors.lightBgAccentSubtle, AppColors.lightTextAccent),
    (AppColors.lightBgSuccessSubtle, AppColors.lightTextSuccess),
  ];

  @override
  Widget build(BuildContext context) {
    final (avatarBg, avatarFg) = _avatarColors[index % _avatarColors.length];
    final meta = AppStrings.reviewMeta(
      review.country,
      ReviewLabels.travelType(review.travelType),
      Formatters.monthYear(review.date),
    );

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s10,
        children: [
          Row(
            spacing: AppSpacing.s10,
            children: [
              Container(
                width: AppSizes.avatar,
                height: AppSizes.avatar,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: avatarBg,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  tr(review.initials),
                  style: AppTextStyles.body14SemiBold.copyWith(color: avatarFg),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: AppSpacing.s6,
                      children: [
                        Flexible(
                          child: Text(
                            tr(review.authorName),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.body14SemiBold.copyWith(
                              color: AppColors.lightTextPrimary,
                            ),
                          ),
                        ),
                        if (review.isMine)
                          AppBadge(
                            label: AppStrings.yourReviewTag,
                            type: AppBadgeType.accent,
                          ),
                      ],
                    ),
                    Text(
                      tr(meta),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              RatingStars(value: review.rating),
            ],
          ),
          Text(
            tr(review.title),
            style: AppTextStyles.body16SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
          Text(
            tr(review.text),
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
          if (review.photos.isNotEmpty)
            Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                for (var i = 0; i < review.photos.length; i++)
                  Semantics(
                    button: true,
                    label: AppStrings.photoXofY(i + 1, review.photos.length),
                    excludeSemantics: true,
                    child: GestureDetector(
                      onTap: () => onPhotoTap != null
                          ? onPhotoTap!(i)
                          : showPhotoViewer(
                              context,
                              sources: review.photos,
                              initialIndex: i,
                              title: review.title,
                            ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadius.thumb),
                        child: SizedBox.square(
                          dimension: AppSizes.reviewPhoto,
                          child: PlaceImage(review.photos[i]),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          Row(
            children: [
              Semantics(
                button: true,
                selected: isHelpful,
                label:
                    '${AppStrings.markHelpful}, '
                    '${AppStrings.helpfulCount(helpfulCount)}',
                excludeSemantics: true,
                child: InkWell(
                  onTap: onHelpful,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.s4,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppSpacing.s6,
                      children: [
                        AppIcon(
                          isHelpful ? AppIcons.heartFilled : AppIcons.heart,
                          size: AppSizes.iconSm,
                          color: isHelpful
                              ? AppColors.lightIconError
                              : AppColors.lightIconSecondary,
                        ),
                        Text(
                          tr(AppStrings.helpfulCount(helpfulCount)),
                          style: AppTextStyles.caption12SemiBold.copyWith(
                            color: AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const Spacer(),
              if (onReport != null)
                Semantics(
                  button: true,
                  label: AppStrings.reportReview,
                  excludeSemantics: true,
                  child: InkWell(
                    onTap: onReport,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.s4,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: AppSpacing.s4,
                        children: [
                          const AppIcon(
                            AppIcons.flag,
                            size: AppSizes.iconXs,
                            color: AppColors.lightIconSecondary,
                          ),
                          Text(
                            AppStrings.report,
                            style: AppTextStyles.caption12SemiBold.copyWith(
                              color: AppColors.lightTextSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
