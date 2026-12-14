/// Nationality switch on Create trip step 1 (46:3138 / 115:9525).
enum TravellerType { egyptian, foreign }

/// Ticket category radio cards: Foreign → Tourist / Foreign Student,
/// Egyptian → Egyptian Adult / Egyptian Student. Decides ticket prices.
enum TicketCategory {
  tourist(TravellerType.foreign),
  foreignStudent(TravellerType.foreign),
  egyptianAdult(TravellerType.egyptian),
  egyptianStudent(TravellerType.egyptian);

  const TicketCategory(this.travellerType);

  final TravellerType travellerType;

  /// The categories shown for one nationality, default first.
  static List<TicketCategory> forType(TravellerType type) =>
      values.where((c) => c.travellerType == type).toList();
}
