import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/hotels_provider.dart';
import '../../../../providers/saved_places_provider.dart';
import '../hotel_labels.dart';
import '../hotels_navigation.dart';
import '../widgets/hotel_card.dart';
import '../widgets/hotel_filters_sheet.dart';
import '../../../../core/utils/data_text.dart';

/// Hotels tab, List (Figma 82:6389): "Find your stay / Hotels in Egypt",
/// search bar + filters, city chips, "128 hotels found" + sort, Hotel Cards.
class HotelsScreen extends StatefulWidget {
  const HotelsScreen({super.key});

  @override
  State<HotelsScreen> createState() => _HotelsScreenState();
}

class _HotelsScreenState extends State<HotelsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<HotelsListProvider>().ensureLoaded();
      context.read<SavedPlacesProvider>().ensureLoaded();
    });
  }

  Future<void> _openSearch() async {
    final query = await openHotelSearch(context);
    if (query == null || !mounted) return;
    final provider = context.read<HotelsListProvider>();
    // A city picked on Search selects its chip instead of searching text.
    if (provider.cities.contains(query)) {
      await provider.applyFilters(
        provider.filters.copyWith(city: () => query, query: ''),
      );
    } else {
      await provider.setQuery(query);
    }
  }

  Future<void> _openFilters() async {
    final provider = context.read<HotelsListProvider>();
    final filters = await showHotelFiltersSheet(
      context,
      initial: provider.filters,
    );
    if (filters != null) await provider.applyFilters(filters);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HotelsListProvider>();
    final bottomPadding = MediaQuery.paddingOf(context).bottom + AppSpacing.s24;
    final filters = provider.filters;

    final header = Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s4,
        AppSpacing.s16,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s16,
        children: [
          AppSearchBar(
            hint: AppStrings.hotelSearchHint,
            query: filters.query,
            onTap: _openSearch,
            onClear: provider.clearQuery,
            onFilterTap: _openFilters,
          ),
          if (provider.cities.isNotEmpty) _CityChips(provider: provider),
        ],
      ),
    );

    final List<Widget> content = switch (provider.state) {
      LoadState.initial || LoadState.loading => [
        for (var i = 0; i < 2; i++) const HotelCardSkeleton(),
      ],
      LoadState.error => [
        // Inside the list, so no CenteredState (it needs a bounded height).
        StateMessage(
          icon: provider.isNetworkError ? AppIcons.wifiOff : AppIcons.refresh,
          title: provider.isNetworkError
              ? AppStrings.errorNetwork
              : AppStrings.errorLoadTitle,
          message: provider.isNetworkError
              ? AppStrings.errorNetworkBody
              : AppStrings.errorGeneric,
          onRetry: provider.load,
        ),
      ],
      LoadState.empty => [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s16,
          children: [
            StateMessage(
              icon: AppIcons.hotel,
              title: AppStrings.noHotelsTitle,
              message: AppStrings.noHotelsBody,
            ),
            AppButton(
              label: AppStrings.clearFilters,
              type: AppButtonType.secondary,
              onPressed: provider.clearFilters,
            ),
          ],
        ),
      ],
      LoadState.loaded => [
        _ResultsRow(
          count: provider.hotels.length,
          sortLabel: HotelLabels.sort(filters.sort),
          onSort: _openFilters,
        ),
        for (final hotel in provider.hotels)
          HotelCard(
            hotel: hotel,
            onTap: () => openHotelDetails(context, hotel.id),
          ),
      ],
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _Header(),
            Expanded(
              child: RefreshIndicator(
                color: AppColors.lightBgBrand,
                onRefresh: provider.load,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.only(bottom: bottomPadding),
                  children: [
                    header,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.s16,
                        AppSpacing.s16,
                        AppSpacing.s16,
                        0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: AppSpacing.s16,
                        children: content,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Find your stay" over "Hotels in Egypt" on a surface header.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.lightBgSurface,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s8,
          AppSpacing.s16,
          AppSpacing.s12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.findYourStay,
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
            Semantics(
              header: true,
              child: Text(
                AppStrings.hotelsInEgypt,
                style: AppTextStyles.heading24Bold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// All + city chips, scrolling sideways past the screen padding.
class _CityChips extends StatelessWidget {
  const _CityChips({required this.provider});

  final HotelsListProvider provider;

  @override
  Widget build(BuildContext context) {
    final selected = provider.filters.city;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          AppChip(
            label: AppStrings.all,
            selected: selected == null,
            onTap: () => provider.setCity(null),
          ),
          for (final city in provider.cities)
            AppChip(
              label: AppStrings.cityChipLabel(city),
              selected: selected == city,
              onTap: () => provider.setCity(city),
            ),
        ],
      ),
    );
  }
}

/// "128 hotels found" · sort link ("Recommended ▾", opens the filters).
class _ResultsRow extends StatelessWidget {
  const _ResultsRow({
    required this.count,
    required this.sortLabel,
    required this.onSort,
  });

  final int count;
  final String sortLabel;
  final VoidCallback onSort;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            tr(AppStrings.hotelsFound(count)),
            style: AppTextStyles.body14SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
        ),
        Semantics(
          button: true,
          label: '${AppStrings.sortBy}: $sortLabel',
          excludeSemantics: true,
          child: InkWell(
            onTap: onSort,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.s4,
                children: [
                  const AppIcon(
                    AppIcons.sliders,
                    size: AppSizes.iconSm,
                    color: AppColors.lightIconBrand,
                  ),
                  Text(
                    tr(sortLabel),
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: AppColors.lightTextBrand,
                    ),
                  ),
                  const AppIcon(
                    AppIcons.chevronDown,
                    size: AppSizes.iconSm,
                    color: AppColors.lightIconBrand,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
