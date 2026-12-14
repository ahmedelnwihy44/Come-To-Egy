import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/home/data/models/place_details_model.dart';
import '../features/home/data/repositories/places_repository.dart';

/// Place details (126:9827 / 126:10063). Scoped to its route, so a related
/// place opened on top keeps its own state.
class PlaceDetailsProvider extends ChangeNotifier {
  PlaceDetailsProvider(this._repository, this.placeId);

  final PlacesRepository _repository;
  final String placeId;

  LoadState _state = LoadState.initial;
  PlaceDetailsModel? _details;
  bool _isNetworkError = false;
  bool _isNotFound = false;
  bool _overviewExpanded = false;

  LoadState get state => _state;
  PlaceDetailsModel? get details => _details;
  bool get isNetworkError => _isNetworkError;
  bool get isNotFound => _isNotFound;
  bool get overviewExpanded => _overviewExpanded;

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _details = await _repository.getPlaceDetails(placeId);
      _state = LoadState.loaded;
    } on PlacesException catch (e) {
      _isNetworkError = e.isNetwork;
      _isNotFound = e.isNotFound;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _isNotFound = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void toggleOverview() {
    _overviewExpanded = !_overviewExpanded;
    notifyListeners();
  }
}
