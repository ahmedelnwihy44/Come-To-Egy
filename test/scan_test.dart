import 'dart:async';
import 'dart:convert';

import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/models/load_state.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/services/camera_source.dart';
import 'package:come_to_egy/core/services/landmark_recognizer.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/scan/data/models/scan_record.dart';
import 'package:come_to_egy/features/scan/data/repositories/mock_scan_repository.dart';
import 'package:come_to_egy/features/scan/data/repositories/scan_repository.dart';
import 'package:come_to_egy/features/scan/presentation/scan_navigation.dart';
import 'package:come_to_egy/features/smart_trip/data/models/trip_model.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
import 'package:come_to_egy/providers/my_trips_provider.dart';
import 'package:come_to_egy/providers/saved_places_provider.dart';
import 'package:come_to_egy/providers/scan_provider.dart';
import 'package:come_to_egy/features/reviews/data/repositories/reports_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';

import 'helpers/fake_photo_picker.dart';

/// Day 1 of the active trip (Giza): Thu 12 Mar 2026, 4:30 PM.
final _day1 = DateTime(2026, 3, 12, 16, 30);

final _photo = PickedPhoto(bytes: fakePng, name: 'scan.png');

class _FakeCamera implements ScanCamera {
  bool disposed = false;
  bool? flash;
  int captures = 0;

  @override
  Widget buildPreview() => const ColoredBox(
    key: ValueKey('camera-preview'),
    color: Color(0xFF333333),
  );

  @override
  bool get hasFlash => true;

  @override
  Future<void> setFlash(bool on) async => flash = on;

  @override
  Future<PickedPhoto> capture() async {
    captures++;
    return _photo;
  }

  @override
  Future<void> dispose() async => disposed = true;
}

/// CameraX-like camera: disposing before the preview was shown throws.
class _ThrowingDisposeCamera extends _FakeCamera {
  @override
  Future<void> dispose() async {
    disposed = true;
    throw StateError('releaseFlutterSurfaceTexture() before init');
  }
}

/// Opens only when the test completes [gate] (the permission dialog).
class _SlowCameraSource implements CameraSource {
  final gate = Completer<void>();
  int opens = 0;

  @override
  Future<ScanCamera> open() async {
    opens++;
    await gate.future;
    return _ThrowingDisposeCamera();
  }
}

class _FakeCameraSource implements CameraSource {
  _FakeCameraSource({this.failure});

  CameraFailure? failure;
  final cameras = <_FakeCamera>[];

  @override
  Future<ScanCamera> open() async {
    final f = failure;
    if (f != null) throw CameraOpenException(f);
    final camera = _FakeCamera();
    cameras.add(camera);
    return camera;
  }
}

MockLandmarkRecognizer _recognizer({
  String? name = 'Golden Mask of Tutankhamun',
}) => MockLandmarkRecognizer(name: name, delay: Duration.zero);

MockScanRepository _repo({MockLandmarkRecognizer? recognizer, int fail = 0}) =>
    MockScanRepository(
      recognizer: recognizer ?? _recognizer(),
      delay: Duration.zero,
      failNextRequests: fail,
      clock: () => _day1,
    );

MockTripsRepository _trips() => MockTripsRepository(
  delay: Duration.zero,
  stepDelay: Duration.zero,
  clock: () => _day1,
);

Widget _app({
  required RouteSettings start,
  MockScanRepository? repo,
  MockTripsRepository? trips,
  CameraSource? cameras,
  PhotoPicker? picker,
}) {
  final tripsRepo = trips ?? _trips();
  final places = MockPlacesRepository(delay: Duration.zero);
  return MultiProvider(
    providers: [
      Provider<TripsRepository>.value(value: tripsRepo),
      Provider<PlacesRepository>.value(value: places),
      Provider<ReportsRepository>.value(
        value: MockReportsRepository(delay: Duration.zero),
      ),
      Provider<PhotoPicker>.value(value: picker ?? FakePhotoPicker()),
      Provider<CameraSource>.value(value: cameras ?? _FakeCameraSource()),
      Provider<ScanRepository>.value(value: repo ?? _repo()),
      ChangeNotifierProvider(create: (_) => MyTripsProvider(tripsRepo)),
      ChangeNotifierProvider(create: (_) => SavedPlacesProvider(places)),
    ],
    child: MaterialApp(
      theme: ThemeManager.light,
      onGenerateInitialRoutes: (_) => [RoutesManager.onGenerateRoute(start)],
      onGenerateRoute: RoutesManager.onGenerateRoute,
    ),
  );
}

