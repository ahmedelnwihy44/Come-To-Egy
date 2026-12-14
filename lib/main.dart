import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config/theme_manager.dart';
import 'core/routes/routes_manager.dart';
import 'core/services/camera_source.dart';
import 'core/services/landmark_recognizer.dart';
import 'core/services/location_service.dart';
import 'core/services/photo_picker.dart';
import 'features/directions/data/repositories/directions_repository.dart';
import 'features/directions/data/repositories/mock_directions_repository.dart';
import 'features/auth/data/repositories/mock_auth_repository.dart';
import 'features/home/data/repositories/mock_places_repository.dart';
import 'features/home/data/repositories/places_repository.dart';
import 'features/hotels/data/repositories/hotels_repository.dart';
import 'features/hotels/data/repositories/mock_hotels_repository.dart';
import 'features/interests/data/repositories/mock_interests_repository.dart';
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
import 'providers/saved_places_provider.dart';

void main() {
  runApp(const ComeToEgyApp());
}

class ComeToEgyApp extends StatelessWidget {
  const ComeToEgyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Swap the mocks for the real API repositories here; nothing else changes.
        ChangeNotifierProvider(
          create: (_) => AuthProvider(MockAuthRepository()),
        ),
        ChangeNotifierProvider(
          create: (_) => InterestsProvider(MockInterestsRepository()),
        ),
        // One places repository for Home, Search, Categories, Place details
        // and Notifications. Route-scoped providers read it from here too.
        Provider<PlacesRepository>(create: (_) => MockPlacesRepository()),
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
        Provider<TripsRepository>(create: (_) => MockTripsRepository()),
        Provider<PhotoPicker>(create: (_) => GalleryPhotoPicker()),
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
        Provider<HotelsRepository>(create: (_) => MockHotelsRepository()),
        ChangeNotifierProvider(
          create: (c) => HotelsListProvider(c.read<HotelsRepository>()),
        ),
        Provider<ScanRepository>(
          create: (c) =>
              MockScanRepository(recognizer: c.read<LandmarkRecognizer>()),
        ),
      ],
      child: MaterialApp(
        title: 'ComeToEgy',
        debugShowCheckedModeBanner: false,
        theme: ThemeManager.light,
        initialRoute: RoutesManager.splash,
        onGenerateRoute: RoutesManager.onGenerateRoute,
      ),
    );
  }
}
