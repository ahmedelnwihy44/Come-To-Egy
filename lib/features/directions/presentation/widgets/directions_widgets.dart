import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../data/models/directions.dart';
import '../../../../core/utils/data_text.dart';

// ---------------------------------------------------------------------------
// Labels shared by the list and the route screens.

String modeIcon(TravelMode mode) => switch (mode) {
  TravelMode.metro => AppIcons.metro,
  TravelMode.ride => AppIcons.car,
  TravelMode.taxi => AppIcons.taxi,
  TravelMode.flight => AppIcons.plane,
  TravelMode.train => AppIcons.train,
  TravelMode.sleeperTrain => AppIcons.bed,
};

String modeTitle(TravelMode mode) => switch (mode) {
  TravelMode.metro => AppStrings.modeMetro,
  TravelMode.ride => AppStrings.modeRide,
  TravelMode.taxi => AppStrings.modeTaxi,
  TravelMode.flight => AppStrings.modeFlight,
  TravelMode.train => AppStrings.modeTrain,
  TravelMode.sleeperTrain => AppStrings.modeSleeper,
};

/// "30 min", "1 h 5 min", "10 h".
String durationLabel(int minutes) => minutes < 60
    ? AppStrings.durationMinutes(minutes)
    : AppStrings.durationHoursMinutes(minutes ~/ 60, minutes % 60);

/// Big duration on a route screen: trains say "About 10 h".
String summaryDuration(RouteOption option) =>
    option.mode == TravelMode.train || option.mode == TravelMode.sleeperTrain
    ? AppStrings.aboutHours((option.minutes / 60).round())
    : durationLabel(option.minutes);

/// The line under an option's name (8:275).
String optionSubtitle(RouteOption option) {
  final trip = option.longTrip;
  return switch (option.mode) {
    TravelMode.metro => AppStrings.metroOptionLine(
      option.lines.map(AppStrings.lineLabel).join(' ${AppStrings.routeArrow} '),
      option.stopCount,
    ),
    TravelMode.ride => AppStrings.rideOptionLine,
    TravelMode.taxi => AppStrings.taxiOptionLine,
    TravelMode.flight => AppStrings.flightOptionLine(
      trip?.airline ?? '',
      trip?.fromCode ?? trip?.fromCity ?? '',
      trip?.toCode ?? trip?.toCity ?? '',
    ),
    TravelMode.train => AppStrings.trainOptionLine(
      trip?.fromHub ?? '',
      trip?.toCity ?? '',
    ),
    TravelMode.sleeperTrain => AppStrings.sleeperOptionLine(
      trip?.fromCity ?? '',
    ),
  };
}

/// Why the first option is recommended (104:10743, 104:10887).
String? recommendationNote(DirectionsResult result) {
  final best = result.recommended;
  if (best == null) return null;
  final metro = result.option(TravelMode.metro);
  final car = result.option(TravelMode.ride) ?? result.option(TravelMode.taxi);
  return switch (best.mode) {
    TravelMode.metro =>
      car == null || best.minutes <= car.minutes
          ? AppStrings.metroRecommendedFaster
          : AppStrings.metroRecommendedSlower(best.minutes - car.minutes),
    TravelMode.ride =>
      metro == null
          ? AppStrings.rideRecommendedNoMetro
          : AppStrings.rideRecommendedFaster(metro.minutes - best.minutes),
    TravelMode.taxi => AppStrings.taxiRecommended(result.to.city),
    TravelMode.flight => AppStrings.flightRecommended,
    TravelMode.train || TravelMode.sleeperTrain => AppStrings.trainRecommended,
  };
}

/// Metro line colours on the network map.
Color metroLineColor(int line) => switch (line) {
  1 => AppColors.red500,
  2 => AppColors.yellow500,
  _ => AppColors.green500,
};

Color metroLineTextColor(int line) =>
    line == 2 ? AppColors.lightTextOnAccent : AppColors.lightTextOnBrand;

// ---------------------------------------------------------------------------

/// From / To card with the swap button (104:10638). [error] draws the red
/// border of "same place" (106:11592).
class PointsCard extends StatelessWidget {
  const PointsCard({
    super.key,
    required this.from,
    required this.to,
    required this.onFrom,
    required this.onTo,
    required this.onSwap,
    this.error = false,
  });

