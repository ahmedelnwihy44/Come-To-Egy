import 'create_trip_request.dart';
import 'ticket_category.dart';

/// Budget state of a plan (Plan review, section 8).
enum PlanBudgetStatus {
  /// Specific places: no budget, only the total (47:3751).
  noBudget,

  /// Open budget chosen in the wizard: no budget to compare with.
  openBudget,
  within, // 47:3278
  over, // 47:3506
}

/// One place in an AI trip plan (Figma component Plan Place, 45:2973).
/// [priceEgp] null = no price found ("Unavailable"): the place is not counted
/// in the cost unless the user types a [manualPriceEgp].
class PlanPlace {
  const PlanPlace({
    required this.id,
    required this.placeId,
    required this.name,
    required this.area,
    required this.startMinutes,
    required this.durationMinutes,
    this.imageUrl,
    this.priceEgp,
    this.manualPriceEgp,
  });

  /// Id of this stop in the plan (a place may appear twice).
  final String id;
  final String placeId;
  final String name;

  /// e.g. "Islamic Cairo", shown in the Replace sheet.
  final String area;
  final String? imageUrl;

  /// Minutes after midnight, e.g. 9:00 = 540.
  final int startMinutes;
  final int durationMinutes;

  /// Expected ticket price; 0 = free entry.
  final int? priceEgp;

  /// Price typed by the user for an unavailable place.
  final int? manualPriceEgp;

  bool get isUnavailable => priceEgp == null;

  /// What counts in the expected cost; null = not counted.
  int? get costEgp => priceEgp ?? manualPriceEgp;

  PlanPlace withManualPrice(int? value) => PlanPlace(
    id: id,
    placeId: placeId,
    name: name,
    area: area,
    startMinutes: startMinutes,
    durationMinutes: durationMinutes,
    imageUrl: imageUrl,
    priceEgp: priceEgp,
    manualPriceEgp: value,
  );

  factory PlanPlace.fromJson(Map<String, dynamic> json) => PlanPlace(
    id: json['id'] as String,
    placeId: json['place_id'] as String,
    name: json['name'] as String,
    area: json['area'] as String,
    imageUrl: json['image_url'] as String?,
    startMinutes: json['start_minutes'] as int,
    durationMinutes: json['duration_minutes'] as int,
    priceEgp: json['price_egp'] as int?,
    manualPriceEgp: json['manual_price_egp'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'place_id': placeId,
    'name': name,
    'area': area,
    'image_url': imageUrl,
    'start_minutes': startMinutes,
    'duration_minutes': durationMinutes,
    'price_egp': priceEgp,
    'manual_price_egp': manualPriceEgp,
  };
}

/// One day of the plan ("Day 1 · Thu 12 Mar", "Giza · 4 places").
class PlanDay {
  const PlanDay({
    required this.dayNumber,
    required this.date,
    required this.city,
    required this.places,
  });

  final int dayNumber;
  final DateTime date;
  final String city;
  final List<PlanPlace> places;

  /// Sum of the counted prices of the day.
  int get totalEgp =>
      places.fold(0, (sum, p) => sum + (p.costEgp ?? 0));

  PlanDay withPlaces(List<PlanPlace> value) =>
      PlanDay(dayNumber: dayNumber, date: date, city: city, places: value);

  factory PlanDay.fromJson(Map<String, dynamic> json) => PlanDay(
    dayNumber: json['day_number'] as int,
    date: DateTime.parse(json['date'] as String),
    city: json['city'] as String,
    places: (json['places'] as List)
        .map((p) => PlanPlace.fromJson(p as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'day_number': dayNumber,
    'date': date.toIso8601String(),
    'city': city,
    'places': places.map((p) => p.toJson()).toList(),
  };
}

/// The AI plan shown on Plan review (47:3278, 47:3506, 47:3751).
class TripPlan {
  const TripPlan({
    required this.id,
    required this.name,
    required this.startDate,
    required this.ticketCategory,
    required this.interestMode,
    required this.days,
    this.budgetEgp,
  });

  final String id;
  final String name;
  final DateTime startDate;
  final TicketCategory ticketCategory;
  final InterestMode interestMode;

  /// Null = open budget or specific places.
  final int? budgetEgp;
  final List<PlanDay> days;

  bool get isSpecificPlaces => interestMode == InterestMode.specificPlaces;

  Iterable<PlanPlace> get places => days.expand((d) => d.places);

  int get placeCount => places.length;

  /// Sum of every counted price (priced places + manual prices).
  int get expectedCostEgp =>
      days.fold(0, (sum, d) => sum + d.totalEgp);

  /// Places with no price and no manual price.
  int get unpricedCount => places.where((p) => p.costEgp == null).length;

  PlanBudgetStatus get budgetStatus {
    if (isSpecificPlaces) return PlanBudgetStatus.noBudget;
    final budget = budgetEgp;
    if (budget == null) return PlanBudgetStatus.openBudget;
    return expectedCostEgp > budget
        ? PlanBudgetStatus.over
        : PlanBudgetStatus.within;
  }

  /// The priced place with the highest cost (highlighted when over budget).
  PlanPlace? get mostExpensive {
    PlanPlace? top;
    for (final p in places) {
      final cost = p.costEgp ?? 0;
      if (cost > 0 && (top == null || cost > (top.costEgp ?? 0))) top = p;
    }
    return top;
  }

  TripPlan withDays(List<PlanDay> value) => TripPlan(
    id: id,
    name: name,
    startDate: startDate,
    ticketCategory: ticketCategory,
    interestMode: interestMode,
    budgetEgp: budgetEgp,
    days: value,
  );

  factory TripPlan.fromJson(Map<String, dynamic> json) => TripPlan(
    id: json['id'] as String,
    name: json['name'] as String,
    startDate: DateTime.parse(json['start_date'] as String),
    ticketCategory: TicketCategory.values.byName(
      json['ticket_category'] as String,
    ),
    interestMode: InterestMode.values.byName(json['interest_mode'] as String),
    budgetEgp: json['budget_egp'] as int?,
    days: (json['days'] as List)
        .map((d) => PlanDay.fromJson(d as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'start_date': startDate.toIso8601String(),
    'ticket_category': ticketCategory.name,
    'interest_mode': interestMode.name,
    'budget_egp': budgetEgp,
    'days': days.map((d) => d.toJson()).toList(),
  };
}

/// A place offered in the Replace sheet (47:3909): an AI suggestion or a
/// search result.
class ReplacementOption {
  const ReplacementOption({
    required this.placeId,
    required this.name,
    required this.area,
    required this.durationMinutes,
    required this.priceEgp,
    this.imageUrl,
  });

  final String placeId;
  final String name;
  final String area;
  final String? imageUrl;
  final int durationMinutes;

  /// 0 = free entry.
  final int priceEgp;

  factory ReplacementOption.fromJson(Map<String, dynamic> json) =>
      ReplacementOption(
        placeId: json['place_id'] as String,
        name: json['name'] as String,
        area: json['area'] as String,
        imageUrl: json['image_url'] as String?,
        durationMinutes: json['duration_minutes'] as int,
        priceEgp: json['price_egp'] as int,
      );

  Map<String, dynamic> toJson() => {
    'place_id': placeId,
    'name': name,
    'area': area,
    'image_url': imageUrl,
    'duration_minutes': durationMinutes,
    'price_egp': priceEgp,
  };
}
