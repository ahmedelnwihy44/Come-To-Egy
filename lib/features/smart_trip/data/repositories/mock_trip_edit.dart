import '../models/active_trip.dart';
import 'mock_plan_data.dart';
import 'trips_repository.dart';

/// What the backend does with Edit trip (50:5124), done by the mock.
///
/// - Days that already happened (today and before) are never changed.
/// - Raising the budget puts the extra in the Fund, ready for any day.
/// - Lowering it takes from that extra first, then the AI re-plans
///   [TripChanges.reduceDayNumber] to cost that much less (50:5240).
/// - Adding days appends days with places the trip doesn't have yet.
///
/// Throws a server [TripsException] for changes the app shouldn't send
/// (budget below what was spent, a day that can't absorb the cut…).
ActiveTrip applyTripChanges(ActiveTrip trip, TripChanges changes) {
  if (trip.isFinished) {
    return trip.copyWith(name: changes.name.trim());
  }

  var days = trip.days;

  // Start date: only before the trip starts.
  final start = changes.startDate;
  if (start != null && trip.canChangeStartDate) {
    days = [
      for (final d in days)
        TrackDay(
          dayNumber: d.dayNumber,
          date: DateTime(start.year, start.month, start.day + d.dayNumber - 1),
          city: d.city,
          places: d.places,
        ),
    ];
  }

  // Number of days: past days and today stay.
  final dayCount = changes.dayCount;
  if (dayCount < trip.minDayCount) _fail();
  if (dayCount < days.length) {
    days = days.sublist(0, dayCount);
  } else {
    while (days.length < dayCount) {
      days = [...days, _newDay(days)];
    }
  }

  // Budget.
  var extraFund = trip.extraFundEgp;
  final oldBudget = trip.budgetEgp;
  final newBudget = changes.budgetEgp;
  if (newBudget == null) {
    extraFund = 0;
  } else {
    if (newBudget < trip.spentEgp) _fail();
    if (oldBudget != null && newBudget != oldBudget) {
      final delta = newBudget - oldBudget;
      if (delta > 0) {
        extraFund += delta;
      } else {
        final cut = -delta;
        final fromFund = cut < extraFund ? cut : extraFund;
        extraFund -= fromFund;
        final rest = cut - fromFund;
        if (rest > 0) {
          days = _reduceDay(trip, days, changes.reduceDayNumber, rest);
        }
      }
    }
  }

  return trip.copyWith(
    name: changes.name.trim(),
    days: days,
    budgetEgp: newBudget,
    clearBudget: newBudget == null,
    budgetCurrency: changes.budgetCurrency,
    budgetAmount: changes.budgetAmount,
    ticketCategory: changes.ticketCategory,
    categoryIds: changes.categoryIds,
    extraFundEgp: extraFund,
  );
}

Never _fail() => throw const TripsException(TripsErrorKind.server);

/// Re-plans upcoming day [dayNumber] to cost [cut] less: swaps its most
/// expensive pending place for a cheaper one nearby, or drops it.
List<TrackDay> _reduceDay(
  ActiveTrip trip,
  List<TrackDay> days,
  int? dayNumber,
  int cut,
) {
  final index = dayNumber == null ? -1 : dayNumber - 1;
  if (index < trip.firstEditableIndex || index >= days.length) _fail();
  final day = days[index];
  if (day.plannedEgp < cut) _fail();

  final target = day.plannedEgp - cut;
  final inTrip = {for (final d in days) ...d.places.map((p) => p.placeId)};
  final places = [...day.places];
  int planned() => places
      .where((p) => !p.isSkipped)
      .fold(0, (sum, p) => sum + p.expectedEgp);

  while (planned() > target) {
    final pending = places.where((p) => p.isPending).toList()
      ..sort((a, b) => b.expectedEgp.compareTo(a.expectedEgp));
    if (pending.isEmpty) _fail();
    final top = pending.first;
    final room = target - (planned() - top.expectedEgp);
    final options =
        searchablePlaces
            .where((p) => !inTrip.contains(p.id))
            .where((p) => _region(p.city) == _region(day.city))
            .where((p) {
              final price = p.priceEgp;
              return price != null && price < top.expectedEgp && price <= room;
            })
            .toList()
          ..sort((a, b) => b.priceEgp!.compareTo(a.priceEgp!));
    final at = places.indexOf(top);
    if (options.isEmpty) {
      places.removeAt(at);
    } else {
      final pick = options.first;
      inTrip.add(pick.id);
      places[at] = _trackPlace(pick);
    }
  }
  return [
    for (var i = 0; i < days.length; i++)
      i == index ? days[i].withPlaces(places) : days[i],
  ];
}

/// A day added at the end: up to two priced places the trip doesn't have,
/// near the last day when possible.
TrackDay _newDay(List<TrackDay> days) {
  final last = days.last;
  final inTrip = {for (final d in days) ...d.places.map((p) => p.placeId)};
  final free = searchablePlaces
      .where((p) => !inTrip.contains(p.id) && p.priceEgp != null)
      .toList();
  final near = free.where((p) => _region(p.city) == _region(last.city));
  final picks = (near.isNotEmpty ? near : free).take(2).toList();
  final date = DateTime(last.date.year, last.date.month, last.date.day + 1);
  return TrackDay(
    dayNumber: last.dayNumber + 1,
    date: date,
    city: picks.isEmpty ? last.city : picks.first.city,
    places: [for (final p in picks) _trackPlace(p)],
  );
}

TrackPlace _trackPlace(MockPlanPlace p) => TrackPlace(
  id: p.id,
  placeId: p.id,
  name: p.name,
  area: p.area,
  imageUrl: p.imageUrl,
  expectedEgp: p.priceEgp ?? 0,
);

/// Areas of one city count as that city when looking for a nearby place.
String _region(String city) => switch (city) {
  'Giza' || 'Old Cairo' || 'Islamic Cairo' => 'Cairo',
  'Luxor West Bank' => 'Luxor',
  'Abu Simbel' => 'Aswan',
  _ => city,
};
