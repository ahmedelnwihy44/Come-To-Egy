import '../../../../core/services/location_service.dart';
import '../models/directions.dart';

/// Sample places, metro lines and city links for the mock directions
/// backend (Figma section 14). Coordinates are approximate.

DirectionsPoint _pt(
  String id,
  String name,
  String area,
  String address,
  String city,
  double lat,
  double lng,
  String arabic, {
  PointKind kind = PointKind.landmark,
}) => DirectionsPoint(
  id: id,
  name: name,
  area: area,
  address: address,
  city: city,
  geo: GeoPoint(lat, lng),
  kind: kind,
  arabicAddress: arabic,
);

/// Every place the mock knows: the trip landmarks, hotels, airports and
/// stations, plus a few others for search.
final Map<String, DirectionsPoint> mockPoints = {
  for (final p in [
    // Cairo & Giza
    _pt(
      'pyramids_of_giza',
      'Pyramids of Giza',
      'Giza Plateau',
      'Al Haram, Giza Plateau, Giza',
      'Giza',
      29.9792,
      31.1342,
      'أهرامات الجيزة، هضبة الأهرام، الجيزة',
    ),
    _pt(
      'grand_egyptian_museum',
      'Grand Egyptian Museum',
      'Giza',
      'Alexandria Desert Rd, Giza',
      'Giza',
      29.9946,
      31.1196,
      'المتحف المصري الكبير، طريق مصر إسكندرية الصحراوي، الجيزة',
    ),
    _pt(
      'nile_dinner_cruise',
      'Nile Dinner Cruise',
      'Garden City',
      'Corniche El Nil, Garden City, Cairo',
      'Cairo',
      30.0395,
      31.2295,
      'مرسى المراكب، كورنيش النيل، جاردن سيتي',
    ),
    _pt(
      'hanging_church',
      'The Hanging Church',
      'Old Cairo',
      'Mar Girgis St, Old Cairo',
      'Cairo',
      30.0053,
      31.2302,
      'الكنيسة المعلقة، شارع مار جرجس، مصر القديمة',
    ),
    _pt(
      'citadel_of_saladin',
      'Citadel of Saladin',
      'El-Khalifa',
      'Salah Salem St, El-Khalifa, Cairo',
      'Cairo',
      30.0287,
      31.2599,
      'قلعة صلاح الدين، شارع صلاح سالم، الخليفة',
    ),
    _pt(
      'al_muizz_street',
      'Al-Muizz Street',
      'Islamic Cairo',
      'El-Gamaleya, Islamic Cairo',
      'Cairo',
      30.0530,
      31.2595,
      'شارع المعز لدين الله الفاطمي، الجمالية',
    ),
    _pt(
      'khan_el_khalili',
      'Khan el-Khalili Bazaar',
      'Islamic Cairo',
      'El-Hussein, Islamic Cairo',
      'Cairo',
      30.0477,
      31.2623,
      'خان الخليلي، الحسين، القاهرة',
    ),
    _pt(
      'al_azhar_mosque',
      'Al-Azhar Mosque',
      'Islamic Cairo',
      'Al-Azhar St, Islamic Cairo',
      'Cairo',
      30.0457,
      31.2627,
      'الجامع الأزهر، شارع الأزهر، القاهرة',
    ),
    _pt(
      'sultan_hassan_mosque',
      'Sultan Hassan Mosque',
      'El-Khalifa',
      'Salah El Din Square, El-Khalifa, Cairo',
      'Cairo',
      30.0322,
      31.2564,
      'مسجد السلطان حسن، ميدان صلاح الدين، الخليفة',
    ),
    _pt(
      'bayt_al_suhaymi',
      'Bayt al-Suhaymi',
      'Islamic Cairo',
      'Darb al-Asfar, El-Gamaleya, Cairo',
      'Cairo',
      30.0520,
      31.2620,
      'بيت السحيمي، درب الأصفر، الجمالية',
    ),
    _pt(
      'egyptian_museum',
      'The Egyptian Museum',
      'Downtown',
      'Tahrir Square, Downtown Cairo',
      'Cairo',
      30.0478,
      31.2336,
      'المتحف المصري، ميدان التحرير، وسط البلد',
    ),
    _pt(
      'nile_corniche_hotel',
      'Nile Corniche Grand Hotel',
      'Garden City',
      'Corniche El Nil, Garden City, Cairo',
      'Cairo',
      30.0380,
      31.2310,
      'كورنيش النيل، جاردن سيتي، القاهرة',
      kind: PointKind.hotel,
    ),
    _pt(
      'cairo_airport',
      'Cairo International Airport (CAI)',
      'Heliopolis',
      'Oruba Road, Heliopolis, Cairo',
      'Cairo',
      30.1219,
      31.4056,
      'مطار القاهرة الدولي، مصر الجديدة',
      kind: PointKind.airport,
    ),
    _pt(
      'ramses_station',
      'Ramses Station',
      'Ramses',
      'Ramses Square, Cairo',
      'Cairo',
      30.0626,
      31.2468,
      'محطة مصر، ميدان رمسيس، القاهرة',
      kind: PointKind.station,
    ),
    _pt(
      'giza_station',
      'Giza Station',
      'Giza',
      'Giza Square, Giza',
      'Giza',
      30.0100,
      31.2075,
      'محطة قطار الجيزة، ميدان الجيزة',
      kind: PointKind.station,
    ),
    // Luxor
    _pt(
      'karnak_temple',
      'Karnak Temple',
      'Luxor',
      'Karnak, Luxor',
      'Luxor',
      25.7188,
      32.6573,
      'معبد الكرنك، الكرنك، الأقصر',
    ),
    _pt(
      'luxor_temple',
      'Luxor Temple',
      'Luxor',
      'Corniche El Nil, Luxor',
      'Luxor',
      25.6995,
      32.6391,
      'معبد الأقصر، كورنيش النيل، الأقصر',
    ),
    _pt(
      'valley_of_the_kings',
      'Valley of the Kings',
      'Luxor West Bank',
      'West Bank, Luxor',
      'Luxor',
      25.7402,
      32.6014,
      'وادي الملوك، البر الغربي، الأقصر',
    ),
    _pt(
      'luxor_balloon',
      'Luxor Hot Air Balloon',
      'Luxor West Bank',
      'Balloon launch site, West Bank, Luxor',
      'Luxor',
      25.7290,
      32.6110,
      'موقع إطلاق البالون، البر الغربي، الأقصر',
    ),
    _pt(
      'temple_of_hatshepsut',
      'Temple of Hatshepsut',
      'Luxor West Bank',
      'Deir el-Bahari, West Bank, Luxor',
      'Luxor',
      25.7380,
      32.6065,
      'معبد حتشبسوت، الدير البحري، البر الغربي',
    ),
    _pt(
      'medinet_habu',
      'Medinet Habu',
      'Luxor West Bank',
      'West Bank, Luxor',
      'Luxor',
      25.7196,
      32.6007,
      'معبد مدينة هابو، البر الغربي، الأقصر',
    ),
    _pt(
      'luxor_hotel',
      'Luxor Nile View Hotel',
      'Luxor',
      'Corniche El Nil, Luxor',
      'Luxor',
      25.7010,
      32.6375,
      'كورنيش النيل، الأقصر',
      kind: PointKind.hotel,
    ),
    _pt(
      'luxor_airport',
      'Luxor International Airport (LXR)',
      'Luxor',
      'Luxor Airport Road, Luxor',
      'Luxor',
      25.6710,
      32.7066,
      'مطار الأقصر الدولي',
      kind: PointKind.airport,
    ),
    _pt(
      'luxor_station',
      'Luxor Station',
      'Luxor',
      'Station Square, Luxor',
      'Luxor',
      25.6926,
      32.6445,
      'محطة قطار الأقصر',
      kind: PointKind.station,
    ),
    // Aswan
    _pt(
      'philae_temple',
      'Philae Temple',
      'Aswan',
      'Agilkia Island, Aswan',
      'Aswan',
      24.0255,
      32.8844,
      'معبد فيلة، جزيرة أجيليكا، أسوان',
    ),
    _pt(
      'felucca_sunset_ride',
      'Felucca Sunset Ride',
      'Aswan',
      'Corniche El Nil, Aswan',
      'Aswan',
      24.0890,
      32.8970,
      'مرسى الفلوكة، كورنيش النيل، أسوان',
    ),
    _pt(
      'nubian_village',
      'Nubian Village',
      'Aswan',
      'Gharb Soheil, Aswan',
      'Aswan',
      24.0700,
      32.8650,
      'قرية غرب سهيل النوبية، أسوان',
    ),
    _pt(
      'abu_simbel',
      'Abu Simbel Day Trip',
      'Abu Simbel',
      'Abu Simbel, Aswan',
      'Abu Simbel',
      22.3372,
      31.6258,
      'معبد أبو سمبل، أسوان',
    ),
    _pt(
      'temple_of_edfu',
      'Temple of Edfu',
      'Edfu',
      'Edfu, Aswan',
      'Edfu',
      24.9780,
      32.8737,
      'معبد إدفو، إدفو، أسوان',
    ),
    _pt(
      'kom_ombo_temple',
      'Kom Ombo Temple',
      'Kom Ombo',
      'Kom Ombo, Aswan',
      'Kom Ombo',
      24.4520,
      32.9283,
      'معبد كوم أمبو، كوم أمبو، أسوان',
    ),
    _pt(
      'aswan_high_dam',
      'Aswan High Dam',
      'Aswan',
      'High Dam, Aswan',
      'Aswan',
      23.9707,
      32.8778,
      'السد العالي، أسوان',
    ),
    _pt(
      'aswan_hotel',
      'Aswan Nile View Hotel',
      'Aswan',
      'Corniche El Nil, Aswan',
      'Aswan',
      24.0900,
      32.8990,
      'كورنيش النيل، أسوان',
      kind: PointKind.hotel,
    ),
    _pt(
      'aswan_airport',
      'Aswan International Airport (ASW)',
      'Aswan',
      'Airport Road, Aswan',
      'Aswan',
      23.9644,
      32.8200,
      'مطار أسوان الدولي',
      kind: PointKind.airport,
    ),
    _pt(
      'aswan_station',
      'Aswan Station',
      'Aswan',
      'Station Square, Aswan',
      'Aswan',
      24.0950,
      32.9000,
      'محطة قطار أسوان',
      kind: PointKind.station,
    ),
    // No ways from Cairo (106:11341).
    _pt(
      'st_catherine',
      'St. Catherine\'s Monastery',
      'South Sinai',
      'St. Catherine, South Sinai',
      'St. Catherine',
      28.5559,
      33.9760,
      'دير سانت كاترين، جنوب سيناء',
    ),
  ])
    p.id: p,
};

