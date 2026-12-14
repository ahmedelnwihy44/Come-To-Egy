/// Active trip and budget tracker (Figma section 9: 49:3879 … 49:5046).
///
/// Each place has an expected price. When the user marks it visited they
/// enter what they paid; expected − paid goes to the trip Fund (positive =
/// saved, negative = over plan). A place nobody marked by midnight (Cairo
/// time) is skipped or moved to another day.
///
/// Edit trip (section 10, 50:5124) changes only days after today: raising
/// the budget puts the extra in the Fund, lowering it re-plans one upcoming
/// day.
library;

import 'ticket_category.dart';

/// Where a place is in the tracker.
enum TrackStatus { pending, visited, skipped }

/// Where a day is compared with today (Cairo date).
enum DayTiming { past, today, future }

/// A place in the active trip (Track Place, Figma 45:3034).
class TrackPlace {
  const TrackPlace({
    required this.id,
    required this.placeId,
    required this.name,
    required this.area,
    required this.expectedEgp,
    this.imageUrl,
    this.status = TrackStatus.pending,
    this.paidEgp,
  });

  /// Id of this stop in the trip.
  final String id;

  /// Id of the landmark.
  final String placeId;
  final String name;
  final String area;
  final String? imageUrl;

  /// Expected ticket price from the plan (0 = free).
  final int expectedEgp;
  final TrackStatus status;

  /// What the user paid; set only when [status] is visited.
  final int? paidEgp;

  bool get isVisited => status == TrackStatus.visited;
  bool get isPending => status == TrackStatus.pending;
  bool get isSkipped => status == TrackStatus.skipped;

  /// What this place adds to the Fund: expected − paid when visited, the
  /// whole expected price when skipped (Figma 49:4918 "goes to your fund").
  int get fundEgp => switch (status) {
    TrackStatus.visited => expectedEgp - (paidEgp ?? 0),
    TrackStatus.skipped => expectedEgp,
    TrackStatus.pending => 0,
  };

  TrackPlace _with(TrackStatus status, int? paid) => TrackPlace(
    id: id,
    placeId: placeId,
    name: name,
    area: area,
    imageUrl: imageUrl,
    expectedEgp: expectedEgp,
    status: status,
    paidEgp: paid,
  );

  TrackPlace visited(int paid) => _with(TrackStatus.visited, paid);
  TrackPlace pending() => _with(TrackStatus.pending, null);
  TrackPlace skipped() => _with(TrackStatus.skipped, null);

  factory TrackPlace.fromJson(Map<String, dynamic> json) => TrackPlace(
    id: json['id'] as String,
    placeId: json['place_id'] as String,
    name: json['name'] as String,
    area: json['area'] as String,
    imageUrl: json['image_url'] as String?,
    expectedEgp: json['expected_egp'] as int,
    status: TrackStatus.values.byName(json['status'] as String),
    paidEgp: json['paid_egp'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'place_id': placeId,
    'name': name,
    'area': area,
    'image_url': imageUrl,
    'expected_egp': expectedEgp,
    'status': status.name,
    'paid_egp': paidEgp,
  };
}

/// One day of the active trip.
class TrackDay {
  const TrackDay({
    required this.dayNumber,
    required this.date,
    required this.city,
    required this.places,
  });

  final int dayNumber;

  /// Cairo date (no time).
  final DateTime date;
  final String city;

  /// All places, skipped ones included (they still count in the Fund).
  final List<TrackPlace> places;

  /// Places shown on the day: skipped ones are left out.
  List<TrackPlace> get shownPlaces =>
      places.where((p) => !p.isSkipped).toList();

  /// "Planned": expected cost of the places still in the day.
  int get plannedEgp => shownPlaces.fold(0, (sum, p) => sum + p.expectedEgp);

  /// "Paid": what the user paid on this day.
  int get paidEgp => places.fold(0, (sum, p) => sum + (p.paidEgp ?? 0));

  /// Expected cost of the visited places, to colour "Paid".
  int get visitedExpectedEgp =>
      places.where((p) => p.isVisited).fold(0, (sum, p) => sum + p.expectedEgp);

  int get placeCount => shownPlaces.length;
  int get visitedCount => places.where((p) => p.isVisited).length;
  bool get hasVisited => visitedCount > 0;
  List<TrackPlace> get pendingPlaces =>
      places.where((p) => p.isPending).toList();

  TrackDay withPlaces(List<TrackPlace> value) =>
      TrackDay(dayNumber: dayNumber, date: date, city: city, places: value);

  factory TrackDay.fromJson(Map<String, dynamic> json) => TrackDay(
    dayNumber: json['day_number'] as int,
    date: DateTime.parse(json['date'] as String),
    city: json['city'] as String,
    places: [
      for (final p in json['places'] as List)
        TrackPlace.fromJson(p as Map<String, dynamic>),
    ],
  );

