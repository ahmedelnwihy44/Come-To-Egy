import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../data/models/trip_model.dart';
import '../smart_trip_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// Active trip card (Figma 46:2964): cover with "Active trip" badge, name,
/// dates · days · ticket, day progress, Budget / Spent / Fund and "Open trip".
class ActiveTripCard extends StatelessWidget {
  const ActiveTripCard({super.key, required this.trip, required this.onOpen});

  final TripModel trip;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final meta = [
      Formatters.dateRange(trip.startDate, trip.endDate),
      AppStrings.daysCount(trip.days),
      AppStrings.ticketLabel(trip.ticketCategory.label),
    ].join(' ${AppStrings.dot} ');

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.tripCard),
        border: Border.all(color: AppColors.lightBorderDefault),
        boxShadow: AppShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: AppSizes.tripCover,
            child: Stack(
              fit: StackFit.expand,
              children: [
                PlaceImage(trip.coverUrl),
                PositionedDirectional(
                  top: AppSpacing.s12,
                  start: AppSpacing.s12,
                  child: AppBadge(
                    label: AppStrings.activeTrip,
                    type: AppBadgeType.accent,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s12,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s2,
                  children: [
                    Text(
                      tr(trip.name),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.heading20SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Row(
                      spacing: AppSpacing.s6,
                      children: [
                        const AppIcon(
                          AppIcons.calendar,
                          size: AppSizes.iconXs,
                          color: AppColors.lightIconSecondary,
                        ),
                        Expanded(
                          child: Text(
                            tr(meta),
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
                _Progress(trip: trip),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.s12,
                    children: [
                      _Stat(
                        label: AppStrings.budget,
                        value: trip.budgetEgp == null
                            ? AppStrings.openBudgetValue
                            : Formatters.egp(trip.budgetEgp!),
                      ),
                      _Stat(
                        label: AppStrings.spent,
                        value: Formatters.egp(trip.spentEgp),
                      ),
                      _Stat(
                        label: AppStrings.fund,
                        value: Formatters.signedEgp(trip.fundEgp),
                        valueColor: trip.fundEgp < 0
                            ? AppColors.lightTextError
                            : trip.fundEgp > 0
                            ? AppColors.lightTextSuccess
                            : AppColors.lightTextPrimary,
                      ),
                    ],
                  ),
                ),
                AppButton(
                  label: AppStrings.openTrip,
                  size: AppButtonSize.small,
                  leadingIcon: AppIcons.arrowRight,
                  onPressed: onOpen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.trip});

  final TripModel trip;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s6,
      children: [
        Row(
          spacing: AppSpacing.s8,
          children: [
            Expanded(
              child: Text(
                tr(AppStrings.dayOfDays(trip.currentDay, trip.days)),
                style: AppTextStyles.caption12SemiBold.copyWith(
                  color: AppColors.lightTextBrand,
                ),
              ),
            ),
            Text(
              tr(AppStrings.placesVisited(trip.visitedCount, trip.placeCount)),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.full),
          child: LinearProgressIndicator(
            value: trip.progress,
            minHeight: AppSizes.tripProgress,
            backgroundColor: AppColors.lightBgSubtle,
            color: AppColors.lightBgBrand,
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s10),
        decoration: BoxDecoration(
          color: AppColors.lightBgCanvas,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shrinks long labels (Arabic "الرصيد الاحتياطي") instead of
            // cutting them.
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                tr(label),
                maxLines: 1,
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                tr(value),
                maxLines: 1,
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: valueColor ?? AppColors.lightTextPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Outlined list row used on My trips (46:3026, 46:3054): 16 radius,
/// 1 dp border/default, 12 padding, [leading], text and a chevron.
class TripListRow extends StatelessWidget {
  const TripListRow({
    super.key,
    required this.leading,
    required this.children,
    required this.onTap,
  });

  final Widget leading;
  final List<Widget> children;
  final VoidCallback onTap;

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
          padding: const EdgeInsets.all(AppSpacing.s12),
          child: Row(
            spacing: AppSpacing.s12,
            children: [
              leading,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s2,
                  children: children,
                ),
              ),
              const AppIcon(
                AppIcons.chevronRight,
                color: AppColors.lightIconPrimary,
                mirrorInRtl: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Other trips row (46:3026): cover, name, dates · days, status badge + note.
class TripRow extends StatelessWidget {
  const TripRow({super.key, required this.trip, required this.onTap});

  final TripModel trip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final completed = trip.status == TripStatus.completed;
    final dates = completed
        ? Formatters.monthYear(trip.startDate)
        : Formatters.dateRange(trip.startDate, trip.endDate);

    return TripListRow(
      onTap: onTap,
      leading: SizedBox.square(
        dimension: AppSizes.tripThumb,
        child: PlaceImage(
          trip.coverUrl,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      children: [
        Text(
          tr(trip.name),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.body16SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Text(
          tr('$dates ${AppStrings.dot} ${AppStrings.daysCount(trip.days)}'),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.caption12Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        Row(
          spacing: AppSpacing.s8,
          children: [
            AppBadge(
              label: completed
                  ? AppStrings.tripCompleted
                  : AppStrings.tripUpcoming,
              type: completed ? AppBadgeType.success : AppBadgeType.neutral,
            ),
            Flexible(
              child: Text(
                tr(
                  completed
                      ? AppStrings.memoriesCount(trip.memoriesCount)
                      : AppStrings.tripNotActive,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Memories entry (46:3054): gold folder tile, title and subtitle.
class MemoriesRow extends StatelessWidget {
  const MemoriesRow({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TripListRow(
      onTap: onTap,
      leading: Container(
        width: AppSizes.memoriesIcon,
        height: AppSizes.memoriesIcon,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.lightBgAccentSubtle,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: const AppIcon(
          AppIcons.folder,
          size: AppSizes.iconMemories,
          color: AppColors.lightTextAccent,
        ),
      ),
      children: [
        Text(
          AppStrings.memories,
          style: AppTextStyles.body16SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Text(
          AppStrings.memoriesSubtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.caption12Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }
}

/// Colour of a [TripNote]: neutral bg/subtle (46:3048), brand (46:3472),
/// warning (47:3328 unpriced places) or success (47:4017 new cost).
/// [plain] and [accent] (section 14 notes) use text/primary.
enum TripNoteTone { neutral, brand, warning, success, error, plain, accent }

/// Info note (46:3048, 46:3564): icon + Caption/12 on a tinted box.
class TripNote extends StatelessWidget {
  const TripNote({
    super.key,
    required this.text,
    this.icon = AppIcons.info,
    this.tone = TripNoteTone.neutral,
  });

  final String text;
  final String icon;
  final TripNoteTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, color, iconColor) = switch (tone) {
      TripNoteTone.neutral => (
        AppColors.lightBgSubtle,
        AppColors.lightTextSecondary,
        AppColors.lightTextSecondary,
      ),
      TripNoteTone.brand => (
        AppColors.lightBgBrandSubtle,
        AppColors.lightTextBrand,
        AppColors.lightTextBrand,
      ),
      TripNoteTone.warning => (
        AppColors.lightBgWarningSubtle,
        AppColors.lightTextWarning,
        AppColors.lightIconWarning,
      ),
      TripNoteTone.success => (
        AppColors.lightBgSuccessSubtle,
        AppColors.lightTextSuccess,
        AppColors.lightIconSuccess,
      ),
      TripNoteTone.error => (
        AppColors.lightBgErrorSubtle,
        AppColors.lightTextError,
        AppColors.lightIconError,
      ),
      TripNoteTone.plain => (
        AppColors.lightBgSubtle,
        AppColors.lightTextPrimary,
        AppColors.lightIconSecondary,
      ),
      TripNoteTone.accent => (
        AppColors.lightBgAccentSubtle,
        AppColors.lightTextPrimary,
        AppColors.lightIconRating,
      ),
    };
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s10,
        children: [
          AppIcon(icon, size: AppSizes.iconSave, color: iconColor),
          Expanded(
            child: Text(
              tr(text),
              style: AppTextStyles.caption12Regular.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// Loading skeleton for My trips.
class MyTripsSkeleton extends StatelessWidget {
  const MyTripsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s20,
      children: [
        SizedBox(height: 380, child: SkeletonBox(radius: AppRadius.tripCard)),
        SizedBox(
          height: AppSizes.buttonLarge,
          child: SkeletonBox(radius: AppRadius.md),
        ),
        SizedBox(height: 90, child: SkeletonBox()),
        SizedBox(height: 90, child: SkeletonBox()),
      ],
    );
  }
}
