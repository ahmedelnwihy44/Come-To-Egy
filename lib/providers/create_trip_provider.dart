import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../core/utils/formatters.dart';
import '../features/home/data/models/category_model.dart';
import '../features/home/data/models/place_model.dart';
import '../features/home/data/repositories/places_repository.dart';
import '../features/smart_trip/data/models/create_trip_request.dart';
import '../features/smart_trip/data/models/exchange_rates.dart';
import '../features/smart_trip/data/models/ticket_category.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';

/// Wizard steps (46:3138 → 46:3254 → 46:3490). Specific places skips
/// [budget]: the wizard becomes 2 steps (46:3357).
enum CreateTripStep { details, interests, budget }

/// State of the Create trip wizard, shared by its three steps.
class CreateTripProvider extends ChangeNotifier {
  CreateTripProvider(
    this._trips,
    this._places, {
    TravellerType travellerType = TravellerType.foreign,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       _travellerType = travellerType,
       _ticketCategory = TicketCategory.forType(travellerType).first,
       _currency = _defaultCurrency(travellerType) {
    _startDate = Formatters.dateOnly(_clock());
  }

  static const int minDays = 1;
  static const int maxDays = 30;
  static const int defaultDays = 5;
  static const int maxSearchResults = 5;
  static const Duration searchDebounce = Duration(milliseconds: 300);

  final TripsRepository _trips;
  final PlacesRepository _places;
  final DateTime Function() _clock;

  // ---------------------------------------------------------------------------
  // Navigation
  // ---------------------------------------------------------------------------

  CreateTripStep _step = CreateTripStep.details;
  CreateTripStep get step => _step;

  bool get skipsBudget => _interestMode == InterestMode.specificPlaces;
  int get totalSteps => skipsBudget ? 2 : 3;
  int get stepNumber => _step.index + 1;
  bool get isLastStep => stepNumber == totalSteps;

  /// Moves to the next step. Returns false when this step isn't valid yet
  /// (and shows its errors) or when it is the last step.
  bool next() {
    if (_step == CreateTripStep.details) {
      _showNameError = true;
      if (!isDetailsValid) {
        notifyListeners();
        return false;
      }
    }
    if (!canContinue || isLastStep) return false;
    _step = CreateTripStep.values[_step.index + 1];
    notifyListeners();
    return true;
  }

  /// Goes back one step. Returns false on the first step (leave the wizard).
  bool back() {
    if (_step == CreateTripStep.details) return false;
    _step = CreateTripStep.values[_step.index - 1];
    notifyListeners();
    return true;
  }

  bool get canContinue => switch (_step) {
    CreateTripStep.details => true, // name error shows on tap
    CreateTripStep.interests => isInterestsValid,
    CreateTripStep.budget => isBudgetValid,
  };

  // ---------------------------------------------------------------------------
  // Step 1: details
  // ---------------------------------------------------------------------------

  String _name = '';
  bool _showNameError = false;
  late DateTime _startDate;
  int _days = defaultDays;
  TravellerType _travellerType;
  TicketCategory _ticketCategory;

  String get name => _name;
  DateTime get startDate => _startDate;
  int get days => _days;
  DateTime get endDate => _startDate.add(Duration(days: _days - 1));
  TravellerType get travellerType => _travellerType;
  TicketCategory get ticketCategory => _ticketCategory;
  List<TicketCategory> get ticketOptions =>
      TicketCategory.forType(_travellerType);

  /// Earliest start date: today.
  DateTime get firstStartDate => Formatters.dateOnly(_clock());

  bool get isDetailsValid => _name.trim().isNotEmpty;
  bool get showNameError => _showNameError && !isDetailsValid;

  void setName(String value) {
    _name = value;
    notifyListeners();
  }

  void setStartDate(DateTime date) {
    _startDate = Formatters.dateOnly(date);
    notifyListeners();
  }

  bool get canRemoveDay => _days > minDays;
  bool get canAddDay => _days < maxDays;

  void changeDays(int delta) {
    final days = (_days + delta).clamp(minDays, maxDays);
    if (days == _days) return;
    _days = days;
    notifyListeners();
  }

  void setTravellerType(TravellerType type) {
    if (type == _travellerType) return;
    _travellerType = type;
    _ticketCategory = TicketCategory.forType(type).first;
    if (!_currencyChosen) _currency = _defaultCurrency(type);
    notifyListeners();
  }

  void setTicketCategory(TicketCategory category) {
    _ticketCategory = category;
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Step 2: interests
  // ---------------------------------------------------------------------------

  InterestMode _interestMode = InterestMode.categories;
  InterestMode get interestMode => _interestMode;

  void setInterestMode(InterestMode mode) {
    if (mode == _interestMode) return;
    _interestMode = mode;
    notifyListeners();
  }

  bool get isInterestsValid => switch (_interestMode) {
    InterestMode.specificPlaces => _selectedPlaces.isNotEmpty,
    InterestMode.categories => _selectedCategoryIds.isNotEmpty,
    InterestMode.noPreference => true,
  };

  // Categories mode
  LoadState _categoriesState = LoadState.initial;
  List<CategoryModel> _categories = const [];
  final Set<String> _selectedCategoryIds = {};

  LoadState get categoriesState => _categoriesState;
  List<CategoryModel> get categories => _categories;
  bool isCategorySelected(String id) => _selectedCategoryIds.contains(id);
  int get selectedCategoryCount => _selectedCategoryIds.length;

  /// Short names of the picked categories, in list order ("Pharaonic", …).
  List<String> get selectedCategoryNames => [
    for (final c in _categories)
      if (_selectedCategoryIds.contains(c.id)) c.shortName,
  ];

  Future<void> loadCategories() async {
    _categoriesState = LoadState.loading;
    notifyListeners();
    try {
      _categories = await _places.getCategories();
      _categoriesState = _categories.isEmpty
          ? LoadState.empty
          : LoadState.loaded;
    } catch (_) {
      _categoriesState = LoadState.error;
    }
    notifyListeners();
  }

  Future<void> ensureCategoriesLoaded() async {
    if (_categoriesState == LoadState.initial ||
        _categoriesState == LoadState.error) {
      await loadCategories();
    }
  }

  void toggleCategory(String id) {
    if (!_selectedCategoryIds.remove(id)) _selectedCategoryIds.add(id);
    notifyListeners();
  }

  // Specific places mode
  final List<PlaceModel> _selectedPlaces = [];
  String _query = '';
  LoadState _searchState = LoadState.initial;
  List<PlaceModel> _searchResults = const [];
  Timer? _debounce;
  int _searchToken = 0;

  List<PlaceModel> get selectedPlaces => List.unmodifiable(_selectedPlaces);
  String get query => _query;
  LoadState get searchState => _searchState;
  List<PlaceModel> get searchResults => _searchResults;
  bool isPlaceSelected(String id) => _selectedPlaces.any((p) => p.id == id);

  void setQuery(String value) {
    _query = value;
    _debounce?.cancel();
    final token = ++_searchToken;
    if (value.trim().isEmpty) {
      _searchState = LoadState.initial;
      _searchResults = const [];
      notifyListeners();
      return;
    }
    _searchState = LoadState.loading;
    notifyListeners();
    _debounce = Timer(searchDebounce, () => _search(value.trim(), token));
  }

  Future<void> retrySearch() async {
    if (_query.trim().isEmpty) return;
    final token = ++_searchToken;
    _searchState = LoadState.loading;
    notifyListeners();
    await _search(_query.trim(), token);
  }

  Future<void> _search(String query, int token) async {
    try {
      final result = await _places.search(query);
      if (token != _searchToken) return; // a newer search started
      _searchResults = result.places.take(maxSearchResults).toList();
      _searchState = _searchResults.isEmpty
          ? LoadState.empty
          : LoadState.loaded;
    } catch (_) {
      if (token != _searchToken) return;
      _searchState = LoadState.error;
    }
    notifyListeners();
  }

  void togglePlace(PlaceModel place) {
    final index = _selectedPlaces.indexWhere((p) => p.id == place.id);
    if (index >= 0) {
      _selectedPlaces.removeAt(index);
    } else {
      _selectedPlaces.add(place);
    }
    notifyListeners();
  }

  void removePlace(String id) {
    _selectedPlaces.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Step 3: budget
  // ---------------------------------------------------------------------------

  bool _setBudget = true;
  String _currency;
  bool _currencyChosen = false;
  int? _amount;
  LoadState _ratesState = LoadState.initial;
  ExchangeRates? _rates;

  bool get setBudget => _setBudget;
  String get currency => _currency;
  int? get amount => _amount;
  LoadState get ratesState => _ratesState;
  ExchangeRates? get rates => _rates;

  List<String> get currencies =>
      _rates?.currencies ?? [_currency, ExchangeRates.egp];

  /// The budget in EGP, or null while there's no amount or rate yet.
  int? get budgetEgp {
    final amount = _amount;
    final rates = _rates;
    if (amount == null || rates == null) return null;
    return rates.toEgp(amount, _currency);
  }

  int? get budgetPerDayEgp {
    final total = budgetEgp;
    return total == null ? null : (total / _days).round();
  }

  bool get isBudgetValid =>
      !_setBudget || ((_amount ?? 0) > 0 && _rates != null);

  void setBudgetMode({required bool setBudget}) {
    _setBudget = setBudget;
    notifyListeners();
  }

  void setCurrency(String code) {
    _currency = code;
    _currencyChosen = true;
    notifyListeners();
  }

  void setAmount(int? value) {
    _amount = value;
    notifyListeners();
  }

  Future<void> loadRates() async {
    _ratesState = LoadState.loading;
    notifyListeners();
    try {
      _rates = await _trips.getExchangeRates();
      if (!_rates!.egpPerUnit.containsKey(_currency)) {
        _currency = ExchangeRates.egp;
      }
      _ratesState = LoadState.loaded;
    } catch (_) {
      _ratesState = LoadState.error;
    }
    notifyListeners();
  }

  Future<void> ensureRatesLoaded() async {
    if (_ratesState == LoadState.initial || _ratesState == LoadState.error) {
      await loadRates();
    }
  }

  static String _defaultCurrency(TravellerType type) =>
      type == TravellerType.egyptian ? ExchangeRates.egp : 'USD';

  // ---------------------------------------------------------------------------
  // Result
  // ---------------------------------------------------------------------------

  CreateTripRequest buildRequest() {
    final withBudget = !skipsBudget && _setBudget;
    return CreateTripRequest(
      name: _name.trim(),
      startDate: _startDate,
      days: _days,
      ticketCategory: _ticketCategory,
      interestMode: _interestMode,
      categoryIds: _interestMode == InterestMode.categories
          ? [
              for (final c in _categories)
                if (_selectedCategoryIds.contains(c.id)) c.id,
            ]
          : const [],
      placeIds: _interestMode == InterestMode.specificPlaces
          ? _selectedPlaces.map((p) => p.id).toList()
          : const [],
      budgetEgp: withBudget ? budgetEgp : null,
      budgetCurrency: withBudget ? _currency : null,
      budgetAmount: withBudget ? _amount : null,
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
