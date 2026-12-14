import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/utils/external_links.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/directions_provider.dart';
import '../../../smart_trip/presentation/widgets/trip_cards.dart';
import '../../data/models/directions.dart';
import '../directions_navigation.dart';
import '../widgets/directions_widgets.dart';

/// Get directions (Figma 104:10612 within a city, 104:10764 between
/// cities) and its states (106:11241 to 106:11592).
class GetDirectionsScreen extends StatelessWidget {
  const GetDirectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DirectionsProvider>();
    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(title: AppStrings.getDirections),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s16,
                  AppSpacing.s8,
                  AppSpacing.s16,
                  AppSpacing.s24,
                ),
                children: [
                  PointsCard(
                    from: provider.from,
                    to: provider.to,
                    error: provider.issue == DirectionsIssue.samePlace,
                    onFrom: () => _chooseStart(context),
                    onTo: () => _chooseDestination(context),
                    onSwap: provider.canSwap ? provider.swap : null,
                  ),
                  const SizedBox(height: AppSpacing.s16),
                  _Body(provider: provider),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _chooseStart(BuildContext context) async {
  final provider = context.read<DirectionsProvider>();
  final point = await choosePoint(
    context,
    ChoosePointArgs(
      isStart: true,
      other: provider.to,
      tripPoints: provider.tripPoints,
      myLocation: provider.myLocation,
    ),
  );
  if (point is SwapPoints) await provider.swap();
  if (point is DirectionsPoint) await provider.setFrom(point);
}

Future<void> _chooseDestination(BuildContext context) async {
  final provider = context.read<DirectionsProvider>();
  final point = await choosePoint(
    context,
    ChoosePointArgs(
      isStart: false,
      other: provider.from,
      tripPoints: provider.tripPoints,
      myLocation: provider.myLocation,
    ),
  );
  if (point is SwapPoints) await provider.swap();
  if (point is DirectionsPoint) await provider.setTo(point);
}

/// Google Maps from the start point (or the user's position) to the
/// destination.
Future<void> openInMaps(
  BuildContext context, {
  required DirectionsPoint? from,
  required DirectionsPoint? to,
  TravelMode? mode,
}) async {
  if (to == null) return;
  final ok = await ExternalLinks.openDirections(
    origin: from == null || from.isMyLocation ? null : from.geo,
    destination: to.geo,
    mode: switch (mode) {
      TravelMode.metro => MapsTravelMode.transit,
      TravelMode.ride || TravelMode.taxi => MapsTravelMode.driving,
      _ => null,
    },
  );
  if (!ok && context.mounted) {
    showAppSnackBar(context, AppStrings.errorOpenLink);
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.provider});

  final DirectionsProvider provider;

  @override
  Widget build(BuildContext context) {
    if (provider.state != LoadState.loaded) return const OptionsSkeleton();
    void maps() => openInMaps(context, from: provider.from, to: provider.to);

    return switch (provider.issue) {
      DirectionsIssue.none => _Options(result: provider.result!),
      DirectionsIssue.locationOff => DirectionsStateBlock(
        icon: AppIcons.locateOff,
        tone: StateTone.warning,
        title: AppStrings.turnOnLocation,
        body: AppStrings.turnOnLocationBody,
        primaryLabel: AppStrings.turnOnLocation,
        primaryIcon: AppIcons.locateFixed,
        onPrimary: provider.turnOnLocation,
        secondaryLabel: AppStrings.chooseAStartPoint,
        secondaryIcon: AppIcons.mapPin,
        onSecondary: () => _chooseStart(context),
      ),
      DirectionsIssue.noRoutes => DirectionsStateBlock(
        icon: AppIcons.searchX,
        title: AppStrings.noWaysTitle,
        body: AppStrings.noWaysBody,
        primaryLabel: AppStrings.openInGoogleMaps,
        primaryIcon: AppIcons.externalLink,
        onPrimary: maps,
        secondaryLabel: AppStrings.changeStartPoint,
        secondaryIcon: AppIcons.mapPin,
        onSecondary: () => _chooseStart(context),
      ),
      DirectionsIssue.offline => DirectionsStateBlock(
        icon: AppIcons.wifiOff,
        title: AppStrings.errorNetwork,
        body: AppStrings.offlineBody,
        primaryLabel: AppStrings.tryAgain,
        primaryIcon: AppIcons.refresh,
        onPrimary: provider.retry,
      ),
      DirectionsIssue.failed => DirectionsStateBlock(
        icon: AppIcons.cloudOff,
        tone: StateTone.error,
        title: AppStrings.routesErrorTitle,
        body: AppStrings.routesErrorBody,
        primaryLabel: AppStrings.tryAgain,
        primaryIcon: AppIcons.refresh,
        onPrimary: provider.retry,
        secondaryLabel: provider.to == null
            ? null
            : AppStrings.openInGoogleMaps,
        secondaryIcon: AppIcons.externalLink,
        onSecondary: maps,
      ),
      DirectionsIssue.samePlace => const TripNote(
        text: AppStrings.samePlaceNote,
        icon: AppIcons.triangleAlert,
        tone: TripNoteTone.error,
      ),
    };
  }
}

class _Options extends StatelessWidget {
  const _Options({required this.result});

  final DirectionsResult result;

  @override
  Widget build(BuildContext context) {
    final note = recommendationNote(result);
    final best = result.recommended;
    final subtitle = result.betweenCities
        ? AppStrings.betweenCities(
            result.from.city,
            result.to.city,
            result.roadKm,
          )
        : AppStrings.withinCity(result.to.city);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s16,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s12,
          children: [
            OptionsHeader(
              title: AppStrings.waysCount(result.options.length),
              subtitle: subtitle,
            ),
            for (final option in result.options)
              RouteOptionCard(
                option: option,
                onTap: () => openRouteDetail(context, result, option),
              ),
          ],
        ),
        if (note != null)
          TripNote(
            text: note,
            icon: AppIcons.sparkles,
            tone: TripNoteTone.accent,
          ),
        if (best?.mode == TravelMode.flight)
          const TripNote(
            text: AppStrings.flightTimeOnly,
            tone: TripNoteTone.plain,
          ),
        AppButton(
          label: AppStrings.openInGoogleMaps,
          leadingIcon: AppIcons.externalLink,
          type: AppButtonType.secondary,
          onPressed: () => openInMaps(
            context,
            from: result.from,
            to: result.to,
            mode: result.betweenCities ? null : best?.mode,
          ),
        ),
      ],
    );
  }
}
