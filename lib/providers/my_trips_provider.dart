import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/smart_trip/data/models/trip_model.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';

/// Smart Trip tab, My trips (46:2941): the active trip and the other trips.
class MyTripsProvider extends ChangeNotifier {
  MyTripsProvider(this._repository);

  final TripsRepository _repository;

  LoadState _state = LoadState.initial;
  List<TripModel> _trips = const [];
  bool _isNetworkError = false;

  LoadState get state => _state;
  bool get isNetworkError => _isNetworkError;

  /// The one active trip, if any (only one can be active at a time).
  TripModel? get activeTrip {
    for (final t in _trips) {
      if (t.status == TripStatus.active) return t;
    }
    return null;
  }

  /// Upcoming and completed trips, in backend order.
  List<TripModel> get otherTrips =>
      _trips.where((t) => t.status != TripStatus.active).toList();

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _trips = await _repository.getTrips();
      _state = _trips.isEmpty ? LoadState.empty : LoadState.loaded;
    } on TripsException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  /// Reloads without the loading skeleton (e.g. after Active trip changes).
  /// Keeps the current list if the request fails.
  Future<void> refresh() async {
    if (_state != LoadState.loaded) return load();
    try {
      _trips = await _repository.getTrips();
      _state = _trips.isEmpty ? LoadState.empty : LoadState.loaded;
      notifyListeners();
    } catch (_) {
      // Keep showing the last list.
    }
  }

  /// Loads once; later calls are ignored unless the last load failed.
  Future<void> ensureLoaded() async {
    if (_state == LoadState.initial || _state == LoadState.error) await load();
  }
}
