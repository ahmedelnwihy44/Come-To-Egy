import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../core/utils/formatters.dart';
import '../features/home/data/models/category_model.dart';
import '../features/home/data/repositories/places_repository.dart';
import '../features/smart_trip/data/models/active_trip.dart';
import '../features/smart_trip/data/models/exchange_rates.dart';
import '../features/smart_trip/data/models/ticket_category.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';
import 'create_trip_provider.dart';

/// What the typed budget does compared with the trip's budget (50:5124).
enum BudgetChange {
  /// Same budget, or still an open budget.
  none,

  /// Higher: the extra goes to the Fund.
  raise,

  /// Lower, covered by budget added earlier (still in the Fund).
  lowerFromFund,

  /// Lower: an upcoming day is re-planned to fit (50:5240).
  lowerDay,

  /// An open budget gets a limit.
  set,

  /// The budget is removed: open budget.
  open,

  /// Below what was already spent: can't save.
  belowSpent,

  /// More than one upcoming day can absorb: can't save.
  tooBig,
}

/// Edit trip (Figma 50:5124): name, start date (before the trip only),
/// number of days, budget, interests and ticket category. Only days that
/// haven't happened yet change.
class EditTripProvider extends ChangeNotifier {
  EditTripProvider(this._trips, this._places, this.tripId);

  final TripsRepository _trips;
  final PlacesRepository _places;
  final String tripId;

  LoadState _state = LoadState.initial;
  bool _isNetworkError = false;
  ActiveTrip? _trip;
  ExchangeRates? _rates;
  List<CategoryModel> _categories = const [];
  bool _saving = false;
  bool _disposed = false;

  String _name = '';
  DateTime _startDate = DateTime(2000);
  int _days = 1;
  String _currency = ExchangeRates.egp;
  int? _amount;
  TicketCategory _ticket = TicketCategory.tourist;
  List<String> _categoryIds = const [];

  LoadState get state => _state;
  bool get isNetworkError => _isNetworkError;
  ActiveTrip? get trip => _trip;
  ExchangeRates? get rates => _rates;
  List<CategoryModel> get categories => _categories;
  bool get saving => _saving;

  String get name => _name;
  DateTime get startDate => _startDate;
  int get days => _days;
  String get currency => _currency;
  int? get amount => _amount;
  TicketCategory get ticketCategory => _ticket;
  List<String> get categoryIds => _categoryIds;

  Future<void> load() async {
    _state = LoadState.loading;
    _notify();
    try {
      final results = await Future.wait([
        _trips.getActiveTrip(tripId),
        _trips.getExchangeRates(),
      ]);
      final trip = results[0] as ActiveTrip;
      _trip = trip;
      _rates = results[1] as ExchangeRates;
      _name = trip.name;
      _startDate = trip.days.isEmpty
          ? Formatters.dateOnly(trip.today)
          : trip.days.first.date;
      _days = trip.dayCount;
      _currency = trip.budgetCurrency;
      _amount = trip.budgetAmount ?? trip.budgetEgp;
      if (trip.budgetAmount == null) _currency = ExchangeRates.egp;
      _ticket = trip.ticketCategory;
      _categoryIds = trip.categoryIds;
      _state = LoadState.loaded;
    } on TripsException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    _notify();
    if (_state == LoadState.loaded) await _loadCategories();
  }

  /// Category names for the chips. Without them the chips are hidden, but
  /// the trip can still be edited.
  Future<void> _loadCategories() async {
    try {
      _categories = await _places.getCategories();
      _notify();
    } catch (_) {
      // Keep editing without the names.
    }
  }

  // ---- Form ----

  void setName(String value) {
    _name = value;
    _notify();
  }

  bool get nameValid => _name.trim().isNotEmpty;

  void setStartDate(DateTime value) {
    if (!(_trip?.canChangeStartDate ?? false)) return;
    _startDate = Formatters.dateOnly(value);
    _notify();
  }

  DateTime get endDate =>
      DateTime(_startDate.year, _startDate.month, _startDate.day + _days - 1);

  bool get canEditPlan => !(_trip?.isFinished ?? true);

  bool get canRemoveDay => canEditPlan && _days > (_trip?.minDayCount ?? 1);
  bool get canAddDay => canEditPlan && _days < CreateTripProvider.maxDays;

  void changeDays(int delta) {
    if (delta < 0 && !canRemoveDay) return;
    if (delta > 0 && !canAddDay) return;
    _days += delta;
    _notify();
  }

  List<String> get currencies => _rates?.currencies ?? const [];

  void setCurrency(String code) {
    _currency = code;
    _notify();
  }

  /// Null clears the budget (open budget).
  void setAmount(int? value) {
    _amount = value;
    _notify();
  }

  void setTicketCategory(TicketCategory value) {
    _ticket = value;
    _notify();
  }

