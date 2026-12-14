import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/utils/external_links.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../smart_trip/presentation/widgets/trip_cards.dart';
import '../../../smart_trip/presentation/widgets/wizard_widgets.dart';
import '../../data/models/directions.dart';
import '../directions_navigation.dart';
import '../widgets/directions_widgets.dart';
import '../widgets/route_detail_widgets.dart';
import 'get_directions_screen.dart';

/// One way to get there: Metro (105:10962), Uber / Careem (105:11115),
/// Taxi (105:11225), Flight (105:11315), Train (105:11397) and Sleeper
/// train (105:11483).
class RouteDetailScreen extends StatelessWidget {
  const RouteDetailScreen({super.key, required this.args});

  final RouteDetailArgs args;

  DirectionsResult get result => args.result;
  RouteOption get option => args.option;

  @override
  Widget build(BuildContext context) {
    final between = result.betweenCities;
    String end(DirectionsPoint p) {
      final name = pointName(p);
      return between ? AppStrings.pointInCity(name, p.city) : name;
    }

    final subtitle = switch (option.mode) {
      TravelMode.metro => AppStrings.metroSummary(
        option.stopCount,
        option.changes,
      ),
      TravelMode.ride || TravelMode.taxi => AppStrings.byCar,
      TravelMode.flight => AppStrings.flightSubtitle,
      TravelMode.train => AppStrings.trainSubtitle,
      TravelMode.sleeperTrain => AppStrings.sleeperSubtitle,
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppTopBar(title: modeTitle(option.mode)),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s16,
                  AppSpacing.s8,
                  AppSpacing.s16,
                  AppSpacing.s24,
                ),
                children: [
                  RouteSummaryCard(
                    mode: option.mode,
                    recommended: option.recommended,
                    duration: summaryDuration(option),
                    subtitle: subtitle,
                    fromText: end(result.from),
                    toText: end(result.to),
                  ),
                  const SizedBox(height: AppSpacing.s16),
                  ..._body(context),
                ],
              ),
            ),
            WizardBottomBar(child: _bottomActions(context)),
          ],
        ),
      ),
    );
  }

  List<Widget> _body(BuildContext context) {
    const gap = SizedBox(height: AppSpacing.s16);
    final trip = option.longTrip;
    switch (option.mode) {
      case TravelMode.metro:
        return [
          const RouteSectionTitle(AppStrings.yourRoute),
          gap,
          MetroStepsCard(steps: option.metroSteps),
          gap,
          const TripNote(
            text: AppStrings.metroTicketNote,
            icon: AppIcons.ticket,
            tone: TripNoteTone.plain,
          ),
          gap,
          const TripNote(
            text: AppStrings.metroWomenNote,
            tone: TripNoteTone.plain,
          ),
        ];
      case TravelMode.ride:
        return [
          const RouteSectionTitle(AppStrings.bookYourRide),
          gap,
          RideAppCard(
            title: AppStrings.openUber,
            body: AppStrings.openUberBody,
            onTap: () => _openUber(context),
          ),
          const SizedBox(height: AppSpacing.s12),
          RideAppCard(
            title: AppStrings.openCareem,
            body: AppStrings.openCareemBody,
            onTap: () => _openCareem(context),
          ),
          gap,
          const TripNote(
            text: AppStrings.rideFareNote,
            tone: TripNoteTone.plain,
          ),
        ];
      case TravelMode.taxi:
        final to = result.to;
        return [
          DriverAddressCard(
            arabic: to.arabicAddress ?? pointName(to),
            english: to.isMyLocation
                ? to.address
                : '${pointName(to)}, ${to.area}',
          ),
          gap,
          const RouteSectionTitle(AppStrings.howToTakeTaxi),
          gap,
          const NumberedStepsCard(
            steps: [
              AppStrings.taxiStep1,
              AppStrings.taxiStep2,
              AppStrings.taxiStep3,
            ],
          ),
        ];
      case TravelMode.flight:
      case TravelMode.train:
      case TravelMode.sleeperTrain:
        if (trip == null) return const [];
        String hub(String name, String city) =>
            name.contains(city) ? name : '$name, $city';
        final onward = trip.onwardByRide
            ? AppStrings.onwardRide(pointName(result.to), trip.onwardMinutes)
            : AppStrings.onwardTaxi(pointName(result.to), trip.onwardMinutes);
        final (third, note, noteIcon) = switch (option.mode) {
          TravelMode.flight => (
            (AppStrings.airlineLabel, trip.airline ?? ''),
            AppStrings.flightNote,
            AppIcons.clock,
          ),
          TravelMode.train => (
            (AppStrings.ticketsLabel, AppStrings.trainTickets),
            AppStrings.trainNote,
            AppIcons.info,
          ),
          _ => (
            (AppStrings.cabinLabel, AppStrings.sleeperCabin),
            AppStrings.sleeperNote,
            AppIcons.info,
          ),
        };
        final isFlight = option.mode == TravelMode.flight;
        return [
          const RouteSectionTitle(AppStrings.tripDetails),
          gap,
          DetailRowsCard(
            rows: [
              (
                AppStrings.fromLabel,
                isFlight ? trip.fromHub : hub(trip.fromHub, trip.fromCity),
              ),
              (
                AppStrings.toLabel,
                isFlight ? trip.toHub : hub(trip.toHub, trip.toCity),
              ),
              third,
              (AppStrings.thenLabel, onward),
            ],
          ),
          gap,
          TripNote(text: note, icon: noteIcon, tone: TripNoteTone.plain),
        ];
    }
  }

  Widget _bottomActions(BuildContext context) {
    if (option.mode == TravelMode.ride) {
      return Row(
        spacing: AppSpacing.s12,
        children: [
          Expanded(
            child: AppButton(
              label: AppStrings.openUber,
              leadingIcon: AppIcons.externalLink,
              onPressed: () => _openUber(context),
            ),
          ),
          Expanded(
            child: AppButton(
              label: AppStrings.openCareem,
              leadingIcon: AppIcons.externalLink,
              type: AppButtonType.secondary,
              onPressed: () => _openCareem(context),
            ),
          ),
        ],
      );
    }
    return AppButton(
      label: AppStrings.openInGoogleMaps,
      leadingIcon: AppIcons.externalLink,
      onPressed: () => openInMaps(
        context,
        from: result.from,
        to: result.to,
        mode: option.mode,
      ),
    );
  }

  Future<void> _openUber(BuildContext context) async {
    final from = result.from;
    final ok = await ExternalLinks.openUber(
      pickup: from.isMyLocation ? null : from.geo,
      dropoff: result.to.geo,
      dropoffName: pointName(result.to),
    );
    if (!ok && context.mounted) {
      showAppSnackBar(context, AppStrings.errorOpenLink);
    }
  }

  Future<void> _openCareem(BuildContext context) async {
    final ok = await ExternalLinks.openCareem();
    if (!ok && context.mounted) {
      showAppSnackBar(context, AppStrings.errorOpenLink);
    }
  }
}
