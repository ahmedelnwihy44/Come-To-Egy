import '../../../../core/services/location_service.dart';

/// Get directions (Figma section 14): points, ways to get there and their
/// details. The routes come from the backend, which uses a maps provider.

/// What a point is; picks its icon in the lists.
enum PointKind { myLocation, landmark, hotel, airport, station, place }

/// A start point or destination.
class DirectionsPoint {
  const DirectionsPoint({
    required this.id,
    required this.name,
    required this.area,
    required this.address,
    required this.city,
    required this.geo,
    this.kind = PointKind.place,
    this.dayNumber,
    this.arabicAddress,
  });

  /// The user's position. [area] is a description such as
  /// "Near The Hanging Church, Old Cairo".
  const DirectionsPoint.myLocation({
    required this.area,
    required this.city,
    required this.geo,
  }) : id = myLocationId,
       name = '',
       address = area,
       kind = PointKind.myLocation,
       dayNumber = null,
       arabicAddress = null;

  static const myLocationId = 'my_location';

  final String id;

  /// Empty for my location: the UI shows "My location".
  final String name;

  /// District under the name in From / To: "Islamic Cairo".
  final String area;

  /// Longer address in the lists: "El-Gamaleya, Islamic Cairo".
  final String address;

  /// "Cairo", "Luxor".
  final String city;
  final GeoPoint geo;
  final PointKind kind;

  /// Set when the point is a place of the active trip.
  final int? dayNumber;

  /// Address to show a taxi driver (105:11288).
  final String? arabicAddress;

  bool get isMyLocation => kind == PointKind.myLocation;

  DirectionsPoint withDay(int? day) => DirectionsPoint(
    id: id,
    name: name,
    area: area,
    address: address,
    city: city,
    geo: geo,
    kind: kind,
    dayNumber: day,
    arabicAddress: arabicAddress,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'area': area,
    'address': address,
    'city': city,
    'geo': geo.toJson(),
    'kind': kind.name,
    'day_number': dayNumber,
    'arabic_address': arabicAddress,
  };

  factory DirectionsPoint.fromJson(Map<String, dynamic> json) =>
      DirectionsPoint(
        id: json['id'] as String,
        name: json['name'] as String,
        area: json['area'] as String,
        address: json['address'] as String,
        city: json['city'] as String,
        geo: GeoPoint.fromJson(json['geo'] as Map<String, dynamic>),
        kind: PointKind.values.byName(json['kind'] as String),
        dayNumber: json['day_number'] as int?,
        arabicAddress: json['arabic_address'] as String?,
      );
}

/// Ways to get there (Route Option, 8:275).
enum TravelMode { metro, ride, taxi, flight, train, sleeperTrain }

extension TravelModeX on TravelMode {
  bool get isLongDistance =>
      this == TravelMode.flight ||
      this == TravelMode.train ||
      this == TravelMode.sleeperTrain;
}

/// One row of the metro timeline (105:11015).
enum MetroStepKind { walk, ride, change, arrive }

class MetroStep {
  const MetroStep({
    required this.kind,
    this.station = '',
    this.line,
    this.towards = '',
    this.stops = const [],
    this.minutes = 0,
    this.meters = 0,
  });

  final MetroStepKind kind;

  /// Walk: the station to walk to ("" = the destination).
  /// Change: where to change. Arrive: the destination name.
  final String station;

  /// Metro line number (ride and change).
  final int? line;

  /// Ride: the line's last station in the direction of travel.
  final String towards;

  /// Ride: stations passed, the last one is where to get off.
  final List<String> stops;
  final int minutes;
  final int meters;

  Map<String, dynamic> toJson() => {
    'kind': kind.name,
    'station': station,
    'line': line,
    'towards': towards,
    'stops': stops,
    'minutes': minutes,
    'meters': meters,
  };

  factory MetroStep.fromJson(Map<String, dynamic> json) => MetroStep(
    kind: MetroStepKind.values.byName(json['kind'] as String),
    station: json['station'] as String? ?? '',
    line: json['line'] as int?,
    towards: json['towards'] as String? ?? '',
    stops: [for (final s in json['stops'] as List? ?? const []) s as String],
    minutes: json['minutes'] as int? ?? 0,
    meters: json['meters'] as int? ?? 0,
  );
}

/// Flight / train details (105:11315, 105:11397, 105:11483).
class LongTrip {
  const LongTrip({
    required this.fromHub,
    required this.fromCity,
    required this.toHub,
    required this.toCity,
    this.fromCode,
    this.toCode,
    this.airline,
    this.onwardMinutes = 0,
    this.onwardByRide = false,
  });

