import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../core/services/location_service.dart';
import '../features/directions/data/models/directions.dart';
import '../features/directions/data/repositories/directions_repository.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';

/// Why Get directions shows no ways (Figma 106:11241 to 106:11592).
enum DirectionsIssue { none, locationOff, samePlace, noRoutes, offline, failed }

/// Get directions for a place of the active trip (104:10612, 104:10764).
class DirectionsProvider extends ChangeNotifier {
  DirectionsProvider(
    this._repository,
    this._trips,
    this._location, {
    required this.tripId,
    required this.stopId,
  });

  final DirectionsRepository _repository;
  final TripsRepository _trips;
  final LocationService _location;
  final String tripId;

  /// The trip stop the user asked directions to.
  final String stopId;

  LoadState _state = LoadState.initial;
  DirectionsIssue _issue = DirectionsIssue.none;
  DirectionsPoint? _from;
  DirectionsPoint? _to;
  DirectionsPoint? _myLocation;
  DirectionsResult? _result;
  List<DirectionsPoint> _tripPoints = const [];
  bool _disposed = false;
  int _request = 0;

  /// Loading while the trip or the routes load; loaded otherwise, with
  /// [issue] saying why there are no ways.
  LoadState get state => _state;
  DirectionsIssue get issue => _issue;
  DirectionsPoint? get from => _from;
  DirectionsPoint? get to => _to;

  /// The user's position, null while location is off.
  DirectionsPoint? get myLocation => _myLocation;
  DirectionsResult? get result => _result;

  /// Places of the trip from today on, with their day numbers.
  List<DirectionsPoint> get tripPoints => _tripPoints;

  bool get canSwap => _from != null && _to != null;

  Future<void> load() async {
    _state = LoadState.loading;
    _issue = DirectionsIssue.none;
    _notify();
    try {
      final trip = await _trips.getActiveTrip(tripId);
      final first = trip.hasStarted
          ? trip.todayIndex.clamp(0, trip.dayCount)
          : 0;
      final stops = [
        for (final day in trip.days.skip(first))
          for (final place in day.places)
            if (!place.isSkipped) (place, day.dayNumber),
      ];
      final dayOf = trip.dayIndexOf(stopId);
      final target = trip.placeOf(stopId);
      if (target == null) {
        throw const DirectionsException(DirectionsErrorKind.server);
      }
      final points = await Future.wait([
        for (final (place, day) in stops)
          _repository
              .getPoint(place.placeId)
              .then<DirectionsPoint?>((p) => p.withDay(day))
              .catchError((_) => null),
      ]);
      _tripPoints = [for (final p in points) ?p];
      _to = (await _repository.getPoint(
        target.placeId,
      )).withDay(trip.days[dayOf].dayNumber);
      await _locate();
      _from = _myLocation;
    } on DirectionsException catch (e) {
      _fail(e.isNetwork);
      return;
    } on TripsException catch (e) {
      _fail(e.isNetwork);
      return;
    } catch (_) {
      _fail(false);
      return;
    }
    await _fetchRoutes();
  }

  Future<void> _locate() async {
    final position = await _location.currentPosition();
    _myLocation = position == null
        ? null
        : await _repository.describeLocation(position);
  }

  void _fail(bool network) {
    _state = LoadState.loaded;
    _issue = network ? DirectionsIssue.offline : DirectionsIssue.failed;
    _notify();
  }

  /// Try again: reloads everything when the trip never loaded.
  Future<void> retry() => _to == null ? load() : _fetchRoutes();

  Future<void> setFrom(DirectionsPoint point) {
    _from = point;
    return _fetchRoutes();
  }

  Future<void> setTo(DirectionsPoint point) {
    _to = point;
    return _fetchRoutes();
  }

  Future<void> swap() {
    if (!canSwap) return Future.value();
    final from = _from;
    _from = _to;
    _to = from;
    return _fetchRoutes();
  }

  /// "Turn on location" (106:11241).
  Future<void> turnOnLocation() async {
    final on = await _location.requestEnable();
    if (!on) return;
    await _locate();
    if (_myLocation == null) return;
    _from ??= _myLocation;
    await _fetchRoutes();
  }

