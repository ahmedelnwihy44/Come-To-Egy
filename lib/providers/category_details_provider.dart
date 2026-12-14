import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/home/data/models/category_model.dart';
import '../features/home/data/models/place_model.dart';
import '../features/home/data/repositories/places_repository.dart';

/// One category's page (template 37:1233). Scoped to its route, so stacked
/// category pages keep their own state.
class CategoryDetailsProvider extends ChangeNotifier {
  CategoryDetailsProvider(this._repository, this.categoryId);

  final PlacesRepository _repository;
  final String categoryId;

  LoadState _state = LoadState.initial;
  CategoryModel? _category;
  List<PlaceModel> _places = const [];
  String? _city;
  bool _isLoadingPlaces = false;
  bool _isNetworkError = false;
  bool _isNotFound = false;
  int _request = 0;

  LoadState get state => _state;
  CategoryModel? get category => _category;
  List<PlaceModel> get places => _places;

  /// Selected city chip; null = "All".
  String? get city => _city;

  /// True while the list reloads after a city chip change.
  bool get isLoadingPlaces => _isLoadingPlaces;
  bool get isNetworkError => _isNetworkError;
  bool get isNotFound => _isNotFound;

  Future<void> load() async {
    final request = ++_request;
    _state = LoadState.loading;
    notifyListeners();
    try {
      final results = await Future.wait([
        _repository.getCategory(categoryId),
        _repository.getPlacesByCategory(categoryId, city: _city),
      ]);
      if (request != _request) return;
      _category = results[0] as CategoryModel;
      _places = results[1] as List<PlaceModel>;
      _state = _places.isEmpty ? LoadState.empty : LoadState.loaded;
    } on PlacesException catch (e) {
      if (request != _request) return;
      _isNetworkError = e.isNetwork;
      _isNotFound = e.isNotFound;
      _state = LoadState.error;
    } catch (_) {
      if (request != _request) return;
      _isNetworkError = false;
      _isNotFound = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  /// Filters the list by city chip; [city] null = "All".
  Future<void> selectCity(String? city) async {
    if (city == _city || _category == null) return;
    _city = city;
    final request = ++_request;
    _isLoadingPlaces = true;
    notifyListeners();
    try {
      final places = await _repository.getPlacesByCategory(
        categoryId,
        city: city,
      );
      if (request != _request) return;
      _places = places;
      _state = places.isEmpty ? LoadState.empty : LoadState.loaded;
    } on PlacesException catch (e) {
      if (request != _request) return;
      _isNetworkError = e.isNetwork;
      _isNotFound = e.isNotFound;
      _state = LoadState.error;
    } catch (_) {
      if (request != _request) return;
      _isNetworkError = false;
      _state = LoadState.error;
    } finally {
      if (request == _request) {
        _isLoadingPlaces = false;
        notifyListeners();
      }
    }
  }
}
