import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../core/services/photo_picker.dart';
import '../features/smart_trip/data/models/active_trip.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';
import 'memories_provider.dart';

/// Active trip and budget tracker (Figma section 9).
///
/// Changes show at once and are then sent to the backend; if a request
/// fails the change is undone and the call returns false.
class ActiveTripProvider extends ChangeNotifier {
  ActiveTripProvider(this._repository, this.tripId, {PhotoPicker? photoPicker})
    : _photoPicker = photoPicker;

  final TripsRepository _repository;
  final String tripId;
  final PhotoPicker? _photoPicker;

  LoadState _state = LoadState.initial;
  ActiveTrip? _trip;
  bool _isNetworkError = false;
  int _selectedDay = 0;
  bool _changed = false;
  bool _disposed = false;

  LoadState get state => _state;
  ActiveTrip? get trip => _trip;
  bool get isNetworkError => _isNetworkError;

  /// Index of the day shown under the day tabs.
  int get selectedDay => _selectedDay;
  TrackDay? get day => _trip?.days[_selectedDay];

  /// True once something was saved, so My trips can refresh.
  bool get changed => _changed;

  Future<void> load() async {
    _state = LoadState.loading;
    _notify();
    try {
      final trip = await _repository.getActiveTrip(tripId);
      _trip = trip;
      // Open on today's day; before the trip day 1, after it the last day.
      _selectedDay = trip.todayIndex.clamp(0, trip.dayCount - 1);
      _state = trip.days.isEmpty ? LoadState.empty : LoadState.loaded;
    } on TripsException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    _notify();
  }

  /// After Edit trip saved: reload the plan and let My trips refresh.
  Future<void> reloadAfterEdit() async {
    _changed = true;
    final day = _selectedDay;
    await load();
    final trip = _trip;
    if (trip != null && day < trip.dayCount) _selectedDay = day;
    _notify();
  }

  /// "Add a memory photo" on a visited place.
  Future<AddPhotosResult> addMemoryPhotosTo(String placeId) async {
    final picker = _photoPicker;
    if (picker == null) return const AddPhotosResult(AddPhotosOutcome.failed);
    return addMemoryPhotos(
      repository: _repository,
      picker: picker,
      tripId: tripId,
      placeId: placeId,
    );
  }

  void selectDay(int index) {
    final trip = _trip;
    if (trip == null || index < 0 || index >= trip.dayCount) return;
    if (index == _selectedDay) return;
    _selectedDay = index;
    _notify();
  }

  /// Marks a place visited with the amount paid, or edits that amount.
  Future<bool> markVisited(String placeId, int paidEgp) {
    if (paidEgp < 0) return Future.value(false);
    return _apply(
      (t) => t.withPaid(placeId, paidEgp),
      () => _repository.markVisited(tripId, placeId, paidEgp),
    );
  }

  /// "Undo visit": clears the amount and marks the place as not visited.
  Future<bool> undoVisit(String placeId) => _apply(
    (t) => t.withUndo(placeId),
    () => _repository.undoVisit(tripId, placeId),
  );

  /// Midnight prompt "Skip it".
  Future<bool> skip(String placeId) => _apply(
    (t) => t.withSkipped(placeId),
    () => _repository.skipPlace(tripId, placeId),
  );

  /// Midnight prompt "Move to another day" ([dayIndex] starts at 0).
  Future<bool> move(String placeId, int dayIndex) => _apply(
    (t) => t.withMoved(placeId, dayIndex),
    () => _repository.movePlace(tripId, placeId, dayIndex + 1),
  );

  Future<bool> _apply(
    ActiveTrip Function(ActiveTrip) change,
    Future<ActiveTrip> Function() send,
  ) async {
    final before = _trip;
    if (before == null) return false;
    _trip = change(before);
    _notify();
    try {
      final saved = await send();
      if (_disposed) return true;
      _trip = saved;
      _changed = true;
      _notify();
      return true;
    } catch (_) {
      if (_disposed) return false;
      _trip = before;
      _notify();
      return false;
    }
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
