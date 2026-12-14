import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/models/load_state.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/services/location_service.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/core/utils/external_links.dart';
import 'package:come_to_egy/features/directions/data/models/directions.dart';
import 'package:come_to_egy/features/directions/data/repositories/directions_repository.dart';
import 'package:come_to_egy/features/directions/data/repositories/mock_directions_data.dart';
import 'package:come_to_egy/features/directions/data/repositories/mock_directions_repository.dart';
import 'package:come_to_egy/features/directions/presentation/directions_navigation.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/presentation/smart_trip_navigation.dart';
import 'package:come_to_egy/providers/directions_provider.dart';
import 'package:come_to_egy/providers/my_trips_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'helpers/fake_photo_picker.dart';

const _tripId = 'trip_cairo_luxor';

/// Day 2 of the trip (Old Cairo): Fri 13 Mar 2026.
final _day2 = DateTime(2026, 3, 13, 10);

MockTripsRepository _trips() => MockTripsRepository(
  delay: Duration.zero,
  stepDelay: Duration.zero,
  clock: () => _day2,
);

MockDirectionsRepository _repo({
  int fail = 0,
  DirectionsErrorKind kind = DirectionsErrorKind.network,
}) => MockDirectionsRepository(
  delay: Duration.zero,
  failNextRequests: fail,
  failKind: kind,
);

DirectionsProvider _provider({
  MockDirectionsRepository? repo,
  MockLocationService? location,
  String stopId = 'al_muizz_street',
}) => DirectionsProvider(
  repo ?? _repo(),
  _trips(),
  location ?? MockLocationService(),
  tripId: _tripId,
  stopId: stopId,
);

Widget _app({
  required RouteSettings start,
  MockDirectionsRepository? repo,
  MockLocationService? location,
}) {
  final trips = _trips();
  return MultiProvider(
    providers: [
      Provider<TripsRepository>.value(value: trips),
      Provider<PlacesRepository>.value(
        value: MockPlacesRepository(delay: Duration.zero),
      ),
      Provider<PhotoPicker>.value(value: FakePhotoPicker()),
      Provider<LocationService>.value(value: location ?? MockLocationService()),
      Provider<DirectionsRepository>.value(value: repo ?? _repo()),
      ChangeNotifierProvider(create: (_) => MyTripsProvider(trips)),
    ],
    child: MaterialApp(
      theme: ThemeManager.light,
      onGenerateInitialRoutes: (_) => [RoutesManager.onGenerateRoute(start)],
      onGenerateRoute: RoutesManager.onGenerateRoute,
    ),
  );
}

const _directions = RouteSettings(
  name: RoutesManager.getDirections,
  arguments: DirectionsArgs(tripId: _tripId, stopId: 'al_muizz_street'),
);

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await _settle(tester);
}

