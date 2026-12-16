import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../data/models/directions.dart';
import 'directions_widgets.dart';
import '../../../../core/utils/data_text.dart';

BoxDecoration get _card => BoxDecoration(
  color: AppColors.lightBgSurface,
  borderRadius: BorderRadius.circular(AppRadius.lg),
  border: Border.all(color: AppColors.lightBorderDefault),
);

/// Top card of a route screen (105:10988): mode tile, badge, big time,
/// line under it, then From / To.
class RouteSummaryCard extends StatelessWidget {
  const RouteSummaryCard({
    super.key,
    required this.mode,
    required this.recommended,
    required this.duration,
    required this.subtitle,
    required this.fromText,
    required this.toText,
  });

  final TravelMode mode;
  final bool recommended;
  final String duration;
  final String subtitle;
  final String fromText;
  final String toText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: _card,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s12,
        children: [
          Row(
            spacing: AppSpacing.s12,
            children: [
              ModeTile(mode: mode, size: AppSizes.routeIconTile),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s2,
                  children: [
                    if (recommended)
                      AppBadge(
                        label: AppStrings.recommendedBadge,
                        type: AppBadgeType.accent,
                      ),
                    Text(
                      tr(duration),
                      style: AppTextStyles.heading24Bold.copyWith(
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
            ],
          ),
          const Divider(
            height: AppSizes.borderThin,
            thickness: AppSizes.borderThin,
            color: AppColors.lightBorderDefault,
          ),
          _EndRow(
            icon: AppIcons.circleDot,
            iconColor: AppColors.lightIconBrand,
            label: AppStrings.fromLabel,
            value: fromText,
          ),
          _EndRow(
            icon: AppIcons.mapPin,
            iconColor: AppColors.lightIconRating,
            label: AppStrings.toLabel,
            value: toText,
          ),
        ],
      ),
    );
  }
}

