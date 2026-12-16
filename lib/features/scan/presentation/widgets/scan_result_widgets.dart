import 'package:flutter/material.dart';

import '../../../../core/widgets/radio_dot.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../providers/scan_provider.dart';
import '../../../smart_trip/data/models/trip_model.dart';
import '../../../../core/utils/data_text.dart';

/// "Recognized · 98% match" pill on the hero (67:5577).
class RecognizedPill extends StatelessWidget {
  const RecognizedPill({super.key, required this.label, this.icon});

  final String label;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.s8,
        AppSpacing.s6,
        AppSpacing.s12,
        AppSpacing.s6,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.full),
        boxShadow: AppShadows.sm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.s6,
        children: [
          AppIcon(
            icon ?? AppIcons.circleCheck,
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
    );
  }
}

String tripBadgeLabel(TripStatus status) => switch (status) {
  TripStatus.active => AppStrings.inActiveTrip,
  TripStatus.upcoming => AppStrings.inUpcomingTrip,
  TripStatus.completed => AppStrings.inPastTrip,
};

String tripStatusLabel(TripStatus status) => switch (status) {
  TripStatus.active => AppStrings.activeTripLabel,
  TripStatus.upcoming => AppStrings.upcomingTripLabel,
  TripStatus.completed => AppStrings.pastTripLabel,
};

/// Save card (in a trip 67:5581, not in a trip 68:5730, saved 68:6438).
class ScanSaveCard extends StatelessWidget {
  const ScanSaveCard({
    super.key,
    required this.photoUrl,
    required this.trip,
    required this.savedToTrip,
    required this.savedToDiscoveries,
    required this.saving,
    required this.onAddToTrip,
    required this.onSaveToDiscoveries,
    required this.onPlanTrip,
    required this.onView,
  });

  final String photoUrl;
  final ScanTripMatch? trip;
  final bool savedToTrip;
  final bool savedToDiscoveries;
  final bool saving;

  /// Primary button in the trip version.
  final VoidCallback onAddToTrip;

  /// Accent button (not in a trip) or the "instead" link (in a trip).
  final VoidCallback onSaveToDiscoveries;
  final VoidCallback onPlanTrip;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    final trip = this.trip;
    final inTrip = trip != null;
    final saved = savedToTrip || savedToDiscoveries;

    final Widget actions;
    if (saved) {
      actions = SavedNote(
        label: savedToTrip && trip != null
            ? AppStrings.savedToDayMemories(trip.dayNumber)
            : AppStrings.savedToDiscoveries,
        onView: onView,
      );
    } else if (inTrip) {
      actions = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppButton(
            label: AppStrings.addToTripMemories,
            leadingIcon: AppIcons.image,
            isLoading: saving,
            onPressed: onAddToTrip,
          ),
          _LinkButton(
            label: AppStrings.saveToDiscoveriesInstead,
            onTap: saving ? null : onSaveToDiscoveries,
          ),
        ],
      );
    } else {
      actions = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppButton(
            label: AppStrings.saveToDiscoveries,
            leadingIcon: AppIcons.folderPlus,
            type: AppButtonType.accent,
            isLoading: saving,
            onPressed: onSaveToDiscoveries,
          ),
          _LinkButton(
            label: AppStrings.planTripWithPlace,
            onTap: saving ? null : onPlanTrip,
          ),
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: inTrip ? AppColors.lightBgBrand : AppColors.lightBgAccent,
          width: AppSizes.borderMedium,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s14,
        children: [
          Row(
            spacing: AppSpacing.s12,
            children: [
              Container(
                width: AppSizes.scanThumb,
                height: AppSizes.scanThumb,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                    color: AppColors.white,
                    width: AppSizes.borderThick,
                  ),
                  boxShadow: AppShadows.sm,
                ),
                clipBehavior: Clip.antiAlias,
                child: AppImage(photoUrl),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s2,
                  children: [
                    AppBadge(
                      label: inTrip
                          ? tripBadgeLabel(trip.status)
                          : AppStrings.notInTrips,
                      type: inTrip ? AppBadgeType.brand : AppBadgeType.neutral,
                    ),
                    Text(
                      tr(
                        inTrip ? trip.tripName : AppStrings.saveItToDiscoveries,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      tr(
                        inTrip
                            ? AppStrings.tripStopLine(
                                trip.dayNumber,
                                Formatters.weekdayDayMonth(trip.date),
                                trip.stopName,
                              )
                            : AppStrings.personalCollection,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!saved)
            Text(
              tr(inTrip ? AppStrings.keepWithTrip : AppStrings.notInTripBody),
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          actions,
        ],
      ),
    );
  }
}

class _LinkButton extends StatelessWidget {
  const _LinkButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        minimumSize: const Size.fromHeight(AppSizes.minTouchTarget),
        foregroundColor: AppColors.lightTextBrand,
        textStyle: AppTextStyles.body14SemiBold,
      ),
      child: Text(tr(label)),
    );
  }
}

