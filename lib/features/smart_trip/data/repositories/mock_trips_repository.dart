import '../../../../core/resources/images.dart';
import '../models/create_trip_request.dart';
import '../models/exchange_rates.dart';
import '../models/plan_generation.dart';
import '../models/ticket_category.dart';
import '../models/trip_model.dart';
import '../models/trip_plan.dart';
import 'mock_plan_data.dart';
import 'trips_repository.dart';

/// Fake Smart Trip API with network-like delays, built around "today" so the
/// active trip is always on day 2 (sample data from Figma 46:2941).
/// [failNextRequests] makes the next N calls fail with a network error.
/// [fitPlansToBudget] false returns plans as built, even over the budget,
/// to show the Over budget fallback.
/// Every response is round-tripped through JSON like a real one.
class MockTripsRepository implements TripsRepository {
  MockTripsRepository({
    this.delay = const Duration(milliseconds: 700),
    this.stepDelay = const Duration(milliseconds: 1100),
    this.failNextRequests = 0,
    this.fitPlansToBudget = true,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final Duration delay;

  /// Time each AI step takes on "Building your trip…".
  final Duration stepDelay;
  int failNextRequests;

  /// Whether generated plans are fitted to the budget, like the real model.
  final bool fitPlansToBudget;
  final DateTime Function() _clock;

  int _planCounter = 0;

  /// Plans made by [generatePlan], by id.
  final Map<String, TripPlan> _plans = {};

  /// Trips created with [savePlan], shown after the active trip.
  final List<TripModel> _savedTrips = [];

  Future<void> _request(Duration wait) async {
    await Future<void>.delayed(wait);
    if (failNextRequests > 0) {
      failNextRequests--;
      throw const TripsException(TripsErrorKind.network);
    }
  }

  DateTime get _today {
    final now = _clock();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  Future<List<TripModel>> getTrips() async {
    await _request(delay);
    final today = _today;
    final trips = [
      TripModel(
        id: 'trip_cairo_luxor',
        name: 'Cairo & Luxor Highlights',
        startDate: today.subtract(const Duration(days: 1)),
        days: 5,
        ticketCategory: TicketCategory.tourist,
        status: TripStatus.active,
        coverUrl: AppImages.placePyramids,
        currentDay: 2,
        placeCount: 12,
        visitedCount: 5,
        budgetEgp: 50000,
        spentEgp: 9500,
        fundEgp: 500,
      ),
      TripModel(
        id: 'trip_islamic_cairo',
        name: 'Islamic Cairo Weekend',
        startDate: today.add(const Duration(days: 19)),
        days: 2,
        ticketCategory: TicketCategory.tourist,
        status: TripStatus.upcoming,
        coverUrl: AppImages.placeMuizz,
        placeCount: 6,
        budgetEgp: 8000,
      ),
      TripModel(
        id: 'trip_aswan',
        name: 'Aswan & Abu Simbel',
        startDate: DateTime(today.year, 1, 10),
        days: 3,
        ticketCategory: TicketCategory.tourist,
        status: TripStatus.completed,
        coverUrl: AppImages.placeAbuSimbel,
        currentDay: 3,
        placeCount: 7,
        visitedCount: 7,
        budgetEgp: 20000,
        spentEgp: 18400,
        fundEgp: 1600,
        memoriesCount: 18,
      ),
    ];
    trips.insertAll(1, _savedTrips);
    return trips.map((t) => TripModel.fromJson(t.toJson())).toList();
  }

  @override
  Future<ExchangeRates> getExchangeRates() async {
    await _request(delay);
    final today = _today;
    final rates = ExchangeRates(
      egpPerUnit: const {
        'USD': 50.00,
        'EUR': 54.20,
        'GBP': 63.40,
        'SAR': 13.33,
        'AED': 13.61,
        ExchangeRates.egp: 1.00,
      },
      updatedAt: today.add(const Duration(hours: 9)),
    );
    return ExchangeRates.fromJson(rates.toJson());
  }

  @override
  Stream<PlanGenerationUpdate> generatePlan(CreateTripRequest request) async* {
    // Round-trip the request like a real POST body.
    request.toJson();
    final planId = 'plan_${++_planCounter}';
    final plan = buildMockPlan(planId, request, fitToBudget: fitPlansToBudget);
    final placeCount = plan.placeCount;
    final pricedCount = plan.places.where((p) => !p.isUnavailable).length;

    PlanGenerationUpdate send(PlanGenerationUpdate u) =>
        PlanGenerationUpdate.fromJson(u.toJson());

    await _request(stepDelay);
    yield send(PlanGenerationUpdate(completedSteps: 1, placeCount: placeCount));
    await _request(stepDelay);
    yield send(
      PlanGenerationUpdate(
        completedSteps: 2,
        placeCount: placeCount,
        pricedCount: pricedCount,
      ),
    );
    await _request(stepDelay);
    yield send(
      PlanGenerationUpdate(
        completedSteps: 3,
        placeCount: placeCount,
        pricedCount: pricedCount,
      ),
    );
    await _request(stepDelay);
    _plans[planId] = plan;
    yield send(
      PlanGenerationUpdate(
        completedSteps: GenerationStep.values.length,
        placeCount: placeCount,
        pricedCount: pricedCount,
        planId: planId,
      ),
    );
  }

  TripPlan _plan(String planId) {
    final plan = _plans[planId];
    if (plan == null) throw const TripsException(TripsErrorKind.server);
    return plan;
  }

  @override
  Future<TripPlan> getPlan(String planId) async {
    await _request(delay);
    return TripPlan.fromJson(_plan(planId).toJson());
  }

  @override
  Future<List<ReplacementOption>> getReplacementSuggestions(
    String planId,
    String planPlaceId,
  ) async {
    await _request(delay);
    final plan = _plan(planId);
    final inPlan = plan.places.map((p) => p.placeId).toSet();
    PlanPlace? current;
    for (final p in plan.places) {
      if (p.id == planPlaceId) current = p;
    }
    final cost = current?.costEgp;
    return replacementPool
        .where((p) => !inPlan.contains(p.id))
        .where((p) => cost == null || (p.priceEgp ?? 0) < cost)
        .take(3)
        .map((p) => ReplacementOption.fromJson(p.toOption().toJson()))
        .toList();
  }

  @override
  Future<List<ReplacementOption>> searchReplacementPlaces(
    String planId,
    String query,
  ) async {
    await _request(delay);
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final inPlan = _plan(planId).places.map((p) => p.placeId).toSet();
    return searchablePlaces
        .where((p) => !inPlan.contains(p.id))
        .where((p) => p.name.toLowerCase().contains(q))
        .map((p) => ReplacementOption.fromJson(p.toOption().toJson()))
        .toList();
  }

  @override
  Future<String> savePlan(TripPlan plan) async {
    await _request(delay);
    final saved = TripPlan.fromJson(plan.toJson());
    _plans[saved.id] = saved;
    final tripId = 'trip_${saved.id}';
    _savedTrips.removeWhere((t) => t.id == tripId);
    _savedTrips.add(
      TripModel(
        id: tripId,
        name: saved.name,
        startDate: saved.startDate,
        days: saved.days.length,
        ticketCategory: saved.ticketCategory,
        status: TripStatus.upcoming,
        coverUrl: saved.places.isEmpty ? null : saved.places.first.imageUrl,
        placeCount: saved.placeCount,
        budgetEgp: saved.budgetEgp,
      ),
    );
    return tripId;
  }
}