  /// Null while location is off (106:11241).
  final DirectionsPoint? from;
  final DirectionsPoint? to;
  final VoidCallback onFrom;
  final VoidCallback onTo;
  final VoidCallback? onSwap;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final from = this.from;
    final to = this.to;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.s16,
        AppSpacing.s4,
        AppSpacing.s12,
        AppSpacing.s4,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: error
              ? AppColors.lightBorderError
              : AppColors.lightBorderDefault,
        ),
      ),
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          Expanded(
            child: Column(
              children: [
                from == null
                    ? _PointRow(
                        icon: AppIcons.locateOff,
                        iconColor: AppColors.lightIconError,
                        label: AppStrings.fromLabel,
                        name: AppStrings.locationOff,
                        nameColor: AppColors.lightTextError,
                        subtitle: AppStrings.locationOffHint,
                        onTap: onFrom,
                      )
                    : _PointRow(
                        icon: from.isMyLocation
                            ? AppIcons.circleDot
                            : AppIcons.circleDot,
                        iconColor: AppColors.lightIconBrand,
                        label: AppStrings.fromLabel,
                        name: pointName(from),
                        subtitle: pointSubtitle(from),
                        onTap: onFrom,
                      ),
                const Divider(
                  height: AppSizes.borderThin,
                  thickness: AppSizes.borderThin,
                  color: AppColors.lightBorderDefault,
                ),
                _PointRow(
                  icon: AppIcons.mapPin,
                  iconColor: AppColors.lightIconRating,
                  label: AppStrings.toLabel,
                  name: to == null ? AppStrings.whereTo : pointName(to),
                  subtitle: to == null ? '' : pointSubtitle(to),
                  onTap: onTo,
                ),
              ],
            ),
          ),
          SwapButton(onPressed: onSwap),
        ],
      ),
    );
  }
}

String pointName(DirectionsPoint p) =>
    p.isMyLocation ? AppStrings.myLocation : p.name;

/// "Islamic Cairo · Day 2", or the address.
String pointSubtitle(DirectionsPoint p) =>
    p.dayNumber == null ? p.address : AppStrings.pointDay(p.area, p.dayNumber!);

