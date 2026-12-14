import 'ticket_category.dart';

/// How the AI picks places (Create trip step 2, 46:3254 / 46:3357).
/// [specificPlaces] skips the budget step: the cost comes from the places.
enum InterestMode { specificPlaces, categories, noPreference }

/// Everything the wizard collected, sent to the AI planner.
class CreateTripRequest {
  const CreateTripRequest({
    required this.name,
    required this.startDate,
    required this.days,
    required this.ticketCategory,
    required this.interestMode,
    this.categoryIds = const [],
    this.placeIds = const [],
    this.budgetEgp,
    this.budgetCurrency,
    this.budgetAmount,
  });

  final String name;
  final DateTime startDate;
  final int days;
  final TicketCategory ticketCategory;
  final InterestMode interestMode;

  /// Used when [interestMode] is [InterestMode.categories].
  final List<String> categoryIds;

  /// Used when [interestMode] is [InterestMode.specificPlaces].
  final List<String> placeIds;

  /// Budget converted to EGP; null = open budget (or specific places).
  final int? budgetEgp;

  /// What the user typed, e.g. 1000 "USD", kept for the trip settings.
  final String? budgetCurrency;
  final int? budgetAmount;

  bool get hasBudget => budgetEgp != null;

  Map<String, dynamic> toJson() => {
    'name': name,
    'start_date':
        '${startDate.year.toString().padLeft(4, '0')}-'
        '${startDate.month.toString().padLeft(2, '0')}-'
        '${startDate.day.toString().padLeft(2, '0')}',
    'days': days,
    'ticket_category': ticketCategory.name,
    'interest_mode': interestMode.name,
    'category_ids': categoryIds,
    'place_ids': placeIds,
    'budget_egp': budgetEgp,
    'budget_currency': budgetCurrency,
    'budget_amount': budgetAmount,
  };
}
