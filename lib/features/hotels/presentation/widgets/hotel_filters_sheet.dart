import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../providers/hotels_provider.dart';
import '../../../home/presentation/widgets/filters_sheet.dart';
import '../../data/models/hotel_model.dart';
import '../../data/repositories/hotels_repository.dart';
import '../hotel_labels.dart';

/// Opens the hotel Filters sheet (Figma 95:8162) over the whole app.
/// Returns the chosen filters, or null if the sheet was closed.
Future<HotelFilters?> showHotelFiltersSheet(
  BuildContext context, {
  required HotelFilters initial,
}) {
  final repository = context.read<HotelsRepository>();
  return showModalBottomSheet<HotelFilters>(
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
      create: (_) => HotelFiltersProvider(repository, initial: initial),
      child: const HotelFiltersSheet(),
    ),
  );
}

class HotelFiltersSheet extends StatelessWidget {
  const HotelFiltersSheet({super.key});

  static const List<int> starOptions = [3, 4, 5];
  static const List<double> ratingOptions = [4.0, 4.5];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HotelFiltersProvider>();
    final f = provider.filters;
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
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s20,
                children: [
                  FilterChipGroup(
                    title: AppStrings.sortBy,
                    chips: [
                      for (final sort in HotelSort.values)
                        AppChip(
                          label: HotelLabels.sort(sort),
                          selected: f.sort == sort,
                          onTap: () => provider.setSort(sort),
                        ),
                    ],
                  ),
                  FilterChipGroup(
                    title: AppStrings.hotelClass,
                    chips: [
                      AppChip(
                        label: AppStrings.ratingAny,
                        selected: f.stars.isEmpty,
                        onTap: () => provider.toggleStars(null),
                      ),
                      for (final s in starOptions)
                        AppChip(
                          label: AppStrings.starsLabel(s),
                          selected: f.stars.contains(s),
                          onTap: () => provider.toggleStars(s),
                        ),
                    ],
                  ),
                  FilterChipGroup(
                    title: AppStrings.guestRating,
                    chips: [
                      AppChip(
                        label: AppStrings.ratingAny,
                        selected: f.minRating == null,
                        onTap: () => provider.setMinRating(null),
                      ),
                      for (final r in ratingOptions)
                        AppChip(
                          label: AppStrings.ratingPlus(Formatters.rating(r)),
                          selected: f.minRating == r,
                          onTap: () => provider.setMinRating(r),
                        ),
                    ],
                  ),
                  FilterChipGroup(
                    title: AppStrings.amenities,
                    chips: [
                      for (final a in HotelAmenity.values)
                        AppChip(
                          label: HotelLabels.amenity(a),
                          icon: HotelLabels.amenityFilterIcon(a),
                          selected: f.amenities.contains(a),
                          onTap: () => provider.toggleAmenity(a),
                        ),
                    ],
                  ),
                  FilterChipGroup(
                    title: AppStrings.location,
                    chips: [
                      for (final t in HotelLocationTag.values)
                        AppChip(
                          label: HotelLabels.location(t),
                          selected: f.locationTags.contains(t),
                          onTap: () => provider.toggleLocation(t),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          AppButton(
            label: provider.count == null && !provider.isCounting
                ? AppStrings.tryAgain
                : AppStrings.showHotels(provider.count ?? 0),
            isLoading: provider.isCounting && provider.count == null,
            onPressed: provider.count == null && !provider.isCounting
                ? provider.retryCount
                : provider.canApply
                ? () => Navigator.of(context).pop(provider.filters)
                : null,
          ),
        ],
      ),
    );
  }
}
