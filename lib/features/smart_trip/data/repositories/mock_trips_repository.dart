import '../../../../core/resources/images.dart';
import '../../../../core/services/photo_picker.dart';
import '../../../../core/storage/local_database.dart';
import '../models/active_trip.dart';
import '../models/create_trip_request.dart';
import '../models/exchange_rates.dart';
import '../models/memories.dart';
import '../models/plan_generation.dart';
import '../models/trip_model.dart';
import '../models/trip_plan.dart';
import 'mock_active_trip_data.dart';
import 'mock_memories_data.dart';
import 'mock_plan_data.dart';
import 'mock_trip_edit.dart';
import 'trips_repository.dart';
import '../../../../core/utils/data_text.dart';

/// Fake Smart Trip API with network-like delays, built around "today" so the
/// active trip is always on day 2 (sample data from Figma 46:2941).
/// [failNextRequests] makes the next N calls fail with a network error.
/// [fitPlansToBudget] false returns plans as built, even over the budget,
/// to show the Over budget fallback.
/// Every response is round-tripped through JSON like a real one.
///
/// With [store] (Hive), plans, saved trips, tracker amounts and memory
/// photos are kept on the device, so they come back after a restart.
class MockTripsRepository implements TripsRepository {
  MockTripsRepository({
    this.delay = const Duration(milliseconds: 700),
    this.stepDelay = const Duration(milliseconds: 1100),
    this.failNextRequests = 0,
    this.fitPlansToBudget = true,
    DateTime Function()? clock,
    JsonStore? store,
  }) : _clock = clock ?? DateTime.now,
       _store = store {
    _restore();
  }

  final JsonStore? _store;

  static const _plansKey = 'plans';
  static const _savedTripsKey = 'saved_trips';
  static const _tracksKey = 'tracks';
  static const _photosKey = 'photos';
  static const _countersKey = 'counters';

  /// Loads what an earlier launch saved. Unreadable data is skipped.
  void _restore() {
    final store = _store;
    if (store == null) return;
    T? read<T>(T Function() parse) {
      try {
        return parse();
      } catch (_) {
        return null;
      }
    }

    final plans = store.readMap(_plansKey) ?? const {};
    for (final e in plans.entries) {
      final plan = read(
        () => TripPlan.fromJson(e.value as Map<String, dynamic>),
      );
      if (plan != null) _plans[e.key] = plan;
    }
    for (final t in store.readList(_savedTripsKey) ?? const []) {
      final trip = read(() => TripModel.fromJson(t as Map<String, dynamic>));
      if (trip != null) _savedTrips.add(trip);
    }
    final tracks = store.readMap(_tracksKey) ?? const {};
    for (final e in tracks.entries) {
      final track = read(
        () => ActiveTrip.fromJson(e.value as Map<String, dynamic>),
      );
      if (track != null) _tracks[e.key] = track;
    }
    final photos = store.readMap(_photosKey) ?? const {};
    for (final trip in photos.entries) {
      final byPlace = read(
        () => {
          for (final place in (trip.value as Map<String, dynamic>).entries)
            place.key: [
              for (final p in place.value as List)
                MemoryPhoto.fromJson(p as Map<String, dynamic>),
            ],
        },
      );
      if (byPlace != null) _photos[trip.key] = byPlace;
    }
    final counters = store.readMap(_countersKey) ?? const {};
    _planCounter = (counters['plan'] as num?)?.toInt() ?? 0;
    _photoCounter = (counters['photo'] as num?)?.toInt() ?? 0;
  }

