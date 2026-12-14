import '../../../../core/resources/images.dart';
import '../models/create_trip_request.dart';
import '../models/trip_plan.dart';

/// Sample data for the mock trip planner (Plan review, Figma section 8).
/// The real plans come from the team's ML model behind the backend.
/// Prices are tourist ticket prices in EGP; null = no price found.
class MockPlanPlace {
  const MockPlanPlace(
    this.id,
    this.name,
    this.area,
    this.city,
    this.durationMinutes,
    this.priceEgp, {
    this.imageUrl,
  });

  final String id;
  final String name;
  final String area;
  final String city;
  final int durationMinutes;
  final int? priceEgp;
  final String? imageUrl;

  ReplacementOption toOption() => ReplacementOption(
    placeId: id,
    name: name,
    area: area,
    imageUrl: imageUrl,
    durationMinutes: durationMinutes,
    priceEgp: priceEgp ?? 0,
  );
}

const _pyramids = MockPlanPlace(
  'pyramids_of_giza',
  'Pyramids of Giza',
  'Giza Plateau',
  'Giza',
  180,
  2200,
  imageUrl: AppImages.placePyramids,
);
const _sphinx = MockPlanPlace(
  'great_sphinx',
  'Great Sphinx',
  'Giza Plateau',
  'Giza',
  60,
  null,
  imageUrl: AppImages.placeSphinx,
);
const _gem = MockPlanPlace(
  'grand_egyptian_museum',
  'Grand Egyptian Museum',
  'Giza',
  'Giza',
  180,
  1700,
  imageUrl: AppImages.placeGem,
);
const _nileDinner = MockPlanPlace(
  'nile_dinner_cruise',
  'Nile Dinner Cruise',
  'Nile, Garden City',
  'Cairo',
  120,
  6100,
  imageUrl: AppImages.placeNileCruise,
);
const _quadTour = MockPlanPlace(
  'giza_quad_tour',
  'Giza Desert Quad Tour',
  'Giza Plateau',
  'Giza',
  120,
  4300,
  imageUrl: AppImages.placeWhiteDesert,
);
const _copticMuseum = MockPlanPlace(
  'coptic_museum',
  'Coptic Museum',
  'Old Cairo',
  'Old Cairo',
  120,
  350,
  imageUrl: AppImages.placeHangingChurch,
);
const _hangingChurch = MockPlanPlace(
  'hanging_church',
  'Hanging Church',
  'Old Cairo',
  'Old Cairo',
  60,
  0,
  imageUrl: AppImages.placeHangingChurch,
);
const _khanFoodTour = MockPlanPlace(
  'khan_food_tour',
  'Khan el-Khalili Food Tour',
  'Islamic Cairo',
  'Cairo',
  180,
  9500,
  imageUrl: AppImages.placeMuizz,
);
const _karnak = MockPlanPlace(
  'karnak_temple',
  'Karnak Temple',
  'Luxor · East Bank',
  'Luxor',
  180,
  600,
  imageUrl: AppImages.placeKarnak,
);
const _luxorTemple = MockPlanPlace(
  'luxor_temple',
  'Luxor Temple',
  'Luxor · East Bank',
  'Luxor',
  120,
  500,
  imageUrl: AppImages.placeLuxorTemple,
);
const _balloon = MockPlanPlace(
  'luxor_balloon',
  'Luxor Hot Air Balloon',
  'Luxor · West Bank',
  'Luxor',
  60,
  7400,
  imageUrl: AppImages.placeHatshepsut,
);
const _valleyOfKings = MockPlanPlace(
  'valley_of_the_kings',
  'Valley of the Kings',
  'Luxor · West Bank',
  'Luxor',
  180,
  750,
  imageUrl: AppImages.placeValleyOfKings,
);
const _abuSimbel = MockPlanPlace(
  'abu_simbel',
  'Abu Simbel Day Trip',
  'Aswan · Lake Nasser',
  'Aswan',
  540,
  17750,
  imageUrl: AppImages.placeAbuSimbel,
);
const _hatshepsut = MockPlanPlace(
  'temple_of_hatshepsut',
  'Temple of Hatshepsut',
  'Luxor · West Bank',
  'Luxor',
  120,
  440,
  imageUrl: AppImages.placeHatshepsut,
);
const _philae = MockPlanPlace(
  'philae_temple',
  'Philae Temple',
  'Aswan · Agilkia Island',
  'Aswan',
  120,
  550,
  imageUrl: AppImages.placePhilae,
);
const _edfu = MockPlanPlace(
  'temple_of_edfu',
  'Temple of Edfu',
  'Edfu',
  'Aswan',
  120,
  450,
  imageUrl: AppImages.placeEdfu,
);

