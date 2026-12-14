import 'dart:async';

import 'package:flutter/foundation.dart';

import '../features/smart_trip/data/models/create_trip_request.dart';
import '../features/smart_trip/data/models/plan_generation.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';

enum PlanGenerationState { running, done, error }

/// "Building your trip…" (46:3583): runs the AI planner and tracks progress.
class PlanGenerationProvider extends ChangeNotifier {
  PlanGenerationProvider(this._repository, this.request);

  final TripsRepository _repository;
  final CreateTripRequest request;

  StreamSubscription<PlanGenerationUpdate>? _subscription;
  PlanGenerationState _state = PlanGenerationState.running;
  PlanGenerationUpdate _update = const PlanGenerationUpdate(completedSteps: 0);
  bool _isNetworkError = false;

  PlanGenerationState get state => _state;
  PlanGenerationUpdate get update => _update;
  bool get isNetworkError => _isNetworkError;
  String? get planId => _update.planId;

  void start() {
    _subscription?.cancel();
    _state = PlanGenerationState.running;
    _update = const PlanGenerationUpdate(completedSteps: 0);
    notifyListeners();
    _subscription = _repository
        .generatePlan(request)
        .listen(
          (update) {
            _update = update;
            if (update.isDone) _state = PlanGenerationState.done;
            notifyListeners();
          },
          onError: (Object e) {
            _isNetworkError = e is TripsException && e.isNetwork;
            _state = PlanGenerationState.error;
            notifyListeners();
          },
          cancelOnError: true,
        );
  }

  /// Stops the planner (Cancel button or leaving the screen).
  void cancel() {
    _subscription?.cancel();
    _subscription = null;
  }

  @override
  void dispose() {
    cancel();
    super.dispose();
  }
}