  /// Saves the whole state; it is small enough to write in one go.
  Future<void> _persist() async {
    final store = _store;
    if (store == null) return;
    await store.write(_plansKey, {
      for (final e in _plans.entries) e.key: e.value.toJson(),
    });
    await store.write(_savedTripsKey, [
      for (final t in _savedTrips) t.toJson(),
    ]);
    await store.write(_tracksKey, {
      for (final e in _tracks.entries) e.key: e.value.toJson(),
    });
    await store.write(_photosKey, {
      for (final trip in _photos.entries)
        trip.key: {
          for (final place in trip.value.entries)
            place.key: [for (final p in place.value) p.toJson()],
        },
    });
    await store.write(_countersKey, {
      'plan': _planCounter,
      'photo': _photoCounter,
    });
  }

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
        memoriesCount: _memories(_aswanId).photoCount,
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
    ticketCategory: t.ticketCategory,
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
    return track.copyWith(today: today);
  }

  Future<ActiveTrip> _update(
    String tripId,
    ActiveTrip Function(ActiveTrip) change,
  ) async {
    await _request(delay);
    final updated = change(_track(tripId));
    _tracks[tripId] = updated;
    await _persist();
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
  Future<ActiveTrip> updateTrip(String tripId, TripChanges changes) {
    // Round-trip the body like a real PATCH.
    final body = TripChanges.fromJson(changes.toJson());
    return _update(tripId, (t) => applyTripChanges(t, body));
  }

  /// Photos per trip id, then per stop id; sample photos on first use.
  final Map<String, Map<String, List<MemoryPhoto>>> _photos = {};
  int _photoCounter = 0;

  Map<String, List<MemoryPhoto>> _photosOf(String tripId) =>
      _photos[tripId] ??= mockMemoryPhotos(tripId);

  /// The folder of [tripId]: visited places (and any place that has
  /// photos) in trip order.
  TripMemories _memories(String tripId) {
    final trip = _track(tripId);
    final photos = _photosOf(tripId);
    return TripMemories(
      tripId: trip.id,
      tripName: trip.name,
      places: [
        for (final d in trip.days)
          for (final p in d.places)
            if (p.isVisited || (photos[p.id]?.isNotEmpty ?? false))
              MemoryPlace(
                placeId: p.id,
                name: p.name,
                dayNumber: d.dayNumber,
                date: d.date,
                photos: photos[p.id] ?? const [],
              ),
      ],
    );
  }

  /// Every trip id with its status, as on My trips.
  List<(String, TripStatus)> get _allTrips => [
    (_cairoLuxorId, TripStatus.active),
    for (final t in _savedTrips) (t.id, t.status),
    (_islamicCairoId, TripStatus.upcoming),
    (_aswanId, TripStatus.completed),
  ];

  @override
  Future<MemoriesOverview> getMemories() async {
    await _request(delay);
    MemoryFolder folder(String id, TripStatus status) {
      final memories = _memories(id);
      final withPhotos = memories.places.where((p) => p.photos.isNotEmpty);
      return MemoryFolder(
        tripId: id,
        name: memories.tripName,
        status: status,
        photoCount: memories.photoCount,
        placeCount: withPhotos.length,
        coverUrl: withPhotos.isEmpty
            ? null
            : withPhotos.first.photos.first.imageUrl,
      );
    }

    // Active first, then past trips, then the ones still to come (50:5396).
    const order = [
      TripStatus.active,
      TripStatus.completed,
      TripStatus.upcoming,
    ];
    final trips = [..._allTrips]
      ..sort((a, b) => order.indexOf(a.$2).compareTo(order.indexOf(b.$2)));
    final overview = MemoriesOverview(
      discoveriesCount: mockDiscoveriesCount,
      folders: [for (final (id, status) in trips) folder(id, status)],
    );
    return MemoriesOverview.fromJson(overview.toJson());
  }

  @override
  Future<TripMemories> getTripMemories(String tripId) async {
    await _request(delay);
    return TripMemories.fromJson(_memories(tripId).toJson());
  }

  @override
  Future<TripMemories> addMemoryPhotos(
    String tripId,
    String placeId,
    List<PickedPhoto> photos, {
    bool fromScan = false,
  }) async {
    await _request(delay);
    final place = _track(tripId).placeOf(placeId);
    // Gallery photos go only to places the user marked as visited.
    if (place == null || (!place.isVisited && !fromScan)) {
      throw const TripsException(TripsErrorKind.server);
    }
    final byPlace = _photosOf(tripId);
    byPlace[placeId] = [
      ...?byPlace[placeId],
      for (final photo in photos)
        MemoryPhoto(
          id: 'upload_${++_photoCounter}',
          // A real upload returns a URL; the mock keeps the bytes inline.
          imageUrl: Uri.dataFromBytes(
            photo.bytes,
            mimeType: photo.mimeType,
          ).toString(),
          fromScan: fromScan,
        ),
    ];
    await _persist();
    return TripMemories.fromJson(_memories(tripId).toJson());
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
    await _persist();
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
    final q = searchQuery(query);
    if (q.isEmpty) return const [];
    final inPlan = _plan(planId).places.map((p) => p.placeId).toSet();
    return searchablePlaces
        .where((p) => !inPlan.contains(p.id))
        .where((p) => searchText(p.name).contains(q))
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
    await _persist();
    return tripId;
  }
}