/// The area a city belongs to for routes: Giza is part of Cairo, the
/// temples south of Aswan are reached from Aswan.
String regionOf(String city) => switch (city) {
  'Cairo' || 'Giza' || 'Old Cairo' || 'Islamic Cairo' => 'Cairo',
  'Luxor' || 'Luxor West Bank' => 'Luxor',
  'Aswan' || 'Abu Simbel' || 'Edfu' || 'Kom Ombo' => 'Aswan',
  _ => city,
};

/// Uber and Careem work here (the rest: taxi only).
const rideRegions = {'Cairo'};

/// Saved places in the sample data.
const mockSavedPointIds = ['egyptian_museum', 'khan_el_khalili'];

/// Picked before, newest first.
const mockRecentPointIds = ['nile_corniche_hotel', 'cairo_airport'];

const mockHotelIds = {
  'Cairo': 'nile_corniche_hotel',
  'Luxor': 'luxor_hotel',
  'Aswan': 'aswan_hotel',
};

const mockAirportIds = ['cairo_airport', 'luxor_airport', 'aswan_airport'];

// ---------------------------------------------------------------------------
// Cairo Metro (central parts of lines 1 to 3).

class MetroStation {
  const MetroStation(this.name, this.lat, this.lng);

  final String name;
  final double lat;
  final double lng;

