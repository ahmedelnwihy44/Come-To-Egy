import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/services/landmark_recognizer.dart';
import 'package:come_to_egy/core/services/location_service.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:come_to_egy/features/directions/data/repositories/directions_repository.dart';
import 'package:come_to_egy/features/directions/data/repositories/mock_directions_repository.dart';
import 'package:come_to_egy/features/directions/presentation/directions_navigation.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/home/presentation/home_navigation.dart';
import 'package:come_to_egy/features/hotels/data/repositories/hotels_repository.dart';
import 'package:come_to_egy/features/hotels/data/repositories/mock_hotels_repository.dart';
import 'package:come_to_egy/features/hotels/presentation/hotels_navigation.dart';
import 'package:come_to_egy/features/interests/data/repositories/interests_repository.dart';
import 'package:come_to_egy/features/interests/data/repositories/mock_interests_repository.dart';
import 'package:come_to_egy/features/profile/data/repositories/mock_profile_data.dart';
import 'package:come_to_egy/features/profile/data/repositories/mock_profile_repository.dart';
import 'package:come_to_egy/features/profile/data/repositories/profile_repository.dart';
import 'package:come_to_egy/features/reviews/data/repositories/reports_repository.dart';
import 'package:come_to_egy/features/scan/data/repositories/mock_scan_repository.dart';
import 'package:come_to_egy/features/scan/data/repositories/scan_repository.dart';
import 'package:come_to_egy/features/scan/presentation/scan_navigation.dart';
import 'package:come_to_egy/features/smart_trip/data/models/create_trip_request.dart';
import 'package:come_to_egy/features/smart_trip/data/models/ticket_category.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/presentation/smart_trip_navigation.dart';
import 'package:come_to_egy/l10n/generated/app_localizations.dart';
import 'package:come_to_egy/providers/auth_provider.dart';
import 'package:come_to_egy/providers/categories_provider.dart';
import 'package:come_to_egy/providers/home_provider.dart';
import 'package:come_to_egy/providers/hotels_provider.dart';
import 'package:come_to_egy/providers/interests_provider.dart';
import 'package:come_to_egy/providers/main_nav_provider.dart';
import 'package:come_to_egy/providers/my_trips_provider.dart';
import 'package:come_to_egy/providers/notifications_provider.dart';
import 'package:come_to_egy/providers/profile_provider.dart';
import 'package:come_to_egy/providers/saved_places_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'helpers/fake_photo_picker.dart';

/// Latin text the Arabic Figma keeps as it is.
final _allowed = RegExp(
  r'^(ComeToEgy|Booking\.com|EN|Uber|Careem|Google|KV62|CAI|LXR|ASW|DELETE|'
  r'[\w.+-]+@[\w.-]+|\+?[\d\s()+-]+)$',
);

bool _hasEnglish(String text) {
  final words = text
      .replaceAll(RegExp(r'[\w.+-]+@[\w.-]+'), '')
      .split(RegExp(r'[^A-Za-z0-9.@+-]+'))
      .map((w) => w.replaceAll(RegExp(r'^\.+|\.+$'), ''))
      .where((w) => RegExp('[A-Za-z]').hasMatch(w));
  return words.any((w) => !_allowed.hasMatch(w));
}

Set<String> _visibleTexts(WidgetTester tester) {
  final out = <String>{};
  for (final e in find
      .byWidgetPredicate(
        (w) => w is Text || w is RichText || w is EditableText,
      )
      .evaluate()) {
    final w = e.widget;
    final t = switch (w) {
      Text(:final data, :final textSpan) => data ?? textSpan?.toPlainText(),
      RichText(:final text) => text.toPlainText(),
      EditableText(:final controller) => controller.text,
      _ => null,
    };
    if (t != null && t.trim().isNotEmpty) out.add(t);
  }
  return out;
}

