import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../data/models/active_trip.dart';
import '../../../../core/utils/data_text.dart';

/// Fund Tracker (Figma 45:3035): trip budget, On track / Over budget badge,
/// spent bar, Spent · Left · Day, and the Fund balance. The Fund row turns
/// red and negative when the user paid more than planned (114:9745).
class FundTracker extends StatelessWidget {
  const FundTracker({super.key, required this.trip});

  final ActiveTrip trip;

  @override
  Widget build(BuildContext context) {
    final budget = trip.currentBudgetEgp;
    final left = trip.leftEgp;
    final over = trip.isOverBudget;
    final fund = trip.fundEgp;
    final labelStyle = AppTextStyles.caption12Regular.copyWith(
      color: AppColors.overlayWhite85,
    );
    final valueStyle = AppTextStyles.body14SemiBold.copyWith(
      color: AppColors.lightTextOnBrand,
    );

    Widget stat(String label, String value) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tr(label), style: labelStyle),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(tr(value), maxLines: 1, style: valueStyle),
          ),
        ],
      ),
    );

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgBrand,
        borderRadius: BorderRadius.circular(AppRadius.tripCard),
        boxShadow: AppShadows.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s14,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s8,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.tripBudget, style: labelStyle),
                    Text(
                      tr(
                        budget == null
                            ? AppStrings.openBudget
                            : Formatters.egp(budget),
                      ),
                      style: AppTextStyles.heading24Bold.copyWith(
                        color: AppColors.lightTextOnBrand,
                      ),
                    ),
                  ],
                ),
              ),
              AppBadge(
                label: over ? AppStrings.overBudget : AppStrings.onTrack,
                type: over ? AppBadgeType.error : AppBadgeType.success,
              ),
            ],
          ),
          if (budget != null)
            _SpentBar(
              value: budget <= 0 ? 1 : trip.spentEgp / budget,
              color: over ? AppColors.lightIconError : AppColors.lightBgAccent,
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s8,
            children: [
              stat(AppStrings.spent, Formatters.egp(trip.spentEgp)),
              stat(
                AppStrings.left,
                left == null ? AppStrings.noAmount : Formatters.egp(left),
              ),
              stat(
                AppStrings.day,
                trip.hasStarted
                    ? AppStrings.dayXofY(trip.currentDayNumber, trip.dayCount)
                    : AppStrings.notStarted,
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.s12),
            decoration: BoxDecoration(
              color: over
                  ? AppColors.lightBgErrorSubtle
                  : AppColors.lightBgSurface,
              borderRadius: BorderRadius.circular(AppRadius.fundBox),
            ),
            child: Row(
              spacing: AppSpacing.s12,
              children: [
                Container(
                  width: AppSizes.fundIconBox,
                  height: AppSizes.fundIconBox,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: over
                        ? AppColors.lightBgSurface
                        : AppColors.lightBgAccentSubtle,
                    shape: BoxShape.circle,
                  ),
                  child: const AppIcon(
                    AppIcons.piggyBank,
                    color: AppColors.lightTextAccent,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.fund,
                        style: AppTextStyles.body14SemiBold.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                      Text(
                        tr(
                          over
                              ? AppStrings.fundOverBody
                              : AppStrings.fundSavedBody,
                        ),
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  Formatters.signedEgp(fund),
                  style: AppTextStyles.heading20SemiBold.copyWith(
                    color: fund < 0
                        ? AppColors.lightTextError
                        : fund > 0
                        ? AppColors.lightTextSuccess
                        : AppColors.lightTextPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 8 dp spent bar on bg/brand: white 25% track, gold fill (red when over).
class _SpentBar extends StatelessWidget {
  const _SpentBar({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: LinearProgressIndicator(
        value: value.clamp(0, 1),
        minHeight: AppSizes.planBar,
        backgroundColor: AppColors.overlayWhite25,
        color: color,
      ),
    );
  }
}

/// Day tabs (49:3936): "Day 2 · Today", a check on past days and a lock on
/// future ones.
class TrackDayTabs extends StatelessWidget {
  const TrackDayTabs({
    super.key,
    required this.trip,
    required this.selected,
    required this.onSelect,
  });

  final ActiveTrip trip;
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
          for (var i = 0; i < trip.dayCount; i++)
            AppChip(
              label: trip.timingOf(i) == DayTiming.today
                  ? AppStrings.todayTab(i + 1)
                  : AppStrings.dayTab(i + 1),
              icon: switch (trip.timingOf(i)) {
                DayTiming.past => AppIcons.circleCheck,
                DayTiming.today => null,
                DayTiming.future => AppIcons.lock,
              },
              selected: i == selected,
              onTap: () => onSelect(i),
            ),
        ],
      ),
    );
  }
}

/// Day header (49:3975): title, city and visited count, Planned and Paid.
class TrackDayHeader extends StatelessWidget {
  const TrackDayHeader({super.key, required this.trip, required this.index});

  final ActiveTrip trip;
  final int index;

  @override
  Widget build(BuildContext context) {
    final day = trip.days[index];
    final date = Formatters.weekdayDayMonth(day.date);
    final isToday = trip.timingOf(index) == DayTiming.today;
    final detail = trip.canMark(index)
        ? AppStrings.visitedOfPlaces(day.visitedCount, day.placeCount)
        : AppStrings.placesCount(day.placeCount);
    final paid = day.paidEgp;
    final paidColor = !day.hasVisited
        ? AppColors.lightTextTertiary
        : paid < day.visitedExpectedEgp
        ? AppColors.lightTextSuccess
        : paid > day.visitedExpectedEgp
        ? AppColors.lightTextError
        : AppColors.lightTextPrimary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s10,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr(
                isToday
                    ? AppStrings.todayTitle(day.dayNumber, date)
                    : AppStrings.dayTitle(day.dayNumber, date),
              ),
              style: AppTextStyles.heading20SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
            Text(
              tr(AppStrings.dayCityLine(day.city, detail)),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
        Row(
          spacing: AppSpacing.s8,
          children: [
            _DayStat(
              label: AppStrings.planned,
              value: Formatters.egp(day.plannedEgp),
              color: AppColors.lightTextPrimary,
            ),
            _DayStat(
              label: AppStrings.paid,
              value: day.hasVisited
                  ? Formatters.egp(paid)
                  : AppStrings.noAmount,
              color: paidColor,
            ),
          ],
        ),
      ],
    );
  }
}

class _DayStat extends StatelessWidget {
  const _DayStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s8,
        ),
        decoration: BoxDecoration(
          color: AppColors.lightBgCanvas,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr(label),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
            Text(
              tr(value),
              style: AppTextStyles.body14SemiBold.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

/// How a Track Place row looks.
enum TrackPlaceMode { visited, pending, locked }

/// Track Place (Figma 45:3034).
/// - Visited (45:2988): brand border, ticked, the amount paid, the Fund
///   difference, the pencil (Edit or undo, 49:4368) and the memory and
///   directions links.
/// - Pending (49:4843): "Enter amount"; entering it marks the place visited.
/// - Locked (49:4612): a future day, "Locked until Sat 14 Mar".
class TrackPlaceCard extends StatefulWidget {
  const TrackPlaceCard({
    super.key,
    required this.place,
    required this.mode,
    required this.dayDate,
    required this.onPaid,
    required this.onEdit,
    required this.onDirections,
    required this.onMemory,
  });

  final TrackPlace place;
  final TrackPlaceMode mode;

  /// The day's date, for "Locked until …".
  final DateTime dayDate;
  final ValueChanged<int> onPaid;
  final VoidCallback onEdit;
  final VoidCallback onDirections;
  final VoidCallback onMemory;

  @override
  State<TrackPlaceCard> createState() => _TrackPlaceCardState();
}

class _TrackPlaceCardState extends State<TrackPlaceCard> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// Marks the place visited with the typed amount; with none, asks for it.
  void _submit() {
    final amount = int.tryParse(_controller.text.replaceAll(',', ''));
    if (amount == null) {
      _focus.requestFocus();
      return;
    }
    _focus.unfocus();
    widget.onPaid(amount);
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    final mode = widget.mode;
    final locked = mode == TrackPlaceMode.locked;
    final visited = mode == TrackPlaceMode.visited;
    final infoColor = locked
        ? AppColors.lightTextSecondary
        : AppColors.lightTextPrimary;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: locked ? AppColors.lightBgCanvas : AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: visited
              ? AppColors.lightBgBrand
              : AppColors.lightBorderDefault,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s12,
        children: [
          Row(
            spacing: AppSpacing.s12,
            children: [
              _TrackCheckbox(mode: mode, onTap: _submit),
              Opacity(
                opacity: locked ? 0.6 : 1,
                child: SizedBox.square(
                  dimension: AppSizes.trackThumb,
                  child: PlaceImage(
                    place.imageUrl,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(place.name),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: locked
                            ? AppColors.lightTextSecondary
                            : infoColor,
                      ),
                    ),
                    Text(
                      tr(
                        AppStrings.expectedPrice(
                          Formatters.egp(place.expectedEgp),
                        ),
                      ),
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              switch (mode) {
                TrackPlaceMode.visited => AppBadge(
                  label: AppStrings.visited,
                  type: AppBadgeType.success,
                ),
                TrackPlaceMode.pending => AppBadge(
                  label: AppStrings.pending,
                  type: AppBadgeType.warning,
                ),
                TrackPlaceMode.locked => AppBadge(label: AppStrings.upcoming),
              },
            ],
          ),
          Row(
            spacing: AppSpacing.s8,
            children: [
              Text(
                AppStrings.paid,
                style: AppTextStyles.caption12SemiBold.copyWith(
                  color: locked
                      ? AppColors.lightTextDisabled
                      : AppColors.lightTextSecondary,
                ),
              ),
              Expanded(child: _amountField(place, mode)),
              if (visited) ...[
                // Hugs its text as in Figma, but never squeezes the field
                // out on narrow screens or with large text.
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.fundDiffMaxWidth,
                  ),
                  child: _FundDiff(fund: place.fundEgp),
                ),
                _EditButton(onTap: widget.onEdit),
              ],
            ],
          ),
          if (!locked) ...[
            const Divider(
              height: AppSizes.borderThin,
              thickness: AppSizes.borderThin,
              color: AppColors.lightBorderDefault,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (visited)
                  Flexible(
                    child: _LinkAction(
                      icon: AppIcons.image,
                      label: AppStrings.addMemoryPhoto,
                      onTap: widget.onMemory,
                    ),
                  ),
                Flexible(
                  child: _LinkAction(
                    icon: AppIcons.navigation,
                    label: AppStrings.getDirections,
                    onTap: widget.onDirections,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _amountField(TrackPlace place, TrackPlaceMode mode) {
    final locked = mode == TrackPlaceMode.locked;
    final Widget value = switch (mode) {
      TrackPlaceMode.visited => Text(
        Formatters.thousands(place.paidEgp ?? 0),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.body14SemiBold.copyWith(
          color: AppColors.lightTextPrimary,
        ),
      ),
      TrackPlaceMode.pending => TextField(
        controller: _controller,
        focusNode: _focus,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.done,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onSubmitted: (_) => _submit(),
        cursorColor: AppColors.lightBgBrand,
        style: AppTextStyles.body14SemiBold.copyWith(
          color: AppColors.lightTextPrimary,
        ),
        decoration: InputDecoration.collapsed(
          hintText: AppStrings.enterAmount,
          hintStyle: AppTextStyles.body14Regular.copyWith(
            color: AppColors.lightTextDisabled,
          ),
        ),
      ),
      TrackPlaceMode.locked => Text(
        tr(AppStrings.lockedUntil(Formatters.weekdayDayMonth(widget.dayDate))),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.body14Regular.copyWith(
          color: AppColors.lightTextDisabled,
        ),
      ),
    };
    return Container(
      height: AppSizes.trackField,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
      decoration: BoxDecoration(
        color: locked ? AppColors.lightBgSubtle : AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(
          color: locked
              ? AppColors.lightBorderDefault
              : AppColors.lightBorderStrong,
        ),
      ),
      child: Row(
        spacing: AppSpacing.s6,
        children: [
          Expanded(child: value),
          Flexible(
            flex: 0,
            child: Text(
              AppStrings.egpCode,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: AppTextStyles.caption12SemiBold.copyWith(
                color: locked
                    ? AppColors.lightTextDisabled
                    : AppColors.lightTextSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 20 dp checkbox: ticked (visited), empty (pending; tap to save the typed
/// amount) or grey with a lock (future day).
class _TrackCheckbox extends StatelessWidget {
  const _TrackCheckbox({required this.mode, required this.onTap});

  final TrackPlaceMode mode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Widget box = switch (mode) {
      TrackPlaceMode.visited => Container(
        width: AppSizes.checkbox,
        height: AppSizes.checkbox,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.lightBgBrand,
          borderRadius: BorderRadius.circular(AppRadius.checkbox),
        ),
        child: const AppIcon(
          AppIcons.check,
          size: AppSizes.iconXs,
          color: AppColors.lightIconOnBrand,
        ),
      ),
      TrackPlaceMode.pending => Container(
        width: AppSizes.checkbox,
        height: AppSizes.checkbox,
        decoration: BoxDecoration(
          color: AppColors.lightBgSurface,
          borderRadius: BorderRadius.circular(AppRadius.checkbox),
          border: Border.all(
            color: AppColors.lightBorderStrong,
            width: AppSizes.borderMedium,
          ),
        ),
      ),
      TrackPlaceMode.locked => Container(
        width: AppSizes.checkbox,
        height: AppSizes.checkbox,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.lightBgDisabled,
          borderRadius: BorderRadius.circular(AppRadius.xs),
        ),
        child: const AppIcon(
          AppIcons.lock,
          size: AppSizes.iconLockSm,
          color: AppColors.lightIconSecondary,
        ),
      ),
    };
    if (mode != TrackPlaceMode.pending) {
      return Semantics(
        checked: mode == TrackPlaceMode.visited,
        enabled: false,
        child: box,
      );
    }
    return Semantics(
      checked: false,
      button: true,
      label: AppStrings.visited,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: box,
      ),
    );
  }
}

/// "+200 to fund" (green), "−500 over plan" (red) or "No change".
class _FundDiff extends StatelessWidget {
  const _FundDiff({required this.fund});

  final int fund;

  @override
  Widget build(BuildContext context) {
    final (label, background, color) = fund > 0
        ? (
            AppStrings.toFund(Formatters.thousands(fund)),
            AppColors.lightBgSuccessSubtle,
            AppColors.lightTextSuccess,
          )
        : fund < 0
        ? (
            AppStrings.overPlan(Formatters.thousands(-fund)),
            AppColors.lightBgErrorSubtle,
            AppColors.lightTextError,
          )
        : (
            AppStrings.noChange,
            AppColors.lightBgSubtle,
            AppColors.lightTextSecondary,
          );
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s8,
        vertical: AppSpacing.s2,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        tr(label),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.caption12SemiBold.copyWith(color: color),
      ),
    );
  }
}

/// 32 dp pencil button (opens Edit or undo amount).
class _EditButton extends StatelessWidget {
  const _EditButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppStrings.editAmount,
      child: Material(
        color: AppColors.lightBgSubtle,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: const SizedBox.square(
            dimension: AppSizes.trackEditButton,
            child: Center(
              child: AppIcon(
                AppIcons.pencil,
                size: AppSizes.iconSm,
                color: AppColors.lightIconSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Brand text link with a 16 dp icon ("Get directions").
class _LinkAction extends StatelessWidget {
  const _LinkAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final String icon;
  final String label;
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
              AppIcon(
                icon,
                size: AppSizes.iconSm,
                color: AppColors.lightIconBrand,
              ),
              Flexible(
                child: Text(
                  tr(label),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.caption12SemiBold.copyWith(
                    color: AppColors.lightTextBrand,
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

/// Loading skeleton for Active trip.
class ActiveTripSkeleton extends StatelessWidget {
  const ActiveTripSkeleton({super.key});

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
          SizedBox(height: 258, child: SkeletonBox(radius: AppRadius.tripCard)),
          SizedBox(height: AppSizes.chip, child: SkeletonBox()),
          SizedBox(height: 116, child: SkeletonBox(radius: AppRadius.md)),
          SizedBox(height: 169, child: SkeletonBox()),
          SizedBox(height: 169, child: SkeletonBox()),
        ],
      ),
    );
  }
}