  GeoPoint get geo => GeoPoint(lat, lng);
}

class MetroLine {
  const MetroLine(
    this.number,
    this.startTerminus,
    this.endTerminus,
    this.stations,
  );

  final int number;

  /// The last station before [stations].first / after [stations].last.
  final String startTerminus;
  final String endTerminus;
  final List<MetroStation> stations;
}

const _sadat = MetroStation('Sadat', 30.0444, 31.2357);
const _nasser = MetroStation('Nasser', 30.0535, 31.2389);
const _attaba = MetroStation('Attaba', 30.0525, 31.2468);
const _shohadaa = MetroStation('Al-Shohadaa', 30.0611, 31.2461);

const cairoMetro = [
  MetroLine(1, 'Helwan', 'New El Marg', [
    MetroStation('Maadi', 29.9603, 31.2577),
    MetroStation('Hadayek El-Maadi', 29.9700, 31.2506),
    MetroStation('Dar El-Salam', 29.9820, 31.2423),
    MetroStation('El-Zahraa', 29.9952, 31.2313),
    MetroStation('Mar Girgis', 30.0061, 31.2296),
    MetroStation('El-Malek El-Saleh', 30.0177, 31.2311),
    MetroStation('Al-Sayeda Zeinab', 30.0293, 31.2354),
    MetroStation('Saad Zaghloul', 30.0372, 31.2382),
    _sadat,
    _nasser,
    MetroStation('Orabi', 30.0567, 31.2422),
    _shohadaa,
    MetroStation('Ghamra', 30.0689, 31.2646),
  ]),
  MetroLine(2, 'El-Mounib', 'Shubra El-Kheima', [
    MetroStation('Sakiat Mekki', 29.9955, 31.2086),
    MetroStation('Omm El-Masryeen', 30.0054, 31.2081),
    MetroStation('Giza', 30.0107, 31.2071),
    MetroStation('Faisal', 30.0172, 31.2039),
    MetroStation('Cairo University', 30.0261, 31.2011),
    MetroStation('El Bohoth', 30.0358, 31.2003),
    MetroStation('Dokki', 30.0385, 31.2121),
    MetroStation('Opera', 30.0420, 31.2246),
    _sadat,
    MetroStation('Mohamed Naguib', 30.0454, 31.2443),
    _attaba,
    _shohadaa,
    MetroStation('Massara', 30.0710, 31.2450),
  ]),
  MetroLine(3, 'Rod El Farag Corridor', 'Adly Mansour', [
    MetroStation('Kit Kat', 30.0667, 31.2131),
    MetroStation('Safaa Hegazy', 30.0626, 31.2233),
    MetroStation('Maspero', 30.0557, 31.2321),
    _nasser,
    _attaba,
    MetroStation('Bab El Shaaria', 30.0539, 31.2562),
    MetroStation('El Geish', 30.0617, 31.2668),
    MetroStation('Abdou Pasha', 30.0647, 31.2748),
    MetroStation('Abbassia', 30.0698, 31.2809),
    MetroStation('Fair Zone', 30.0733, 31.3010),
    MetroStation('Cairo Stadium', 30.0731, 31.3176),
  ]),
];