void main() {
  testWidgets('Arabic: no English text left on any screen', (tester) async {
    final view = tester.view;
    view.physicalSize = const Size(1125, 2436);
    view.devicePixelRatio = 3;
    addTearDown(view.reset);

    // The test font draws every letter as a square, so Arabic is wider
    // here than in Cairo; layout is checked in the app itself instead.
    final onError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('RenderFlex overflowed')) {
        return;
      }
      onError?.call(details);
    };
    addTearDown(() => FlutterError.onError = onError);

    final places = MockPlacesRepository(
      delay: Duration.zero,
      savedIds: MockProfileData.savedIds,
    );
    final trips = MockTripsRepository(
      delay: Duration.zero,
      stepDelay: Duration.zero,
    );
    final hotels = MockHotelsRepository(delay: Duration.zero);
    final profile = MockProfileRepository(delay: Duration.zero);
    final recognizer = MockLandmarkRecognizer();
    final scans = MockScanRepository(
      recognizer: recognizer,
      places: places,
      delay: Duration.zero,
    );
    final directions = MockDirectionsRepository();
    final key = GlobalKey<NavigatorState>();

    AppStrings.setLocale(const Locale('ar'));
    addTearDown(() => AppStrings.setLocale(const Locale('en')));

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => AuthProvider(MockAuthRepository()),
          ),
          Provider<InterestsRepository>(
            create: (_) => MockInterestsRepository(),
          ),
          ChangeNotifierProvider(
            create: (c) => InterestsProvider(c.read<InterestsRepository>()),
          ),
          Provider<PlacesRepository>.value(value: places),
          ChangeNotifierProvider(create: (_) => MainNavProvider()),
          ChangeNotifierProvider(create: (_) => HomeProvider(places)),
          ChangeNotifierProvider(create: (_) => CategoriesProvider(places)),
          ChangeNotifierProvider(create: (_) => NotificationsProvider(places)),
          ChangeNotifierProvider(create: (_) => SavedPlacesProvider(places)),
          Provider<TripsRepository>.value(value: trips),
          Provider<PhotoPicker>.value(value: FakePhotoPicker()),
          Provider<ReportsRepository>.value(
            value: MockReportsRepository(delay: Duration.zero),
          ),
          Provider<LocationService>(create: (_) => MockLocationService()),
          Provider<DirectionsRepository>.value(value: directions),
          ChangeNotifierProvider(create: (_) => MyTripsProvider(trips)),
          Provider<LandmarkRecognizer>.value(value: recognizer),
          Provider<HotelsRepository>.value(value: hotels),
          ChangeNotifierProvider(create: (_) => HotelsListProvider(hotels)),
          Provider<ProfileRepository>.value(value: profile),
          ChangeNotifierProvider(create: (_) => ProfileProvider(profile)),
          Provider<ScanRepository>.value(value: scans),
        ],
        child: MaterialApp(
          navigatorKey: key,
          theme: ThemeManager.light,
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          onGenerateInitialRoutes: (_) => [
            RoutesManager.onGenerateRoute(
              const RouteSettings(name: RoutesManager.main),
            ),
          ],
          onGenerateRoute: RoutesManager.onGenerateRoute,
        ),
      ),
    );

    Future<void> settle() async {
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    final found = <String, Set<String>>{};
    Future<void> visit(String route, [Object? args]) async {
      key.currentState!.pushNamed(route, arguments: args);
      await settle();
      final english = _visibleTexts(tester).where(_hasEnglish).toSet();
      if (english.isNotEmpty) found[route] = english;
      key.currentState!.pop();
      await settle();
    }

    await settle();
    final mainTexts = _visibleTexts(tester).where(_hasEnglish).toSet();
    if (mainTexts.isNotEmpty) found['main (Home)'] = mainTexts;

    final scan = await tester.runAsync(() async {
      final list = await scans.recentScans();
      return list.first;
    });
    final active = await tester.runAsync(
      () => trips.getActiveTrip('trip_cairo_luxor'),
    );
    final planId = await tester.runAsync(() async {
      final updates = await trips
          .generatePlan(
            CreateTripRequest(
              name: 'رحلتي',
              startDate: DateTime(2026, 12, 20),
              days: 3,
              ticketCategory: TicketCategory.tourist,
              interestMode: InterestMode.categories,
              categoryIds: const ['pharaonic', 'temples', 'museums'],
              budgetEgp: 20000,
            ),
          )
          .toList();
      return updates.last.planId!;
    });

    final screens = <(String, Object?)>[
      (RoutesManager.onboarding, null),
      (RoutesManager.pickInterests, null),
      (RoutesManager.login, null),
      (RoutesManager.signUp, null),
      (RoutesManager.forgotPassword, null),
      (RoutesManager.searchResults, const SearchArgs(query: 'معبد')),
      (RoutesManager.allCategories, null),
      (RoutesManager.notifications, null),
      for (final c in [
        'pharaonic',
        'islamic',
        'coptic',
        'temples',
        'museums',
        'nile_cruises',
        'sea_beaches',
        'free_tours',
        'historic_streets',
        'greco_roman',
      ])
        (RoutesManager.categoryDetails, CategoryDetailsArgs(c)),
      (RoutesManager.placeDetails, const PlaceDetailsArgs('pyramids_of_giza')),
      (RoutesManager.placeDetails, const PlaceDetailsArgs('philae_temple')),
      (
        RoutesManager.relatedPlaces,
        const RelatedPlacesArgs(
          placeId: 'pyramids_of_giza',
          placeName: 'Pyramids of Giza',
        ),
      ),
      (RoutesManager.mostSearched, null),
      (RoutesManager.myTrips, null),
      (RoutesManager.createTrip, null),
      (RoutesManager.planReview, PlanReviewArgs(planId!)),
      (RoutesManager.activeTrip, const TripArgs('trip_cairo_luxor')),
      (RoutesManager.editTrip, const TripArgs('trip_cairo_luxor')),
      (RoutesManager.memories, null),
      (RoutesManager.tripFolder, const TripArgs('trip_cairo_luxor')),
      (
        RoutesManager.getDirections,
        DirectionsArgs(
          tripId: 'trip_cairo_luxor',
          stopId: active!.days.first.places.first.id,
        ),
      ),
      (
        RoutesManager.getDirections,
        DirectionsArgs(
          tripId: 'trip_cairo_luxor',
          stopId: active.days.last.places.first.id,
        ),
      ),
      (RoutesManager.scanResult, ScanResultArgs(scan!)),
      (RoutesManager.recentScans, null),
      (RoutesManager.hotels, null),
      (RoutesManager.hotelSearch, null),
      (RoutesManager.hotelDetails, const HotelDetailsArgs('nile_corniche')),
      (RoutesManager.hotelDetails, const HotelDetailsArgs('luxor_palm')),
      (RoutesManager.profile, null),
      (RoutesManager.editProfile, null),
      (RoutesManager.saved, null),
      (RoutesManager.myReviews, null),
      (RoutesManager.myInterests, null),
      (RoutesManager.myDiscoveries, null),
      (RoutesManager.notificationSettings, null),
      (RoutesManager.changePassword, null),
      (RoutesManager.privacy, null),
      (RoutesManager.helpCenter, null),
    ];
    for (final (route, args) in screens) {
      await visit(route, args);
    }

    final report = [
      for (final MapEntry(:key, :value) in found.entries)
        '$key:\n${value.map((t) => '    $t').join('\n')}',
    ].join('\n');
    expect(found, isEmpty, reason: 'English left in Arabic:\n$report');
  });
}
