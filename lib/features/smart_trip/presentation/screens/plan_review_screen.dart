import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../providers/main_nav_provider.dart';
import '../../../../providers/my_trips_provider.dart';
import '../../../../providers/plan_review_provider.dart';
import '../../data/models/trip_plan.dart';
import '../widgets/plan_review_widgets.dart';
import '../widgets/replace_place_sheet.dart';
import '../widgets/trip_cards.dart';
import '../widgets/wizard_widgets.dart';

/// Plan review (Figma section 8): within budget (47:3278), over budget
/// (47:3506) and specific places with no budget (47:3751). The user can
/// replace (47:3909), remove or price places, then save the plan as a trip.
class PlanReviewScreen extends StatelessWidget {
  const PlanReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PlanReviewProvider>();
    final plan = provider.plan;

    final Widget body = switch (provider.state) {
      LoadState.initial || LoadState.loading => const SingleChildScrollView(
        child: PlanReviewSkeleton(),
      ),
      LoadState.error || LoadState.empty => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.loaded => _PlanContent(plan: plan!),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: Column(
        children: [
          // Status bar on surface, top bar on canvas (47:3290).
          SafeArea(
            bottom: false,
            child: ColoredBox(
              color: AppColors.lightBgCanvas,
              child: AppTopBar(
                title: AppStrings.yourPlan,
                // Figma shows a "more" button but no menu for it yet.
                action: const AppIconButton(
                  icon: AppIcons.moreVertical,
                  semanticLabel: AppStrings.moreOptions,
                  onPressed: null,
                ),
              ),
            ),
          ),
          Expanded(child: body),
          if (plan != null && provider.state == LoadState.loaded)
            WizardBottomBar(
              child: plan.budgetStatus == PlanBudgetStatus.over
                  ? AppButton(
                      label: AppStrings.savePlanAnyway,
                      type: AppButtonType.secondary,
                      isLoading: provider.isSaving,
                      onPressed: () => _save(context),
                    )
                  : AppButton(
                      label: AppStrings.savePlan,
                      leadingIcon: AppIcons.check,
                      isLoading: provider.isSaving,
                      onPressed: () => _save(context),
                    ),
            ),
        ],
      ),
    );
  }

  /// Saves the trip, then goes back to My trips with the new trip listed.
  Future<void> _save(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final provider = context.read<PlanReviewProvider>();
    final myTrips = context.read<MyTripsProvider>();
    final nav = context.read<MainNavProvider>();
    final navigator = Navigator.of(context);
    final name = provider.plan!.name;
    try {
      await provider.save();
    } catch (_) {
      if (context.mounted) showAppSnackBar(context, AppStrings.savePlanError);
      return;
    }
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      AppStrings.planSavedBody(name),
      title: AppStrings.planSaved,
    );
    nav.select(MainTab.smartTrip);
    myTrips.load();
    navigator.popUntil(
      (route) => route.settings.name == RoutesManager.main || route.isFirst,
    );
  }
}

class _PlanContent extends StatelessWidget {
  const _PlanContent({required this.plan});

  final TripPlan plan;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<PlanReviewProvider>();
    final selected = context.select<PlanReviewProvider, int>(
      (p) => p.selectedDay,
    );
    final day = plan.days[selected];
    final nextDay = selected + 1 < plan.days.length
        ? plan.days[selected + 1]
        : null;
    final status = plan.budgetStatus;
    final isOver = status == PlanBudgetStatus.over;
    final mostExpensive = plan.mostExpensive;
    final unpriced = plan.unpricedCount;

    Widget padded(Widget child) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      child: child,
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.only(
          top: AppSpacing.s8,
          bottom: AppSpacing.s24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s16,
          children: [
            padded(PlanSummaryCard(plan: plan)),
            if (unpriced > 0)
              padded(
                TripNote(
                  text: AppStrings.unpricedNote(
                    unpriced,
                    hasBudget: plan.budgetEgp != null,
                  ),
                  icon: AppIcons.triangleAlert,
                  tone: TripNoteTone.warning,
                ),
              ),
            if (isOver || status == PlanBudgetStatus.noBudget)
              padded(
                LowerCostCard(
                  title: isOver
                      ? AppStrings.lowerTheCost
                      : AppStrings.happyWithTotal,
                  body: isOver
                      ? AppStrings.lowerTheCostBody
                      : AppStrings.happyWithTotalBody,
                  onReplace: mostExpensive == null
                      ? null
                      : () => _replace(context, mostExpensive),
                  onRemove: mostExpensive == null
                      ? null
                      : () => _remove(context, mostExpensive),
                ),
              ),
            PlanDayTabs(
              dayCount: plan.days.length,
              selected: selected,
              onSelect: provider.selectDay,
            ),
            padded(PlanDayHeader(day: day)),
            padded(
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s12,
                children: [
                  if (day.places.isEmpty)
                    Text(
                      AppStrings.noPlacesThisDay,
                      style: AppTextStyles.body14Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  for (final place in day.places)
                    PlanPlaceCard(
                      key: ValueKey(place.id),
                      place: place,
                      highlighted: isOver && place.id == mostExpensive?.id,
                      onReplace: () => _replace(context, place),
                      onRemove: () => _remove(context, place),
                      onManualPrice: (v) =>
                          provider.setManualPrice(place.id, v),
                    ),
                  if (isOver &&
                      mostExpensive != null &&
                      day.places.any((p) => p.id == mostExpensive.id))
                    MostExpensiveHint(name: mostExpensive.name),
                ],
              ),
            ),
            if (nextDay != null)
              padded(
                CollapsedDayCard(
                  day: nextDay,
                  namesOnly: plan.isSpecificPlaces,
                  onTap: () => provider.selectDay(selected + 1),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _replace(BuildContext context, PlanPlace place) async {
    FocusScope.of(context).unfocus();
    final provider = context.read<PlanReviewProvider>();
    provider.selectDay(provider.dayOf(place.id));
    final plan = provider.plan;
    if (plan == null) return;
    final option = await showReplacePlaceSheet(
      context,
      plan: plan,
      place: place,
    );
    if (option != null) provider.replacePlace(place.id, option);
  }

  void _remove(BuildContext context, PlanPlace place) {
    FocusScope.of(context).unfocus();
    final provider = context.read<PlanReviewProvider>();
    provider.selectDay(provider.dayOf(place.id));
    final removed = provider.removePlace(place.id);
    if (removed == null) return;
    showAppSnackBar(
      context,
      AppStrings.placeRemoved(place.name),
      actionLabel: AppStrings.undo,
      onAction: () => provider.undoRemove(removed),
    );
  }
}
