import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/widgets/landmark_cards.dart';
import 'package:come_to_egy/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/home/presentation/home_navigation.dart';
import 'package:come_to_egy/features/hotels/data/repositories/hotels_repository.dart';
import 'package:come_to_egy/features/hotels/data/repositories/mock_hotels_repository.dart';
import 'package:come_to_egy/features/profile/data/repositories/mock_profile_data.dart';
import 'package:come_to_egy/features/profile/data/repositories/mock_profile_repository.dart';
import 'package:come_to_egy/features/profile/data/repositories/profile_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
import 'package:come_to_egy/providers/auth_provider.dart';
import 'package:come_to_egy/providers/categories_provider.dart';
import 'package:come_to_egy/providers/home_provider.dart';
import 'package:come_to_egy/providers/hotels_provider.dart';
import 'package:come_to_egy/providers/main_nav_provider.dart';
import 'package:come_to_egy/providers/my_trips_provider.dart';
import 'package:come_to_egy/providers/notifications_provider.dart';
import 'package:come_to_egy/providers/profile_provider.dart';
import 'package:come_to_egy/providers/saved_places_provider.dart';
import 'package:come_to_egy/features/reviews/data/repositories/reports_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

Widget _app(GlobalKey<NavigatorState> navigatorKey) {
  final repo = MockPlacesRepository(delay: Duration.zero);
  final trips = MockTripsRepository(delay: Duration.zero);
  final hotels = MockHotelsRepository(delay: Duration.zero);
  final profile = MockProfileRepository(delay: Duration.zero);
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AuthProvider(MockAuthRepository())),
      Provider<PlacesRepository>.value(value: repo),
      Provider<ReportsRepository>.value(
        value: MockReportsRepository(delay: Duration.zero),
      ),
      ChangeNotifierProvider(create: (_) => MainNavProvider()),
      ChangeNotifierProvider(create: (_) => HomeProvider(repo)),
      ChangeNotifierProvider(create: (_) => CategoriesProvider(repo)),
      ChangeNotifierProvider(create: (_) => NotificationsProvider(repo)),
      ChangeNotifierProvider(create: (_) => SavedPlacesProvider(repo)),
      Provider<TripsRepository>.value(value: trips),
      ChangeNotifierProvider(create: (_) => MyTripsProvider(trips)),
      Provider<HotelsRepository>.value(value: hotels),
      ChangeNotifierProvider(create: (_) => HotelsListProvider(hotels)),
      Provider<ProfileRepository>.value(value: profile),
      ChangeNotifierProvider(create: (_) => ProfileProvider(profile)),
    ],
    child: MaterialApp(
      navigatorKey: navigatorKey,
      theme: ThemeManager.light,
      initialRoute: RoutesManager.main,
      onGenerateInitialRoutes: (_) => [
        RoutesManager.onGenerateRoute(
          const RouteSettings(name: RoutesManager.main),
        ),
      ],
      onGenerateRoute: RoutesManager.onGenerateRoute,
    ),
  );
}

/// Lets mock futures, images and SVGs resolve without waiting for the
/// endless skeleton / carousel animations to settle.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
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

  testWidgets('Main screen shows Home with every section and the bottom nav', (
    tester,
  ) async {
    await tester.pumpWidget(_app(GlobalKey()));
    await _settle(tester);

    expect(find.text(AppStrings.exploreEgypt), findsOneWidget);
    expect(find.text(AppStrings.searchHint), findsOneWidget);
    expect(find.text(AppStrings.topRatedTitle), findsOneWidget);
    expect(find.text(AppStrings.topRatedRank(1)), findsOneWidget);
    expect(find.text(AppStrings.categories), findsOneWidget);
    expect(find.text(AppStrings.mostSearched), findsOneWidget);
    for (final label in [
      AppStrings.navHome,
      AppStrings.navSmartTrip,
      AppStrings.navScan,
      AppStrings.navHotels,
      AppStrings.navProfile,
    ]) {
      expect(find.text(label), findsOneWidget);
    }

    // Hotels and Profile have their own screens. Home keeps
    // its state behind them.
    await tester.tap(find.text(AppStrings.navHotels));
    await _settle(tester);
    expect(find.text(AppStrings.hotelsInEgypt), findsOneWidget);

    await tester.tap(find.text(AppStrings.navProfile));
    await _settle(tester);
    expect(find.text(MockProfileData.profile.fullName), findsOneWidget);
    expect(find.text(AppStrings.menuMyReviews), findsOneWidget);

    await tester.tap(find.text(AppStrings.navHome));
    await _settle(tester);
    expect(find.text(AppStrings.mostSearched), findsOneWidget);
  });

  testWidgets(
    'Tapping a Most searched card opens its Place details with Book tickets',
    (tester) async {
      await tester.pumpWidget(_app(GlobalKey()));
      await _settle(tester);

      await tester.tap(find.byType(LandmarkCardCompact).first);
      await _settle(tester);

      expect(find.text('Pyramids of Giza'), findsWidgets);
      expect(find.text(AppStrings.bookTickets), findsOneWidget);
      expect(find.text(AppStrings.ticketsUnavailable), findsNothing);
    },
  );

  testWidgets('Al-Muizz Street shows the Tickets unavailable state', (
    tester,
  ) async {
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(_app(navigator));
    await _settle(tester);

    navigator.currentState!.pushNamed(
      RoutesManager.placeDetails,
      arguments: const PlaceDetailsArgs('al_muizz_street'),
    );
    await _settle(tester);

    expect(find.text(AppStrings.ticketsUnavailable), findsOneWidget);
    expect(find.text(AppStrings.ticketsUnavailableNote), findsOneWidget);
    expect(find.text(AppStrings.bookTickets), findsNothing);
  });
}
