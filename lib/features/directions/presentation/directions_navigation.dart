import 'package:flutter/material.dart';

import '../../../core/routes/routes_manager.dart';
import '../data/models/directions.dart';

/// Get directions to a stop of the active trip.
class DirectionsArgs {
  const DirectionsArgs({required this.tripId, required this.stopId});

  final String tripId;
  final String stopId;
}

/// Choose start point (104:10910) or Where to? (104:11044).
class ChoosePointArgs {
  const ChoosePointArgs({
    required this.isStart,
    required this.other,
    required this.tripPoints,
    required this.myLocation,
  });

  final bool isStart;
  final DirectionsPoint? other;
  final List<DirectionsPoint> tripPoints;
  final DirectionsPoint? myLocation;
}

/// A way to get there, opened from the list (105:10962 to 105:11483).
class RouteDetailArgs {
  const RouteDetailArgs({required this.result, required this.option});

  final DirectionsResult result;
  final RouteOption option;
}

/// Directions hide the bottom nav (CLAUDE.md §5): root navigator.
Future<void> openDirections(
  BuildContext context, {
  required String tripId,
  required String stopId,
}) => Navigator.of(context, rootNavigator: true).pushNamed(
  RoutesManager.getDirections,
  arguments: DirectionsArgs(tripId: tripId, stopId: stopId),
);

/// Popped by a choose-point screen when the user taps swap.
class SwapPoints {
  const SwapPoints();
}

/// The picked point, [SwapPoints], or null when the user went back.
Future<Object?> choosePoint(BuildContext context, ChoosePointArgs args) async {
  final picked = await Navigator.of(context).pushNamed(
    args.isStart
        ? RoutesManager.chooseStartPoint
        : RoutesManager.chooseDestination,
    arguments: args,
  );
  return picked is DirectionsPoint || picked is SwapPoints ? picked : null;
}

String routeFor(TravelMode mode) => switch (mode) {
  TravelMode.metro => RoutesManager.routeMetro,
  TravelMode.ride => RoutesManager.routeUberCareem,
  TravelMode.taxi => RoutesManager.routeTaxi,
  TravelMode.flight => RoutesManager.routeFlight,
  TravelMode.train => RoutesManager.routeTrain,
  TravelMode.sleeperTrain => RoutesManager.routeSleeperTrain,
};

Future<void> openRouteDetail(
  BuildContext context,
  DirectionsResult result,
  RouteOption option,
) => Navigator.of(context).pushNamed(
  routeFor(option.mode),
  arguments: RouteDetailArgs(result: result, option: option),
);