/// "Saved to Day 1 memories · View" (68:6438).
class SavedNote extends StatelessWidget {
  const SavedNote({super.key, required this.label, required this.onView});

  final String label;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.s12,
        AppSpacing.s4,
        AppSpacing.s4,
        AppSpacing.s4,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightBgSuccessSubtle,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        spacing: AppSpacing.s10,
        children: [
          const AppIcon(
            AppIcons.circleCheck,
            size: AppSizes.iconMd,
            color: AppColors.lightIconSuccess,
          ),
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(
                tr(label),
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: AppColors.lightTextSuccess,
                ),
              ),
            ),
          ),
          TextButton(
            onPressed: onView,
            style: TextButton.styleFrom(
              minimumSize: const Size(
                AppSizes.minTouchTarget,
                AppSizes.minTouchTarget,
              ),
              foregroundColor: AppColors.lightTextBrand,
              textStyle: AppTextStyles.body14SemiBold,
            ),
            child: Text(AppStrings.view),
          ),
        ],
      ),
    );
  }
}

/// 48 dp outline circle "Scan again" before Book tickets (67:5795).
class ScanAgainButton extends StatelessWidget {
  const ScanAgainButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.scanAgain,
      child: Semantics(
        button: true,
        label: AppStrings.scanAgain,
        excludeSemantics: true,
        child: Material(
          color: AppColors.lightBgSurface,
          shape: const CircleBorder(
            side: BorderSide(
              color: AppColors.lightBorderFocus,
              width: AppSizes.borderMedium,
            ),
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: const SizedBox.square(
              dimension: AppSizes.minTouchTarget,
              child: Center(
                child: AppIcon(
                  AppIcons.scanLine,
                  size: AppSizes.iconLg,
                  color: AppColors.lightIconBrand,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Dark toast near the top (68:6444): "Photo added to … · View".
class ScanToast extends StatelessWidget {
  const ScanToast({super.key, required this.message, required this.onView});

  final String message;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.toastBackground,
      borderRadius: BorderRadius.circular(AppRadius.md),
      elevation: 0,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.s16,
          AppSpacing.s4,
          AppSpacing.s4,
          AppSpacing.s4,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: AppShadows.md,
        ),
        child: Row(
          spacing: AppSpacing.s10,
          children: [
            const AppIcon(
              AppIcons.circleCheck,
              size: AppSizes.iconMd,
              color: AppColors.toastLink,
            ),
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  tr(message),
                  style: AppTextStyles.body14SemiBold.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: onView,
              style: TextButton.styleFrom(
                minimumSize: const Size(
                  AppSizes.minTouchTarget,
                  AppSizes.minTouchTarget,
                ),
                foregroundColor: AppColors.toastLink,
                textStyle: AppTextStyles.body14SemiBold,
              ),
              child: Text(AppStrings.view),
            ),
          ],
        ),
      ),
    );
  }
}

/// Where the photo goes, picked in the save sheets.
enum SaveDestination { trip, discoveries, newTrip }

Future<SaveDestination?> _showSheet(BuildContext context, Widget child) =>
    showModalBottomSheet<SaveDestination>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.lightBgSurface,
      barrierColor: AppColors.overlayScrim,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => child,
    );

/// Add to trip memories sheet (68:5857).
Future<SaveDestination?> showAddToTripSheet(
  BuildContext context, {
  required String photoUrl,
  required String placeName,
  required ScanTripMatch trip,
}) => _showSheet(
  context,
  _SaveSheet(
    title: AppStrings.addToTripMemories,
    body: AppStrings.addToTripSheetBody,
    photoUrl: photoUrl,
    placeName: placeName,
    options: [
      _Option(
        destination: SaveDestination.trip,
        icon: AppIcons.folder,
        brandTile: true,
        title: trip.tripName,
        subtitle: AppStrings.tripOptionLine(
          tripStatusLabel(trip.status),
          trip.stopName,
          trip.dayNumber,
        ),
      ),
      _Option(
        destination: SaveDestination.discoveries,
        icon: AppIcons.scan,
        title: AppStrings.myDiscoveries,
        subtitle: AppStrings.discoveriesOptionLine,
      ),
    ],
    confirmFor: (d) => d == SaveDestination.trip
        ? (AppStrings.saveToTripMemories, AppIcons.check, AppButtonType.primary)
        : (
            AppStrings.saveToDiscoveries,
            AppIcons.folderPlus,
            AppButtonType.accent,
          ),
  ),
);

/// Save to My Discoveries sheet (68:6045).
Future<SaveDestination?> showSaveToDiscoveriesSheet(
  BuildContext context, {
  required String photoUrl,
  required String placeName,
}) => _showSheet(
  context,
  _SaveSheet(
    title: AppStrings.saveToDiscoveries,
    body: AppStrings.discoveriesSheetBody(placeName),
    photoUrl: photoUrl,
    placeName: placeName,
    options: [
      _Option(
        destination: SaveDestination.discoveries,
        icon: AppIcons.scan,
        title: AppStrings.myDiscoveries,
        subtitle: AppStrings.personalCollection,
      ),
      _Option(
        destination: SaveDestination.newTrip,
        icon: AppIcons.folderPlus,
        title: AppStrings.planTripOption,
        subtitle: AppStrings.planNewTripLine,
      ),
    ],
    confirmFor: (d) => d == SaveDestination.discoveries
        ? (
            AppStrings.saveToDiscoveries,
            AppIcons.folderPlus,
            AppButtonType.accent,
          )
        : (AppStrings.planTripWithPlace, AppIcons.check, AppButtonType.primary),
  ),
);

class _Option {
  const _Option({
    required this.destination,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.brandTile = false,
  });