/// A stop in a day template: the place and its start time (minutes).
typedef _Stop = (MockPlanPlace, int);

/// Day templates for interests / no preference plans. A 5-day plan has 12
/// places, one without a price, and costs EGP 46,850 (Figma 47:3278).
const List<List<_Stop>> _dayTemplates = [
  [(_pyramids, 540), (_sphinx, 750), (_gem, 840), (_nileDinner, 1170)],
  [(_copticMuseum, 570), (_hangingChurch, 720), (_khanFoodTour, 1080)],
  [(_karnak, 480), (_luxorTemple, 1080)],
  [(_balloon, 330), (_valleyOfKings, 480)],
  [(_abuSimbel, 300)],
];

/// Places the planner knows prices for, by id (Specific places mode).
final Map<String, MockPlanPlace> _catalogue = {
  for (final p in [
    _pyramids,
    _sphinx,
    _gem,
    _nileDinner,
    _quadTour,
    _copticMuseum,
    _hangingChurch,
    _khanFoodTour,
    _karnak,
    _luxorTemple,
    _balloon,
    _valleyOfKings,
    _abuSimbel,
    _hatshepsut,
    _philae,
    _edfu,
  ])
    p.id: p,
};

/// Cheaper places offered in the Replace sheet (47:3909, 115:9648).
const List<MockPlanPlace> replacementPool = [
  MockPlanPlace(
    'felucca_sunset_ride',
    'Felucca Sunset Ride',
    'Nile, Garden City',
    'Cairo',
    60,
    900,
    imageUrl: AppImages.placeNileCruise,
  ),
  MockPlanPlace(
    'al_muizz_evening_walk',
    'Al-Muizz Street Evening Walk',
    'Islamic Cairo',
    'Cairo',
    120,
    0,
    imageUrl: AppImages.placeMuizz,
  ),
  MockPlanPlace(
    'citadel_of_saladin',
    'Citadel of Saladin',
    'Mokattam',
    'Cairo',
    120,
    550,
    imageUrl: AppImages.placeCitadel,
  ),
  MockPlanPlace(
    'khan_el_khalili',
    'Khan el-Khalili Bazaar',
    'Islamic Cairo',
    'Cairo',
    120,
    0,
    imageUrl: AppImages.placeMuizz,
  ),
  MockPlanPlace(
    'khan_al_azhar_walk',
    'Khan el-Khalili & Al-Azhar Walk',
    'Islamic Cairo',
    'Cairo',
    180,
    400,
    imageUrl: AppImages.placeCitadel,
  ),
  _hangingChurch,
  _hatshepsut,
  _philae,
];

/// Everything that can be found with the Replace sheet search.
List<MockPlanPlace> get searchablePlaces => [
  ...replacementPool,
  for (final p in _catalogue.values)
    if (!replacementPool.any((r) => r.id == p.id)) p,
];

/// Builds the plan the mock planner returns for [request].
///
/// Like the real model, a plan with a set budget is fitted to cost at most
/// that budget (see [_fitToBudget]). [fitToBudget] false skips that step, to
/// show the Over budget fallback (Figma 47:3506).
TripPlan buildMockPlan(
  String planId,
  CreateTripRequest request, {
  bool fitToBudget = true,
}) {
  final start = DateTime(
    request.startDate.year,
    request.startDate.month,
    request.startDate.day,
  );
  DateTime dateOf(int i) => DateTime(start.year, start.month, start.day + i);

  var days = request.interestMode == InterestMode.specificPlaces
      ? _specificDays(request, dateOf)
      : [
          for (var i = 0; i < request.days; i++)
            _templateDay(i, _dayTemplates[i % _dayTemplates.length], dateOf(i)),
        ];
  final budget = request.budgetEgp;
  if (fitToBudget &&
      budget != null &&
      request.interestMode != InterestMode.specificPlaces) {
    days = _fitToBudget(days, budget);
  }
  return TripPlan(
    id: planId,
    name: request.name,
    startDate: start,
    ticketCategory: request.ticketCategory,
    interestMode: request.interestMode,
    budgetEgp: request.budgetEgp,
    days: days,
  );
}

