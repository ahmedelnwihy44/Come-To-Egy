import 'dart:convert';

import '../../../../core/services/location_service.dart';
import '../models/directions.dart';
import 'directions_repository.dart';
import 'mock_directions_data.dart';
import '../../../../core/utils/data_text.dart';

/// Mock backend for Get directions until the API is ready. Metro routes
/// are found on the sample network; car times come from the distance.
class MockDirectionsRepository implements DirectionsRepository {
  MockDirectionsRepository({
    this.delay = const Duration(milliseconds: 500),
    this.failNextRequests = 0,
    this.failKind = DirectionsErrorKind.network,
  });

  final Duration delay;

  /// The next [failNextRequests] route requests fail with [failKind].
  int failNextRequests;
  DirectionsErrorKind failKind;

  final List<String> _recents = [...mockRecentPointIds];

  /// Walk at most this far (straight line) to or from a metro station.
  static const maxWalkKm = 1.5;

  @override
  Future<DirectionsPoint> getPoint(String placeId) async {
    await _wait();
    final point = mockPoints[placeId];
    if (point == null) {
      throw const DirectionsException(
        DirectionsErrorKind.server,
        'Unknown place',
      );
    }
    return _roundTrip(point);
  }

  @override
  Future<DirectionsPoint> describeLocation(GeoPoint position) async {
    DirectionsPoint? nearest;
    var best = double.infinity;
    for (final p in mockPoints.values) {
      final d = p.geo.distanceKm(position);
      if (d < best) {
        best = d;
        nearest = p;
      }
    }
    final near = nearest!;
    final area = near.kind == PointKind.landmark && best <= 0.6
        ? 'Near ${near.name}, ${near.area}'
        : near.area;
    return DirectionsPoint.myLocation(
      area: area,
      city: regionOf(near.city),
      geo: position,
    );
  }

  @override
  Future<List<DirectionsPoint>> searchPoints(
    String query, {
    String? city,
  }) async {
    await _wait();
    final q = searchQuery(query);
    final region = city == null ? null : regionOf(city);
    final results = [
      for (final p in mockPoints.values)
        if ((q.isEmpty ||
                searchText(p.name).contains(q) ||
                searchText(p.address).contains(q)) &&
            (region == null || regionOf(p.city) == region))
          p,
    ]..sort((a, b) => a.name.compareTo(b.name));
    return [for (final p in results) _roundTrip(p)];
  }

  @override
  Future<List<DirectionsPoint>> recentPoints() async => [
    for (final id in _recents) _roundTrip(mockPoints[id]!),
  ];

  @override
  Future<void> addRecent(DirectionsPoint point) async {
    if (!mockPoints.containsKey(point.id)) return;
    _recents
      ..remove(point.id)
      ..insert(0, point.id);
    if (_recents.length > 5) _recents.removeLast();
  }

  @override
  Future<List<DirectionsPoint>> savedPoints() async => [
    for (final id in mockSavedPointIds) _roundTrip(mockPoints[id]!),
  ];

  @override
  Future<DirectionsPoint?> hotelIn(String city) async {
    final id = mockHotelIds[regionOf(city)];
    return id == null ? null : _roundTrip(mockPoints[id]!);
  }

  @override
  Future<DirectionsPoint> nearestAirport(GeoPoint near) async {
    final airports = [
      for (final id in mockAirportIds) mockPoints[id]!,
    ]..sort((a, b) => a.geo.distanceKm(near).compareTo(b.geo.distanceKm(near)));
    return _roundTrip(airports.first);
  }

  @override
  Future<DirectionsResult> getRoutes(
    DirectionsPoint from,
    DirectionsPoint to,
  ) async {
    await _wait();
    if (failNextRequests > 0) {
      failNextRequests--;
      throw DirectionsException(failKind);
    }
    final fromRegion = regionOf(from.city);
    final toRegion = regionOf(to.city);
    final result = fromRegion == toRegion
        ? _withinCity(from, to, fromRegion)
        : _betweenCities(from, to, fromRegion, toRegion);
    return DirectionsResult.fromJson(
      jsonDecode(jsonEncode(result.toJson())) as Map<String, dynamic>,
    );
  }

  // -------------------------------------------------------------------------