  final SaveDestination destination;
  final String icon;
  final String title;
  final String subtitle;
  final bool brandTile;
}

class _SaveSheet extends StatefulWidget {
  const _SaveSheet({
    required this.title,
    required this.body,
    required this.photoUrl,
    required this.placeName,
    required this.options,
    required this.confirmFor,
  });

  final String title;
  final String body;
  final String photoUrl;
  final String placeName;
  final List<_Option> options;
  final (String, String, AppButtonType) Function(SaveDestination) confirmFor;

  @override
  State<_SaveSheet> createState() => _SaveSheetState();
}

class _SaveSheetState extends State<_SaveSheet> {
  late SaveDestination _selected = widget.options.first.destination;

  @override
  Widget build(BuildContext context) {
    final (label, icon, type) = widget.confirmFor(_selected);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s12,
        AppSpacing.s16,
        MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s16,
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
              Semantics(
                header: true,
                child: Text(
                  tr(widget.title),
                  style: AppTextStyles.heading20SemiBold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
              ),
              Text(
                tr(widget.body),
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
          SizedBox(
            height: AppSizes.scanPreview,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(widget.photoUrl),
                  PositionedDirectional(
                    start: AppSpacing.s12,
                    end: AppSpacing.s12,
                    bottom: AppSpacing.s12,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: RecognizedPill(
                        icon: AppIcons.scan,
                        label: AppStrings.recognizedName(widget.placeName),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s10,
            children: [
              for (final o in widget.options)
                _OptionCard(
                  option: o,
                  selected: o.destination == _selected,
                  onTap: () => setState(() => _selected = o.destination),
                ),
            ],
          ),
          AppButton(
            label: label,
            leadingIcon: icon,
            type: type,
            onPressed: () => Navigator.of(context).pop(_selected),
          ),
        ],
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final _Option option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: Material(
        color: selected
            ? AppColors.lightBgBrandSubtle
            : AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(
            color: selected
                ? AppColors.lightBorderFocus
                : AppColors.lightBorderDefault,
            width: selected ? AppSizes.borderMedium : 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s14),
            child: Row(
              spacing: AppSpacing.s12,
              children: [
                Container(
                  width: AppSizes.saveOptionIcon,
                  height: AppSizes.saveOptionIcon,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: option.brandTile
                        ? AppColors.lightBgBrand
                        : AppColors.lightBgAccentSubtle,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: AppIcon(
                    option.icon,
                    size: AppSizes.iconMd,
                    color: option.brandTile
                        ? AppColors.white
                        : AppColors.lightTextAccent,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(option.title),
                        style: AppTextStyles.body14SemiBold.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                      Text(
                        tr(option.subtitle),
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.lightTextSecondary,
                        ),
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
