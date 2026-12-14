import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/smart_trip/data/models/trip_plan.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';

/// A place taken out with Remove, kept so it can be put back (Undo).
class RemovedPlace {
  const RemovedPlace(this.dayIndex, this.index, this.place);

  final int dayIndex;
  final int index;
  final PlanPlace place;
}

/// Plan review (Figma section 8): loads the AI plan, lets the user replace,
/// remove or price places, then saves it as a trip.
class PlanReviewProvider extends ChangeNotifier {
  PlanReviewProvider(this._repository, this.planId);

  final TripsRepository _repository;
  final String planId;

  LoadState _state = LoadState.initial;
  TripPlan? _plan;
  bool _isNetworkError = false;
  int _selectedDay = 0;
  bool _isSaving = false;
  bool _disposed = false;

  LoadState get state => _state;
  TripPlan? get plan => _plan;
  bool get isNetworkError => _isNetworkError;
  bool get isSaving => _isSaving;

  /// Index of the day shown under the day tabs.
  int get selectedDay => _selectedDay;

  PlanDay? get day => _plan?.days[_selectedDay];

  /// The day after the selected one, shown collapsed below its places.
  PlanDay? get nextDay {
    final days = _plan?.days;
    if (days == null || _selectedDay + 1 >= days.length) return null;
    return days[_selectedDay + 1];
  }

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _plan = await _repository.getPlan(planId);
      _selectedDay = 0;
      _state = LoadState.loaded;
    } on TripsException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void selectDay(int index) {
    final days = _plan?.days;
    if (days == null || index < 0 || index >= days.length) return;
    if (index == _selectedDay) return;
    _selectedDay = index;
    notifyListeners();
  }

  /// Day index of the plan place [planPlaceId], or -1.
  int dayOf(String planPlaceId) {
    final days = _plan?.days ?? const [];
    for (var i = 0; i < days.length; i++) {
      if (days[i].places.any((p) => p.id == planPlaceId)) return i;
    }
    return -1;
  }

  void _updatePlace(
    String planPlaceId,
    List<PlanPlace> Function(List<PlanPlace> places, int index) change,
  ) {
    final plan = _plan;
    if (plan == null) return;
    final dayIndex = dayOf(planPlaceId);
    if (dayIndex < 0) return;
    final day = plan.days[dayIndex];
    final index = day.places.indexWhere((p) => p.id == planPlaceId);
    final places = change([...day.places], index);
    final days = [...plan.days];
    days[dayIndex] = day.withPlaces(places);
    _plan = plan.withDays(days);
    notifyListeners();
  }

  /// Takes a place out of the plan; returns it so the UI can offer Undo.
  RemovedPlace? removePlace(String planPlaceId) {
    final dayIndex = dayOf(planPlaceId);
    if (dayIndex < 0) return null;
    final places = _plan!.days[dayIndex].places;
    final index = places.indexWhere((p) => p.id == planPlaceId);
    final removed = RemovedPlace(dayIndex, index, places[index]);
    _updatePlace(planPlaceId, (list, i) => list..removeAt(i));
    return removed;
  }

  /// Puts a removed place back where it was.
  void undoRemove(RemovedPlace removed) {
    final plan = _plan;
    // Undo can be tapped on the snackbar after the screen has closed.
    if (plan == null || _disposed) return;
    final day = plan.days[removed.dayIndex];
    final places = [...day.places]
      ..insert(removed.index.clamp(0, day.places.length), removed.place);
    final days = [...plan.days];
    days[removed.dayIndex] = day.withPlaces(places);
    _plan = plan.withDays(days);
    notifyListeners();
  }

  /// Swaps a place for [option] at the same time of day.
  void replacePlace(String planPlaceId, ReplacementOption option) {
    _updatePlace(planPlaceId, (list, i) {
      final old = list[i];
      list[i] = PlanPlace(
        id: '${old.id}_${option.placeId}',
        placeId: option.placeId,
        name: option.name,
        area: option.area,
        imageUrl: option.imageUrl,
        startMinutes: old.startMinutes,
        durationMinutes: option.durationMinutes,
        priceEgp: option.priceEgp,
      );
      return list;
    });
  }

  /// Price typed for an unavailable place; null or 0 clears it.
  void setManualPrice(String planPlaceId, int? value) {
    final price = value == null || value <= 0 ? null : value;
    _updatePlace(planPlaceId, (list, i) {
      if (list[i].manualPriceEgp == price) return list;
      list[i] = list[i].withManualPrice(price);
      return list;
    });
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// Saves the plan as a trip and returns its id; throws [TripsException].
  Future<String> save() async {
    final plan = _plan;
    if (plan == null || _isSaving) {
      throw const TripsException(TripsErrorKind.server);
    }
    _isSaving = true;
    notifyListeners();
    try {
      return await _repository.savePlan(plan);
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}