  void setCategoryIds(List<String> ids) {
    _categoryIds = List.unmodifiable(ids);
    _notify();
  }

  /// Short names of the trip's interests, in list order.
  List<String> get interestNames => [
    for (final c in _categories)
      if (_categoryIds.contains(c.id)) c.shortName,
  ];

  // ---- Budget ----

  /// The typed budget in EGP; null = open budget.
  int? get newBudgetEgp {
    final amount = _amount;
    final rates = _rates;
    if (amount == null || rates == null) return null;
    return rates.toEgp(amount, _currency);
  }

  /// New − old budget in EGP (0 when either is open).
  int get budgetDeltaEgp {
    final old = _trip?.budgetEgp;
    final next = newBudgetEgp;
    if (old == null || next == null) return 0;
    return next - old;
  }

  /// The same change in the selected currency, for "+200 USD".
  int get budgetDeltaAmount {
    final rates = _rates;
    if (rates == null) return 0;
    return (budgetDeltaEgp / rates.rateFor(_currency)).round();
  }

  /// What the AI has to take off one upcoming day.
  int get dayCutEgp {
    if (budgetDeltaEgp >= 0) return 0;
    final rest = -budgetDeltaEgp - (_trip?.extraFundEgp ?? 0);
    return rest > 0 ? rest : 0;
  }

  /// Upcoming days that are kept and cost at least [dayCutEgp].
  List<int> get reduceOptions {
    final trip = _trip;
    if (trip == null) return const [];
    final cut = dayCutEgp;
    return [
      for (final i in trip.editableDayIndexes)
        if (i < _days && trip.days[i].plannedEgp >= cut) i,
    ];
  }

  /// The most the budget can drop: added budget plus the priciest day.
  int get maxCutEgp {
    final trip = _trip;
    if (trip == null) return 0;
    var maxDay = 0;
    for (final i in trip.editableDayIndexes) {
      if (i < _days && trip.days[i].plannedEgp > maxDay) {
        maxDay = trip.days[i].plannedEgp;
      }
    }
    return trip.extraFundEgp + maxDay;
  }

  BudgetChange get budgetChange {
    final trip = _trip;
    if (trip == null) return BudgetChange.none;
    final old = trip.budgetEgp;
    final next = newBudgetEgp;
    if (next == null) {
      return old == null ? BudgetChange.none : BudgetChange.open;
    }
    if (next < trip.spentEgp) return BudgetChange.belowSpent;
    if (old == null) return BudgetChange.set;
    final delta = next - old;
    if (delta == 0) return BudgetChange.none;
    if (delta > 0) return BudgetChange.raise;
    if (dayCutEgp == 0) return BudgetChange.lowerFromFund;
    return reduceOptions.isEmpty ? BudgetChange.tooBig : BudgetChange.lowerDay;
  }

  /// Save asks which day to reduce first (50:5240).
  bool get needsDayChoice => budgetChange == BudgetChange.lowerDay;

  // ---- Save ----

  bool get hasChanges {
    final trip = _trip;
    if (trip == null) return false;
    final startChanged =
        trip.canChangeStartDate &&
        trip.days.isNotEmpty &&
        !Formatters.isSameDay(_startDate, trip.days.first.date);
    return _name.trim() != trip.name ||
        startChanged ||
        _days != trip.dayCount ||
        newBudgetEgp != trip.budgetEgp ||
        _ticket != trip.ticketCategory ||
        !setEquals(_categoryIds.toSet(), trip.categoryIds.toSet());
  }

  bool get canSave =>
      !_saving &&
      nameValid &&
      hasChanges &&
      budgetChange != BudgetChange.belowSpent &&
      budgetChange != BudgetChange.tooBig;

  /// Sends the changes; [reduceDayIndex] is the day picked in the Lower
  /// budget sheet. Returns false when saving failed.
  Future<bool> save({int? reduceDayIndex}) async {
    final trip = _trip;
    if (trip == null || !canSave) return false;
    if (needsDayChoice && !reduceOptions.contains(reduceDayIndex)) {
      return false;
    }
    _saving = true;
    _notify();
    final budgetEgp = newBudgetEgp;
    try {
      final updated = await _trips.updateTrip(
        tripId,
        TripChanges(
          name: _name.trim(),
          startDate: trip.canChangeStartDate ? _startDate : null,
          dayCount: _days,
          ticketCategory: _ticket,
          categoryIds: _categoryIds,
          budgetCurrency: budgetEgp == null ? ExchangeRates.egp : _currency,
          budgetAmount: budgetEgp == null ? null : _amount,
          budgetEgp: budgetEgp,
          reduceDayNumber: needsDayChoice ? reduceDayIndex! + 1 : null,
        ),
      );
      _trip = updated;
      _saving = false;
      _notify();
      return true;
    } catch (_) {
      _saving = false;
      _notify();
      return false;
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
