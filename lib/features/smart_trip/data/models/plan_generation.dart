/// The AI steps shown on "Building your trip…" (46:3583), in order.
enum GenerationStep { pickPlaces, findPrices, arrangeDays, checkBudget }

/// One progress update from the planner. [planId] is set on the last update,
/// when the plan is ready for Plan review.
class PlanGenerationUpdate {
  const PlanGenerationUpdate({
    required this.completedSteps,
    this.placeCount,
    this.pricedCount,
    this.planId,
  });

  /// How many [GenerationStep]s are finished (0..4).
  final int completedSteps;

  /// Known once places are picked.
  final int? placeCount;

  /// Known once prices are found ("Found prices for 11 of 12 places").
  final int? pricedCount;
  final String? planId;

  bool get isDone => planId != null;

  factory PlanGenerationUpdate.fromJson(Map<String, dynamic> json) =>
      PlanGenerationUpdate(
        completedSteps: json['completed_steps'] as int,
        placeCount: json['place_count'] as int?,
        pricedCount: json['priced_count'] as int?,
        planId: json['plan_id'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'completed_steps': completedSteps,
    'place_count': placeCount,
    'priced_count': pricedCount,
    'plan_id': planId,
  };
}
