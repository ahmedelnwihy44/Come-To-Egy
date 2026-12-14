import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/home/data/models/place_filters.dart';
import '../features/home/data/models/place_model.dart';
import '../features/home/data/repositories/places_repository.dart';

/// Filters bottom sheet (110:11989): the draft selection and the live
/// "Show N places" count. Scoped to the sheet.
class FiltersProvider extends ChangeNotifier {
  FiltersProvider(
    this._repository, {
    PlaceFilters initial = const PlaceFilters(),
  }) : _filters = initial;

  final PlacesRepository _repository;

  LoadState _state = LoadState.initial;
  FilterOptions? _options;
  PlaceFilters _filters;
  int? _count;
  bool _isCounting = false;
  int _request = 0;

  LoadState get state => _state;
  FilterOptions? get options => _options;
  PlaceFilters get filters => _filters;

  /// Places matching the current selection; null until first counted.
  int? get count => _count;
  bool get isCounting => _isCounting;
  bool get canApply => _count != null && _count! > 0 && !_isCounting;

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _options = await _repository.getFilterOptions();
      _state = LoadState.loaded;
      notifyListeners();
      await _recount();
    } catch (_) {
      _state = LoadState.error;
      notifyListeners();
    }
  }

  void setSort(PlaceSort sort) => _update(_filters.copyWith(sort: sort));

  /// "All" clears the category selection.
  void toggleCategory(String? categoryId) {
    if (categoryId == null) {
      _update(_filters.copyWith(categoryIds: const {}));
      return;
    }
    final ids = {..._filters.categoryIds};
    if (!ids.remove(categoryId)) ids.add(categoryId);
    _update(_filters.copyWith(categoryIds: ids));
  }

  /// Null = "Any".
  void setMinRating(double? rating) =>
      _update(_filters.copyWith(minRating: () => rating));

  void toggleCity(String city) {
    final cities = {..._filters.cities};
    if (!cities.remove(city)) cities.add(city);
    _update(_filters.copyWith(cities: cities));
  }

  void toggleFeature(PlaceFeature feature) {
    final features = {..._filters.features};
    if (!features.remove(feature)) features.add(feature);
    _update(_filters.copyWith(features: features));
  }

  void reset() => _update(const PlaceFilters());

  void _update(PlaceFilters filters) {
    _filters = filters;
    notifyListeners();
    _recount();
  }

  Future<void> _recount() async {
    final request = ++_request;
    _isCounting = true;
    notifyListeners();
    try {
      final count = await _repository.countPlaces(_filters);
      if (request != _request) return;
      _count = count;
    } catch (_) {
      if (request != _request) return;
      _count = null;
    }
    _isCounting = false;
    notifyListeners();
  }
}
