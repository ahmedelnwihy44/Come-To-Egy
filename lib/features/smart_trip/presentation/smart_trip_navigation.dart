import 'package:flutter/material.dart';

import '../../../core/resources/strings.dart';
import '../../../core/routes/routes_manager.dart';
import '../data/models/create_trip_request.dart';
import '../data/models/ticket_category.dart';

/// Arguments for trip screens ([RoutesManager.activeTrip], plan review…).
class TripArgs {
  const TripArgs(this.tripId);

  final String tripId;
}

/// Arguments for [RoutesManager.generatingPlan].
class GeneratePlanArgs {
  const GeneratePlanArgs({
    required this.request,
    this.categoryNames = const [],
  });

  final CreateTripRequest request;

  /// Short names of the picked categories, for "Picked 12 places for …".
  final List<String> categoryNames;
}

/// Arguments for [RoutesManager.planReview].
class PlanReviewArgs {
  const PlanReviewArgs(this.planId);

  final String planId;
}

/// The Create trip wizard hides the bottom nav (CLAUDE.md §5), so it opens
/// on the root navigator, above the main screen.
Future<void> openCreateTrip(BuildContext context) => Navigator.of(
  context,
  rootNavigator: true,
).pushNamed(RoutesManager.createTrip);

/// Active trip and Memories keep the bottom nav: Smart Trip tab navigator.
Future<void> openTrip(BuildContext context, String tripId) => Navigator.of(
  context,
).pushNamed(RoutesManager.activeTrip, arguments: TripArgs(tripId));

Future<void> openMemories(BuildContext context) =>
    Navigator.of(context).pushNamed(RoutesManager.memories);

/// Ticket category name and description (Create trip step 1).
extension TicketCategoryText on TicketCategory {
  String get label => switch (this) {
    TicketCategory.tourist => AppStrings.ticketTourist,
    TicketCategory.foreignStudent => AppStrings.ticketForeignStudent,
    TicketCategory.egyptianAdult => AppStrings.ticketEgyptianAdult,
    TicketCategory.egyptianStudent => AppStrings.ticketEgyptianStudent,
  };

  String get description => switch (this) {
    TicketCategory.tourist => AppStrings.ticketTouristBody,
    TicketCategory.foreignStudent => AppStrings.ticketForeignStudentBody,
    TicketCategory.egyptianAdult => AppStrings.ticketEgyptianAdultBody,
    TicketCategory.egyptianStudent => AppStrings.ticketEgyptianStudentBody,
  };
}

/// Edit trip hides the bottom nav: root navigator. True when saved.
Future<bool> openEditTrip(BuildContext context, String tripId) async {
  final saved = await Navigator.of(
    context,
    rootNavigator: true,
  ).pushNamed(RoutesManager.editTrip, arguments: TripArgs(tripId));
  return saved == true;
}

/// A trip folder has its own "Add photos" bar instead of the bottom nav
/// (50:5510): root navigator.
Future<void> openTripFolder(BuildContext context, String tripId) =>
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed(RoutesManager.tripFolder, arguments: TripArgs(tripId));