void main() {
  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first.physicalSize = const Size(
      1125,
      2436,
    );
    binding.platformDispatcher.views.first.devicePixelRatio = 3;
  });

  tearDown(() {
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.resetPhysicalSize();
    view.resetDevicePixelRatio();
  });

  group('Mock routes', () {
    late MockDirectionsRepository repo;
    late DirectionsPoint here;

    setUp(() async {
      repo = _repo();
      here = await repo.describeLocation(MockLocationService.oldCairo);
    });

    test('my location is described near the Hanging Church', () {
      expect(here.isMyLocation, isTrue);
      expect(here.city, 'Cairo');
      expect(here.area, contains('Hanging Church'));
    });

    test('metro within Cairo: Line 1 then Line 3, recommended', () async {
      final result = await repo.getRoutes(here, mockPoints['al_muizz_street']!);
      expect(result.betweenCities, isFalse);
      expect(result.options.map((o) => o.mode), [
        TravelMode.metro,
        TravelMode.ride,
        TravelMode.taxi,
      ]);
      final metro = result.recommended!;
      expect(metro.mode, TravelMode.metro);
      expect(metro.lines, [1, 3]);
      expect(metro.changes, 1);
      expect(metro.metroSteps.first.kind, MetroStepKind.walk);
      expect(metro.metroSteps.last.kind, MetroStepKind.arrive);
      expect(metro.metroSteps.last.station, 'Al-Muizz Street');
    });

    test('far from a station the ride is recommended', () async {
      final result = await repo.getRoutes(
        here,
        mockPoints['citadel_of_saladin']!,
      );
      expect(result.option(TravelMode.metro), isNull);
      expect(result.recommended!.mode, TravelMode.ride);
    });

    test(
      'between cities: flight recommended, then train and sleeper',
      () async {
        final result = await repo.getRoutes(here, mockPoints['karnak_temple']!);
        expect(result.betweenCities, isTrue);
        expect(result.roadKm, 650);
        expect(result.options.map((o) => o.mode), [
          TravelMode.flight,
          TravelMode.train,
          TravelMode.sleeperTrain,
        ]);
        expect(result.recommended!.mode, TravelMode.flight);
        expect(result.option(TravelMode.flight)!.longTrip!.toCode, 'LXR');
      },
    );

    test('Luxor to Aswan has no flight: the train is recommended', () async {
      final result = await repo.getRoutes(
        mockPoints['karnak_temple']!,
        mockPoints['philae_temple']!,
      );
      expect(result.option(TravelMode.flight), isNull);
      expect(result.recommended!.mode, TravelMode.train);
    });

    test('no ways to St Catherine', () async {
      final result = await repo.getRoutes(here, mockPoints['st_catherine']!);
      expect(result.options, isEmpty);
    });

    test('results survive a JSON round trip', () async {
      final result = await repo.getRoutes(here, mockPoints['al_muizz_street']!);
      final copy = DirectionsResult.fromJson(result.toJson());
      expect(copy.options.length, result.options.length);
      expect(copy.recommended!.lines, [1, 3]);
    });
  });

  group('ExternalLinks', () {
    test('Google Maps directions omit the origin for my location', () {
      final uri = ExternalLinks.googleMapsDirections(
        destination: const GeoPoint(30.05, 31.26),
        mode: MapsTravelMode.transit,
      );
      expect(uri.host, 'www.google.com');
      expect(uri.queryParameters['destination'], '30.05,31.26');
      expect(uri.queryParameters['travelmode'], 'transit');
      expect(uri.queryParameters.containsKey('origin'), isFalse);
    });

    test('Uber link carries the drop-off', () {
      final uri = ExternalLinks.uberRide(
        dropoff: const GeoPoint(30.05, 31.26),
        dropoffName: 'Al-Muizz Street',
      );
      expect(uri.queryParameters['pickup'], 'my_location');
      expect(uri.queryParameters['dropoff[latitude]'], '30.05');
      expect(uri.queryParameters['dropoff[nickname]'], 'Al-Muizz Street');
    });
  });

  group('DirectionsProvider', () {
    test('loads from my location to the trip stop with its day', () async {
      final p = _provider();
      await p.load();
      expect(p.state, LoadState.loaded);
      expect(p.issue, DirectionsIssue.none);
      expect(p.from!.isMyLocation, isTrue);
      expect(p.to!.id, 'al_muizz_street');
      expect(p.to!.dayNumber, 2);
      expect(p.result!.recommended!.mode, TravelMode.metro);
      // Day 1 is over: only places from today on.
      expect(p.tripPoints.any((t) => t.id == 'pyramids_of_giza'), isFalse);
      expect(p.tripPoints.any((t) => t.id == 'karnak_temple'), isTrue);
    });

    test('location off, then turned on', () async {
      final location = MockLocationService(enabled: false);
      final p = _provider(location: location);
      await p.load();
      expect(p.issue, DirectionsIssue.locationOff);
      expect(p.from, isNull);
      expect(p.canSwap, isFalse);
      await p.turnOnLocation();
      expect(p.issue, DirectionsIssue.none);
      expect(p.from!.isMyLocation, isTrue);
    });

    test('offline, then try again', () async {
      final p = _provider(repo: _repo(fail: 1));
      await p.load();
      expect(p.issue, DirectionsIssue.offline);
      await p.retry();
      expect(p.issue, DirectionsIssue.none);
    });

    test('maps service down shows could not load', () async {
      final p = _provider(
        repo: _repo(fail: 1, kind: DirectionsErrorKind.server),
      );
      await p.load();
      expect(p.issue, DirectionsIssue.failed);
    });

    test('same start and destination', () async {
      final p = _provider();
      await p.load();
      await p.setFrom(p.to!);
      expect(p.issue, DirectionsIssue.samePlace);
      expect(p.result, isNull);
    });

    test('no ways found', () async {
      final p = _provider();
      await p.load();
      await p.setTo(mockPoints['st_catherine']!);
      expect(p.issue, DirectionsIssue.noRoutes);
    });

    test('swap turns a city trip around', () async {
      final p = _provider(stopId: 'karnak_temple');
      await p.load();
      expect(p.result!.betweenCities, isTrue);
      await p.swap();
      expect(p.from!.id, 'karnak_temple');
      expect(p.to!.isMyLocation, isTrue);
      expect(p.result!.from.city, 'Luxor');
    });
  });

  group('ChoosePointProvider', () {
    Future<(ChoosePointProvider, DirectionsProvider)> make({
      bool isStart = true,
    }) async {
      final d = _provider();
      await d.load();
      final p = ChoosePointProvider(
        _repo(),
        isStart: isStart,
        other: isStart ? d.to : d.from,
        tripPoints: d.tripPoints,
        myLocation: d.myLocation,
      );
      await p.load();
      return (p, d);
    }

    test('start list: my location first, no destination in it', () async {
      final (p, _) = await make();
      final choices = p.choices;
      expect(choices.first.kind, ChoiceKind.myLocation);
      expect(choices.any((c) => c.point.id == 'al_muizz_street'), isFalse);
      expect(choices.any((c) => c.kind == ChoiceKind.trip), isTrue);
      expect(p.hotel!.kind, PointKind.hotel);
      expect(p.airport!.id, 'cairo_airport');
    });

    test('search stays in the city until asked', () async {
      final (p, _) = await make();
      await p.setQuery('temple');
      expect(p.choices.every((c) => c.point.city != 'Luxor'), isTrue);
      await p.searchAnyCity();
      expect(p.choices.any((c) => c.point.id == 'karnak_temple'), isTrue);
    });

    test('destination: saved places', () async {
      final (p, _) = await make(isStart: false);
      expect(p.choices.any((c) => c.kind == ChoiceKind.myLocation), isFalse);
      p.toggleSaved();
      expect(p.choices.map((c) => c.point.id), containsAll(mockSavedPointIds));
    });
  });

  group('Screens', () {
    testWidgets('ways within Cairo, then the metro steps', (tester) async {
      await tester.pumpWidget(_app(start: _directions));
      await _settle(tester);

      expect(find.text(AppStrings.getDirections), findsOneWidget);
      expect(find.text(AppStrings.myLocation), findsOneWidget);
      expect(find.text('Al-Muizz Street'), findsOneWidget);
      expect(find.text(AppStrings.waysCount(3)), findsOneWidget);
      expect(find.text(AppStrings.recommendedBadge), findsOneWidget);
      expect(find.text(AppStrings.openInGoogleMaps), findsOneWidget);

      await _tap(tester, find.text(AppStrings.modeMetro));
      expect(find.text(AppStrings.yourRoute), findsOneWidget);
      expect(find.text(AppStrings.takeLine(1, 'New El Marg')), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text(AppStrings.metroTicketNote),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text(AppStrings.metroTicketNote), findsOneWidget);
    });

    testWidgets('taxi shows the Arabic address', (tester) async {
      await tester.pumpWidget(_app(start: _directions));
      await _settle(tester);
      await _tap(tester, find.text(AppStrings.modeTaxi));
      expect(find.text(AppStrings.showDriver), findsOneWidget);
      expect(
        find.text(mockPoints['al_muizz_street']!.arabicAddress!),
        findsOneWidget,
      );
    });

    testWidgets('location off: turn it on', (tester) async {
      await tester.pumpWidget(
        _app(start: _directions, location: MockLocationService(enabled: false)),
      );
      await _settle(tester);
      expect(find.text(AppStrings.locationOff), findsOneWidget);
      expect(find.text(AppStrings.chooseAStartPoint), findsOneWidget);

      await _tap(tester, find.text(AppStrings.turnOnLocation).last);
      expect(find.text(AppStrings.waysCount(3)), findsOneWidget);
    });

    testWidgets('offline, then try again', (tester) async {
      await tester.pumpWidget(_app(start: _directions, repo: _repo(fail: 1)));
      await _settle(tester);
      expect(find.text(AppStrings.errorNetwork), findsOneWidget);
      await _tap(tester, find.text(AppStrings.tryAgain));
      expect(find.text(AppStrings.waysCount(3)), findsOneWidget);
    });

    testWidgets('choose a start point from the trip', (tester) async {
      await tester.pumpWidget(_app(start: _directions));
      await _settle(tester);
      await _tap(tester, find.text(AppStrings.myLocation));
      expect(find.text(AppStrings.chooseStartPoint), findsOneWidget);
      expect(find.text(AppStrings.useMyLocation), findsOneWidget);

      await _tap(tester, find.text('Citadel of Saladin'));
      expect(find.text(AppStrings.getDirections), findsOneWidget);
      expect(find.text('Citadel of Saladin'), findsOneWidget);
      expect(find.text(AppStrings.myLocation), findsNothing);
    });

    testWidgets('Get directions from the active trip', (tester) async {
      await tester.pumpWidget(
        _app(
          start: const RouteSettings(
            name: RoutesManager.activeTrip,
            arguments: TripArgs(_tripId),
          ),
        ),
      );
      await _settle(tester);
      // Day 2: Hanging Church (next to the user), then the Citadel.
      await _tap(tester, find.text(AppStrings.getDirections).at(1));
      expect(find.text('Citadel of Saladin'), findsOneWidget);
      expect(find.text(AppStrings.waysCount(2)), findsOneWidget);
    });
  });
}