  DirectionsResult _withinCity(
    DirectionsPoint from,
    DirectionsPoint to,
    String region,
  ) {
    final car = carMinutes(from.geo.distanceKm(to.geo));
    final metro = region == 'Cairo' ? metroRoute(from, to) : null;
    final hasRide = rideRegions.contains(region);
    final metroWins = metro != null && metro.minutes - car <= 10;
    final options = [
      if (metro != null)
        RouteOption(
          mode: TravelMode.metro,
          minutes: metro.minutes,
          recommended: metroWins,
          metroSteps: metro.steps,
        ),
      if (hasRide)
        RouteOption(
          mode: TravelMode.ride,
          minutes: car,
          recommended: !metroWins,
        ),
      RouteOption(
        mode: TravelMode.taxi,
        minutes: car,
        recommended: !metroWins && !hasRide,
      ),
    ];
    return DirectionsResult(
      from: from,
      to: to,
      betweenCities: false,
      options: options,
    );
  }

  DirectionsResult _betweenCities(
    DirectionsPoint from,
    DirectionsPoint to,
    String fromRegion,
    String toRegion,
  ) {
    CityLink? link;
    for (final l in cityLinks) {
      if ((l.a == fromRegion && l.b == toRegion) ||
          (l.b == fromRegion && l.a == toRegion)) {
        link = l;
      }
    }
    if (link == null) {
      return DirectionsResult(
        from: from,
        to: to,
        betweenCities: true,
        options: const [],
      );
    }

    LongTrip hubs(Map<String, String> ids, {String? airline}) {
      final start = mockPoints[ids[fromRegion]]!;
      final end = mockPoints[ids[toRegion]]!;
      return LongTrip(
        fromHub: start.name,
        fromCity: start.city,
        toHub: end.name,
        toCity: end.city,
        fromCode: airportCodes[start.id],
        toCode: airportCodes[end.id],
        airline: airline,
        onwardMinutes: carMinutes(end.geo.distanceKm(to.geo)),
        onwardByRide: rideRegions.contains(toRegion),
      );
    }

    final flight = link.flightMinutes;
    return DirectionsResult(
      from: from,
      to: to,
      betweenCities: true,
      roadKm: link.roadKm,
      options: [
        if (flight != null)
          RouteOption(
            mode: TravelMode.flight,
            minutes: flight,
            recommended: true,
            longTrip: hubs(airportIdsByRegion, airline: 'EgyptAir'),
          ),
        RouteOption(
          mode: TravelMode.train,
          minutes: link.trainMinutes,
          recommended: flight == null,
          longTrip: hubs(trainStationIds),
        ),
        RouteOption(
          mode: TravelMode.sleeperTrain,
          minutes: link.sleeperMinutes,
          longTrip: hubs(sleeperStationIds),
        ),
      ],
    );
  }

  /// City driving: slow in town, faster on the highway.
  static int carMinutes(double km) =>
      km <= 20 ? (5 + km * 3.6).round() : (77 + (km - 20) * 0.9).round();

  static int walkMeters(double km) {
    final m = (km * 1.3 * 1000 / 50).round() * 50;
    return m < 50 ? 50 : m;
  }

  static int walkMinutes(int meters) {
    final min = (meters / 75).ceil();
    return min < 1 ? 1 : min;
  }

  static (MetroLine, int)? _nearestStation(GeoPoint p) {
    (MetroLine, int)? best;
    var bestKm = double.infinity;
    for (final line in cairoMetro) {
      for (var i = 0; i < line.stations.length; i++) {
        final d = line.stations[i].geo.distanceKm(p);
        if (d < bestKm) {
          bestKm = d;
          best = (line, i);
        }
      }
    }
    return bestKm <= maxWalkKm ? best : null;
  }

