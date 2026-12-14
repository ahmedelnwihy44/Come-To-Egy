import '../../../../core/resources/images.dart';
import '../models/create_trip_request.dart';
import '../models/exchange_rates.dart';
import '../models/plan_generation.dart';
import '../models/ticket_category.dart';
import '../models/trip_model.dart';
import 'trips_repository.dart';

/// Fake Smart Trip API with network-like delays, built around "today" so the
/// active trip is always on day 2 (sample data from Figma 46:2941).
/// [failNextRequests] makes the next N calls fail with a network error.
/// Every response is round-tripped through JSON like a real one.
class MockTripsRepository implements TripsRepository {
  MockTripsRepository({
    this.delay = const Duration(milliseconds: 700),
    this.stepDelay = const Duration(milliseconds: 1100),
    this.failNextRequests = 0,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final Duration delay;

  /// Time each AI step takes on "Building your trip…".
  final Duration stepDelay;
  int failNextRequests;
  final DateTime Function() _clock;

  int _planCounter = 0;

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
    final placeCount = request.interestMode == InterestMode.specificPlaces
        ? request.placeIds.length
        : (request.days * 2 + 2).clamp(3, 20);
    final pricedCount = placeCount > 1 ? placeCount - 1 : placeCount;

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
    _planCounter++;
    yield send(
      PlanGenerationUpdate(
        completedSteps: GenerationStep.values.length,
        placeCount: placeCount,
        pricedCount: pricedCount,
        planId: 'plan_$_planCounter',
      ),
    );
  }
}
