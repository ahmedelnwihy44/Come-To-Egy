import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/smart_trip/data/models/trip_plan.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';

/// Replace place sheet (47:3909, searching 115:9648): AI suggestions, or
/// search results while the search field has text, and the picked option.
class ReplacePlaceProvider extends ChangeNotifier {
  ReplacePlaceProvider(
    this._repository, {
    required this.plan,
    required this.place,
    this.debounce = const Duration(milliseconds: 300),
  });

  final TripsRepository _repository;
  final TripPlan plan;

  /// The place being replaced.
  final PlanPlace place;
  final Duration debounce;

  LoadState _suggestionsState = LoadState.initial;
  List<ReplacementOption> _suggestions = const [];

  String _query = '';
  LoadState _searchState = LoadState.initial;
  List<ReplacementOption> _results = const [];
  Timer? _timer;
  int _searchToken = 0;

  ReplacementOption? _selected;
  bool _disposed = false;

  LoadState get suggestionsState => _suggestionsState;
  List<ReplacementOption> get suggestions => _suggestions;
  String get query => _query;
  bool get isSearching => _query.trim().isNotEmpty;
  LoadState get searchState => _searchState;
  List<ReplacementOption> get results => _results;
  ReplacementOption? get selected => _selected;

  /// Options on screen: search results while searching, else suggestions.
  List<ReplacementOption> get options => isSearching ? _results : _suggestions;

  /// Plan cost if the selected option replaces [place].
  int? get newExpectedCost {
    final option = _selected;
    if (option == null) return null;
    return plan.expectedCostEgp - (place.costEgp ?? 0) + option.priceEgp;
  }

  /// How much [option] saves compared with [place]; null if not cheaper
  /// or the place has no price.
  int? savingFor(ReplacementOption option) {
    final cost = place.costEgp;
    if (cost == null || option.priceEgp >= cost) return null;
    return cost - option.priceEgp;
  }

  Future<void> loadSuggestions() async {
    _suggestionsState = LoadState.loading;
    _notify();
    try {
      _suggestions = await _repository.getReplacementSuggestions(
        plan.id,
        place.id,
      );
      _suggestionsState = _suggestions.isEmpty
          ? LoadState.empty
          : LoadState.loaded;
    } catch (_) {
      _suggestionsState = LoadState.error;
    }
    _notify();
  }

  void select(ReplacementOption option) {
    _selected = option;
    _notify();
  }

  void setQuery(String value) {
    if (value == _query) return;
    _query = value;
    _timer?.cancel();
    final token = ++_searchToken;
    _selected = null;
    if (!isSearching) {
      _searchState = LoadState.initial;
      _results = const [];
      _notify();
      return;
    }
    _searchState = LoadState.loading;
    _notify();
    _timer = Timer(debounce, () => _search(token));
  }

  /// Runs the search for the current query again (Try again).
  void retrySearch() {
    if (!isSearching) return;
    final token = ++_searchToken;
    _searchState = LoadState.loading;
    _notify();
    _search(token);
  }

  Future<void> _search(int token) async {
    try {
      final results = await _repository.searchReplacementPlaces(
        plan.id,
        _query,
      );
      if (token != _searchToken) return;
      _results = results;
      _searchState = results.isEmpty ? LoadState.empty : LoadState.loaded;
    } catch (_) {
      if (token != _searchToken) return;
      _searchState = LoadState.error;
    }
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
