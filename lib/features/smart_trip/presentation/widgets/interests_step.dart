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
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../providers/create_trip_provider.dart';
import '../../../home/data/models/place_model.dart';
import '../../data/models/create_trip_request.dart';
import 'trip_cards.dart';
import 'wizard_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Create trip step 2, Interests (Figma 46:3254 categories, 46:3357
/// specific places): Specific places | Categories | No preference.
class InterestsStep extends StatefulWidget {
  const InterestsStep({super.key});

  @override
  State<InterestsStep> createState() => _InterestsStepState();
}

class _InterestsStepState extends State<InterestsStep> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<CreateTripProvider>().ensureCategoriesLoaded();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();
    final mode = provider.interestMode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s20,
      children: [
        WizardHeading(
          title: AppStrings.whatToSee,
          body: AppStrings.whatToSeeBody,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s10,
          children: [
            OptionCard(
              icon: AppIcons.mapPin,
              title: AppStrings.specificPlaces,
              description: AppStrings.specificPlacesBody,
              selected: mode == InterestMode.specificPlaces,
              onTap: () =>
                  provider.setInterestMode(InterestMode.specificPlaces),
              child: const _PlacesPicker(),
            ),
            OptionCard(
              icon: AppIcons.landmark,
              title: AppStrings.categories,
              description: AppStrings.categoriesBody,
              selected: mode == InterestMode.categories,
              onTap: () => provider.setInterestMode(InterestMode.categories),
              child: const _CategoryPicker(),
            ),
            OptionCard(
              icon: AppIcons.sparkles,
              title: AppStrings.noPreference,
              description: AppStrings.noPreferenceBody,
              selected: mode == InterestMode.noPreference,
              onTap: () => provider.setInterestMode(InterestMode.noPreference),
            ),
          ],
        ),
        if (mode == InterestMode.specificPlaces)
          TripNote(
            text: AppStrings.noBudgetStepNote,
            icon: AppIcons.wallet,
            tone: TripNoteTone.brand,
          ),
      ],
    );
  }
}

/// Category chips (46:3314) + "3 selected".
class _CategoryPicker extends StatelessWidget {
  const _CategoryPicker();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();

    switch (provider.categoriesState) {
      case LoadState.initial || LoadState.loading:
        return Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: [
            for (final width in const [96.0, 80.0, 84.0, 92.0, 100.0, 88.0])
              SizedBox(
                width: width,
                height: AppSizes.chip,
                child: const SkeletonBox(radius: AppRadius.full),
              ),
          ],
        );
      case LoadState.error || LoadState.empty:
        return _InlineError(
          message: AppStrings.errorLoadTitle,
          onRetry: provider.loadCategories,
        );
      case LoadState.loaded:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.s16,
          children: [
            Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                for (final category in provider.categories)
                  AppChip(
                    label: category.shortName,
                    selected: provider.isCategorySelected(category.id),
                    onTap: () => provider.toggleCategory(category.id),
                  ),
              ],
            ),
            Text(
              tr(AppStrings.selectedCount(provider.selectedCategoryCount)),
              style: AppTextStyles.caption12SemiBold.copyWith(
                color: AppColors.lightTextBrand,
              ),
            ),
          ],
        );
    }
  }
}

/// Search landmarks by name and the picked list (46:3402, 46:3412).
class _PlacesPicker extends StatefulWidget {
  const _PlacesPicker();

  @override
  State<_PlacesPicker> createState() => _PlacesPickerState();
}

