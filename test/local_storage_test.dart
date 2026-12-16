import 'dart:io';
import 'dart:typed_data';

import 'package:come_to_egy/core/services/landmark_recognizer.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/core/storage/app_preferences.dart';
import 'package:come_to_egy/core/storage/local_database.dart';
import 'package:come_to_egy/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/hotels/data/repositories/mock_hotels_repository.dart';
import 'package:come_to_egy/features/profile/data/models/profile_models.dart';
import 'package:come_to_egy/features/profile/data/repositories/mock_profile_repository.dart';
import 'package:come_to_egy/features/scan/data/repositories/mock_scan_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/providers/auth_provider.dart';
import 'package:come_to_egy/providers/profile_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// "Restarts" the app: a fresh AppPreferences over what was saved.
Future<AppPreferences> _relaunch() async =>
    AppPreferences(await SharedPreferences.getInstance());

void main() {
  group('shared_preferences', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test(
      'language is English on first launch and kept after a switch',
      () async {
        final prefs = await _relaunch();
        final profile = ProfileProvider(MockProfileRepository(), prefs: prefs);
        expect(profile.locale, const Locale('en'));

        profile.setLanguage(AppLanguage.arabic);
        final again = ProfileProvider(
          MockProfileRepository(),
          prefs: await _relaunch(),
        );
        expect(again.locale, const Locale('ar'));
      },
    );

    test('Remember me keeps the user signed in; Log out forgets', () async {
      final auth = AuthProvider(
        MockAuthRepository(delay: Duration.zero),
        prefs: await _relaunch(),
      );
      auth.setRememberMe(true);
      expect(
        await auth.login(email: 'demo@cometoegy.com', password: 'Password1'),
        isTrue,
      );

      final next = AuthProvider(
        MockAuthRepository(delay: Duration.zero),
        prefs: await _relaunch(),
      );
      expect(next.isSignedIn, isTrue);
      expect(next.user!.email, 'demo@cometoegy.com');

      next.logout();
      await Future<void>.delayed(Duration.zero);
      final after = AuthProvider(
        MockAuthRepository(delay: Duration.zero),
        prefs: await _relaunch(),
      );
      expect(after.isSignedIn, isFalse);
    });

    test('without Remember me nothing is kept', () async {
      final auth = AuthProvider(
        MockAuthRepository(delay: Duration.zero),
        prefs: await _relaunch(),
      );
      await auth.login(email: 'demo@cometoegy.com', password: 'Password1');
      expect(auth.isSignedIn, isTrue);
      final next = AuthProvider(
        MockAuthRepository(delay: Duration.zero),
        prefs: await _relaunch(),
      );
      expect(next.isSignedIn, isFalse);
    });

    test('onboarding is shown once', () async {
      final auth = AuthProvider(MockAuthRepository(), prefs: await _relaunch());
      expect(auth.onboardingDone, isFalse);
      auth.markOnboardingDone();
      await Future<void>.delayed(Duration.zero);
      final next = AuthProvider(MockAuthRepository(), prefs: await _relaunch());
      expect(next.onboardingDone, isTrue);
    });

    test(
      'saved places, settings, interests and hotel history are kept',
      () async {
        var prefs = await _relaunch();
        final places = MockPlacesRepository(delay: Duration.zero, prefs: prefs);
        await places.setSaved('pyramids', saved: true);

        final profile = MockProfileRepository(
          delay: Duration.zero,
          prefs: prefs,
        );
        await profile.setSetting(SettingKey.values.first, false);
        await profile.saveInterestIds({'coptic', 'museums'});

        final hotels = MockHotelsRepository(delay: Duration.zero, prefs: prefs);
        await hotels.clearRecentSearches();
        await hotels.addRecentSearch('Aswan');

        prefs = await _relaunch();
        expect(
          await MockPlacesRepository(
            delay: Duration.zero,
            prefs: prefs,
          ).getSavedIds(),
          contains('pyramids'),
        );
        final profile2 = MockProfileRepository(
          delay: Duration.zero,
          prefs: prefs,
        );
        expect(
          (await profile2.getSettings())[SettingKey.values.first],
          isFalse,
        );
        expect(await profile2.getInterestIds(), {'coptic', 'museums'});
        expect(
          await MockHotelsRepository(
            delay: Duration.zero,
            prefs: prefs,
          ).getRecentSearches(),
          ['Aswan'],
        );
      },
    );
  });

  group('Hive', () {
    late Directory dir;
    late LocalDatabase db;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      dir = await Directory.systemTemp.createTemp('come_to_egy_hive');
      db = await LocalDatabase.open(path: dir.path);
    });

    tearDown(() async {
      await db.close();
      await dir.delete(recursive: true);
    });

    test('a paid amount on the active trip survives a restart', () async {
      const tripId = 'trip_cairo_luxor';
      final trips = MockTripsRepository(delay: Duration.zero, store: db.trips);
      final trip = await trips.getActiveTrip(tripId);
      final place = trip.days[trip.todayIndex].places.firstWhere(
        (p) => p.isPending,
      );
      await trips.markVisited(tripId, place.id, 123);

      final restarted = MockTripsRepository(
        delay: Duration.zero,
        store: db.trips,
      );
      final again = await restarted.getActiveTrip(tripId);
      final saved = again.placeOf(place.id)!;
      expect(saved.isVisited, isTrue);
      expect(saved.paidEgp, 123);
    });

    test('a new scan survives a restart', () async {
      final scans = MockScanRepository(
        delay: Duration.zero,
        recognizer: MockLandmarkRecognizer(delay: Duration.zero),
        store: db.scans,
      );
      final scan = await scans.identify(
        PickedPhoto(bytes: Uint8List.fromList([1, 2, 3]), name: 'a.jpg'),
      );
      expect(scan, isNotNull);

      final restarted = MockScanRepository(
        delay: Duration.zero,
        recognizer: MockLandmarkRecognizer(delay: Duration.zero),
        store: db.scans,
      );
      final recent = await restarted.recentScans();
      expect(recent.first.id, scan!.id);
      expect(recent.first.photoUrl, scan.photoUrl);
    });

    test('Delete account removes everything of the user', () async {
      final prefs = await _relaunch();
      await prefs.setLanguageCode('ar');
      await prefs.setSavedPlaceIds({'pyramids'});
      await db.trips.write('plans', {'x': 1});

      final profile = ProfileProvider(
        MockProfileRepository(delay: Duration.zero),
        prefs: prefs,
        db: db,
      );
      expect(await profile.deleteAccount(), isTrue);

      final after = await _relaunch();
      expect(after.savedPlaceIds, isNull);
      expect(after.languageCode, 'ar'); // The language stays.
      expect(db.trips.read('plans'), isNull);
    });
  });
}
