import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/photo_viewer.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/rating_summary.dart';
import '../../data/models/hotel_model.dart';
import '../hotel_labels.dart';
import '../../../../core/utils/data_text.dart';

/// Swipeable hero gallery with the top/bottom shade and "1 / 24 photos".
class HotelGallery extends StatefulWidget {
  const HotelGallery({super.key, required this.photos, required this.title});

  final List<String> photos;
  final String title;

  @override
  State<HotelGallery> createState() => _HotelGalleryState();
}

class _HotelGalleryState extends State<HotelGallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final photos = widget.photos;
    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          itemCount: photos.length,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (context, i) => GestureDetector(
            onTap: () => showPhotoViewer(
              context,
              sources: photos,
              initialIndex: i,
              title: widget.title,
            ),
            child: PlaceImage(photos[i]),
          ),
        ),
        const IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0, 0.3, 0.75, 1],
                colors: [
                  AppColors.overlayHeroTop,
                  AppColors.transparent,
                  AppColors.transparent,
                  AppColors.overlayHotelHeroBottom,
                ],
              ),
            ),
          ),
        ),
        if (photos.isNotEmpty)
          PositionedDirectional(
            end: AppSpacing.s16,
            bottom: AppSizes.heroSheetOverlap + AppSpacing.s16,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.overlayPhotoCount,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s10,
                    vertical: AppSpacing.s4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.s6,
                    children: [
                      const AppIcon(
                        AppIcons.images,
                        size: AppSizes.iconXs,
                        color: AppColors.lightTextInverse,
                      ),
                      Text(
                        tr(AppStrings.photosCounter(_index + 1, photos.length)),
                        style: AppTextStyles.caption12SemiBold.copyWith(
                          color: AppColors.lightTextInverse,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Badges, name, Google Maps address link, rating + score word.
class HotelTitleBlock extends StatelessWidget {
  const HotelTitleBlock({
    super.key,
    required this.details,
    required this.onAddressTap,
  });

  final HotelDetailsModel details;
  final VoidCallback onAddressTap;

  @override
  Widget build(BuildContext context) {
    final hotel = details.hotel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s6,
      children: [
        Wrap(
          spacing: AppSpacing.s6,
          runSpacing: AppSpacing.s6,
          children: [
            AppBadge(
              label: AppStrings.hotelClassBadge(hotel.stars),
              type: AppBadgeType.accent,
            ),
            if (details.highlightTag != null)
              AppBadge(label: details.highlightTag!),
          ],
        ),
        Text(
          tr(hotel.name),
          style: AppTextStyles.heading24Bold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Semantics(
          link: true,
          label: AppStrings.openInMaps,
          child: InkWell(
            onTap: onAddressTap,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s4,
              children: [
                const AppIcon(
                  AppIcons.mapPin,
                  size: AppSizes.iconSm,
                  color: AppColors.lightIconBrand,
                ),
                Flexible(
                  child: Text(
                    tr(details.address),
                    style: AppTextStyles.body14Regular.copyWith(
                      color: AppColors.lightTextBrand,
                    ),
                  ),
                ),
                const AppIcon(
                  AppIcons.externalLink,
                  size: AppSizes.iconXs,
                  color: AppColors.lightIconBrand,
                ),
              ],
            ),
          ),
        ),
        Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            RatingSummary(rating: hotel.rating, reviewCount: hotel.reviewCount),
            AppBadge(
              label: HotelLabels.scoreWord(hotel.rating),
              type: AppBadgeType.success,
            ),
          ],
        ),
      ],
    );
  }
}

/// Two-column grid of amenity tiles (icon + label).
class AmenityGrid extends StatelessWidget {
  const AmenityGrid({super.key, required this.items});

  final List<HotelAmenityItem> items;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - AppSpacing.s8) / 2;
        return Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: [
            for (final item in items)
              Container(
                width: width,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s12,
                  vertical: AppSpacing.s10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.lightBgSurface,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.lightBorderDefault),
                ),
                child: Row(
                  spacing: AppSpacing.s8,
                  children: [
                    AppIcon(
                      HotelLabels.amenityIcon(item.icon),
                      size: AppSizes.iconSearchAction,
                      color: AppColors.lightIconBrand,
                    ),
                    Expanded(
                      child: Text(
                        tr(item.label),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.body14Regular.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Nearby landmarks card: thumb, name, "Tahrir · 7 min walk", distance.
class NearbyCard extends StatelessWidget {
  const NearbyCard({super.key, required this.items, required this.onTap});

  final List<NearbyLandmark> items;
  final ValueChanged<NearbyLandmark> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++)
            Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: items[i].placeId == null ? null : () => onTap(items[i]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s16,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: i == items.length - 1
                          ? null
                          : const Border(
                              bottom: BorderSide(
                                color: AppColors.lightBorderDefault,
                              ),
                            ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.s12,
                      ),
                      child: Row(
                        spacing: AppSpacing.s12,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                              AppRadius.thumb,
                            ),
                            child: SizedBox.square(
                              dimension: AppSizes.nearbyThumb,
                              child: PlaceImage(items[i].imageUrl),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tr(items[i].name),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.body14SemiBold.copyWith(
                                    color: AppColors.lightTextPrimary,
                                  ),
                                ),
                                Text(
                                  tr(items[i].line),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.caption12Regular
                                      .copyWith(
                                        color: AppColors.lightTextTertiary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            tr(AppStrings.distanceKm(items[i].distanceKm)),
                            style: AppTextStyles.caption12SemiBold.copyWith(
                              color: AppColors.lightTextBrand,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Sticky "Book on Booking.com" bar.
class BookingBar extends StatelessWidget {
  const BookingBar({super.key, required this.onBook});

  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s14,
        AppSpacing.s16,
        MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
      ),
      decoration: const BoxDecoration(
        color: AppColors.lightBgSurface,
        border: Border(top: BorderSide(color: AppColors.lightBorderDefault)),
      ),
      child: AppButton(
        label: AppStrings.bookOnBooking,
        leadingIcon: AppIcons.externalLink,
        onPressed: onBook,
      ),
    );
  }
}
