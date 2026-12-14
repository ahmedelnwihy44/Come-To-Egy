import '../../../../core/resources/images.dart';
import '../models/active_trip.dart';
import '../models/trip_plan.dart';

/// Sample tracker data for the trips on My trips (Figma section 9).
/// Dates are relative to [today] so the active trip is always on day 2.

TrackPlace _p(
  String id,
  String name,
  String area,
  int expected, {
  String? image,
  int? paid,
}) => TrackPlace(
  id: id,
  placeId: id,
  name: name,
  area: area,
  imageUrl: image,
  expectedEgp: expected,
  status: paid == null ? TrackStatus.pending : TrackStatus.visited,
  paidEgp: paid,
);

TrackDay _day(int number, DateTime start, String city, List<TrackPlace> p) =>
    TrackDay(
      dayNumber: number,
      date: DateTime(start.year, start.month, start.day + number - 1),
      city: city,
      places: p,
    );

/// Cairo & Luxor Highlights: day 1 visited (49:3879), day 2 today with one
/// place visited and two pending (49:4706), days 3 to 5 locked (49:4499).
/// Budget EGP 50,000, spent EGP 9,600, Fund +EGP 550.
ActiveTrip mockCairoLuxorTrip(String id, DateTime today) {
  final start = DateTime(today.year, today.month, today.day - 1);
  return ActiveTrip(
    id: id,
    name: 'Cairo & Luxor Highlights',
    today: today,
    budgetEgp: 50000,
    budgetCurrency: 'USD',
    budgetAmount: 1000,
    categoryIds: const ['pharaonic', 'temples', 'museums'],
    days: [
      _day(1, start, 'Giza', [
        _p(
          'pyramids_of_giza',
          'Pyramids of Giza',
          'Giza Plateau',
          2200,
          image: AppImages.placePyramids,
          paid: 2000,
        ),
        _p(
          'grand_egyptian_museum',
          'Grand Egyptian Museum',
          'Giza',
          1700,
          image: AppImages.placeGem,
          paid: 1600,
        ),
        _p(
          'nile_dinner_cruise',
          'Nile Dinner Cruise',
          'Nile, Garden City',
          6100,
          image: AppImages.placeNileCruise,
          paid: 5900,
        ),
      ]),
      _day(2, start, 'Old Cairo', [
        _p(
          'hanging_church',
          'The Hanging Church',
          'Old Cairo',
          150,
          image: AppImages.placeHangingChurch,
          paid: 100,
        ),
        _p(
          'citadel_of_saladin',
          'Citadel of Saladin',
          'Mokattam',
          550,
          image: AppImages.placeCitadel,
        ),
        _p(
          'al_muizz_street',
          'Al-Muizz Street',
          'Islamic Cairo',
          300,
          image: AppImages.placeMuizz,
        ),
      ]),
      _day(3, start, 'Luxor', [
        _p(
          'karnak_temple',
          'Karnak Temple',
          'Luxor · East Bank',
          600,
          image: AppImages.placeKarnak,
        ),
        _p(
          'valley_of_the_kings',
          'Valley of the Kings',
          'Luxor · West Bank',
          750,
          image: AppImages.placeValleyOfKings,
        ),
        _p(
          'luxor_temple',
          'Luxor Temple',
          'Luxor · East Bank',
          500,
          image: AppImages.placeLuxorTemple,
        ),
      ]),
      _day(4, start, 'Luxor West Bank', [
        _p(
          'luxor_balloon',
          'Luxor Hot Air Balloon',
          'Luxor · West Bank',
          7400,
          image: AppImages.placeHatshepsut,
        ),
        _p(
          'temple_of_hatshepsut',
          'Temple of Hatshepsut',
          'Luxor · West Bank',
          440,
          image: AppImages.placeHatshepsut,
        ),
        _p(
          'medinet_habu',
          'Medinet Habu',
          'Luxor · West Bank',
          200,
          image: AppImages.placeLuxorTemple,
        ),
      ]),
      _day(5, start, 'Aswan', [
        _p(
          'philae_temple',
          'Philae Temple',
          'Aswan · Agilkia Island',
          550,
          image: AppImages.placePhilae,
        ),
        _p(
          'abu_simbel',
          'Abu Simbel Day Trip',
          'Aswan · Lake Nasser',
          17750,
          image: AppImages.placeAbuSimbel,
        ),
      ]),
    ],
  );
}