class SwapButton extends StatelessWidget {
  const SwapButton({super.key, required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: AppStrings.swapPoints,
      excludeSemantics: true,
      child: Material(
        color: AppColors.lightBgSurface,
        shape: const CircleBorder(
          side: BorderSide(color: AppColors.lightBorderDefault),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox.square(
            dimension: AppSizes.iconButton,
            child: Center(
              child: AppIcon(
                AppIcons.arrowUpDown,
                size: AppSizes.iconMd,
                color: onPressed == null
                    ? AppColors.lightTextDisabled
                    : AppColors.lightIconPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PointRow extends StatelessWidget {
  const _PointRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.name,
    required this.subtitle,
    required this.onTap,
    this.nameColor = AppColors.lightTextPrimary,
  });

  final String icon;
  final Color iconColor;
  final String label;
  final String name;
  final Color nameColor;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$label: $name, $subtitle',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
          child: Row(
            spacing: AppSpacing.s12,
            children: [
              AppIcon(icon, size: AppSizes.iconMd, color: iconColor),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(label),
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextTertiary,
                      ),
                    ),
                    Text(
                      tr(name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body14SemiBold.copyWith(
                        color: nameColor,
                      ),
                    ),
                    if (subtitle.isNotEmpty)
                      Text(
                        tr(subtitle),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              const AppIcon(
                AppIcons.chevronRight,
                size: AppSizes.iconSm,
                color: AppColors.lightIconSecondary,
                mirrorInRtl: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Route Option (8:275): mode tile, name, line under it, time, chevron.
/// The recommended one has a 2 dp gold border and a badge.
class RouteOptionCard extends StatelessWidget {
  const RouteOptionCard({super.key, required this.option, required this.onTap});

  final RouteOption option;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final title = modeTitle(option.mode);
    final subtitle = optionSubtitle(option);
    final duration = durationLabel(option.minutes);
    final radius = BorderRadius.circular(AppRadius.lg);
    return Semantics(
      button: true,
      label: [
        if (option.recommended) AppStrings.recommendedBadge,
        title,
        subtitle,
        duration,
      ].join(', '),
      excludeSemantics: true,
      child: Material(
        color: AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: option.recommended
              ? const BorderSide(
                  color: AppColors.lightBgAccent,
                  width: AppSizes.borderThick,
                )
              : const BorderSide(color: AppColors.lightBorderDefault),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s12,
            ),
            child: Row(
              spacing: AppSpacing.s12,
              children: [
                ModeTile(mode: option.mode, size: AppSizes.modeIconTile),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: option.recommended ? AppSpacing.s2 : 0,
                    children: [
                      if (option.recommended)
                        AppBadge(
                          label: AppStrings.recommendedBadge,
                          type: AppBadgeType.accent,
                        ),
                      Text(
                        tr(title),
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
                Text(
                  tr(duration),
                  style: AppTextStyles.body16SemiBold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
                const AppIcon(
                  AppIcons.chevronRight,
                  size: AppSizes.iconMd,
                  color: AppColors.lightIconSecondary,
                  mirrorInRtl: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Mode icon on brand/subtle (44 in the list, 48 on route screens).
class ModeTile extends StatelessWidget {
  const ModeTile({super.key, required this.mode, required this.size});

  final TravelMode mode;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.lightBgBrandSubtle,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: AppIcon(
        modeIcon(mode),
        size: AppSizes.iconLg,
        color: AppColors.lightIconBrand,
      ),
    );
  }
}

/// Section title over the options: "3 ways to get there".
class OptionsHeader extends StatelessWidget {
  const OptionsHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          tr(title),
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
    );
  }
}

enum StateTone { subtle, warning, error }

/// Directions states (106:11241 to 106:11506): 72 dp tinted icon tile,
/// title, body, a primary and an outline action.
class DirectionsStateBlock extends StatelessWidget {
  const DirectionsStateBlock({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.tone = StateTone.subtle,
    this.primaryLabel,
    this.primaryIcon,
    this.onPrimary,
    this.secondaryLabel,
    this.secondaryIcon,
    this.onSecondary,
  });

  final String icon;
  final StateTone tone;
  final String title;
  final String body;
  final String? primaryLabel;
  final String? primaryIcon;
  final VoidCallback? onPrimary;
  final String? secondaryLabel;
  final String? secondaryIcon;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final (background, iconColor) = switch (tone) {
      StateTone.subtle => (
        AppColors.lightBgSubtle,
        AppColors.lightIconSecondary,
      ),
      StateTone.warning => (
        AppColors.lightBgWarningSubtle,
        AppColors.lightIconWarning,
      ),
      StateTone.error => (
        AppColors.lightBgErrorSubtle,
        AppColors.lightIconError,
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s8,
            AppSpacing.s32,
            AppSpacing.s8,
            AppSpacing.s8,
          ),
          child: Column(
            spacing: AppSpacing.s12,
            children: [
              Container(
                width: AppSizes.stateIconTile,
                height: AppSizes.stateIconTile,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: background,
                  shape: BoxShape.circle,
                ),
                child: AppIcon(
                  icon,
                  size: AppSizes.iconStateGlyph,
                  color: iconColor,
                ),
              ),
              Text(
                tr(title),
                textAlign: TextAlign.center,
                style: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Text(
                tr(body),
                textAlign: TextAlign.center,
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
        if (primaryLabel != null || secondaryLabel != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s16 + AppSpacing.s8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s12,
              children: [
                if (primaryLabel != null)
                  AppButton(
                    label: primaryLabel!,
                    leadingIcon: primaryIcon,
                    onPressed: onPrimary,
                  ),
                if (secondaryLabel != null)
                  AppButton(
                    label: secondaryLabel!,
                    leadingIcon: secondaryIcon,
                    type: AppButtonType.secondary,
                    onPressed: onSecondary,
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Options while the routes load.
class OptionsSkeleton extends StatelessWidget {
  const OptionsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s12,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: SizedBox(
            width: 160,
            height: 40,
            child: SkeletonBox(radius: AppRadius.xs),
          ),
        ),
        SizedBox(height: 82, child: SkeletonBox(radius: AppRadius.lg)),
        SizedBox(height: 70, child: SkeletonBox(radius: AppRadius.lg)),
        SizedBox(height: 70, child: SkeletonBox(radius: AppRadius.lg)),
      ],
    );
  }
}
