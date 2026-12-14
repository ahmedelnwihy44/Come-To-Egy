import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/home/data/models/home_data.dart';
import '../features/home/data/repositories/places_repository.dart';

/// Home tab (36:813): top rated banner, categories row, most searched rail.
class HomeProvider extends ChangeNotifier {
  HomeProvider(this._repository);

  final PlacesRepository _repository;

  LoadState _state = LoadState.initial;
  HomeData? _data;
  bool _isNetworkError = false;

  LoadState get state => _state;
  HomeData? get data => _data;
  bool get isNetworkError => _isNetworkError;

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      final data = await _repository.getHomeData();
      _data = data;
      _state = data.isEmpty ? LoadState.empty : LoadState.loaded;
    } on PlacesException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  /// Loads once; later calls are ignored unless the last load failed.
  Future<void> ensureLoaded() async {
    if (_state == LoadState.initial || _state == LoadState.error) await load();
  }
}