/// Islamic Cairo Weekend: upcoming, all days locked.
ActiveTrip mockIslamicCairoTrip(String id, DateTime today, DateTime start) =>
    ActiveTrip(
      id: id,
      name: 'Islamic Cairo Weekend',
      today: today,
      budgetEgp: 8000,
      budgetCurrency: 'USD',
      budgetAmount: 160,
      categoryIds: const ['islamic', 'historic_streets'],
      days: [
        _day(1, start, 'Islamic Cairo', [
          _p(
            'citadel_of_saladin',
            'Citadel of Saladin',
            'Mokattam',
            550,
            image: AppImages.placeCitadel,
          ),
          _p(
            'al_muizz_street',
            'Al-Muizz Street',
            'Islamic Cairo',
            300,
            image: AppImages.placeMuizz,
          ),
          _p(
            'khan_el_khalili',
            'Khan el-Khalili Bazaar',
            'Islamic Cairo',
            0,
            image: AppImages.placeMuizz,
          ),
        ]),
        _day(2, start, 'Islamic Cairo', [
          _p(
            'al_azhar_mosque',
            'Al-Azhar Mosque',
            'Islamic Cairo',
            0,
            image: AppImages.placeCitadel,
          ),
          _p(
            'sultan_hassan_mosque',
            'Sultan Hassan Mosque',
            'Islamic Cairo',
            200,
            image: AppImages.placeCitadel,
          ),
          _p(
            'bayt_al_suhaymi',
            'Bayt al-Suhaymi',
            'Islamic Cairo',
            120,
            image: AppImages.placeMuizz,
          ),
        ]),
      ],
    );

/// Aswan & Abu Simbel: completed, every place visited. Budget EGP 20,000,
/// spent EGP 18,400, Fund +EGP 1,600.
ActiveTrip mockAswanTrip(String id, DateTime today, DateTime start) =>
    ActiveTrip(
      id: id,
      name: 'Aswan & Abu Simbel',
      today: today,
      budgetEgp: 20000,
      budgetCurrency: 'USD',
      budgetAmount: 400,
      categoryIds: const ['pharaonic', 'temples'],
      days: [
        _day(1, start, 'Aswan', [
          _p(
            'philae_temple',
            'Philae Temple',
            'Aswan · Agilkia Island',
            550,
            image: AppImages.placePhilae,
            paid: 450,
          ),
          _p(
            'felucca_sunset_ride',
            'Felucca Sunset Ride',
            'Aswan · Nile',
            900,
            image: AppImages.placeNileCruise,
            paid: 650,
          ),
          _p(
            'nubian_village',
            'Nubian Village',
            'Aswan · West Bank',
            0,
            image: AppImages.placePhilae,
            paid: 0,
          ),
        ]),
        _day(2, start, 'Abu Simbel', [
          _p(
            'abu_simbel',
            'Abu Simbel Day Trip',
            'Aswan · Lake Nasser',
            17750,
            image: AppImages.placeAbuSimbel,
            paid: 16500,
          ),
        ]),
        _day(3, start, 'Aswan', [
          _p(
            'temple_of_edfu',
            'Temple of Edfu',
            'Edfu',
            450,
            image: AppImages.placeEdfu,
            paid: 450,
          ),
          _p(
            'kom_ombo_temple',
            'Kom Ombo Temple',
            'Kom Ombo',
            350,
            image: AppImages.placeEdfu,
            paid: 350,
          ),
          _p(
            'aswan_high_dam',
            'Aswan High Dam',
            'Aswan',
            0,
            image: AppImages.placePhilae,
            paid: 0,
          ),
        ]),
      ],
    );

/// A trip saved from Plan review: every place pending, unpriced ones at 0.
ActiveTrip trackFromPlan(String id, TripPlan plan, DateTime today) =>
    ActiveTrip(
      id: id,
      name: plan.name,
      today: today,
      budgetEgp: plan.budgetEgp,
      budgetAmount: plan.budgetEgp,
      ticketCategory: plan.ticketCategory,
      days: [
        for (final d in plan.days)
          TrackDay(
            dayNumber: d.dayNumber,
            date: d.date,
            city: d.city,
            places: [
              for (final p in d.places)
                TrackPlace(
                  id: p.id,
                  placeId: p.placeId,
                  name: p.name,
                  area: p.area,
                  imageUrl: p.imageUrl,
                  expectedEgp: p.costEgp ?? 0,
                ),
            ],
          ),
      ],
    );
