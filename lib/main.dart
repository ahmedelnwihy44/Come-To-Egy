import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config/theme_manager.dart';
import 'core/resources/strings.dart';
import 'core/storage/app_preferences.dart';
import 'core/storage/local_database.dart';
import 'core/widgets/locale_refresh.dart';
import 'l10n/generated/app_localizations.dart';
import 'core/routes/routes_manager.dart';
import 'core/services/camera_source.dart';
import 'core/services/landmark_recognizer.dart';
import 'core/services/location_service.dart';
import 'core/services/photo_picker.dart';
import 'features/reviews/data/repositories/reports_repository.dart';
import 'features/directions/data/repositories/directions_repository.dart';
import 'features/directions/data/repositories/mock_directions_repository.dart';
import 'features/auth/data/repositories/mock_auth_repository.dart';
import 'features/home/data/repositories/mock_places_repository.dart';
import 'features/home/data/repositories/places_repository.dart';
import 'features/hotels/data/repositories/hotels_repository.dart';
import 'features/hotels/data/repositories/mock_hotels_repository.dart';
import 'features/interests/data/repositories/interests_repository.dart';
import 'features/interests/data/repositories/mock_interests_repository.dart';
import 'features/profile/data/repositories/mock_profile_data.dart';
import 'features/profile/data/repositories/mock_profile_repository.dart';
import 'features/profile/data/repositories/profile_repository.dart';
import 'features/scan/data/repositories/mock_scan_repository.dart';
import 'features/scan/data/repositories/scan_repository.dart';
import 'features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'features/smart_trip/data/repositories/trips_repository.dart';
import 'providers/auth_provider.dart';
import 'providers/categories_provider.dart';
import 'providers/home_provider.dart';
import 'providers/hotels_provider.dart';
import 'providers/interests_provider.dart';
import 'providers/main_nav_provider.dart';
import 'providers/my_trips_provider.dart';
import 'providers/notifications_provider.dart';
import 'providers/profile_provider.dart';
import 'providers/saved_places_provider.dart';

/// Opens the device storage, then starts the app: shared_preferences for
/// small settings (language, session, …) and Hive for trips and scans.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await AppPreferences.load();
  final db = await LocalDatabase.open();
  runApp(ComeToEgyApp(prefs: prefs, db: db));
}

class ComeToEgyApp extends StatelessWidget {
  /// Without [prefs] and [db] nothing is saved on the device (tests).
  const ComeToEgyApp({super.key, this.prefs, this.db});

  final AppPreferences? prefs;
  final LocalDatabase? db;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Swap the mocks for the real API repositories here; nothing else changes.
        ChangeNotifierProvider(
          create: (_) => AuthProvider(MockAuthRepository(), prefs: prefs),
        ),
        Provider<InterestsRepository>(
          create: (_) => MockInterestsRepository(prefs: prefs),
        ),
        ChangeNotifierProvider(
          create: (c) => InterestsProvider(c.read<InterestsRepository>()),
        ),
        // One places repository for Home, Search, Categories, Place details
        // and Notifications. Route-scoped providers read it from here too.
        Provider<PlacesRepository>(
          create: (_) => MockPlacesRepository(
            savedIds: MockProfileData.savedIds,
            prefs: prefs,
          ),
        ),
        ChangeNotifierProvider(create: (_) => MainNavProvider()),
        ChangeNotifierProvider(
          create: (c) => HomeProvider(c.read<PlacesRepository>()),
        ),
        ChangeNotifierProvider(
          create: (c) => CategoriesProvider(c.read<PlacesRepository>()),
        ),
        ChangeNotifierProvider(
          create: (c) => NotificationsProvider(c.read<PlacesRepository>()),
        ),
        ChangeNotifierProvider(
          create: (c) => SavedPlacesProvider(c.read<PlacesRepository>()),
        ),
        // Smart Trip: trips, exchange rates and the AI planner.
        Provider<TripsRepository>(
          create: (_) => MockTripsRepository(store: db?.trips),
        ),
        Provider<PhotoPicker>(create: (_) => GalleryPhotoPicker()),
        Provider<ReportsRepository>(create: (_) => MockReportsRepository()),
        Provider<LocationService>(create: (_) => MockLocationService()),
        Provider<DirectionsRepository>(
          create: (_) => MockDirectionsRepository(),
        ),
        ChangeNotifierProvider(
          create: (c) => MyTripsProvider(c.read<TripsRepository>()),
        ),
        // Scan: the camera and Gemini landmark recognition. Without
        // --dart-define=GEMINI_API_KEY=… a mock recognizer is used.
        Provider<CameraSource>(create: (_) => DeviceCameraSource()),
        Provider<LandmarkRecognizer>(
          create: (_) => GeminiLandmarkRecognizer.apiKeyFromEnv.isEmpty
              ? MockLandmarkRecognizer()
              : GeminiLandmarkRecognizer(
                  apiKey: GeminiLandmarkRecognizer.apiKeyFromEnv,
                  model: GeminiLandmarkRecognizer.modelFromEnv,
                ),
        ),
        // Hotels: list, search, details and reviews (booking is on Booking.com).
        Provider<HotelsRepository>(
          create: (_) => MockHotelsRepository(prefs: prefs),
        ),
        ChangeNotifierProvider(
          create: (c) => HotelsListProvider(c.read<HotelsRepository>()),
        ),
        // Profile: account, settings, my reviews, discoveries, help centre.
        Provider<ProfileRepository>(
          create: (_) => MockProfileRepository(prefs: prefs),
        ),
        ChangeNotifierProvider(
          create: (c) => ProfileProvider(
            c.read<ProfileRepository>(),
            prefs: prefs,
            db: db,
          ),
        ),
        Provider<ScanRepository>(
          create: (c) => MockScanRepository(
            recognizer: c.read<LandmarkRecognizer>(),
            store: db?.scans,
          ),
        ),
      ],
      // Profile › Language switches the locale: every text comes from the
      // ARB files (lib/l10n) and Arabic lays the app out right to left.
      child: Selector<ProfileProvider, Locale>(
        selector: (_, p) => p.locale,
        builder: (context, locale, _) {
          AppStrings.setLocale(locale);
          return MaterialApp(
            title: 'ComeToEgy',
            debugShowCheckedModeBanner: false,
            theme: ThemeManager.light,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            initialRoute: RoutesManager.splash,
            onGenerateRoute: RoutesManager.onGenerateRoute,
            builder: (context, child) =>
                LocaleRefresh(locale: locale, child: child!),
          );
        },
      ),
    );
  }
}