  Future<void> _fetchRoutes() async {
    final request = ++_request;
    final from = _from;
    final to = _to;
    _result = null;
    if (from == null || to == null) {
      _state = LoadState.loaded;
      _issue = DirectionsIssue.locationOff;
      _notify();
      return;
    }
    if (from.id == to.id || from.geo.distanceKm(to.geo) < 0.05) {
      _state = LoadState.loaded;
      _issue = DirectionsIssue.samePlace;
      _notify();
      return;
    }
    _state = LoadState.loading;
    _issue = DirectionsIssue.none;
    _notify();
    try {
      final result = await _repository.getRoutes(from, to);
      if (request != _request) return;
      _result = result;
      _issue = result.options.isEmpty
          ? DirectionsIssue.noRoutes
          : DirectionsIssue.none;
    } on DirectionsException catch (e) {
      if (request != _request) return;
      _issue = e.isNetwork ? DirectionsIssue.offline : DirectionsIssue.failed;
    } catch (_) {
      if (request != _request) return;
      _issue = DirectionsIssue.failed;
    }
    _state = LoadState.loaded;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// How a row of the choose-point list looks.
enum ChoiceKind { myLocation, trip, recent, place }

class PointChoice {
  const PointChoice(this.point, this.kind, {this.distanceKm});

  final DirectionsPoint point;
  final ChoiceKind kind;

  /// From the user (or from the other point when location is off).
  final double? distanceKm;
}

/// Choose start point (104:10910) and Where to? (104:11044).
class ChoosePointProvider extends ChangeNotifier {
  ChoosePointProvider(
    this._repository, {
    required this.isStart,
    required this.other,
    required this.tripPoints,
    required this.myLocation,
  });

  final DirectionsRepository _repository;

  /// Choosing the start point (else the destination).
  final bool isStart;

  /// The point at the other end, shown under the search field.
  final DirectionsPoint? other;
  final List<DirectionsPoint> tripPoints;
  final DirectionsPoint? myLocation;

  List<DirectionsPoint> _recents = const [];
  List<DirectionsPoint> _saved = const [];
  List<DirectionsPoint> _nearby = const [];
  List<DirectionsPoint> _results = const [];
  DirectionsPoint? _hotel;
  DirectionsPoint? _airport;
  String _query = '';
  bool _anyCity = false;
  bool _savedOnly = false;
  bool _searching = false;
  bool _disposed = false;
  int _request = 0;

  String get query => _query;
  bool get anyCity => _anyCity;
  bool get savedOnly => _savedOnly;
  bool get searching => _searching;
  DirectionsPoint? get hotel => _hotel;
  DirectionsPoint? get airport => _airport;

  /// Distances are measured from here.
  DirectionsPoint? get reference => myLocation ?? other;
  String? get city => reference?.city;

  Future<void> load() async {
    final ref = reference;
    try {
      final results = await Future.wait([
        _repository.recentPoints(),
        _repository.savedPoints(),
        if (city != null) _repository.searchPoints('', city: city),
      ]);
      _recents = results[0];
      _saved = results[1];
      _nearby = results.length > 2 ? results[2] : const [];
      if (city != null) _hotel = await _repository.hotelIn(city!);
      if (ref != null) _airport = await _repository.nearestAirport(ref.geo);
    } catch (_) {
      // The list still shows the trip places.
    }
    _notify();
  }

  Future<void> setQuery(String value) async {
    _query = value;
    _savedOnly = false;
    await _search();
  }

  /// "Search in a different city".
  Future<void> searchAnyCity() async {
    _anyCity = true;
    _savedOnly = false;
    await _search();
  }

  /// "Saved" shortcut: toggles the saved places list.
  void toggleSaved() {
    _savedOnly = !_savedOnly;
    _notify();
  }

  Future<void> _search() async {
    final request = ++_request;
    final q = _query.trim();
    if (q.isEmpty && !_anyCity) {
      _results = const [];
      _searching = false;
      _notify();
      return;
    }
    _searching = true;
    _notify();
    try {
      final results = await _repository.searchPoints(
        q,
        city: _anyCity ? null : city,
      );
      if (request != _request) return;
      _results = results;
    } catch (_) {
      if (request != _request) return;
      _results = const [];
    }
    _searching = false;
    _notify();
  }

  double? _distance(DirectionsPoint p) => reference?.geo.distanceKm(p.geo);

  bool _excluded(DirectionsPoint p) => p.id == other?.id;

  /// Rows under the shortcuts.
  List<PointChoice> get choices {
    final seen = <String>{};
    PointChoice? add(DirectionsPoint p, ChoiceKind kind) {
      if (_excluded(p) || !seen.add(p.id)) return null;
      return PointChoice(p, kind, distanceKm: _distance(p));
    }

    DirectionsPoint withTripDay(DirectionsPoint p) {
      for (final t in tripPoints) {
        if (t.id == p.id) return t;
      }
      return p;
    }

    if (_savedOnly) {
      return [for (final p in _saved) ?add(withTripDay(p), ChoiceKind.place)];
    }
    if (_query.trim().isNotEmpty || _anyCity) {
      final list = [
        for (final p in _results)
          ?add(
            withTripDay(p),
            tripPoints.any((t) => t.id == p.id)
                ? ChoiceKind.trip
                : ChoiceKind.place,
          ),
      ];
      if (!_anyCity) {
        list.sort((a, b) => (a.distanceKm ?? 0).compareTo(b.distanceKm ?? 0));
      }
      return list;
    }

    final trip = [for (final p in tripPoints) ?add(p, ChoiceKind.trip)]
      ..sort((a, b) {
        final byDay = a.point.dayNumber!.compareTo(b.point.dayNumber!);
        return byDay != 0
            ? byDay
            : (a.distanceKm ?? 0).compareTo(b.distanceKm ?? 0);
      });
    final recents = [
      for (final p in _recents) ?add(p, ChoiceKind.recent),
    ].take(2);
    final nearby = [
      for (final p in _nearby)
        if (p.kind == PointKind.station || p.kind == PointKind.airport)
          ?add(p, ChoiceKind.place),
    ]..sort((a, b) => (a.distanceKm ?? 0).compareTo(b.distanceKm ?? 0));
    return [
      if (isStart && myLocation != null)
        PointChoice(myLocation!, ChoiceKind.myLocation),
      ...trip.take(3),
      ...recents,
      ...nearby.take(1),
    ];
  }

  /// Remembers a picked point for next time.
  Future<void> remember(DirectionsPoint point) async {
    if (point.isMyLocation || point.dayNumber != null) return;
    try {
      await _repository.addRecent(point);
    } catch (_) {}
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
