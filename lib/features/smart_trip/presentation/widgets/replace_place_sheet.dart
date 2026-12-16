import 'package:flutter/material.dart';

import '../../../../core/widgets/radio_dot.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../providers/replace_place_provider.dart';
import '../../data/models/trip_plan.dart';
import '../../data/repositories/trips_repository.dart';
import 'plan_review_widgets.dart';
import 'trip_cards.dart';
import '../../../../core/utils/data_text.dart';

/// Opens the Replace place sheet (47:3909) for [place]. Returns the picked
/// place, or null if the sheet was closed.
Future<ReplacementOption?> showReplacePlaceSheet(
  BuildContext context, {
  required TripPlan plan,
  required PlanPlace place,
}) {
  final repository = context.read<TripsRepository>();
  return showModalBottomSheet<ReplacementOption>(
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
      create: (_) =>
          ReplacePlaceProvider(repository, plan: plan, place: place)
            ..loadSuggestions(),
      child: const ReplacePlaceSheet(),
    ),
  );
}

/// Morning before 12:00, afternoon before 17:00, else evening.
String partOfDay(int minutes) {
  if (minutes < 12 * 60) return AppStrings.morning;
  if (minutes < 17 * 60) return AppStrings.afternoon;
  return AppStrings.evening;
}

class ReplacePlaceSheet extends StatelessWidget {
  const ReplacePlaceSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReplacePlaceProvider>();
    final place = provider.place;
    final cost = place.costEgp;
    final bottomInset =
        MediaQuery.viewInsetsOf(context).bottom +
        MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s12,
        AppSpacing.s16,
        bottomInset + AppSpacing.s16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s14,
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s4,
            children: [
              Text(
                tr(AppStrings.replacePlaceTitle(place.name)),
                style: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Text(
                tr(
                  cost == null
                      ? AppStrings.replaceBodyUnpriced(
                          partOfDay(place.startMinutes),
                        )
                      : AppStrings.replaceBodyPriced(
                          planPrice(cost),
                          partOfDay(place.startMinutes),
                        ),
                ),
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
          AppTextField(
            label: AppStrings.searchYourself,
            hint: AppStrings.searchAnyPlaceHint,
            leadingIcon: AppIcons.search,
            textInputAction: TextInputAction.search,
            onChanged: provider.setQuery,
          ),
          const _OptionsSection(),
          if (provider.newExpectedCost case final newCost?)
            _NewCostNote(newCost: newCost, budget: provider.plan.budgetEgp),
          Row(
            spacing: AppSpacing.s8,
            children: [
              Expanded(
                child: AppButton(
                  label: AppStrings.cancel,
                  type: AppButtonType.ghost,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              Expanded(
                child: AppButton(
                  label: AppStrings.replace,
                  leadingIcon: AppIcons.refresh,
                  onPressed: provider.selected == null
                      ? null
                      : () => Navigator.of(context).pop(provider.selected),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// "AI suggestions" or "2 results for “Khan el”" and the options, with
/// loading, empty and error states.
class _OptionsSection extends StatelessWidget {
  const _OptionsSection();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReplacePlaceProvider>();
    final searching = provider.isSearching;
    final state = searching ? provider.searchState : provider.suggestionsState;
    final query = provider.query.trim();

    final String label;
    if (!searching) {
      label = AppStrings.aiSuggestions;
    } else if (state == LoadState.loaded) {
      label = AppStrings.resultsFor(provider.results.length, query);
    } else {
      label = AppStrings.searchPlaces;
    }

    final Widget body = switch (state) {
      LoadState.initial || LoadState.loading => const Column(
        spacing: AppSpacing.s10,
        children: [
          SizedBox(height: 78, child: SkeletonBox()),
          SizedBox(height: 78, child: SkeletonBox()),
        ],
      ),
      LoadState.error => _InlineMessage(
        text: searching ? AppStrings.errorGeneric : AppStrings.suggestionsError,
        onRetry: searching ? provider.retrySearch : provider.loadSuggestions,
      ),
      LoadState.empty => _InlineMessage(
        text: searching
            ? AppStrings.noResultsFor(query)
            : AppStrings.noSuggestions,
      ),
      LoadState.loaded => Column(
        spacing: AppSpacing.s10,
        children: [
          for (final option in provider.options)
            _OptionTile(
              option: option,
              saving: provider.savingFor(option),
              extraCost: _extraCost(provider, option),
              selected: provider.selected?.placeId == option.placeId,
              onTap: () => provider.select(option),
            ),
        ],
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s14,
      children: [
        Text(
          tr(label),
          style: AppTextStyles.caption12SemiBold.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        body,
      ],
    );
  }

  /// How much more [option] costs than a priced place; null otherwise.
  static int? _extraCost(ReplacePlaceProvider p, ReplacementOption option) {
    final cost = p.place.costEgp;
    if (cost == null || option.priceEgp <= cost) return null;
    return option.priceEgp - cost;
  }
}

class _InlineMessage extends StatelessWidget {
  const _InlineMessage({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s8,
      children: [
        Expanded(
          child: Text(
            tr(text),
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
        ),
        if (onRetry != null)
          TextButton(
            onPressed: onRetry,
            child: Text(
              AppStrings.tryAgain,
              style: AppTextStyles.body14SemiBold.copyWith(
                color: AppColors.lightTextBrand,
              ),
            ),
          ),
      ],
    );
  }
}

/// Suggestion / search result (47:3990): 52 dp thumb, name, area ·
/// duration, price and saving, radio. Selected = brand-subtle with a
/// 1.5 dp brand border.
class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.option,
    required this.saving,
    required this.extraCost,
    required this.selected,
    required this.onTap,
  });

  final ReplacementOption option;
  final int? saving;
  final int? extraCost;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: Material(
        color: selected
            ? AppColors.lightBgBrandSubtle
            : AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(
            color: selected
                ? AppColors.lightBgBrand
                : AppColors.lightBorderDefault,
            width: selected ? AppSizes.borderMedium : AppSizes.borderThin,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s12),
            child: Row(
              spacing: AppSpacing.s12,
              children: [
                SizedBox.square(
                  dimension: AppSizes.replaceThumb,
                  child: PlaceImage(
                    option.imageUrl,
                    borderRadius: BorderRadius.circular(AppRadius.thumb),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(option.name),
                        style: AppTextStyles.body14SemiBold.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                      Text(
                        tr(
                          '${option.area} · '
                          '${Formatters.duration(option.durationMinutes)}',
                        ),
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                      Wrap(
                        spacing: AppSpacing.s6,
                        children: [
                          Text(
                            tr(planPrice(option.priceEgp)),
                            style: AppTextStyles.caption12SemiBold.copyWith(
                              color: AppColors.lightTextPrimary,
                            ),
                          ),
                          if (saving != null)
                            Text(
                              tr(AppStrings.saves(Formatters.egp(saving!))),
                              style: AppTextStyles.caption12SemiBold.copyWith(
                                color: AppColors.lightTextSuccess,
                              ),
                            ),
                          if (extraCost != null)
                            Text(
                              tr(
                                AppStrings.costsMore(
                                  Formatters.egp(extraCost!),
                                ),
                              ),
                              style: AppTextStyles.caption12SemiBold.copyWith(
                                color: AppColors.lightTextWarning,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                RadioDot(selected: selected),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "New expected cost: EGP 49,100 · within your budget" (47:4017).
class _NewCostNote extends StatelessWidget {
  const _NewCostNote({required this.newCost, required this.budget});

  final int newCost;
  final int? budget;

  @override
  Widget build(BuildContext context) {
    final amount = Formatters.egp(newCost);
    final budget = this.budget;
    if (budget == null) {
      return TripNote(
        text: AppStrings.newTotal(amount),
        icon: AppIcons.circleCheck,
        tone: TripNoteTone.success,
      );
    }
    final over = newCost > budget;
    return TripNote(
      text: over
          ? AppStrings.newCostOver(amount, Formatters.egp(newCost - budget))
          : AppStrings.newCostWithin(amount),
      icon: over ? AppIcons.triangleAlert : AppIcons.circleCheck,
      tone: over ? TripNoteTone.warning : TripNoteTone.success,
    );
  }
}