  Map<String, dynamic> toJson() => {
    'day_number': dayNumber,
    'date': _date(date),
    'city': city,
    'places': [for (final p in places) p.toJson()],
  };
}

/// The trip being tracked, as the backend returns it.
class ActiveTrip {
  const ActiveTrip({
    required this.id,
    required this.name,
    required this.today,
    required this.days,
    this.budgetEgp,
    this.budgetCurrency = 'EGP',
    this.budgetAmount,
    this.ticketCategory = TicketCategory.tourist,
    this.categoryIds = const [],
    this.extraFundEgp = 0,
  });

  final String id;
  final String name;

  /// Today's date in Cairo time, from the backend. Day boundaries use it.
  final DateTime today;

  /// The budget in EGP; null = open budget.
  final int? budgetEgp;

  /// The budget as the user typed it: [budgetAmount] in [budgetCurrency]
  /// ("Was 1,000 USD (EGP 50,000)").
  final String budgetCurrency;
  final int? budgetAmount;

  final TicketCategory ticketCategory;

  /// Interest categories the plan was made from (Edit trip chips).
  final List<String> categoryIds;

  /// Budget added in Edit trip, kept in the Fund for any day (50:5124).
  final int extraFundEgp;
  final List<TrackDay> days;

  int get dayCount => days.length;

  /// Index of today's day; −1 before the trip, [dayCount] after it.
  int get todayIndex {
    if (days.isEmpty || today.isBefore(days.first.date)) return -1;
    for (var i = 0; i < days.length; i++) {
      if (!days[i].date.isBefore(today) && !days[i].date.isAfter(today)) {
        return i;
      }
    }
    return dayCount;
  }

  bool get hasStarted => todayIndex >= 0;

  /// "Day 2 of 5": today's day, clamped to the trip.
  int get currentDayNumber => (todayIndex + 1).clamp(1, dayCount);

  DayTiming timingOf(int index) {
    final today = todayIndex;
    if (index < today) return DayTiming.past;
    if (index == today) return DayTiming.today;
    return DayTiming.future;
  }

  /// Places can be marked only for today and past days.
  bool canMark(int index) => index <= todayIndex;

  Iterable<TrackPlace> get _places => days.expand((d) => d.places);

  int get spentEgp => _places.fold(0, (sum, p) => sum + (p.paidEgp ?? 0));

  /// Expected cost of skipped places: "Your total budget drops to …".
  int get skippedEgp => _places
      .where((p) => p.isSkipped)
      .fold(0, (sum, p) => sum + p.expectedEgp);

  /// The budget shown on the Fund Tracker (skipped places taken out).
  int? get currentBudgetEgp {
    final budget = budgetEgp;
    return budget == null ? null : budget - skippedEgp;
  }

  int? get leftEgp {
    final budget = currentBudgetEgp;
    return budget == null ? null : budget - spentEgp;
  }

  /// Saved (positive) or over plan (negative) so far, plus any budget added
  /// in Edit trip.
  int get fundEgp =>
      _places.fold(0, (sum, p) => sum + p.fundEgp) + extraFundEgp;

  bool get isOverBudget => fundEgp < 0;

  int get placeCount => _places.where((p) => !p.isSkipped).length;
  int get visitedCount => _places.where((p) => p.isVisited).length;

  /// Places nobody marked on a day that is over (midnight prompt, 49:4918).
  List<TrackPlace> get overduePlaces => [
    for (var i = 0; i < days.length && i < todayIndex; i++)
      ...days[i].pendingPlaces,
  ];

  /// Days a place can be moved to: today and later (49:5046).
  List<int> get moveTargets => [
    for (var i = todayIndex < 0 ? 0 : todayIndex; i < dayCount; i++) i,
  ];

  /// Index of the day holding [placeId], or −1.
  int dayIndexOf(String placeId) =>
      days.indexWhere((d) => d.places.any((p) => p.id == placeId));

  TrackPlace? placeOf(String placeId) {
    for (final p in _places) {
      if (p.id == placeId) return p;
    }
    return null;
  }

  /// Every day is over: only the name can still change.
  bool get isFinished => todayIndex >= dayCount;

  /// First day Edit trip can change: tomorrow, or day 1 before the trip.
  int get firstEditableIndex => hasStarted ? todayIndex + 1 : 0;

  /// Days Edit trip can re-plan ("The AI will update Days 3–5").
  List<int> get editableDayIndexes => [
    for (var i = firstEditableIndex; i < dayCount; i++) i,
  ];

  /// Today and the days before it can't be removed.
  int get minDayCount => firstEditableIndex < 1 ? 1 : firstEditableIndex;

  /// The start date can't change after the trip starts (50:5124).
  bool get canChangeStartDate => !hasStarted;

