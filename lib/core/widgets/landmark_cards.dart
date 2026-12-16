import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import '../utils/formatters.dart';
import 'app_badge.dart';
import 'app_icon.dart';
import 'app_top_bar.dart';
import 'place_image.dart';
import 'rating_summary.dart';
import '../utils/data_text.dart';

/// Card data, so the cards don't depend on a feature's model.
class LandmarkCardData {
  const LandmarkCardData({
    required this.name,
    required this.location,
    required this.rating,
    required this.reviewCount,
    this.imageUrl,
    this.searchCount = 0,
    this.statusLabel,
  });

  final String name;

  /// City (compact card) or area (list / vertical cards).
  final String location;
  final double rating;
  final int reviewCount;
  final String? imageUrl;
  final int searchCount;
  final String? statusLabel;
}

/// "★ 4.9 · 12.4k searches" (Most searched rows, 220:10481).
class _SearchesRow extends StatelessWidget {
  const _SearchesRow({required this.data});

  final LandmarkCardData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s4,
      children: [
        const AppIcon(
          AppIcons.starFilled,
          size: AppSizes.iconSm,
          color: AppColors.lightIconRating,
        ),
        Text(
          Formatters.rating(data.rating),
          style: AppTextStyles.body14SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Flexible(
          child: Text(
            tr(
              AppStrings.searchesCount(
                Formatters.compactCount(data.searchCount),
              ),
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

/// Heart toggle: filled icon/error heart when saved.
class _Heart extends StatelessWidget {
  const _Heart({required this.saved, required this.size, required this.color});

  final bool saved;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => AppIcon(
    saved ? AppIcons.heartFilled : AppIcons.heart,
    size: size,
    color: saved ? AppColors.lightIconError : color,
  );
}

/// Landmark Card Compact (Figma 109:11831): 150 wide, for the Most searched
/// rail. Photo with a 32 dp heart button, name, pin + city,
/// star + score + "· 12.4k searches".
class LandmarkCardCompact extends StatelessWidget {
  const LandmarkCardCompact({
    super.key,
    required this.data,
    required this.onTap,
    required this.isSaved,
    required this.onSaveTap,
  });

  final LandmarkCardData data;
  final VoidCallback onTap;
  final bool isSaved;
  final VoidCallback onSaveTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.compactCardWidth,
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
        boxShadow: AppShadows.sm,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s8,
              AppSpacing.s8,
              AppSpacing.s8,
              AppSpacing.s12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s8,
              children: [
                SizedBox(
                  height: AppSizes.compactCardImage,
                  child: Stack(
                    children: [
                      PlaceImage(
                        data.imageUrl,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      PositionedDirectional(
                        top: AppSpacing.s8,
                        end: AppSpacing.s8,
                        child: Semantics(
                          button: true,
                          selected: isSaved,
                          label: AppStrings.save,
                          child: Material(
                            color: AppColors.lightBgSurface,
                            shape: const CircleBorder(),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: onSaveTap,
                              child: SizedBox.square(
                                dimension: AppSizes.saveButton,
                                child: Center(
                                  child: _Heart(
                                    saved: isSaved,
                                    size: AppSizes.iconSave,
                                    color: AppColors.lightIconPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.s2,
                    children: [
                      Text(
                        tr(data.name),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.body16SemiBold.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                      _IconText(
                        icon: AppIcons.mapPin,
                        iconSize: AppSizes.iconXs,
                        text: data.location,
                      ),
                      Row(
                        spacing: AppSpacing.s4,
                        children: [
                          const AppIcon(
                            AppIcons.starFilled,
                            size: AppSizes.iconXs,
                            color: AppColors.lightIconRating,
                          ),
                          Text(
                            Formatters.rating(data.rating),
                            style: AppTextStyles.caption12SemiBold.copyWith(
                              color: AppColors.lightTextPrimary,
                            ),
                          ),
                          Flexible(
                            child: Text(
                              tr(
                                AppStrings.searchesCount(
                                  Formatters.compactCount(data.searchCount),
                                ),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.caption12Regular.copyWith(
                                color: AppColors.lightTextTertiary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Landmark Card, Horizontal (search results, category lists): 88 dp photo,
/// name + heart, pin + area, rating summary + status badge.
class LandmarkCardHorizontal extends StatelessWidget {
  const LandmarkCardHorizontal({
    super.key,
    required this.data,
    required this.onTap,
    required this.isSaved,
    required this.onSaveTap,
    this.showSearches = false,
  });

  final LandmarkCardData data;
  final VoidCallback onTap;
  final bool isSaved;
  final VoidCallback onSaveTap;

  /// Most searched (220:10481): "★ 4.9 · 12.4k searches" instead of the
  /// review count and status badge.
  final bool showSearches;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.sm,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s12),
            child: Row(
              spacing: AppSpacing.s12,
              children: [
                SizedBox.square(
                  dimension: AppSizes.landmarkThumb,
                  child: PlaceImage(
                    data.imageUrl,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.s4,
                    children: [
                      Row(
                        spacing: AppSpacing.s8,
                        children: [
                          Expanded(
                            child: Text(
                              tr(data.name),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.body16SemiBold.copyWith(
                                color: AppColors.lightTextPrimary,
                              ),
                            ),
                          ),
                          Semantics(
                            button: true,
                            selected: isSaved,
                            label: AppStrings.save,
                            child: InkResponse(
                              onTap: onSaveTap,
                              radius: AppSizes.iconMd,
                              child: _Heart(
                                saved: isSaved,
                                size: AppSizes.iconMd,
                                color: AppColors.lightIconSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      _IconText(
                        icon: AppIcons.mapPin,
                        iconSize: AppSizes.iconSm,
                        text: data.location,
                      ),
                      if (showSearches)
                        _SearchesRow(data: data)
                      else
                        Row(
                          spacing: AppSpacing.s8,
                          children: [
                            Flexible(
                              child: RatingSummary(
                                rating: data.rating,
                                reviewCount: data.reviewCount,
                              ),
                            ),
                            if (data.statusLabel != null)
                              AppBadge(
                                label: data.statusLabel!,
                                type: AppBadgeType.success,
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Landmark Card, Vertical (Related places, 126:9827): 280 wide, 160 dp photo
/// with a brand tag and bookmark button, name, pin + area, rating + price.
class LandmarkCardVertical extends StatelessWidget {
  const LandmarkCardVertical({
    super.key,
    required this.data,
    required this.tag,
    required this.onTap,
    required this.isSaved,
    required this.onSaveTap,
    this.priceLabel,
  });

  final LandmarkCardData data;
  final String tag;
  final String? priceLabel;
  final VoidCallback onTap;
  final bool isSaved;
  final VoidCallback onSaveTap;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(AppRadius.lg));
    return Container(
      width: AppSizes.relatedCardWidth,
      decoration: const BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: radius,
        boxShadow: AppShadows.md,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: AppSizes.relatedCardImage,
                child: Stack(
                  children: [
                    PlaceImage(
                      data.imageUrl,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(AppRadius.lg),
                      ),
                    ),
                    PositionedDirectional(
                      top: AppSpacing.s12,
                      start: AppSpacing.s12,
                      child: AppBadge(label: tag, type: AppBadgeType.brand),
                    ),
                    PositionedDirectional(
                      top: AppSpacing.s12,
                      end: AppSpacing.s12,
                      child: AppIconButton(
                        icon: AppIcons.bookmark,
                        semanticLabel: AppStrings.save,
                        iconColor: isSaved
                            ? AppColors.lightIconBrand
                            : AppColors.lightIconPrimary,
                        onPressed: onSaveTap,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s8,
                  children: [
                    Text(
                      tr(data.name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    _IconText(
                      icon: AppIcons.mapPin,
                      iconSize: AppSizes.iconSm,
                      text: data.location,
                    ),
                    Row(
                      spacing: AppSpacing.s8,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: RatingSummary(
                              rating: data.rating,
                              reviewCount: data.reviewCount,
                              showReviewsWord: false,
                            ),
                          ),
                        ),
                        if (priceLabel != null)
                          Text(
                            tr(priceLabel!),
                            style: AppTextStyles.body14SemiBold.copyWith(
                              color: AppColors.lightTextBrand,
                            ),
                          ),
                      ],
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

/// Icon + Caption/12 secondary text (location rows).
class _IconText extends StatelessWidget {
  const _IconText({
    required this.icon,
    required this.iconSize,
    required this.text,
  });

  final String icon;
  final double iconSize;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s4,
      children: [
        AppIcon(icon, size: iconSize, color: AppColors.lightIconSecondary),
        Expanded(
          child: Text(
            tr(text),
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
