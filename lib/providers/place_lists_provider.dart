import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/home/data/models/place_model.dart';
import '../features/home/data/repositories/places_repository.dart';

/// A list of places with loading / empty / error states.
abstract class _PlaceListProvider extends ChangeNotifier {
  LoadState _state = LoadState.initial;
  List<PlaceModel> _places = const [];
  bool _isNetworkError = false;
  int _request = 0;

  LoadState get state => _state;
  List<PlaceModel> get places => _places;
  bool get isNetworkError => _isNetworkError;

  Future<List<PlaceModel>> fetch();

  Future<void> load() async {
    final request = ++_request;
    _state = LoadState.loading;
    notifyListeners();
    try {
      final places = await fetch();
      if (request != _request || _disposed) return;
      _places = places;
      _state = places.isEmpty ? LoadState.empty : LoadState.loaded;
    } on PlacesException catch (e) {
      if (request != _request || _disposed) return;
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      if (request != _request || _disposed) return;
      _isNetworkError = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Related places (345:11550): places near a place and similar spots.
class RelatedPlacesProvider extends _PlaceListProvider {
  RelatedPlacesProvider(this._repository, this.placeId);

  final PlacesRepository _repository;
  final String placeId;

  @override
  Future<List<PlaceModel>> fetch() => _repository.getRelatedPlaces(placeId);
}

/// Most searched (220:10481): the top places for This week / This month /
/// All time.
class MostSearchedProvider extends _PlaceListProvider {
  MostSearchedProvider(this._repository);

  final PlacesRepository _repository;
  SearchPeriod _period = SearchPeriod.week;

  SearchPeriod get period => _period;

  void setPeriod(SearchPeriod period) {
    if (period == _period) return;
    _period = period;
    load();
  }

  @override
  Future<List<PlaceModel>> fetch() => _repository.getMostSearched(_period);
}