class _PlacesPickerState extends State<_PlacesPicker> {
  late final TextEditingController _search = TextEditingController(
    text: context.read<CreateTripProvider>().query,
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _add(PlaceModel place) {
    final provider = context.read<CreateTripProvider>();
    provider.togglePlace(place);
    _search.clear();
    provider.setQuery('');
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();
    final selected = provider.selectedPlaces;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s16,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s8,
          children: [
            AppTextField(
              label: AppStrings.searchPlaces,
              hint: AppStrings.searchPlacesHint,
              controller: _search,
              leadingIcon: AppIcons.search,
              textInputAction: TextInputAction.search,
              onChanged: provider.setQuery,
            ),
            if (provider.searchState != LoadState.initial)
              _SearchResults(onAdd: _add),
          ],
        ),
        if (selected.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s8,
            children: [
              Text(
                tr(AppStrings.placesSelected(selected.length)),
                style: AppTextStyles.caption12SemiBold.copyWith(
                  color: AppColors.lightTextBrand,
                ),
              ),
              for (final place in selected)
                _PlaceRow(
                  place: place,
                  trailing: AppIcons.x,
                  trailingLabel: AppStrings.removePlace,
                  onTap: () => provider.removePlace(place.id),
                ),
            ],
          ),
      ],
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults({required this.onAdd});

  final ValueChanged<PlaceModel> onAdd;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();

    final Widget content = switch (provider.searchState) {
      LoadState.loading || LoadState.initial => const Padding(
        padding: EdgeInsets.all(AppSpacing.s12),
        child: Center(
          child: SizedBox.square(
            dimension: AppSizes.spinner,
            child: CircularProgressIndicator(
              strokeWidth: AppSizes.spinnerStroke,
              color: AppColors.lightBgBrand,
            ),
          ),
        ),
      ),
      LoadState.empty => Padding(
        padding: const EdgeInsets.all(AppSpacing.s12),
        child: Text(
          AppStrings.noPlacesFound,
          style: AppTextStyles.caption12Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
      ),
      LoadState.error => Padding(
        padding: const EdgeInsets.all(AppSpacing.s12),
        child: _InlineError(
          message: AppStrings.searchFailed,
          onRetry: provider.retrySearch,
        ),
      ),
      LoadState.loaded => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          for (final place in provider.searchResults)
            _PlaceRow(
              place: place,
              bordered: false,
              trailing: provider.isPlaceSelected(place.id)
                  ? AppIcons.check
                  : AppIcons.plus,
              trailingColor: AppColors.lightIconBrand,
              trailingLabel: AppStrings.addPlace,
              onTap: provider.isPlaceSelected(place.id)
                  ? null
                  : () => onAdd(place),
            ),
        ],
      ),
    };

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.lightBorderDefault),
        boxShadow: AppShadows.sm,
      ),
      child: content,
    );
  }
}

/// Place row (46:3414): 40 dp thumb, name, area and an icon action.
class _PlaceRow extends StatelessWidget {
  const _PlaceRow({
    required this.place,
    required this.trailing,
    required this.trailingLabel,
    required this.onTap,
    this.trailingColor = AppColors.lightIconSecondary,
    this.bordered = true,
  });

  final PlaceModel place;
  final String trailing;
  final String trailingLabel;
  final Color trailingColor;
  final VoidCallback? onTap;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lightBgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: bordered
            ? const BorderSide(color: AppColors.lightBorderDefault)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s8),
          child: Row(
            spacing: AppSpacing.s10,
            children: [
              SizedBox.square(
                dimension: AppSizes.placeThumbSm,
                child: PlaceImage(
                  place.imageUrl,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(place.name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body14SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      tr(place.area),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Semantics(
                button: onTap != null,
                label: trailingLabel,
                child: SizedBox.square(
                  dimension: AppSizes.iconButton,
                  child: Center(
                    child: AppIcon(
                      trailing,
                      size: AppSizes.iconSave,
                      color: trailingColor,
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

/// Small inline failure with a "Try again" link.
class _InlineError extends StatelessWidget {
  const _InlineError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s8,
      children: [
        Expanded(
          child: Text(
            tr(message),
            style: AppTextStyles.caption12Regular.copyWith(
              color: AppColors.lightTextError,
            ),
          ),
        ),
        TextButton(
          onPressed: onRetry,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.lightTextBrand,
            textStyle: AppTextStyles.body14SemiBold,
          ),
          child: Text(AppStrings.tryAgain),
        ),
      ],
    );
  }
}
