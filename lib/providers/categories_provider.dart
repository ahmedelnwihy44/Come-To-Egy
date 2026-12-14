import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/home/data/models/category_model.dart';
import '../features/home/data/repositories/places_repository.dart';

/// All categories (109:11875).
class CategoriesProvider extends ChangeNotifier {
  CategoriesProvider(this._repository);

  final PlacesRepository _repository;

  LoadState _state = LoadState.initial;
  List<CategoryModel> _categories = const [];
  bool _isNetworkError = false;

  LoadState get state => _state;
  List<CategoryModel> get categories => _categories;
  bool get isNetworkError => _isNetworkError;

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _categories = await _repository.getCategories();
      _state = _categories.isEmpty ? LoadState.empty : LoadState.loaded;
    } on PlacesException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  Future<void> ensureLoaded() async {
    if (_state == LoadState.initial || _state == LoadState.error) await load();
  }
}
