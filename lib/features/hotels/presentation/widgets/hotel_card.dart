import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../providers/saved_places_provider.dart';
import '../../../home/presentation/widgets/place_cards.dart';
import '../../data/models/hotel_model.dart';
import '../hotel_labels.dart';
import '../../../../core/utils/data_text.dart';

/// Hotel Card (Figma 82:6389): photo with badge and heart, name + rating,
/// location, tags, divider and "View details".
class HotelCard extends StatelessWidget {
  const HotelCard({super.key, required this.hotel, required this.onTap});

  final HotelModel hotel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final saved = context.select<SavedPlacesProvider, bool>(
      (p) => p.isSaved(hotel.id),
    );
    final badge = hotel.badge;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.sm,
      ),
      child: Material(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: AppSizes.hotelCardImage,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PlaceImage(hotel.imageUrl),
                    if (badge != null)
                      PositionedDirectional(
                        top: AppSpacing.s12,
                        start: AppSpacing.s12,
                        child: AppBadge(
                          label: badge.label,
                          type: HotelLabels.badge(badge.tone),
                        ),
                      ),
                    PositionedDirectional(
                      top: AppSpacing.s12,
                      end: AppSpacing.s12,
                      child: AppIconButton(
                        icon: saved ? AppIcons.heartFilled : AppIcons.heart,
                        semanticLabel: AppStrings.save,
                        iconColor: saved
                            ? AppColors.lightIconError
                            : AppColors.lightIconPrimary,
                        onPressed: () => toggleSaved(context, hotel.id),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s14,
                  AppSpacing.s12,
                  AppSpacing.s14,
                  AppSpacing.s14,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.s6,
                  children: [
                    Row(
                      spacing: AppSpacing.s8,
                      children: [
                        Expanded(
                          child: Text(
                            tr(hotel.name),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.body16SemiBold.copyWith(
                              color: AppColors.lightTextPrimary,
                            ),
                          ),
                        ),
                        HotelRating(
                          rating: hotel.rating,
                          reviewCount: hotel.reviewCount,
                        ),
                      ],
                    ),
                    Row(
                      spacing: AppSpacing.s4,
                      children: [
                        const AppIcon(
                          AppIcons.mapPin,
                          size: AppSizes.iconTag,
                          color: AppColors.lightIconSecondary,
                        ),
                        Expanded(
                          child: Text(
                            tr(hotel.locationLine),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.caption12Regular.copyWith(
                              color: AppColors.lightTextSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: AppSpacing.s6,
                      runSpacing: AppSpacing.s6,
                      children: [for (final t in hotel.tags) HotelTag(t)],
                    ),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.lightBorderDefault,
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: AppSpacing.s2,
                        children: [
                          Text(
                            AppStrings.viewDetails,
                            style: AppTextStyles.body14SemiBold.copyWith(
                              color: AppColors.lightTextBrand,
                            ),
                          ),
                          const AppIcon(
                            AppIcons.chevronRight,
                            size: AppSizes.iconSm,
                            color: AppColors.lightIconBrand,
                            mirrorInRtl: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Star + "4.7" + "(312)" on a Hotel Card.
class HotelRating extends StatelessWidget {
  const HotelRating({
    super.key,
    required this.rating,
    required this.reviewCount,
  });

  final double rating;
  final int reviewCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s3,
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
              AppStrings.countInBrackets(Formatters.compactCount(reviewCount)),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption12Regular.copyWith(
              color: AppColors.lightTextTertiary,
            ),
          ),
        ),
      ],
    );
  }
}

/// Grey pill tag ("5-star", "Nile view").
class HotelTag extends StatelessWidget {
  const HotelTag(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.lightBgSubtle,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s8,
          vertical: AppSpacing.s2,
        ),
        child: Text(
          tr(label),
          style: AppTextStyles.caption12Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
      ),
    );
  }
}

/// Loading placeholder shaped like a Hotel Card.
class HotelCardSkeleton extends StatelessWidget {
  const HotelCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.sm,
      ),
      clipBehavior: Clip.antiAlias,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: AppSizes.hotelCardImage,
            child: SkeletonBox(radius: 0),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.s14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s8,
              children: [
                SizedBox(
                  width: AppSizes.skeletonTextLong,
                  height: AppSpacing.s20,
                  child: SkeletonBox(radius: AppRadius.sm),
                ),
                SizedBox(
                  width: AppSizes.skeletonTextShort,
                  height: AppSpacing.s14,
                  child: SkeletonBox(radius: AppRadius.sm),
                ),
                SizedBox(
                  width: AppSizes.skeletonTextShort,
                  height: AppSpacing.s20,
                  child: SkeletonBox(radius: AppRadius.full),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