// ---------------------------------------------------------------------------
// Between cities (104:10764).

class CityLink {
  const CityLink({
    required this.a,
    required this.b,
    required this.roadKm,
    this.flightMinutes,
    required this.trainMinutes,
    required this.sleeperMinutes,
  });

  final String a;
  final String b;
  final int roadKm;

  /// Null when there are no direct flights.
  final int? flightMinutes;
  final int trainMinutes;
  final int sleeperMinutes;
}

const cityLinks = [
  CityLink(
    a: 'Cairo',
    b: 'Luxor',
    roadKm: 650,
    flightMinutes: 65,
    trainMinutes: 600,
    sleeperMinutes: 600,
  ),
  CityLink(
    a: 'Cairo',
    b: 'Aswan',
    roadKm: 880,
    flightMinutes: 85,
    trainMinutes: 780,
    sleeperMinutes: 780,
  ),
  CityLink(
    a: 'Luxor',
    b: 'Aswan',
    roadKm: 220,
    trainMinutes: 180,
    sleeperMinutes: 180,
  ),
];

/// Where trains leave from in each region.
const trainStationIds = {
  'Cairo': 'ramses_station',
  'Luxor': 'luxor_station',
  'Aswan': 'aswan_station',
};

/// The sleeper train leaves Cairo from Giza.
const sleeperStationIds = {
  'Cairo': 'giza_station',
  'Luxor': 'luxor_station',
  'Aswan': 'aswan_station',
};

const airportIdsByRegion = {
  'Cairo': 'cairo_airport',
  'Luxor': 'luxor_airport',
  'Aswan': 'aswan_airport',
};

const airportCodes = {
  'cairo_airport': 'CAI',
  'luxor_airport': 'LXR',
  'aswan_airport': 'ASW',
};
