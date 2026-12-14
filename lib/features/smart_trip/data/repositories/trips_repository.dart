import '../models/active_trip.dart';
import '../models/create_trip_request.dart';
import '../models/exchange_rates.dart';
import '../models/plan_generation.dart';
import '../models/trip_model.dart';
import '../models/trip_plan.dart';

/// Why a trips request failed.
enum TripsErrorKind { network, server }

class TripsException implements Exception {
  const TripsException(this.kind);

  final TripsErrorKind kind;

  bool get isNetwork => kind == TripsErrorKind.network;

  @override
  String toString() => 'TripsException(${kind.name})';
}

/// Smart Trip data: the user's trips, exchange rates and the AI planner.
/// Throws [TripsException] on failure.
abstract class TripsRepository {
  /// Active trip first, then upcoming, then completed.
  Future<List<TripModel>> getTrips();

  Future<ExchangeRates> getExchangeRates();

  /// Starts the AI planner and reports progress until the plan is ready.
  /// The stream ends with an update whose [PlanGenerationUpdate.planId] is
  /// set, or with a [TripsException]. Cancel the subscription to stop.
  Stream<PlanGenerationUpdate> generatePlan(CreateTripRequest request);

  /// The plan made by [generatePlan], for Plan review.
  Future<TripPlan> getPlan(String planId);

  /// Cheaper places the AI suggests instead of [planPlaceId] (Replace sheet).
  Future<List<ReplacementOption>> getReplacementSuggestions(
    String planId,
    String planPlaceId,
  );

  /// Places matching [query] that are not in plan [planId] yet.
  Future<List<ReplacementOption>> searchReplacementPlaces(
    String planId,
    String query,
  );

  /// Saves the reviewed plan as a trip and returns the new trip id.
  Future<String> savePlan(TripPlan plan);

  /// The trip's days and places with what was paid so far (Active trip).
  Future<ActiveTrip> getActiveTrip(String tripId);

  /// Marks a place visited with the amount paid, or edits that amount.
  Future<ActiveTrip> markVisited(String tripId, String placeId, int paidEgp);

  /// Clears the amount and marks the place as not visited.
  Future<ActiveTrip> undoVisit(String tripId, String placeId);

  /// Midnight prompt "Skip it": the expected price goes to the Fund.
  Future<ActiveTrip> skipPlace(String tripId, String placeId);

  /// Midnight prompt "Move to another day" ([dayNumber] starts at 1).
  Future<ActiveTrip> movePlace(String tripId, String placeId, int dayNumber);
}