  /// "Cairo International Airport (CAI)", "Ramses Station, Cairo".
  final String fromHub;
  final String fromCity;
  final String toHub;
  final String toCity;

  /// Airport codes: "CAI", "LXR".
  final String? fromCode;
  final String? toCode;
  final String? airline;

  /// By car from [toHub] to the destination.
  final int onwardMinutes;

  /// Uber / Careem work at the destination (else taxi only).
  final bool onwardByRide;

  Map<String, dynamic> toJson() => {
    'from_hub': fromHub,
    'from_city': fromCity,
    'to_hub': toHub,
    'to_city': toCity,
    'from_code': fromCode,
    'to_code': toCode,
    'airline': airline,
    'onward_minutes': onwardMinutes,
    'onward_by_ride': onwardByRide,
  };

  factory LongTrip.fromJson(Map<String, dynamic> json) => LongTrip(
    fromHub: json['from_hub'] as String,
    fromCity: json['from_city'] as String,
    toHub: json['to_hub'] as String,
    toCity: json['to_city'] as String,
    fromCode: json['from_code'] as String?,
    toCode: json['to_code'] as String?,
    airline: json['airline'] as String?,
    onwardMinutes: json['onward_minutes'] as int? ?? 0,
    onwardByRide: json['onward_by_ride'] as bool? ?? false,
  );
}

/// A way to get there.
class RouteOption {
  const RouteOption({
    required this.mode,
    required this.minutes,
    this.recommended = false,
    this.metroSteps = const [],
    this.longTrip,
  });

  final TravelMode mode;

  /// Door to door; for a flight, the flight time only.
  final int minutes;
  final bool recommended;

  /// Metro only.
  final List<MetroStep> metroSteps;

  /// Flight, train and sleeper train.
  final LongTrip? longTrip;

  List<MetroStep> get rides =>
      metroSteps.where((s) => s.kind == MetroStepKind.ride).toList();

  /// "Line 1 → Line 3".
  List<int> get lines => [for (final r in rides) r.line!];

  int get stopCount => rides.fold(0, (sum, r) => sum + r.stops.length);
  int get changes => rides.isEmpty ? 0 : rides.length - 1;

  Map<String, dynamic> toJson() => {
    'mode': mode.name,
    'minutes': minutes,
    'recommended': recommended,
    'metro_steps': [for (final s in metroSteps) s.toJson()],
    'long_trip': longTrip?.toJson(),
  };

  factory RouteOption.fromJson(Map<String, dynamic> json) => RouteOption(
    mode: TravelMode.values.byName(json['mode'] as String),
    minutes: json['minutes'] as int,
    recommended: json['recommended'] as bool? ?? false,
    metroSteps: [
      for (final s in json['metro_steps'] as List? ?? const [])
        MetroStep.fromJson(s as Map<String, dynamic>),
    ],
    longTrip: json['long_trip'] == null
        ? null
        : LongTrip.fromJson(json['long_trip'] as Map<String, dynamic>),
  );
}

/// The ways from [from] to [to]. [options] is empty when none were found
/// (106:11341).
class DirectionsResult {
  const DirectionsResult({
    required this.from,
    required this.to,
    required this.betweenCities,
    required this.options,
    this.roadKm = 0,
  });

  final DirectionsPoint from;
  final DirectionsPoint to;

  /// Within a city (104:10612) or between cities (104:10764).
  final bool betweenCities;
  final List<RouteOption> options;

  /// Between cities: "about 650 km".
  final int roadKm;

  RouteOption? get recommended {
    for (final o in options) {
      if (o.recommended) return o;
    }
    return options.isEmpty ? null : options.first;
  }

  RouteOption? option(TravelMode mode) {
    for (final o in options) {
      if (o.mode == mode) return o;
    }
    return null;
  }

  Map<String, dynamic> toJson() => {
    'from': from.toJson(),
    'to': to.toJson(),
    'between_cities': betweenCities,
    'options': [for (final o in options) o.toJson()],
    'road_km': roadKm,
  };

  factory DirectionsResult.fromJson(Map<String, dynamic> json) =>
      DirectionsResult(
        from: DirectionsPoint.fromJson(json['from'] as Map<String, dynamic>),
        to: DirectionsPoint.fromJson(json['to'] as Map<String, dynamic>),
        betweenCities: json['between_cities'] as bool,
        options: [
          for (final o in json['options'] as List)
            RouteOption.fromJson(o as Map<String, dynamic>),
        ],
        roadKm: json['road_km'] as int? ?? 0,
      );
}