  /// Fewest changes first, then fewest stops (Dijkstra on line + station).
  static ({int minutes, List<MetroStep> steps})? metroRoute(
    DirectionsPoint from,
    DirectionsPoint to,
  ) {
    final start = _nearestStation(from.geo);
    final end = _nearestStation(to.geo);
    if (start == null || end == null) return null;
    final startName = start.$1.stations[start.$2].name;
    final endName = end.$1.stations[end.$2].name;
    if (startName == endName) return null;

    String key(int line, String station) => '$line|$station';
    const stopCost = 2.4;
    const changeCost = 8.0;

    final dist = <String, double>{};
    final prev = <String, String>{};
    final queue = <String>{};
    for (final line in cairoMetro) {
      for (final s in line.stations) {
        final k = key(line.number, s.name);
        dist[k] = double.infinity;
        queue.add(k);
      }
    }
    for (final line in cairoMetro) {
      if (line.stations.any((s) => s.name == startName)) {
        dist[key(line.number, startName)] = 0;
      }
    }

    while (queue.isNotEmpty) {
      final current = queue.reduce((a, b) => dist[a]! <= dist[b]! ? a : b);
      queue.remove(current);
      if (dist[current]!.isInfinite) break;
      final parts = current.split('|');
      final lineNo = int.parse(parts[0]);
      final station = parts[1];
      final line = cairoMetro.firstWhere((l) => l.number == lineNo);
      final i = line.stations.indexWhere((s) => s.name == station);
      final next = <(String, double)>[
        if (i > 0) (key(lineNo, line.stations[i - 1].name), stopCost),
        if (i < line.stations.length - 1)
          (key(lineNo, line.stations[i + 1].name), stopCost),
        for (final other in cairoMetro)
          if (other.number != lineNo &&
              other.stations.any((s) => s.name == station))
            (key(other.number, station), changeCost),
      ];
      for (final (k, cost) in next) {
        final d = dist[current]! + cost;
        if (d < dist[k]!) {
          dist[k] = d;
          prev[k] = current;
        }
      }
    }

    String? goal;
    for (final line in cairoMetro) {
      final k = key(line.number, endName);
      if (dist.containsKey(k) &&
          !dist[k]!.isInfinite &&
          (goal == null || dist[k]! < dist[goal]!)) {
        goal = k;
      }
    }
    if (goal == null) return null;

    final path = <String>[goal];
    while (prev.containsKey(path.first)) {
      path.insert(0, prev[path.first]!);
    }

    // Group the path into rides on one line.
    final steps = <MetroStep>[];
    final walkInM = walkMeters(
      from.geo.distanceKm(start.$1.stations[start.$2].geo),
    );
    steps.add(
      MetroStep(
        kind: MetroStepKind.walk,
        station: startName,
        meters: walkInM,
        minutes: walkMinutes(walkInM),
      ),
    );
    var i = 0;
    var rideCount = 0;
    while (i < path.length - 1) {
      final lineNo = int.parse(path[i].split('|')[0]);
      final line = cairoMetro.firstWhere((l) => l.number == lineNo);
      final boardAt = path[i].split('|')[1];
      final stops = <String>[];
      var j = i + 1;
      while (j < path.length && int.parse(path[j].split('|')[0]) == lineNo) {
        stops.add(path[j].split('|')[1]);
        j++;
      }
      if (stops.isEmpty) {
        i = j;
        continue;
      }
      final boardIndex = line.stations.indexWhere((s) => s.name == boardAt);
      final alightIndex = line.stations.indexWhere((s) => s.name == stops.last);
      if (rideCount > 0) {
        steps.add(
          MetroStep(
            kind: MetroStepKind.change,
            station: boardAt,
            line: lineNo,
            minutes: 3,
          ),
        );
      }
      steps.add(
        MetroStep(
          kind: MetroStepKind.ride,
          line: lineNo,
          towards: alightIndex > boardIndex
              ? line.endTerminus
              : line.startTerminus,
          stops: stops,
          minutes: (stops.length * stopCost).round(),
        ),
      );
      rideCount++;
      i = j;
    }
    final walkOutM = walkMeters(end.$1.stations[end.$2].geo.distanceKm(to.geo));
    steps
      ..add(
        MetroStep(
          kind: MetroStepKind.walk,
          station: endName,
          meters: walkOutM,
          minutes: walkMinutes(walkOutM),
        ),
      )
      ..add(MetroStep(kind: MetroStepKind.arrive, station: to.name));
    final minutes = steps.fold(0, (sum, s) => sum + s.minutes);
    return (minutes: minutes, steps: steps);
  }

  Future<void> _wait() async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
  }

  static DirectionsPoint _roundTrip(DirectionsPoint p) =>
      DirectionsPoint.fromJson(
        jsonDecode(jsonEncode(p.toJson())) as Map<String, dynamic>,
      );
}
