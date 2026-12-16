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
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/place_details_provider.dart';
import '../../../../providers/saved_places_provider.dart';
import '../../../home/data/models/place_details_model.dart';
import '../../../home/presentation/home_navigation.dart';
import '../../../home/presentation/widgets/place_cards.dart';
import '../../../reviews/presentation/widgets/reviews_section.dart';
import '../widgets/place_details_sections.dart';

/// Place details (Figma 126:9827; tickets unavailable 126:10063): hero photo,
/// content sheet (title block, quick facts, overview, timeline, related
/// places) and a sticky Book tickets bar. No scan header, no save card.
class PlaceDetailsScreen extends StatelessWidget {
  const PlaceDetailsScreen({super.key});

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
    final provider = context.watch<PlaceDetailsProvider>();
    final details = provider.details;
    final saved = context.select<SavedPlacesProvider, bool>(
      (p) => p.isSaved(provider.placeId),
    );

    final Widget body = switch (provider.state) {
      LoadState.loaded when details != null => PlaceDetailsContent(
        details: details,
        overviewExpanded: provider.overviewExpanded,
        onToggleOverview: provider.toggleOverview,
        onLocationTap: () =>
            _open(context, () => ExternalLinks.openMaps(details.mapsQuery)),
        reviews: ReviewsSection(
          controller: provider.reviews,
          limit: PlaceDetailsProvider.reviewsPreview,
        ),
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
      _ => const PlaceDetailsSkeleton(),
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
                onSave: () => toggleSaved(context, provider.placeId),
              ),
            ),
          ],
        ),
        bottomNavigationBar: details == null
            ? null
            : TicketsBar(
                hasTickets: details.hasTickets,
                onBook: () => _open(
                  context,
                  () => ExternalLinks.openWebPage(details.ticketsUrl!),
                ),
              ),
      ),
    );
  }
}

/// The scrolling page under the over-image top bar. Scan Result (67:5495)
/// reuses it with the user's photo, the "Recognized" pill and the save
/// card after the quick facts.
class PlaceDetailsContent extends StatelessWidget {
  const PlaceDetailsContent({
    super.key,
    required this.details,
    required this.overviewExpanded,
    required this.onToggleOverview,
    required this.onLocationTap,
    this.heroImageUrl,
    this.heroBadge,
    this.afterFacts,
    this.reviews,
  });

  final PlaceDetailsModel details;
  final bool overviewExpanded;
  final VoidCallback onToggleOverview;
  final VoidCallback onLocationTap;

  /// Replaces the place photo (the scanned photo).
  final String? heroImageUrl;

  /// Bottom-start of the hero, above the sheet.
  final Widget? heroBadge;

  /// A card between the quick facts and the overview.
  final Widget? afterFacts;

  /// Ratings & reviews (270:10731), between the timeline and related places.
  final Widget? reviews;

  @override
  Widget build(BuildContext context) {
    const sheetTop = AppSizes.placeHero - AppSizes.heroSheetOverlap;
    const side = EdgeInsets.symmetric(horizontal: AppSpacing.s16);
    final overview = details.overview;

    return SingleChildScrollView(
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: AppSizes.placeHero,
            child: Stack(
              fit: StackFit.expand,
              children: [
                PlaceImage(heroImageUrl ?? details.place.imageUrl),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0, 0.35, 0.7, 1],
                      colors: [
                        AppColors.overlayHeroTop,
                        AppColors.transparent,
                        AppColors.transparent,
                        AppColors.overlayHeroBottom,
                      ],
                    ),
                  ),
                ),
                if (heroBadge != null)
                  PositionedDirectional(
                    start: AppSpacing.s16,
                    bottom: AppSizes.heroSheetOverlap + AppSpacing.s16,
                    child: heroBadge!,
                  ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: sheetTop),
            padding: const EdgeInsets.only(
              top: AppSpacing.s20,
              bottom: AppSpacing.s48,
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
                Padding(
                  padding: side,
                  child: PlaceTitleBlock(
                    details: details,
                    onLocationTap: onLocationTap,
                  ),
                ),
                if (details.facts.isNotEmpty)
                  Padding(
                    padding: side,
                    child: QuickFacts(facts: details.facts),
                  ),
                if (afterFacts != null)
                  Padding(padding: side, child: afterFacts),
                if (overview != null && overview.isNotEmpty)
                  Padding(
                    padding: side,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSpacing.s12,
                      children: [
                        const SectionHeader(title: AppStrings.overview),
                        OverviewCard(
                          text: overview,
                          expanded: overviewExpanded,
                          onToggle: onToggleOverview,
                        ),
                      ],
                    ),
                  ),
                if (details.timeline.isNotEmpty)
                  Padding(
                    padding: side,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSpacing.s12,
                      children: [
                        const SectionHeader(title: AppStrings.timeline),
                        TimelineCard(events: details.timeline),
                      ],
                    ),
                  ),
                if (reviews != null) Padding(padding: side, child: reviews),
                if (details.related.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.s12,
                    children: [
                      Padding(
                        padding: side,
                        child: SectionHeader(
                          title: AppStrings.relatedPlaces,
                          action: AppStrings.seeAll,
                          onAction: () => openRelatedPlaces(
                            context,
                            placeId: details.place.id,
                            placeName: details.place.name,
                          ),
                        ),
                      ),
                      SizedBox(
                        // Room for the cards' md shadow below them.
                        height: AppSizes.relatedRail + AppSpacing.s16,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.s16,
                            0,
                            AppSpacing.s16,
                            AppSpacing.s16,
                          ),
                          itemCount: details.related.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(width: AppSpacing.s12),
                          itemBuilder: (_, i) =>
                              RelatedPlaceCard(related: details.related[i]),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PlaceDetailsSkeleton extends StatelessWidget {
  const PlaceDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(
          height: AppSizes.placeHero,
          child: SkeletonBox(radius: 0),
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s12,
            children: [
              const SizedBox(
                width: AppSizes.skeletonTextShort,
                height: AppSpacing.s20,
                child: SkeletonBox(radius: AppRadius.full),
              ),
              const SizedBox(
                height: AppSpacing.s32,
                child: SkeletonBox(radius: AppRadius.sm),
              ),
              const SizedBox(
                width: AppSizes.skeletonTextLong,
                height: AppSpacing.s20,
                child: SkeletonBox(radius: AppRadius.sm),
              ),
              SizedBox(
                height: AppSizes.factIconBox * 3,
                child: Row(
                  spacing: AppSpacing.s8,
                  children: List.generate(
                    3,
                    (_) => const Expanded(
                      child: SkeletonBox(radius: AppRadius.md),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
