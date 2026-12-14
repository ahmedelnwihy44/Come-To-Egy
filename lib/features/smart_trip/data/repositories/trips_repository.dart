import '../models/create_trip_request.dart';
import '../models/exchange_rates.dart';
import '../models/plan_generation.dart';
import '../models/trip_model.dart';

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
}
