import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../data/models/trip_plan.dart';
import '../smart_trip_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// "EGP 2,200", or "Free entry" for 0.
String planPrice(int egp) =>
    egp == 0 ? AppStrings.featureFreeEntry : Formatters.egp(egp);

/// Plan summary (114:9920 within, 114:9941 over, 114:9985 specific places):
/// name, "5 days · 12 places · Tourist ticket", status badge, expected cost
/// against the budget with a bar and what is left or over.
class PlanSummaryCard extends StatelessWidget {
  const PlanSummaryCard({super.key, required this.plan});

  final TripPlan plan;

  @override
  Widget build(BuildContext context) {
    final status = plan.budgetStatus;
    final isOver = status == PlanBudgetStatus.over;
    final cost = plan.expectedCostEgp;
    final budget = plan.budgetEgp;

    final (badgeLabel, badgeType) = switch (status) {
      PlanBudgetStatus.within => (
        AppStrings.withinBudget,
        AppBadgeType.success,
      ),
      PlanBudgetStatus.over => (AppStrings.overBudget, AppBadgeType.error),
      PlanBudgetStatus.noBudget => (AppStrings.noBudget, AppBadgeType.neutral),
      PlanBudgetStatus.openBudget => (
        AppStrings.openBudgetBadge,
        AppBadgeType.neutral,
      ),
    };

    final subtitle = [
      AppStrings.daysCount(plan.days.length),
      plan.isSpecificPlaces
          ? AppStrings.placesYouPicked(plan.placeCount)
          : AppStrings.placesCount(plan.placeCount),
      AppStrings.ticketLabel(plan.ticketCategory.label),
    ].join(' · ');

    final costColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr(
            plan.isSpecificPlaces
                ? AppStrings.totalCostOfPlaces
                : AppStrings.expectedCost,
          ),
          style: AppTextStyles.caption12Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        Text(
          Formatters.egp(cost),
          style: AppTextStyles.heading24Bold.copyWith(
            color: isOver
                ? AppColors.lightTextError
                : AppColors.lightTextPrimary,
          ),
        ),
      ],
    );

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.tripCard),
        border: Border.all(
          color: isOver
              ? AppColors.lightBorderError
              : AppColors.lightBorderDefault,
        ),
        boxShadow: AppShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s12,
        children: [
          Row(
            spacing: AppSpacing.s8,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(plan.name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      tr(subtitle),
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              AppBadge(label: badgeLabel, type: badgeType),
            ],
          ),
          if (budget == null)
            costColumn
          else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: AppSpacing.s12,
              children: [
                Expanded(child: costColumn),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      AppStrings.budget,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                    Text(
                      Formatters.egp(budget),
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            _BudgetBar(fraction: budget <= 0 ? 1 : cost / budget, over: isOver),
            Row(
              spacing: AppSpacing.s6,
              children: [
                AppIcon(
                  isOver ? AppIcons.triangleAlert : AppIcons.circleCheck,
                  size: AppSizes.iconSm,
                  color: isOver
                      ? AppColors.lightIconError
                      : AppColors.lightIconSuccess,
                ),
                Expanded(
                  child: Text(
                    tr(
                      isOver
                          ? AppStrings.overYourBudget(
                              Formatters.egp(cost - budget),
                            )
                          : AppStrings.leftInBudget(
                              Formatters.egp(budget - cost),
                            ),
                    ),
                    style: AppTextStyles.caption12SemiBold.copyWith(
                      color: isOver
                          ? AppColors.lightTextError
                          : AppColors.lightTextSuccess,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _BudgetBar extends StatelessWidget {
  const _BudgetBar({required this.fraction, required this.over});

  final double fraction;
  final bool over;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: SizedBox(
        height: AppSizes.planBar,
        child: ColoredBox(
          color: AppColors.lightBgSubtle,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: FractionallySizedBox(
              widthFactor: fraction.clamp(0.0, 1.0),
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: over
                      ? AppColors.lightIconError
                      : AppColors.lightBgBrand,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "Lower the cost" (47:3557) / "Happy with this total?" (47:3791):
/// accent-subtle card with Replace a place and Remove a place.
class LowerCostCard extends StatelessWidget {
  const LowerCostCard({
    super.key,
    required this.title,
    required this.body,
    required this.onReplace,
    required this.onRemove,
  });

  final String title;
  final String body;
  final VoidCallback? onReplace;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgAccentSubtle,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s12,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s2,
            children: [
              Text(
                tr(title),
                style: AppTextStyles.body16SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Text(
                tr(body),
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
          Row(
            spacing: AppSpacing.s8,
            children: [
              Expanded(
                child: AppButton(
                  label: AppStrings.replaceAPlace,
                  leadingIcon: AppIcons.refresh,
                  type: AppButtonType.secondary,
                  size: AppButtonSize.small,
                  onPressed: onReplace,
                ),
              ),
              Expanded(
                child: AppButton(
                  label: AppStrings.removeAPlace,
                  leadingIcon: AppIcons.trash,
                  type: AppButtonType.ghost,
                  size: AppButtonSize.small,
                  onPressed: onRemove,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Day tabs (47:3334): one chip per day, scrolling sideways past the
/// screen padding.
class PlanDayTabs extends StatelessWidget {
  const PlanDayTabs({
    super.key,
    required this.dayCount,
    required this.selected,
    required this.onSelect,
  });

  final int dayCount;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          for (var i = 0; i < dayCount; i++)
            AppChip(
              label: AppStrings.dayTab(i + 1),
              selected: i == selected,
              onTap: () => onSelect(i),
            ),
        ],
      ),
    );
  }
}

/// "Giza · 4 places", or the place names for picked places (47:3895).
String planDayDetail(PlanDay day, {required bool namesOnly}) =>
    AppStrings.dayCityLine(
      day.city,
      namesOnly
          ? day.places.map((p) => p.name).join(', ')
          : AppStrings.placesCount(day.places.length),
    );

/// Day header (47:3345): "Day 1 · Thu 12 Mar", "Giza · 4 places", Day total.
class PlanDayHeader extends StatelessWidget {
  const PlanDayHeader({super.key, required this.day});

  final PlanDay day;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: AppSpacing.s8,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr(
                  AppStrings.dayTitle(
                    day.dayNumber,
                    Formatters.weekdayDayMonth(day.date),
                  ),
                ),
                style: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Text(
                tr(planDayDetail(day, namesOnly: false)),
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              AppStrings.dayTotal,
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextTertiary,
              ),
            ),
            Text(
              Formatters.egp(day.totalEgp),
              style: AppTextStyles.body16SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Plan Place (45:2973). Priced: thumb, name, time · duration, Expected
/// price, Replace / Remove. Unavailable: warning colours, "Not in budget",
/// an explanation and a manual price field. [highlighted] = the most
/// expensive place when over budget (1.5 dp accent border, 47:3702).
class PlanPlaceCard extends StatefulWidget {
  const PlanPlaceCard({
    super.key,
    required this.place,
    required this.onReplace,
    required this.onRemove,
    required this.onManualPrice,
    this.highlighted = false,
  });

  final PlanPlace place;
  final VoidCallback onReplace;
  final VoidCallback onRemove;
  final ValueChanged<int?> onManualPrice;
  final bool highlighted;

  @override
  State<PlanPlaceCard> createState() => _PlanPlaceCardState();
}

class _PlanPlaceCardState extends State<PlanPlaceCard> {
  late final TextEditingController _price = TextEditingController(
    text: widget.place.manualPriceEgp?.toString() ?? '',
  );

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    final unavailable = place.isUnavailable;

    final Color background;
    final Color borderColor;
    final double borderWidth;
    if (unavailable) {
      background = AppColors.lightBgWarningSubtle;
      borderColor = AppColors.lightIconWarning;
      borderWidth = AppSizes.borderThin;
    } else if (widget.highlighted) {
      background = AppColors.lightBgSurface;
      borderColor = AppColors.lightBgAccent;
      borderWidth = AppSizes.borderMedium;
    } else {
      background = AppColors.lightBgSurface;
      borderColor = AppColors.lightBorderDefault;
      borderWidth = AppSizes.borderThin;
    }

    return Container(
      // The bottom padding is 4 dp smaller: the actions carry 4 dp of
      // extra touch area above and below (Figma: 12 dp padding, 12 dp gaps).
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.s12,
        AppSpacing.s12,
        AppSpacing.s12,
        AppSpacing.s8,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _main(place),
          if (unavailable) ...[
            const SizedBox(height: AppSpacing.s12),
            _warning(),
            const SizedBox(height: AppSpacing.s12),
            _manualPrice(),
          ],
          const SizedBox(height: AppSpacing.s12),
          const Divider(
            height: AppSizes.borderThin,
            thickness: AppSizes.borderThin,
            color: AppColors.lightBorderDefault,
          ),
          const SizedBox(height: AppSpacing.s8),
          Row(
            spacing: AppSpacing.s20,
            children: [
              _TextAction(
                icon: AppIcons.refresh,
                label: AppStrings.replace,
                color: AppColors.lightTextBrand,
                onTap: widget.onReplace,
              ),
              _TextAction(
                icon: AppIcons.trash,
                label: AppStrings.remove,
                color: AppColors.lightTextSecondary,
                onTap: widget.onRemove,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _main(PlanPlace place) {
    final manual = place.manualPriceEgp;
    return Row(
      spacing: AppSpacing.s12,
      children: [
        SizedBox.square(
          dimension: AppSizes.planThumb,
          child: PlaceImage(
            place.imageUrl,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s2,
            children: [
              Text(
                tr(place.name),
                style: AppTextStyles.body16SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Row(
                spacing: AppSpacing.s4,
                children: [
                  const AppIcon(
                    AppIcons.clock,
                    size: AppSizes.iconXs,
                    color: AppColors.lightIconSecondary,
                  ),
                  Flexible(
                    child: Text(
                      tr(
                        '${Formatters.time24(place.startMinutes)} · '
                        '${Formatters.duration(place.durationMinutes)}',
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: place.isUnavailable
              ? [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.s4,
                    children: [
                      const AppIcon(
                        AppIcons.triangleAlert,
                        size: AppSizes.iconXs,
                        color: AppColors.lightIconWarning,
                      ),
                      Text(
                        AppStrings.unavailable,
                        style: AppTextStyles.caption12SemiBold.copyWith(
                          color: AppColors.lightTextWarning,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    tr(
                      manual == null
                          ? AppStrings.notInBudget
                          : Formatters.egp(manual),
                    ),
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextTertiary,
                    ),
                  ),
                ]
              : [
                  Text(
                    AppStrings.expected,
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextTertiary,
                    ),
                  ),
                  Text(
                    tr(planPrice(place.priceEgp!)),
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                ],
        ),
      ],
    );
  }

  Widget _warning() => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.s8,
    children: [
      const AppIcon(
        AppIcons.info,
        size: AppSizes.iconSm,
        color: AppColors.lightIconWarning,
      ),
      Expanded(
        child: Text(
          AppStrings.unavailableBody,
          style: AppTextStyles.caption12Regular.copyWith(
            color: AppColors.lightTextWarning,
          ),
        ),
      ),
    ],
  );

  Widget _manualPrice() => Row(
    spacing: AppSpacing.s8,
    children: [
      Expanded(
        child: Text(
          AppStrings.enterPriceManually,
          style: AppTextStyles.caption12SemiBold.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
      ),
      Container(
        width: AppSizes.manualPriceWidth,
        height: AppSizes.manualPriceHeight,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
        decoration: BoxDecoration(
          color: AppColors.lightBgSurface,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: AppColors.lightBorderStrong),
        ),
        child: Row(
          spacing: AppSpacing.s6,
          children: [
            Expanded(
              child: TextField(
                controller: _price,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(7),
                ],
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
                cursorColor: AppColors.lightBorderFocus,
                decoration: InputDecoration.collapsed(
                  hintText: AppStrings.amount,
                  hintStyle: AppTextStyles.body14Regular.copyWith(
                    color: AppColors.lightTextDisabled,
                  ),
                ),
                onChanged: (v) => widget.onManualPrice(int.tryParse(v)),
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
              ),
            ),
            Text(
              AppStrings.egpCode,
              style: AppTextStyles.caption12SemiBold.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

/// Replace / Remove text action: 16 dp icon + Caption/12 SemiBold, with
/// 4 dp of padding above and below for a bigger touch area.
class _TextAction extends StatelessWidget {
  const _TextAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s6,
            children: [
              AppIcon(icon, size: AppSizes.iconSm, color: color),
              Text(
                tr(label),
                style: AppTextStyles.caption12SemiBold.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Nile Dinner Cruise is the most expensive place in your plan" (47:3732).
class MostExpensiveHint extends StatelessWidget {
  const MostExpensiveHint({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s6,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: AppSpacing.s2),
          child: AppIcon(
            AppIcons.info,
            size: AppSizes.iconXs,
            color: AppColors.lightTextAccent,
          ),
        ),
        Expanded(
          child: Text(
            tr(AppStrings.mostExpensivePlace(name)),
            style: AppTextStyles.caption12SemiBold.copyWith(
              color: AppColors.lightTextAccent,
            ),
          ),
        ),
      ],
    );
  }
}

/// The next day, collapsed (47:3489): canvas box with title, detail, day
/// total and a chevron. Tapping it opens that day.
class CollapsedDayCard extends StatelessWidget {
  const CollapsedDayCard({
    super.key,
    required this.day,
    required this.namesOnly,
    required this.onTap,
  });

  final PlanDay day;
  final bool namesOnly;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lightBgCanvas,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s16),
          child: Row(
            spacing: AppSpacing.s12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(
                        AppStrings.dayTitle(
                          day.dayNumber,
                          Formatters.weekdayDayMonth(day.date),
                        ),
                      ),
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      tr(planDayDetail(day, namesOnly: namesOnly)),
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                Formatters.egp(day.totalEgp),
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              const AppIcon(
                AppIcons.chevronDown,
                color: AppColors.lightIconSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Loading skeleton for Plan review.
class PlanReviewSkeleton extends StatelessWidget {
  const PlanReviewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s8,
        AppSpacing.s16,
        AppSpacing.s24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s16,
        children: [
          SizedBox(height: 172, child: SkeletonBox(radius: AppRadius.tripCard)),
          SizedBox(height: AppSizes.chip, child: SkeletonBox()),
          SizedBox(height: 50, child: SkeletonBox(radius: AppRadius.md)),
          SizedBox(height: 120, child: SkeletonBox()),
          SizedBox(height: 120, child: SkeletonBox()),
        ],
      ),
    );
  }
}
