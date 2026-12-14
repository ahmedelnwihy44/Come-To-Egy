import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/photo_viewer.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/rating_stars.dart';
import '../../data/models/hotel_model.dart';
import '../hotel_labels.dart';

/// Review card (83:6786): initials avatar, name, "Country · Couple · Nov
/// 2026", stars, title, text, photos and "Helpful (24)".
class HotelReviewCard extends StatelessWidget {
  const HotelReviewCard({
    super.key,
    required this.review,
    required this.index,
    required this.helpfulCount,
    required this.isHelpful,
    required this.onHelpful,
  });

  final HotelReview review;

  /// Position in the list; picks the avatar colours like the design.
  final int index;
  final int helpfulCount;
  final bool isHelpful;
  final VoidCallback onHelpful;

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
      HotelLabels.travelType(review.travelType),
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
                  review.initials,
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
                            review.authorName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.body14SemiBold.copyWith(
                              color: AppColors.lightTextPrimary,
                            ),
                          ),
                        ),
                        if (review.isMine)
                          const AppBadge(
                            label: AppStrings.yourReviewTag,
                            type: AppBadgeType.accent,
                          ),
                      ],
                    ),
                    Text(
                      meta,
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
            review.title,
            style: AppTextStyles.body16SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
          Text(
            review.text,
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
                      onTap: () => showPhotoViewer(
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
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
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
                      AppStrings.helpfulCount(helpfulCount),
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
    );
  }
}
