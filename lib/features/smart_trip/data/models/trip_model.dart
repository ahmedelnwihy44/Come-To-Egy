import 'ticket_category.dart';

/// Where a trip is in its life (My trips 46:2941). Only one trip can be
/// [active] at a time.
enum TripStatus { active, upcoming, completed }

/// A saved trip, as listed on My trips.
class TripModel {
  const TripModel({
    required this.id,
    required this.name,
    required this.startDate,
    required this.days,
    required this.ticketCategory,
    required this.status,
    required this.placeCount,
    this.coverUrl,
    this.currentDay = 1,
    this.visitedCount = 0,
    this.budgetEgp,
    this.spentEgp = 0,
    this.fundEgp = 0,
    this.memoriesCount = 0,
  });

  final String id;
  final String name;

  /// First day of the trip (Cairo date, no time).
  final DateTime startDate;
  final int days;
  final TicketCategory ticketCategory;
  final TripStatus status;

  /// Remote URL from the API, or a bundled asset path in mock data.
  final String? coverUrl;

  /// "Day 2 of 5" on the active trip, from the backend (Cairo time).
  final int currentDay;
  final int placeCount;
  final int visitedCount;

  /// Null = open budget (no limit).
  final int? budgetEgp;
  final int spentEgp;

  /// Expected − paid so far: positive = saved, negative = over plan.
  final int fundEgp;
  final int memoriesCount;

  DateTime get endDate => startDate.add(Duration(days: days - 1));

  /// Share of places visited, 0..1 (progress bar).
  double get progress =>
      placeCount == 0 ? 0 : (visitedCount / placeCount).clamp(0, 1);

  factory TripModel.fromJson(Map<String, dynamic> json) => TripModel(
    id: json['id'] as String,
    name: json['name'] as String,
    startDate: DateTime.parse(json['start_date'] as String),
    days: json['days'] as int,
    ticketCategory: TicketCategory.values.byName(
      json['ticket_category'] as String,
    ),
    status: TripStatus.values.byName(json['status'] as String),
    coverUrl: json['cover_url'] as String?,
    currentDay: json['current_day'] as int? ?? 1,
    placeCount: json['place_count'] as int,
    visitedCount: json['visited_count'] as int? ?? 0,
    budgetEgp: json['budget_egp'] as int?,
    spentEgp: json['spent_egp'] as int? ?? 0,
    fundEgp: json['fund_egp'] as int? ?? 0,
    memoriesCount: json['memories_count'] as int? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'start_date': _date(startDate),
    'days': days,
    'ticket_category': ticketCategory.name,
    'status': status.name,
    'cover_url': coverUrl,
    'current_day': currentDay,
    'place_count': placeCount,
    'visited_count': visitedCount,
    'budget_egp': budgetEgp,
    'spent_egp': spentEgp,
    'fund_egp': fundEgp,
    'memories_count': memoriesCount,
  };
}

/// "2026-03-12".
String _date(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';
