import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/home/data/models/place_filters.dart';
import '../features/home/data/models/place_model.dart';
import '../features/home/data/models/search_result_model.dart';
import '../features/home/data/repositories/places_repository.dart';

/// Search results (37:979). Shows either text search results or the places
/// that match the Filters sheet. Scoped to its route.
class SearchProvider extends ChangeNotifier {
  SearchProvider(
    this._repository, {
    this.debounce = const Duration(milliseconds: 350),
  });

  final PlacesRepository _repository;
  final Duration debounce;

  LoadState _state = LoadState.initial;
  String _query = '';
  PlaceFilters? _filters;
  List<CategoryMatch> _categories = const [];
  List<PlaceModel> _places = const [];
  bool _isNetworkError = false;
  Timer? _debounceTimer;
  int _request = 0;

  LoadState get state => _state;
  String get query => _query;

  /// Non-null when showing Filters results instead of a text search.
  PlaceFilters? get filters => _filters;
  bool get isFilterMode => _filters != null;
  List<CategoryMatch> get categories => _categories;
  List<PlaceModel> get places => _places;
  bool get isNetworkError => _isNetworkError;

  /// Called on every keystroke; searches after a short pause.
  void onQueryChanged(String value) {
    _debounceTimer?.cancel();
    if (value.trim().isEmpty) {
      clear();
      return;
    }
    _debounceTimer = Timer(debounce, () => search(value));
  }

  /// Runs a text search now (keyboard "search" action, Try again).
  Future<void> search(String value) async {
    _debounceTimer?.cancel();
    _query = value.trim();
    _filters = null;
    if (_query.isEmpty) {
      clear();
      return;
    }
    final request = ++_request;
    _state = LoadState.loading;
    notifyListeners();
    try {
      final result = await _repository.search(_query);
      if (request != _request) return;
      _categories = result.categories;
      _places = result.places;
      _state = result.isEmpty ? LoadState.empty : LoadState.loaded;
    } on PlacesException catch (e) {
      if (request != _request) return;
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      if (request != _request) return;
      _isNetworkError = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  /// Shows the places matching [filters] (Filters sheet "Show N places").
  Future<void> applyFilters(PlaceFilters filters) async {
    _debounceTimer?.cancel();
    _query = '';
    _filters = filters;
    final request = ++_request;
    _state = LoadState.loading;
    notifyListeners();
    try {
      final places = await _repository.filterPlaces(filters);
      if (request != _request) return;
      _categories = const [];
      _places = places;
      _state = places.isEmpty ? LoadState.empty : LoadState.loaded;
    } on PlacesException catch (e) {
      if (request != _request) return;
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      if (request != _request) return;
      _isNetworkError = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  /// Repeats the last request (error state "Try again").
  Future<void> retry() =>
      _filters != null ? applyFilters(_filters!) : search(_query);

  void clear() {
    _debounceTimer?.cancel();
    _request++;
    _query = '';
    _filters = null;
    _categories = const [];
    _places = const [];
    _state = LoadState.initial;
    notifyListeners();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
