import 'package:flutter/material.dart';

import '../../../core/routes/routes_manager.dart';

class HotelDetailsArgs {
  const HotelDetailsArgs(this.hotelId);

  final String hotelId;
}

/// Search hides the bottom nav (95:7997): root navigator. Completes with
/// the text to search for (a query or a city), or null.
Future<String?> openHotelSearch(BuildContext context) async {
  final result = await Navigator.of(
    context,
    rootNavigator: true,
  ).pushNamed(RoutesManager.hotelSearch);
  return result is String ? result : null;
}

/// Hotel details hide the bottom nav (CLAUDE.md §5): root navigator.
Future<void> openHotelDetails(BuildContext context, String hotelId) =>
    Navigator.of(context, rootNavigator: true).pushNamed(
      RoutesManager.hotelDetails,
      arguments: HotelDetailsArgs(hotelId),
    );
