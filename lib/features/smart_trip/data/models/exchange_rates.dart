/// Daily exchange rates from the backend (CLAUDE.md §8: the budget is typed
/// in the user's currency and converted to EGP).
class ExchangeRates {
  const ExchangeRates({required this.egpPerUnit, required this.updatedAt});

  static const String egp = 'EGP';

  /// EGP for one unit of each currency, e.g. {"USD": 50.0, "EGP": 1.0}.
  final Map<String, double> egpPerUnit;
  final DateTime updatedAt;

  List<String> get currencies => egpPerUnit.keys.toList();

  double rateFor(String currency) => egpPerUnit[currency] ?? 1;

  /// [amount] in [currency], rounded to whole pounds.
  int toEgp(int amount, String currency) =>
      (amount * rateFor(currency)).round();

  factory ExchangeRates.fromJson(Map<String, dynamic> json) => ExchangeRates(
    egpPerUnit: (json['egp_per_unit'] as Map<String, dynamic>).map(
      (code, rate) => MapEntry(code, (rate as num).toDouble()),
    ),
    updatedAt: DateTime.parse(json['updated_at'] as String),
  );

  Map<String, dynamic> toJson() => {
    'egp_per_unit': egpPerUnit,
    'updated_at': updatedAt.toIso8601String(),
  };
}
