import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/utils/external_links.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/over_image_top_bar.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/hotels_provider.dart';
import '../../../../providers/saved_places_provider.dart';
import '../../../details_screen/presentation/widgets/place_details_sections.dart';
import '../../../home/presentation/home_navigation.dart';
import '../../../home/presentation/widgets/place_cards.dart';
import '../../data/models/hotel_model.dart';
import '../widgets/hotel_details_sections.dart';
import '../../../reviews/presentation/widgets/reviews_section.dart';

/// Hotel details (Figma 83:6546): photo gallery, badges, name, address,
/// rating, About, Amenities, Nearby landmarks, Ratings & reviews and a
/// sticky "Book on Booking.com" button. No bottom nav.
class HotelDetailsScreen extends StatelessWidget {
  const HotelDetailsScreen({super.key});

  Future<void> _open(
    BuildContext context,
    Future<bool> Function() launch,
  ) async {
    final ok = await launch();
    if (!ok && context.mounted) {
      showAppSnackBar(context, AppStrings.errorOpenLink);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HotelDetailsProvider>();
    final details = provider.details;
    final saved = context.select<SavedPlacesProvider, bool>(
      (p) => p.isSaved(provider.hotelId),
    );

    final Widget body = switch (provider.state) {
      LoadState.loaded when details != null => _Content(
        details: details,
        provider: provider,
        onAddressTap: () =>
            _open(context, () => ExternalLinks.openMaps(details.mapsQuery)),
      ),
      LoadState.error => SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: AppSizes.heroTopBarHeight),
          child: provider.isNotFound
              ? const CenteredState(
                  child: StateMessage(
                    icon: AppIcons.search,
                    title: AppStrings.errorNotFoundTitle,
                    message: AppStrings.errorNotFoundBody,
                  ),
                )
              : ErrorStateView(
                  isNetworkError: provider.isNetworkError,
                  onRetry: provider.load,
                ),
        ),
      ),
      _ => const _Skeleton(),
    };

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: provider.state == LoadState.loaded
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.lightBgCanvas,
        body: Stack(
          children: [
            Positioned.fill(child: body),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: OverImageTopBar(
                isSaved: saved,
                onShare: () => showAppSnackBar(context, AppStrings.comingSoon),
                onSave: () => toggleSaved(context, provider.hotelId),
              ),
            ),
          ],
        ),
        bottomNavigationBar: details == null
            ? null
            : BookingBar(
                onBook: () => _open(
                  context,
                  () => ExternalLinks.openWebPage(details.bookingUrl),
                ),
              ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({
    required this.details,
    required this.provider,
    required this.onAddressTap,
  });

  final HotelDetailsModel details;
  final HotelDetailsProvider provider;
  final VoidCallback onAddressTap;

  @override
  Widget build(BuildContext context) {
    const sheetTop = AppSizes.hotelHero - AppSizes.heroSheetOverlap;
    final hotel = details.hotel;
    final amenities = provider.amenitiesExpanded
        ? details.amenities
        : details.amenities
              .take(HotelDetailsProvider.amenitiesPreview)
              .toList();
    final hasMoreAmenities =
        details.amenities.length > HotelDetailsProvider.amenitiesPreview;

    return SingleChildScrollView(
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: AppSizes.hotelHero,
            child: HotelGallery(photos: details.photos, title: hotel.name),
          ),
          Container(
            margin: const EdgeInsets.only(top: sheetTop),
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s16,
              AppSpacing.s20,
              AppSpacing.s16,
              AppSpacing.s32,
            ),
            decoration: const BoxDecoration(
              color: AppColors.lightBgCanvas,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppRadius.xl),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s28,
              children: [
                HotelTitleBlock(details: details, onAddressTap: onAddressTap),
                _Section(
                  header: const SectionHeader(title: AppStrings.aboutThisHotel),
                  child: OverviewCard(
                    text: details.about,
                    expanded: provider.aboutExpanded,
                    onToggle: provider.toggleAbout,
                  ),
                ),
                if (details.amenities.isNotEmpty)
                  _Section(
                    header: SectionHeader(
                      title: AppStrings.amenities,
                      action: !hasMoreAmenities
                          ? null
                          : provider.amenitiesExpanded
                          ? AppStrings.showLess
                          : AppStrings.seeAllCount(details.amenities.length),
                      onAction: hasMoreAmenities
                          ? provider.toggleAmenities
                          : null,
                    ),
                    child: AmenityGrid(items: amenities),
                  ),
                if (details.nearby.isNotEmpty)
                  _Section(
                    header: const SectionHeader(
                      title: AppStrings.nearbyLandmarks,
                    ),
                    child: NearbyCard(
                      items: details.nearby,
                      onTap: (n) => openPlaceDetails(context, n.placeId!),
                    ),
                  ),
                ReviewsSection(
                  controller: provider.reviews,
                  limit: HotelDetailsProvider.reviewsPreview,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Section header + body with a 12 dp gap.
class _Section extends StatelessWidget {
  const _Section({required this.header, required this.child});

  final Widget header;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s12,
      children: [header, child],
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: AppSizes.hotelHero, child: SkeletonBox(radius: 0)),
        Padding(
          padding: EdgeInsets.all(AppSpacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s12,
            children: [
              SizedBox(
                width: AppSizes.skeletonTextShort,
                height: AppSpacing.s20,
                child: SkeletonBox(radius: AppRadius.full),
              ),
              SizedBox(
                height: AppSpacing.s32,
                child: SkeletonBox(radius: AppRadius.sm),
              ),
              SizedBox(
                width: AppSizes.skeletonTextLong,
                height: AppSpacing.s20,
                child: SkeletonBox(radius: AppRadius.sm),
              ),
              SizedBox(
                height: AppSizes.hotelCardImage,
                child: SkeletonBox(radius: AppRadius.lg),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