/// Lowers the cost until it is at most [budget]: the most expensive priced
/// place is swapped for the next cheaper place in the same area that isn't
/// in the plan yet, or dropped when there is none (a day keeps at least one
/// place). Unpriced places don't count, like on Plan review. If nothing
/// more can be changed the plan stays over budget (budget too small).
List<PlanDay> _fitToBudget(List<PlanDay> days, int budget) {
  var result = days;
  final fixed = <String>{};
  int cost() => result.fold(0, (sum, d) => sum + d.totalEgp);

  while (cost() > budget) {
    PlanPlace? top;
    var topDay = 0;
    for (var i = 0; i < result.length; i++) {
      for (final p in result[i].places) {
        final price = p.priceEgp ?? 0;
        if (price > 0 &&
            !fixed.contains(p.id) &&
            price > (top?.priceEgp ?? 0)) {
          top = p;
          topDay = i;
        }
      }
    }
    if (top == null) break;
    final target = top;
    final topPrice = target.priceEgp!;

    final day = result[topDay];
    final region = _regionOf(_allPlaces[target.placeId]?.city ?? day.city);
    final used = {for (final p in result.expand((d) => d.places)) p.placeId};
    final cheaper =
        _allPlaces.values
            .where(
              (p) =>
                  !used.contains(p.id) &&
                  p.priceEgp != null &&
                  p.priceEgp! < topPrice &&
                  _regionOf(p.city) == region,
            )
            .toList()
          ..sort((a, b) => b.priceEgp!.compareTo(a.priceEgp!));

    final List<PlanPlace> places;
    if (cheaper.isNotEmpty) {
      // A lone day trip (e.g. Abu Simbel at 05:00) becomes a 9:00 visit.
      final start = day.places.length == 1 ? 540 : target.startMinutes;
      final swap = _planPlace(target.id, cheaper.first, start);
      places = [for (final p in day.places) p.id == target.id ? swap : p];
    } else if (day.places.length > 1) {
      places = [
        for (final p in day.places)
          if (p.id != target.id) p,
      ];
    } else {
      fixed.add(target.id);
      continue;
    }
    result = [
      for (var i = 0; i < result.length; i++)
        i == topDay ? result[i].withPlaces(places) : result[i],
    ];
  }
  return result;
}

/// Every place the mock planner knows, by id.
final Map<String, MockPlanPlace> _allPlaces = {
  for (final p in searchablePlaces) p.id: p,
};

/// Giza and Old Cairo count as Cairo when looking for a cheaper place.
String _regionOf(String city) => switch (city) {
  'Giza' || 'Old Cairo' => 'Cairo',
  _ => city,
};

PlanDay _templateDay(int index, List<_Stop> stops, DateTime date) => PlanDay(
  dayNumber: index + 1,
  date: date,
  city: stops.first.$1.city,
  places: [
    for (var j = 0; j < stops.length; j++)
      _planPlace('stop_${index + 1}_$j', stops[j].$1, stops[j].$2),
  ],
);

/// Spreads the picked places over the days, in the order they were picked;
/// each day starts at 9:00 with 30 minutes between places.
List<PlanDay> _specificDays(
  CreateTripRequest request,
  DateTime Function(int) dateOf,
) {
  final picked = request.placeIds.map(_lookup).toList();
  final dayCount = request.days;
  return [
    for (var i = 0; i < dayCount; i++)
      () {
        final from = (picked.length * i / dayCount).floor();
        final to = (picked.length * (i + 1) / dayCount).floor();
        final dayPlaces = picked.sublist(from, to);
        var time = 540;
        final places = <PlanPlace>[];
        for (var j = 0; j < dayPlaces.length; j++) {
          places.add(_planPlace('stop_${i + 1}_$j', dayPlaces[j], time));
          time += dayPlaces[j].durationMinutes + 30;
        }
        return PlanDay(
          dayNumber: i + 1,
          date: dateOf(i),
          city: dayPlaces.isEmpty ? '' : dayPlaces.first.city,
          places: places,
        );
      }(),
  ];
}

/// Known place, or a generic priced entry for ids the mock doesn't know.
MockPlanPlace _lookup(String id) =>
    _catalogue[id] ??
    MockPlanPlace(
      id,
      id
          .split('_')
          .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
          .join(' '),
      'Egypt',
      'Cairo',
      120,
      500,
    );

PlanPlace _planPlace(String stopId, MockPlanPlace p, int start) => PlanPlace(
  id: stopId,
  placeId: p.id,
  name: p.name,
  area: p.area,
  imageUrl: p.imageUrl,
  startMinutes: start,
  durationMinutes: p.durationMinutes,
  priceEgp: p.priceEgp,
);
