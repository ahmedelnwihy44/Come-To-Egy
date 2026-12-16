import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/segmented_tab.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/profile_provider.dart';
import '../../../../providers/saved_places_provider.dart';
import '../../../home/presentation/home_navigation.dart';
import '../../../hotels/presentation/hotels_navigation.dart';
import '../../../hotels/presentation/widgets/hotel_card.dart';
import '../../../../core/utils/data_text.dart';

/// Saved (Figma 88:7142): Places / Hotels tabs, city chips and cards with
/// a bookmark to remove. Bottom nav visible.
class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<SavedPlacesProvider>().ensureLoaded();
    });
  }

  /// Removes right away with Undo.
  Future<void> _remove(String id) async {
    final saved = context.read<SavedPlacesProvider>();
    final ok = await saved.toggle(id);
    if (!mounted) return;
    if (!ok) {
      showAppSnackBar(context, AppStrings.errorGeneric);
      return;
    }
    showAppSnackBar(
      context,
      AppStrings.removedFromSaved,
      actionLabel: AppStrings.undo,
      onAction: () {
        if (!saved.isSaved(id)) saved.toggle(id);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SavedProvider>();
    final ids = context.watch<SavedPlacesProvider>().ids;
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.s24;

    final Widget content = switch (provider.state) {
      LoadState.error => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.loaded || LoadState.empty => _List(
        provider: provider,
        ids: ids,
        bottom: bottom,
        onRemove: _remove,
      ),
      _ => const _Skeleton(),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.savedTitle),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s16,
              AppSpacing.s8,
              AppSpacing.s16,
              0,
            ),
            child: SegmentedTab(
              labels: [
                AppStrings.savedPlacesTab(provider.places(ids).length),
                AppStrings.savedHotelsTab(provider.hotels(ids).length),
              ],
              selectedIndex: provider.tab.index,
              onChanged: (i) => provider.setTab(SavedTab.values[i]),
            ),
          ),
          Expanded(child: content),
        ],
      ),
    );
  }
}

class _List extends StatelessWidget {
  const _List({
    required this.provider,
    required this.ids,
    required this.bottom,
    required this.onRemove,
  });

  final SavedProvider provider;
  final Set<String> ids;
  final double bottom;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final isPlaces = provider.tab == SavedTab.places;
    final cities = provider.cities(ids);
    final cards = isPlaces
        ? [
            for (final p in provider.visiblePlaces(ids))
              _SavedCard(
                key: ValueKey(p.id),
                imageUrl: p.imageUrl,
                title: p.name,
                meta: AppStrings.placeMeta(p.city, provider.categoryName(p)),
                rating: p.rating,
                reviewCount: p.reviewCount,
                onTap: () => openPlaceDetails(context, p.id),
                onRemove: () => onRemove(p.id),
              ),
          ]
        : [
            for (final h in provider.visibleHotels(ids))
              _SavedCard(
                key: ValueKey(h.id),
                imageUrl: h.imageUrl,
                title: h.name,
                meta: h.area == h.city ? h.city : '${h.area} · ${h.city}',
                rating: h.rating,
                reviewCount: h.reviewCount,
                onTap: () => openHotelDetails(context, h.id),
                onRemove: () => onRemove(h.id),
              ),
          ];

    if (cities.isEmpty) {
      return CenteredState(
        child: StateMessage(
          icon: AppIcons.bookmark,
          title: isPlaces
              ? AppStrings.savedPlacesEmptyTitle
              : AppStrings.savedHotelsEmptyTitle,
          message: isPlaces
              ? AppStrings.savedPlacesEmptyBody
              : AppStrings.savedHotelsEmptyBody,
        ),
      );
    }

    return ListView(
      padding: EdgeInsets.only(top: AppSpacing.s16, bottom: bottom),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Row(
            spacing: AppSpacing.s8,
            children: [
              AppChip(
                label: AppStrings.all,
                selected: provider.city == null,
                onTap: () => provider.setCity(null),
              ),
              for (final c in cities)
                AppChip(
                  label: c,
                  selected: provider.city == c,
                  onTap: () => provider.setCity(c),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Column(spacing: AppSpacing.s12, children: cards),
        ),
      ],
    );
  }
}

/// Image, name, "Luxor · Temples", rating and a bookmark (88:7163).
class _SavedCard extends StatelessWidget {
  const _SavedCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.meta,
    required this.rating,
    required this.reviewCount,
    required this.onTap,
    required this.onRemove,
  });

  final String? imageUrl;
  final String title;
  final String meta;
  final double rating;
  final int reviewCount;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lightBgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: const BorderSide(color: AppColors.lightBorderDefault),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s10),
          child: Row(
            spacing: AppSpacing.s12,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: SizedBox.square(
                  dimension: AppSizes.savedThumb,
                  child: PlaceImage(imageUrl),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(title),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      tr(meta),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextTertiary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    HotelRating(rating: rating, reviewCount: reviewCount),
                  ],
                ),
              ),
              Semantics(
                button: true,
                label: AppStrings.removeFromSaved,
                excludeSemantics: true,
                child: InkResponse(
                  onTap: onRemove,
                  radius: AppSizes.minTouchTarget / 2,
                  child: SizedBox.square(
                    dimension: AppSizes.minTouchTarget,
                    child: Center(
                      child: Container(
                        width: AppSizes.iconButton,
                        height: AppSizes.iconButton,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColors.lightBgBrandSubtle,
                          shape: BoxShape.circle,
                        ),
                        child: const AppIcon(
                          AppIcons.bookmarkFilled,
                          size: AppSizes.iconMd,
                          color: AppColors.lightIconBrand,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.s16),
      children: [
        for (var i = 0; i < 4; i++)
          const Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.s12),
            child: SizedBox(
              height: AppSizes.savedThumb + AppSpacing.s20,
              child: SkeletonBox(radius: AppRadius.lg),
            ),
          ),
      ],
    );
  }
}
