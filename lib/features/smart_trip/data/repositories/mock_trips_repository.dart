import '../../../../core/resources/images.dart';
import '../models/active_trip.dart';
import '../models/create_trip_request.dart';
import '../models/exchange_rates.dart';
import '../models/plan_generation.dart';
import '../models/ticket_category.dart';
import '../models/trip_model.dart';
import '../models/trip_plan.dart';
import 'mock_active_trip_data.dart';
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

  /// Tracker state per trip id, made on first use (Active trip).
  final Map<String, ActiveTrip> _tracks = {};

  static const _cairoLuxorId = 'trip_cairo_luxor';
  static const _islamicCairoId = 'trip_islamic_cairo';
  static const _aswanId = 'trip_aswan';

  @override
  Future<List<TripModel>> getTrips() async {
    await _request(delay);
    final trips = [
      _summary(
        _track(_cairoLuxorId),
        TripStatus.active,
        AppImages.placePyramids,
      ),
      _summary(
        _track(_islamicCairoId),
        TripStatus.upcoming,
        AppImages.placeMuizz,
      ),
      _summary(
        _track(_aswanId),
        TripStatus.completed,
        AppImages.placeAbuSimbel,
        memoriesCount: 18,
      ),
    ];
    trips.insertAll(1, _savedTrips);
    return trips.map((t) => TripModel.fromJson(t.toJson())).toList();
  }

  /// My trips numbers worked out from the tracker, like the backend would.
  TripModel _summary(
    ActiveTrip t,
    TripStatus status,
    String cover, {
    int memoriesCount = 0,
  }) => TripModel(
    id: t.id,
    name: t.name,
    startDate: t.days.first.date,
    days: t.dayCount,
    ticketCategory: TicketCategory.tourist,
    status: status,
    coverUrl: cover,
    currentDay: t.currentDayNumber,
    placeCount: t.placeCount,
    visitedCount: t.visitedCount,
    budgetEgp: t.currentBudgetEgp,
    spentEgp: t.spentEgp,
    fundEgp: t.fundEgp,
    memoriesCount: memoriesCount,
  );

  /// The tracker for [tripId], with today's date. Throws if unknown.
  ActiveTrip _track(String tripId) {
    final today = _today;
    final track = _tracks[tripId] ??= switch (tripId) {
      _cairoLuxorId => mockCairoLuxorTrip(tripId, today),
      _islamicCairoId => mockIslamicCairoTrip(
        tripId,
        today,
        today.add(const Duration(days: 19)),
      ),
      _aswanId => mockAswanTrip(tripId, today, DateTime(today.year, 1, 10)),
      _
          when tripId.startsWith('trip_') &&
              _plans.containsKey(tripId.substring(5)) =>
        trackFromPlan(tripId, _plans[tripId.substring(5)]!, today),
      _ => throw const TripsException(TripsErrorKind.server),
    };
    return ActiveTrip(
      id: track.id,
      name: track.name,
      today: today,
      budgetEgp: track.budgetEgp,
      days: track.days,
    );
  }

  Future<ActiveTrip> _update(
    String tripId,
    ActiveTrip Function(ActiveTrip) change,
  ) async {
    await _request(delay);
    final updated = change(_track(tripId));
    _tracks[tripId] = updated;
    return ActiveTrip.fromJson(updated.toJson());
  }

  @override
  Future<ActiveTrip> getActiveTrip(String tripId) => _update(tripId, (t) => t);

  @override
  Future<ActiveTrip> markVisited(String tripId, String placeId, int paidEgp) =>
      _update(tripId, (t) => t.withPaid(placeId, paidEgp));

  @override
  Future<ActiveTrip> undoVisit(String tripId, String placeId) =>
      _update(tripId, (t) => t.withUndo(placeId));

  @override
  Future<ActiveTrip> skipPlace(String tripId, String placeId) =>
      _update(tripId, (t) => t.withSkipped(placeId));

  @override
  Future<ActiveTrip> movePlace(String tripId, String placeId, int dayNumber) =>
      _update(tripId, (t) => t.withMoved(placeId, dayNumber - 1));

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