Future<void> _pump(WidgetTester tester, Widget app) async {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(app);
  await tester.pumpAndSettle();
}

void main() {
  group('GeminiLandmarkRecognizer', () {
    test('sends the photo and reads the JSON answer', () async {
      late http.Request sent;
      final client = MockClient((request) async {
        sent = request;
        return http.Response(
          jsonEncode({
            'candidates': [
              {
                'content': {
                  'parts': [
                    {
                      'text':
                          '```json\n{"recognized": true, "name": "Great Sphinx of Giza", "confidence": 0.93}\n```',
                    },
                  ],
                },
              },
            ],
          }),
          200,
        );
      });
      final recognizer = GeminiLandmarkRecognizer(
        apiKey: 'test-key',
        client: client,
      );
      final answer = await recognizer.recognize(
        fakePng,
        mimeType: 'image/png',
        candidates: const ['Great Sphinx of Giza'],
      );
      expect(answer.recognized, isTrue);
      expect(answer.name, 'Great Sphinx of Giza');
      expect(answer.confidence, closeTo(0.93, 1e-9));
      expect(sent.headers['x-goog-api-key'], 'test-key');
      expect(sent.url.path, contains(GeminiLandmarkRecognizer.defaultModel));
      final body = jsonDecode(sent.body) as Map<String, dynamic>;
      expect(jsonEncode(body), contains(base64Encode(fakePng)));
    });

    test('maps HTTP errors to server and socket errors to network', () async {
      final server = GeminiLandmarkRecognizer(
        apiKey: 'k',
        client: MockClient((_) async => http.Response('nope', 500)),
      );
      await expectLater(
        server.recognize(fakePng, mimeType: 'image/png', candidates: const []),
        throwsA(
          isA<RecognitionException>().having(
            (e) => e.isNetwork,
            'isNetwork',
            false,
          ),
        ),
      );
      final offline = GeminiLandmarkRecognizer(
        apiKey: 'k',
        client: MockClient((_) async => throw http.ClientException('down')),
      );
      await expectLater(
        offline.recognize(fakePng, mimeType: 'image/png', candidates: const []),
        throwsA(
          isA<RecognitionException>().having(
            (e) => e.isNetwork,
            'isNetwork',
            true,
          ),
        ),
      );
    });
  });

  group('MockScanRepository', () {
    test('matches names, aliases and rejects low confidence', () async {
      final repo = _repo();
      expect(repo.match('The Great Sphinx')?.id, 'great_sphinx');
      expect(repo.match('King Tut mask')?.id, 'golden_mask_tutankhamun');
      expect(repo.match('Eiffel Tower'), isNull);

      final scan = await repo.identify(_photo);
      expect(scan!.placeId, 'golden_mask_tutankhamun');
      expect(scan.hostPlaceId, 'grand_egyptian_museum');
      expect(scan.matchPercent, 98);
      expect(scan.photoUrl, startsWith('data:image/png'));
      expect((await repo.recentScans()).first.id, scan.id);

      final unsure = _repo(
        recognizer: MockLandmarkRecognizer(
          confidence: 0.4,
          delay: Duration.zero,
        ),
      );
      expect(await unsure.identify(_photo), isNull);
      expect(
        await _repo(recognizer: _recognizer(name: null)).identify(_photo),
        isNull,
      );
    });

    test('keeps scans for 30 days and clears them', () async {
      final repo = _repo();
      final scans = await repo.recentScans();
      expect(scans, hasLength(6));
      expect(scans.any((s) => s.id == 'scan_seed_old'), isFalse);
      await repo.clearRecent();
      expect(await repo.recentScans(), isEmpty);
    });

    test('artifact details come from the scan catalog', () async {
      final details = await _repo().getDetails('golden_mask_tutankhamun');
      expect(details.categoryBadge, 'Pharaonic · Artifact');
      expect(details.facts.first.value, 'c. 1323 BC');
      expect(details.hasTickets, isTrue);
    });
  });

  group('ScanProvider', () {
    test('opens the camera, toggles flash and recognizes', () async {
      final cameras = _FakeCameraSource();
      final provider = ScanProvider(_repo(), cameras, FakePhotoPicker());
      await provider.load();
      expect(provider.cameraState, CameraState.ready);
      expect(provider.lastPhotoUrl, isNotNull);

      await provider.toggleFlash();
      expect(cameras.cameras.single.flash, isTrue);

      final outcome = await provider.capture();
      expect(outcome.scan?.name, 'Golden Mask of Tutankhamun');
      expect(outcome.photo, isNotNull);
      provider.dispose();
      expect(cameras.cameras.single.disposed, isTrue);
    });

    test('not recognized, cancel and errors', () async {
      final recognizer = _recognizer(name: null);
      final provider = ScanProvider(
        _repo(recognizer: recognizer),
        _FakeCameraSource(),
        FakePhotoPicker(),
      );
      await provider.load();
      await provider.capture();
      expect(provider.phase, ScanPhase.notRecognized);
      provider.reset();
      expect(provider.phase, ScanPhase.live);

      recognizer.failNextRequests = 1;
      final failed = await provider.pickFromGallery();
      expect(failed.failure, ScanFailure.network);
      expect(provider.phase, ScanPhase.live);

      final cancelled = await provider.pickFromGallery();
      expect(cancelled.scan, isNull);
    });

    test(
      'closing while the permission dialog is up keeps the camera',
      () async {
        final cameras = _SlowCameraSource();
        final provider = ScanProvider(_repo(), cameras, FakePhotoPicker());
        final opening = provider.openCamera();
        // The dialog pauses the app, then it resumes before the open ends.
        await provider.closeCamera();
        final again = provider.openCamera();
        cameras.gate.complete();
        await Future.wait([opening, again]);
        expect(cameras.opens, 1);
        expect(provider.cameraState, CameraState.ready);
        expect(provider.camera, isNotNull);

        // Leaving releases it even though CameraX throws on dispose.
        await provider.closeCamera();
        expect(provider.camera, isNull);
        expect(provider.cameraState, CameraState.ready);
      },
    );

    test('camera denied', () async {
      final provider = ScanProvider(
        _repo(),
        _FakeCameraSource(failure: CameraFailure.denied),
        FakePhotoPicker(),
      );
      await provider.load();
      expect(provider.cameraState, CameraState.denied);
      expect(provider.canShoot, isFalse);
    });
  });

  group('ScanResultProvider', () {
    test('finds the active trip through the host museum and saves', () async {
      final repo = _repo();
      final trips = _trips();
      final scan = await repo.identify(_photo);
      final provider = ScanResultProvider(
        repo,
        trips,
        scan: scan!,
        photo: _photo,
      );
      await provider.load();
      expect(provider.state, LoadState.loaded);
      final trip = provider.trip!;
      expect(trip.tripId, 'trip_cairo_luxor');
      expect(trip.status, TripStatus.active);
      expect(trip.dayNumber, 1);

      expect(await provider.saveToTrip(), SaveResult.saved);
      expect(provider.savedToTrip, isTrue);
      final memories = await trips.getTripMemories('trip_cairo_luxor');
      final museum = memories.places.firstWhere(
        (p) => p.placeId == trip.stopId,
      );
      expect(museum.photos.last.fromScan, isTrue);
      expect(museum.photos.last.imageUrl, startsWith('data:image/png'));
      final saved = await repo.getScan(scan.id);
      expect(saved.status, ScanSaveStatus.savedToTrip);
      expect(saved.dayNumber, 1);
    });

    test('a place in no trip saves to My Discoveries', () async {
      final repo = _repo(
        recognizer: _recognizer(name: 'Ras Mohammed National Park'),
      );
      final scan = await repo.identify(_photo);
      expect(scan, isNotNull);
      final provider = ScanResultProvider(repo, _trips(), scan: scan!);
      await provider.load();
      expect(provider.trip, isNull);
      expect(await provider.saveToDiscoveries(), SaveResult.saved);
      expect(provider.savedToDiscoveries, isTrue);
    });

    test('details error', () async {
      final repo = _repo();
      final scan = await repo.identify(_photo);
      repo.failNextRequests = 1;
      final provider = ScanResultProvider(repo, _trips(), scan: scan!);
      await provider.load();
      expect(provider.state, LoadState.error);
      expect(provider.isNetworkError, isTrue);
    });
  });

  group('RecentScansProvider', () {
    test('groups, filters and clears', () async {
      final provider = RecentScansProvider(_repo(), clock: () => _day1);
      await provider.load();
      expect(provider.groups.map((g) => g.$1), [
        ScanGroup.today,
        ScanGroup.yesterday,
        ScanGroup.earlier,
      ]);
      expect(provider.groups.first.$2.first.name, 'Golden Mask of Tutankhamun');
      provider.setFilter(ScanFilter.discoveries);
      expect(provider.visible, hasLength(2));
      provider.setFilter(ScanFilter.notSaved);
      expect(provider.visible.single.name, 'Luxor Temple');
      expect(await provider.clearAll(), isTrue);
      expect(provider.state, LoadState.empty);
    });
  });

  group('Screens', () {
    testWidgets('camera → identifying → result → scan again', (tester) async {
      final repo = MockScanRepository(
        recognizer: MockLandmarkRecognizer(
          delay: const Duration(milliseconds: 500),
        ),
        delay: Duration.zero,
        clock: () => _day1,
      );
      await _pump(
        tester,
        _app(
          start: const RouteSettings(name: RoutesManager.camera),
          repo: repo,
        ),
      );
      expect(find.text(AppStrings.scanTitle), findsOneWidget);
      expect(find.text(AppStrings.scanHint), findsOneWidget);
      expect(find.byKey(const ValueKey('camera-preview')), findsOneWidget);

      await tester.tap(find.bySemanticsLabel(AppStrings.tapToScan).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(AppStrings.identifyingTitle), findsOneWidget);
      expect(find.text(AppStrings.scanning), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
      expect(find.text('Golden Mask of Tutankhamun'), findsWidgets);
      expect(find.text(AppStrings.recognizedMatch(98)), findsOneWidget);
      expect(find.text(AppStrings.inActiveTrip), findsOneWidget);
      expect(find.text(AppStrings.addToTripMemories), findsOneWidget);

      await tester.tap(find.bySemanticsLabel(AppStrings.scanAgain).first);
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.scanHint), findsOneWidget);
    });

    testWidgets('identifying can be cancelled', (tester) async {
      final repo = MockScanRepository(
        recognizer: MockLandmarkRecognizer(
          delay: const Duration(milliseconds: 500),
        ),
        delay: Duration.zero,
        clock: () => _day1,
      );
      await _pump(
        tester,
        _app(
          start: const RouteSettings(name: RoutesManager.camera),
          repo: repo,
        ),
      );
      await tester.tap(find.bySemanticsLabel(AppStrings.tapToScan).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text(AppStrings.cancel));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.scanHint), findsOneWidget);
      expect(find.text(AppStrings.recognizedMatch(98)), findsNothing);
    });

    testWidgets('not recognized shows tips and Try again', (tester) async {
      await _pump(
        tester,
        _app(
          start: const RouteSettings(name: RoutesManager.camera),
          repo: _repo(recognizer: _recognizer(name: null)),
        ),
      );
      await tester.tap(find.bySemanticsLabel(AppStrings.tapToScan).first);
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.notRecognizedTitle), findsOneWidget);
      expect(find.text(AppStrings.scanTip1), findsOneWidget);
      expect(find.text(AppStrings.searchByName), findsOneWidget);
      await tester.tap(find.text(AppStrings.tryAgain));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.scanHint), findsOneWidget);
    });

    testWidgets('camera denied still offers the gallery', (tester) async {
      await _pump(
        tester,
        _app(
          start: const RouteSettings(name: RoutesManager.camera),
          cameras: _FakeCameraSource(failure: CameraFailure.denied),
        ),
      );
      expect(find.text(AppStrings.cameraDeniedTitle), findsOneWidget);
      await tester.tap(find.bySemanticsLabel(AppStrings.galleryLabel).first);
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.recognizedMatch(98)), findsOneWidget);
    });

    testWidgets('add to trip memories through the sheet', (tester) async {
      final repo = _repo();
      final scan = await repo.identify(_photo);
      await _pump(
        tester,
        _app(
          start: RouteSettings(
            name: RoutesManager.scanResult,
            arguments: ScanResultArgs(scan!, photo: _photo),
          ),
          repo: repo,
        ),
      );
      await tester.ensureVisible(find.text(AppStrings.addToTripMemories));
      await tester.tap(find.text(AppStrings.addToTripMemories));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.addToTripSheetBody), findsOneWidget);
      expect(find.text(AppStrings.myDiscoveries), findsOneWidget);
      await tester.tap(find.text(AppStrings.saveToTripMemories));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.savedToDayMemories(1)), findsOneWidget);
      expect(
        find.text(AppStrings.photoAddedToTrip('Cairo & Luxor Highlights')),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      expect(
        find.text(AppStrings.photoAddedToTrip('Cairo & Luxor Highlights')),
        findsNothing,
      );
    });

    testWidgets('not in a trip: save to My Discoveries', (tester) async {
      final repo = _repo(
        recognizer: _recognizer(name: 'Ras Mohammed National Park'),
      );
      final scan = await repo.identify(_photo);
      await _pump(
        tester,
        _app(
          start: RouteSettings(
            name: RoutesManager.scanResult,
            arguments: ScanResultArgs(scan!, photo: _photo),
          ),
          repo: repo,
        ),
      );
      expect(find.text(AppStrings.notInTrips), findsOneWidget);
      await tester.ensureVisible(find.text(AppStrings.saveToDiscoveries));
      await tester.tap(find.text(AppStrings.saveToDiscoveries));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.planTripOption), findsOneWidget);
      await tester.tap(find.text(AppStrings.saveToDiscoveries).last);
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.savedToDiscoveries), findsOneWidget);
    });

    testWidgets('recent scans: groups, filter, open and clear', (tester) async {
      await _pump(
        tester,
        _app(
          start: const RouteSettings(name: RoutesManager.recentScans),
          // The screen groups by the real date.
          repo: MockScanRepository(
            recognizer: _recognizer(),
            delay: Duration.zero,
          ),
        ),
      );
      expect(find.text(AppStrings.today), findsOneWidget);
      expect(find.text(AppStrings.yesterday), findsOneWidget);
      expect(find.text('Golden Mask of Tutankhamun'), findsOneWidget);
      expect(find.text(AppStrings.badgeNotSaved), findsOneWidget);

      await tester.tap(find.text(AppStrings.filterNotSaved));
      await tester.pumpAndSettle();
      expect(find.text('Luxor Temple'), findsOneWidget);
      expect(find.text('Golden Mask of Tutankhamun'), findsNothing);

      await tester.tap(find.text('Luxor Temple'));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.recognizedMatch(96)), findsOneWidget);
      await tester.tap(find.bySemanticsLabel(AppStrings.scanAgain).first);
      await tester.pumpAndSettle();

      await tester.tap(
        find.bySemanticsLabel(AppStrings.clearRecentScans).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(AppStrings.clear));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.noScansTitle), findsOneWidget);
    });
  });
}