  ActiveTrip copyWith({
    String? name,
    DateTime? today,
    int? budgetEgp,
    bool clearBudget = false,
    String? budgetCurrency,
    int? budgetAmount,
    TicketCategory? ticketCategory,
    List<String>? categoryIds,
    int? extraFundEgp,
    List<TrackDay>? days,
  }) => ActiveTrip(
    id: id,
    name: name ?? this.name,
    today: today ?? this.today,
    budgetEgp: clearBudget ? null : budgetEgp ?? this.budgetEgp,
    budgetCurrency: budgetCurrency ?? this.budgetCurrency,
    budgetAmount: clearBudget ? null : budgetAmount ?? this.budgetAmount,
    ticketCategory: ticketCategory ?? this.ticketCategory,
    categoryIds: categoryIds ?? this.categoryIds,
    extraFundEgp: extraFundEgp ?? this.extraFundEgp,
    days: days ?? this.days,
  );

  ActiveTrip withDays(List<TrackDay> value) => copyWith(days: value);

  ActiveTrip _mapPlace(String placeId, TrackPlace Function(TrackPlace) f) =>
      withDays([
        for (final d in days)
          d.withPlaces([for (final p in d.places) p.id == placeId ? f(p) : p]),
      ]);

  /// Marks a place visited with what the user paid (or edits the amount).
  ActiveTrip withPaid(String placeId, int paidEgp) =>
      _mapPlace(placeId, (p) => p.visited(paidEgp));

  /// "Undo visit": clears the amount and marks the place as not visited.
  ActiveTrip withUndo(String placeId) => _mapPlace(placeId, (p) => p.pending());

  /// "Skip it": the expected price goes to the Fund.
  ActiveTrip withSkipped(String placeId) =>
      _mapPlace(placeId, (p) => p.skipped());

  /// "Move to another day": the place goes to the end of [dayIndex].
  ActiveTrip withMoved(String placeId, int dayIndex) {
    final place = placeOf(placeId);
    if (place == null) return this;
    return withDays([
      for (var i = 0; i < days.length; i++)
        days[i].withPlaces([
          for (final p in days[i].places)
            if (p.id != placeId) p,
          if (i == dayIndex) place.pending(),
        ]),
    ]);
  }

  factory ActiveTrip.fromJson(Map<String, dynamic> json) => ActiveTrip(
    id: json['id'] as String,
    name: json['name'] as String,
    today: DateTime.parse(json['today'] as String),
    budgetEgp: json['budget_egp'] as int?,
    budgetCurrency: json['budget_currency'] as String? ?? 'EGP',
    budgetAmount: json['budget_amount'] as int?,
    ticketCategory: TicketCategory.values.byName(
      json['ticket_category'] as String? ?? TicketCategory.tourist.name,
    ),
    categoryIds: [
      for (final id in json['category_ids'] as List? ?? const []) id as String,
    ],
    extraFundEgp: json['extra_fund_egp'] as int? ?? 0,
    days: [
      for (final d in json['days'] as List)
        TrackDay.fromJson(d as Map<String, dynamic>),
    ],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'today': _date(today),
    'budget_egp': budgetEgp,
    'budget_currency': budgetCurrency,
    'budget_amount': budgetAmount,
    'ticket_category': ticketCategory.name,
    'category_ids': categoryIds,
    'extra_fund_egp': extraFundEgp,
    'days': [for (final d in days) d.toJson()],
  };
}

/// What Edit trip sends (50:5124). Days that already happened are kept.
class TripChanges {
  const TripChanges({
    required this.name,
    required this.dayCount,
    required this.ticketCategory,
    required this.categoryIds,
    required this.budgetCurrency,
    this.startDate,
    this.budgetAmount,
    this.budgetEgp,
    this.reduceDayNumber,
  });

  final String name;

  /// Only before the trip starts.
  final DateTime? startDate;
  final int dayCount;
  final TicketCategory ticketCategory;
  final List<String> categoryIds;
  final String budgetCurrency;

  /// Null = open budget.
  final int? budgetAmount;
  final int? budgetEgp;

  /// Lower budget: the upcoming day the AI re-plans to fit (50:5240).
  final int? reduceDayNumber;

  Map<String, dynamic> toJson() => {
    'name': name,
    'start_date': startDate == null ? null : _date(startDate!),
    'day_count': dayCount,
    'ticket_category': ticketCategory.name,
    'category_ids': categoryIds,
    'budget_currency': budgetCurrency,
    'budget_amount': budgetAmount,
    'budget_egp': budgetEgp,
    'reduce_day_number': reduceDayNumber,
  };

  factory TripChanges.fromJson(Map<String, dynamic> json) => TripChanges(
    name: json['name'] as String,
    startDate: json['start_date'] == null
        ? null
        : DateTime.parse(json['start_date'] as String),
    dayCount: json['day_count'] as int,
    ticketCategory: TicketCategory.values.byName(
      json['ticket_category'] as String,
    ),
    categoryIds: [for (final id in json['category_ids'] as List) id as String],
    budgetCurrency: json['budget_currency'] as String,
    budgetAmount: json['budget_amount'] as int?,
    budgetEgp: json['budget_egp'] as int?,
    reduceDayNumber: json['reduce_day_number'] as int?,
  );
}

/// "2026-03-12".
String _date(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';
