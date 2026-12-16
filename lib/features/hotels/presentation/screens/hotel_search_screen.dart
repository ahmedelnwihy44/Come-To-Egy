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
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../providers/hotels_provider.dart';
import '../../data/models/hotel_model.dart';
import '../hotels_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// Hotels Search (Figma 95:7997): focused search field, recent searches
/// (Clear all), popular cities, recently viewed. Pops with the text to
/// search for; a recently viewed hotel opens its details.
class HotelSearchScreen extends StatefulWidget {
  const HotelSearchScreen({super.key});

  @override
  State<HotelSearchScreen> createState() => _HotelSearchScreenState();
}

class _HotelSearchScreenState extends State<HotelSearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search(String text) async {
    final query = text.trim();
    if (query.isEmpty) return;
    await context.read<HotelSearchProvider>().submit(query);
    if (mounted) Navigator.of(context).pop(query);
  }

  Future<void> _remove(String query) async {
    final ok = await context.read<HotelSearchProvider>().remove(query);
    if (!ok && mounted) showAppSnackBar(context, AppStrings.errorGeneric);
  }

  Future<void> _clearAll() async {
    final ok = await context.read<HotelSearchProvider>().clearAll();
    if (!ok && mounted) showAppSnackBar(context, AppStrings.errorGeneric);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HotelSearchProvider>();

    final Widget body = switch (provider.state) {
      LoadState.loaded || LoadState.empty => ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s16,
          AppSpacing.s16,
          MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
        ),
        children: [
          _RecentSearches(
            items: provider.recent,
            onTap: _search,
            onRemove: _remove,
            onClearAll: _clearAll,
          ),
          const SizedBox(height: AppSpacing.s24),
          if (provider.popularCities.isNotEmpty) ...[
            _SectionTitle(AppStrings.popularCities),
            const SizedBox(height: AppSpacing.s12),
            Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                for (final city in provider.popularCities)
                  AppChip(
                    label: city,
                    icon: AppIcons.mapPin,
                    selected: false,
                    onTap: () => _search(city),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.s24),
          ],
          if (provider.recentlyViewed.isNotEmpty) ...[
            _SectionTitle(AppStrings.recentlyViewed),
            const SizedBox(height: AppSpacing.s12),
            _RecentlyViewed(hotels: provider.recentlyViewed),
          ],
        ],
      ),
      LoadState.error => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      _ => const Center(
        child: CircularProgressIndicator(color: AppColors.lightBgBrand),
      ),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DecoratedBox(
              decoration: const BoxDecoration(
                color: AppColors.lightBgSurface,
                border: Border(
                  bottom: BorderSide(color: AppColors.lightBorderDefault),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: AppSpacing.s8,
                ),
                child: Row(
                  spacing: AppSpacing.s8,
                  children: [
                    Semantics(
                      button: true,
                      label: MaterialLocalizations.of(
                        context,
                      ).backButtonTooltip,
                      child: InkResponse(
                        onTap: () => Navigator.of(context).maybePop(),
                        radius: AppSizes.searchBack / 2,
                        child: const SizedBox.square(
                          dimension: AppSizes.searchBack,
                          child: Center(
                            child: AppIcon(
                              AppIcons.arrowLeft,
                              size: AppSizes.iconLg,
                              color: AppColors.lightIconPrimary,
                              mirrorInRtl: true,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: AppSearchField(
                        controller: _controller,
                        hint: AppStrings.hotelSearchHint,
                        autofocus: true,
                        onChanged: (_) {},
                        onSubmitted: _search,
                        onClear: _controller.clear,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      tr(text),
      style: AppTextStyles.body16SemiBold.copyWith(
        color: AppColors.lightTextPrimary,
      ),
    );
  }
}

/// "Recent searches · Clear all" and history rows with a remove (x).
class _RecentSearches extends StatelessWidget {
  const _RecentSearches({
    required this.items,
    required this.onTap,
    required this.onRemove,
    required this.onClearAll,
  });

  final List<String> items;
  final ValueChanged<String> onTap;
  final ValueChanged<String> onRemove;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s4,
      children: [
        Row(
          children: [
            Expanded(child: _SectionTitle(AppStrings.recentSearches)),
            if (items.isNotEmpty)
              InkWell(
                onTap: onClearAll,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
                  child: Text(
                    AppStrings.clearAll,
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: AppColors.lightTextBrand,
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s8),
            child: Text(
              AppStrings.noRecentSearches,
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextTertiary,
              ),
            ),
          ),
        for (final item in items)
          InkWell(
            onTap: () => onTap(item),
            child: Row(
              spacing: AppSpacing.s12,
              children: [
                const AppIcon(
                  AppIcons.history,
                  size: AppSizes.iconMd,
                  color: AppColors.lightIconSecondary,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.s12,
                    ),
                    child: Text(
                      tr(item),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body14Regular.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                ),
                Semantics(
                  button: true,
                  label: AppStrings.removeRecentSearch(item),
                  excludeSemantics: true,
                  child: InkResponse(
                    onTap: () => onRemove(item),
                    radius: AppSizes.minTouchTarget / 2,
                    child: const SizedBox(
                      width: AppSizes.iconButton,
                      height: AppSizes.minTouchTarget,
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: AppIcon(
                          AppIcons.x,
                          size: AppSizes.iconSearchAction,
                          color: AppColors.lightIconSecondary,
                        ),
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

/// Two small hotel cards side by side (thumb, name, city).
class _RecentlyViewed extends StatelessWidget {
  const _RecentlyViewed({required this.hotels});

  final List<HotelModel> hotels;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < hotels.length; i += 2) {
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s12,
            children: [
              Expanded(child: _ViewedCard(hotel: hotels[i])),
              Expanded(
                child: i + 1 < hotels.length
                    ? _ViewedCard(hotel: hotels[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s12,
      children: rows,
    );
  }
}

class _ViewedCard extends StatelessWidget {
  const _ViewedCard({required this.hotel});

  final HotelModel hotel;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.viewedCard),
      side: const BorderSide(color: AppColors.lightBorderDefault),
    );
    return Material(
      color: AppColors.lightBgSurface,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openHotelDetails(context, hotel.id),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s8),
          child: Row(
            spacing: AppSpacing.s10,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.thumb),
                child: SizedBox.square(
                  dimension: AppSizes.viewedThumb,
                  child: PlaceImage(hotel.imageUrl),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      tr(hotel.name),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption12SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      tr(hotel.city),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextTertiary,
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