class _EndRow extends StatelessWidget {
  const _EndRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final String icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s10,
      children: [
        AppIcon(icon, size: AppSizes.iconSm, color: iconColor),
        SizedBox(
          width: AppSizes.summaryLabelWidth,
          child: Text(
            tr(label),
            style: AppTextStyles.caption12Regular.copyWith(
              color: AppColors.lightTextTertiary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            tr(value),
            style: AppTextStyles.body14SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

/// Section title on route screens: "Your route", "Trip details".
class RouteSectionTitle extends StatelessWidget {
  const RouteSectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      tr(text),
      style: AppTextStyles.body16SemiBold.copyWith(
        color: AppColors.lightTextPrimary,
      ),
    );
  }
}

/// Metro steps on a timeline (105:11015).
class MetroStepsCard extends StatelessWidget {
  const MetroStepsCard({super.key, required this.steps});

  final List<MetroStep> steps;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < steps.length; i++) {
      final step = steps[i];
      final last = i == steps.length - 1;
      final isFinalWalk =
          step.kind == MetroStepKind.walk &&
          i > 0 &&
          steps.sublist(0, i).any((s) => s.kind == MetroStepKind.ride);
      final (tileColor, icon, lineColor) = switch (step.kind) {
        MetroStepKind.walk => (
          AppColors.neutral300,
          AppIcons.footprints,
          AppColors.neutral200,
        ),
        MetroStepKind.ride => (
          metroLineColor(step.line!),
          AppIcons.metro,
          metroLineColor(step.line!),
        ),
        MetroStepKind.change => (
          AppColors.neutral300,
          AppIcons.arrowLeftRight,
          AppColors.neutral200,
        ),
        MetroStepKind.arrive => (
          AppColors.sand500,
          AppIcons.mapPin,
          AppColors.neutral200,
        ),
      };
      final iconColor = step.kind == MetroStepKind.ride
          ? metroLineTextColor(step.line!)
          : AppColors.lightIconOnBrand;
      final (title, detail) = switch (step.kind) {
        MetroStepKind.walk => (
          isFinalWalk
              ? AppStrings.getOffAndWalk(step.station)
              : AppStrings.walkToStation(step.station),
          AppStrings.walkDetail(step.minutes, AppStrings.meters(step.meters)),
        ),
        MetroStepKind.ride => (
          AppStrings.takeLine(step.line!, step.towards),
          AppStrings.rideDetail(step.stops.length, step.minutes),
        ),
        MetroStepKind.change => (
          AppStrings.changeAt(step.station, step.line!),
          AppStrings.changeDetail(
            AppStrings.metroLineColor(step.line!),
            step.line!,
            step.minutes,
          ),
        ),
        MetroStepKind.arrive => (step.station, AppStrings.youHaveArrived),
      };
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s12,
            children: [
              Column(
                spacing: AppSpacing.s4,
                children: [
                  Container(
                    width: AppSizes.metroStepTile,
                    height: AppSizes.metroStepTile,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: tileColor,
                      shape: BoxShape.circle,
                    ),
                    child: AppIcon(
                      icon,
                      size: AppSizes.iconXs,
                      color: iconColor,
                    ),
                  ),
                  if (!last)
                    Expanded(
                      child: Container(
                        width: AppSizes.metroLineWidth,
                        decoration: BoxDecoration(
                          color: lineColor,
                          borderRadius: BorderRadius.circular(AppRadius.xs),
                        ),
                      ),
                    ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: AppSpacing.s3,
                    bottom: last ? 0 : AppSpacing.s20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.s2,
                    children: [
                      if (step.kind == MetroStepKind.ride)
                        _LinePill(line: step.line!),
                      Text(
                        tr(title),
                        style: AppTextStyles.body14SemiBold.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                      Text(
                        tr(detail),
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                      if (step.kind == MetroStepKind.ride)
                        Text(
                          tr(AppStrings.stopsList(step.stops)),
                          style: AppTextStyles.caption12Regular.copyWith(
                            color: AppColors.lightTextTertiary,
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
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: _card,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rows,
      ),
    );
  }
}

class _LinePill extends StatelessWidget {
  const _LinePill({required this.line});

  final int line;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s8,
        vertical: AppSpacing.s2,
      ),
      decoration: BoxDecoration(
        color: metroLineColor(line),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        tr(AppStrings.lineLabel(line)),
        style: AppTextStyles.caption12SemiBold.copyWith(
          color: metroLineTextColor(line),
        ),
      ),
    );
  }
}

/// Label / value rows (105:11315 "Trip details").
class DetailRowsCard extends StatelessWidget {
  const DetailRowsCard({super.key, required this.rows});

  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s16,
        vertical: AppSpacing.s4,
      ),
      decoration: _card,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              const Divider(
                height: AppSizes.borderThin,
                thickness: AppSizes.borderThin,
                color: AppColors.lightBorderDefault,
              ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: AppSizes.detailLabelWidth,
                    child: Text(
                      tr(rows[i].$1),
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      tr(rows[i].$2),
                      style: AppTextStyles.body14Regular.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// "Show this to the driver" (105:11278): the Arabic address, large.
class DriverAddressCard extends StatelessWidget {
  const DriverAddressCard({
    super.key,
    required this.arabic,
    required this.english,
  });

  final String arabic;
  final String english;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgBrandSubtle,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.routeTipBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s6,
        children: [
          Row(
            spacing: AppSpacing.s6,
            children: [
              const AppIcon(
                AppIcons.languages,
                size: AppSizes.iconSm,
                color: AppColors.lightIconBrand,
              ),
              Text(
                AppStrings.showDriver,
                style: AppTextStyles.caption12SemiBold.copyWith(
                  color: AppColors.lightTextBrand,
                ),
              ),
            ],
          ),
          Text(
            tr(arabic),
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: AppTextStyles.heading24Bold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
          Text(
            tr(english),
            style: AppTextStyles.caption12Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Numbered steps (105:11291 "How to take a taxi").
class NumberedStepsCard extends StatelessWidget {
  const NumberedStepsCard({super.key, required this.steps});

  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: _card,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s12,
        children: [
          for (var i = 0; i < steps.length; i++)
            Row(
              spacing: AppSpacing.s12,
              children: [
                Container(
                  width: AppSizes.taxiStepNumber,
                  height: AppSizes.taxiStepNumber,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.lightBgBrand,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    tr('${i + 1}'),
                    style: AppTextStyles.caption12SemiBold.copyWith(
                      color: AppColors.lightTextOnBrand,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    tr(steps[i]),
                    style: AppTextStyles.body14Regular.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// "Open Uber" / "Open Careem" rows (105:11115).
class RideAppCard extends StatelessWidget {
  const RideAppCard({
    super.key,
    required this.title,
    required this.body,
    required this.onTap,
  });

  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg);
    return Semantics(
      button: true,
      label: '$title, $body',
      excludeSemantics: true,
      child: Material(
        color: AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: const BorderSide(color: AppColors.lightBorderDefault),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s16),
            child: Row(
              spacing: AppSpacing.s12,
              children: [
                Container(
                  width: AppSizes.iconButton,
                  height: AppSizes.iconButton,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.lightBgSubtle,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: const AppIcon(
                    AppIcons.car,
                    size: AppSizes.iconMd,
                    color: AppColors.lightIconPrimary,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(title),
                        style: AppTextStyles.body14SemiBold.copyWith(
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
                ),
                const AppIcon(
                  AppIcons.externalLink,
                  size: AppSizes.iconMd,
                  color: AppColors.lightIconBrand,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
