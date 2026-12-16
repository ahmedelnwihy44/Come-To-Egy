import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../providers/filters_provider.dart';
import '../../data/models/place_filters.dart';
import '../../data/models/place_model.dart';
import '../../data/repositories/places_repository.dart';
import '../../../../core/utils/data_text.dart';

/// Opens the Filters bottom sheet (Figma 110:11989) over the whole app.
/// Returns the chosen filters, or null if the sheet was closed.
Future<PlaceFilters?> showFiltersSheet(
  BuildContext context, {
  PlaceFilters initial = const PlaceFilters(),
}) {
  final repository = context.read<PlacesRepository>();
  return showModalBottomSheet<PlaceFilters>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.lightBgSurface,
    barrierColor: AppColors.overlayScrim,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (_) => ChangeNotifierProvider(
      create: (_) => FiltersProvider(repository, initial: initial)..load(),
      child: const FiltersSheet(),
    ),
  );
}

class FiltersSheet extends StatelessWidget {
  const FiltersSheet({super.key});

  static String sortLabel(PlaceSort sort) => switch (sort) {
    PlaceSort.recommended => AppStrings.sortRecommended,
    PlaceSort.topRated => AppStrings.sortTopRated,
    PlaceSort.nearest => AppStrings.sortNearest,
    PlaceSort.mostSearched => AppStrings.sortMostSearched,
  };

  static String featureLabel(PlaceFeature feature) => switch (feature) {
    PlaceFeature.openNow => AppStrings.featureOpenNow,
    PlaceFeature.freeEntry => AppStrings.featureFreeEntry,
    PlaceFeature.familyFriendly => AppStrings.featureFamilyFriendly,
    PlaceFeature.wheelchair => AppStrings.featureWheelchair,
  };

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FiltersProvider>();
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s12,
        AppSpacing.s16,
        bottomInset + AppSpacing.s16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s20,
        children: [
          Center(
            child: Container(
              width: AppSizes.sheetHandleWidth,
              height: AppSizes.sheetHandleHeight,
              decoration: BoxDecoration(
                color: AppColors.lightBorderStrong,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
            ),
          ),
          FiltersTitleRow(onReset: provider.reset),
          Flexible(child: _body(context, provider)),
          AppButton(
            label: AppStrings.showPlaces(provider.count ?? 0),
            isLoading: provider.isCounting && provider.count == null,
            onPressed: provider.canApply
                ? () => Navigator.of(context).pop(provider.filters)
                : null,
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context, FiltersProvider provider) {
    if (provider.state == LoadState.error) {
      return ErrorStateView(isNetworkError: true, onRetry: provider.load);
    }
    final options = provider.options;
    if (options == null) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.s32),
        child: Center(
          child: CircularProgressIndicator(color: AppColors.lightBgBrand),
        ),
      );
    }
    final f = provider.filters;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s20,
        children: [
          FilterChipGroup(
            title: AppStrings.sortBy,
            chips: [
              for (final sort in PlaceSort.values)
                AppChip(
                  label: sortLabel(sort),
                  selected: f.sort == sort,
                  onTap: () => provider.setSort(sort),
                ),
            ],
          ),
          FilterChipGroup(
            title: AppStrings.category,
            chips: [
              AppChip(
                label: AppStrings.all,
                selected: f.categoryIds.isEmpty,
                onTap: () => provider.toggleCategory(null),
              ),
              for (final c in options.categories)
                AppChip(
                  label: c.shortName,
                  selected: f.categoryIds.contains(c.id),
                  onTap: () => provider.toggleCategory(c.id),
                ),
            ],
          ),
          FilterChipGroup(
            title: AppStrings.rating,
            chips: [
              AppChip(
                label: AppStrings.ratingAny,
                selected: f.minRating == null,
                onTap: () => provider.setMinRating(null),
              ),
              for (final r in options.ratings)
                AppChip(
                  label: AppStrings.ratingAtLeast(Formatters.rating(r)),
                  selected: f.minRating == r,
                  onTap: () => provider.setMinRating(r),
                ),
            ],
          ),
          FilterChipGroup(
            title: AppStrings.city,
            chips: [
              for (final city in options.cities)
                AppChip(
                  label: city,
                  selected: f.cities.contains(city),
                  onTap: () => provider.toggleCity(city),
                ),
            ],
          ),
          FilterChipGroup(
            title: AppStrings.goodToKnow,
            chips: [
              for (final feature in PlaceFeature.values)
                AppChip(
                  label: featureLabel(feature),
                  selected: f.features.contains(feature),
                  onTap: () => provider.toggleFeature(feature),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Close (x) · centred "Filters" · Reset.
class FiltersTitleRow extends StatelessWidget {
  const FiltersTitleRow({super.key, required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Semantics(
          button: true,
          label: AppStrings.close,
          child: InkResponse(
            onTap: () => Navigator.of(context).pop(),
            radius: AppSizes.iconButton / 2,
            child: const SizedBox.square(
              dimension: AppSizes.iconButton,
              child: Center(
                child: AppIcon(AppIcons.x, color: AppColors.lightIconPrimary),
              ),
            ),
          ),
        ),
        Expanded(
          child: Text(
            AppStrings.filters,
            textAlign: TextAlign.center,
            style: AppTextStyles.heading20SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
        ),
        InkWell(
          onTap: onReset,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s8),
            child: Text(
              AppStrings.reset,
              style: AppTextStyles.body14SemiBold.copyWith(
                color: AppColors.lightTextBrand,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Section label + wrapping chips (gap 10 / 8).
class FilterChipGroup extends StatelessWidget {
  const FilterChipGroup({super.key, required this.title, required this.chips});

  final String title;
  final List<Widget> chips;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s10,
      children: [
        Text(
          tr(title),
          style: AppTextStyles.body14SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: chips,
        ),
      ],
    );
  }
}
