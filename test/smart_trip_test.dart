import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/utils/formatters.dart';
import 'package:come_to_egy/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/models/create_trip_request.dart';
import 'package:come_to_egy/features/smart_trip/data/models/ticket_category.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
import 'package:come_to_egy/providers/auth_provider.dart';
import 'package:come_to_egy/providers/create_trip_provider.dart';
import 'package:come_to_egy/providers/main_nav_provider.dart';
import 'package:come_to_egy/providers/my_trips_provider.dart';
import 'package:come_to_egy/providers/notifications_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

Widget _app(String initialRoute, {MockTripsRepository? tripsRepo}) {
  final places = MockPlacesRepository(delay: Duration.zero);
  final trips =
      tripsRepo ??
      MockTripsRepository(delay: Duration.zero, stepDelay: Duration.zero);
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AuthProvider(MockAuthRepository())),
      Provider<PlacesRepository>.value(value: places),
      ChangeNotifierProvider(create: (_) => MainNavProvider()),
      ChangeNotifierProvider(create: (_) => NotificationsProvider(places)),
      Provider<TripsRepository>.value(value: trips),
      ChangeNotifierProvider(create: (_) => MyTripsProvider(trips)),
    ],
    child: MaterialApp(
      theme: ThemeManager.light,
      onGenerateInitialRoutes: (_) => [
        RoutesManager.onGenerateRoute(RouteSettings(name: initialRoute)),
      ],
      onGenerateRoute: RoutesManager.onGenerateRoute,
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tapButton(WidgetTester tester, String label) async {
  final finder = find.text(label);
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

  group('Formatters', () {
    test('money, ranges and dates', () {
      expect(Formatters.egp(50000), 'EGP 50,000');
      expect(Formatters.signedEgp(500), '+EGP 500');
      expect(Formatters.signedEgp(-500), '−EGP 500');
      expect(Formatters.thousands(1234567), '1,234,567');
      expect(
        Formatters.dateRange(DateTime(2026, 3, 12), DateTime(2026, 3, 16)),
        '12 – 16 Mar',
      );
      expect(
        Formatters.dateRange(DateTime(2026, 3, 30), DateTime(2026, 4, 2)),
        '30 Mar – 2 Apr',
      );
      expect(Formatters.fullDate(DateTime(2026, 3, 12)), 'Thu, 12 Mar 2026');
      expect(Formatters.time12h(DateTime(2026, 3, 12, 9)), '9:00 AM');
    });
  });

  group('CreateTripProvider', () {
    CreateTripProvider make() => CreateTripProvider(
      MockTripsRepository(delay: Duration.zero),
      MockPlacesRepository(delay: Duration.zero),
      clock: () => DateTime(2026, 3, 12, 10),
    );

    test('needs a trip name before leaving step 1', () {
      final p = make();
      expect(p.next(), isFalse);
      expect(p.showNameError, isTrue);
      p.setName('Cairo & Luxor Highlights');
      expect(p.next(), isTrue);
      expect(p.step, CreateTripStep.interests);
    });

    test('nationality switches the ticket options and currency', () {
      final p = make();
      expect(p.ticketCategory, TicketCategory.tourist);
      expect(p.currency, 'USD');
      p.setTravellerType(TravellerType.egyptian);
      expect(p.ticketOptions, [
        TicketCategory.egyptianAdult,
        TicketCategory.egyptianStudent,
      ]);
      expect(p.ticketCategory, TicketCategory.egyptianAdult);
      expect(p.currency, 'EGP');
    });

    test('days stay between 1 and 30', () {
      final p = make();
      for (var i = 0; i < 10; i++) {
        p.changeDays(-1);
      }
      expect(p.days, 1);
      expect(p.canRemoveDay, isFalse);
      p.changeDays(100);
      expect(p.days, CreateTripProvider.maxDays);
    });

    test('specific places makes it a 2-step wizard without a budget', () {
      final p = make()..setName('Trip');
      p.setInterestMode(InterestMode.specificPlaces);
      expect(p.totalSteps, 2);
      p.next();
      expect(p.isLastStep, isTrue);
      expect(p.canContinue, isFalse); // no places picked yet
    });

    test('budget converts to EGP and splits per day', () async {
      final p = make()..setName('Trip');
      await p.loadRates();
      p.setAmount(1000);
      expect(p.budgetEgp, 50000);
      expect(p.budgetPerDayEgp, 10000);
      final request = p.buildRequest();
      expect(request.budgetEgp, 50000);
      expect(request.budgetCurrency, 'USD');
      p.setBudgetMode(setBudget: false);
      expect(p.buildRequest().hasBudget, isFalse);
    });
  });

  testWidgets('My trips shows the active trip, other trips and Memories', (
    tester,
  ) async {
    await tester.pumpWidget(_app(RoutesManager.myTrips));
    await _settle(tester);

    expect(find.text(AppStrings.myTrips), findsOneWidget);
    expect(find.text('Cairo & Luxor Highlights'), findsOneWidget);
    expect(find.text(AppStrings.dayOfDays(2, 5)), findsOneWidget);
    expect(find.text(AppStrings.placesVisited(5, 12)), findsOneWidget);
    expect(find.text('EGP 50,000'), findsOneWidget);
    expect(find.text('+EGP 500'), findsOneWidget);
    expect(find.text(AppStrings.openTrip), findsOneWidget);
    expect(find.text(AppStrings.planNewTrip), findsOneWidget);
    expect(find.text(AppStrings.otherTrips), findsOneWidget);
    expect(find.text('Islamic Cairo Weekend'), findsOneWidget);
    expect(find.text(AppStrings.tripUpcoming), findsOneWidget);
    expect(find.text(AppStrings.memoriesCount(18)), findsOneWidget);
    expect(find.text(AppStrings.memories), findsOneWidget);
  });

  testWidgets('My trips shows Try again when loading fails', (tester) async {
    await tester.pumpWidget(
      _app(
        RoutesManager.myTrips,
        tripsRepo: MockTripsRepository(
          delay: Duration.zero,
          failNextRequests: 1,
        ),
      ),
    );
    await _settle(tester);
    expect(find.text(AppStrings.tryAgain), findsOneWidget);

    await _tapButton(tester, AppStrings.tryAgain);
    expect(find.text('Cairo & Luxor Highlights'), findsOneWidget);
  });

  testWidgets('Wizard: details → categories → budget → building trip', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        RoutesManager.createTrip,
        tripsRepo: MockTripsRepository(
          delay: Duration.zero,
          stepDelay: const Duration(milliseconds: 500),
        ),
      ),
    );
    await _settle(tester);

    // Step 1
    expect(
      find.text(AppStrings.wizardStep(1, 3, AppStrings.stepTripDetails)),
      findsOneWidget,
    );
    expect(find.text(AppStrings.ticketTourist), findsOneWidget);
    await _tapButton(tester, AppStrings.continueLabel);
    expect(find.text(AppStrings.tripNameError), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Cairo & Luxor');
    await tester.tap(find.text(AppStrings.egyptian));
    await _settle(tester);
    expect(find.text(AppStrings.ticketEgyptianAdult), findsOneWidget);
    await tester.tap(find.text(AppStrings.foreign));
    await _settle(tester);
    await _tapButton(tester, AppStrings.continueLabel);

    // Step 2: categories mode, nothing picked yet → can't continue
    expect(
      find.text(AppStrings.wizardStep(2, 3, AppStrings.stepInterests)),
      findsOneWidget,
    );
    await _tapButton(tester, 'Pharaonic');
    await _tapButton(tester, 'Temples');
    expect(find.text(AppStrings.selectedCount(2)), findsOneWidget);
    await _tapButton(tester, AppStrings.continueLabel);

    // Step 3: budget
    expect(
      find.text(AppStrings.wizardStep(3, 3, AppStrings.stepBudget)),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField).last, '1000');
    await _settle(tester);
    expect(find.text('1,000'), findsOneWidget);
    expect(find.text('EGP 50,000'), findsOneWidget);
    expect(find.text(AppStrings.perDay('EGP 10,000')), findsOneWidget);
    expect(find.text(AppStrings.exchangeRate('USD', '50.00')), findsOneWidget);

    // Back goes to the previous step, not out of the wizard.
    await tester.binding.handlePopRoute(); // system back
    await _settle(tester);
    expect(find.text(AppStrings.whatToSee), findsOneWidget);
    await _tapButton(tester, AppStrings.continueLabel);

    // Generate → building screen → plan review
    final generate = find.text(AppStrings.generateMyPlan);
    await tester.ensureVisible(generate);
    await tester.tap(generate);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(AppStrings.buildingTrip), findsOneWidget);
    expect(
      find.text(AppStrings.pickedPlacesFor(12, 'Pharaonic & Temples')),
      findsOneWidget,
    );
    expect(find.text(AppStrings.findingPrices), findsOneWidget);
    expect(find.text(AppStrings.checkingBudget), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2000));
    await _settle(tester);
    expect(find.text('Plan review'), findsOneWidget);
  });

  testWidgets('Specific places: search, pick, then Generate my plan', (
    tester,
  ) async {
    await tester.pumpWidget(_app(RoutesManager.createTrip));
    await _settle(tester);

    await tester.enterText(find.byType(TextField).first, 'Weekend');
    await _tapButton(tester, AppStrings.continueLabel);
    await _tapButton(tester, AppStrings.specificPlaces);

    expect(
      find.text(AppStrings.wizardStep(2, 2, AppStrings.stepPickPlaces)),
      findsOneWidget,
    );
    expect(find.text(AppStrings.noBudgetStepNote), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Karnak');
    await tester.pump(CreateTripProvider.searchDebounce);
    await _settle(tester);
    await _tapButton(tester, 'Karnak Temple');
    expect(find.text(AppStrings.placesSelected(1)), findsOneWidget);
    expect(find.text(AppStrings.generateMyPlan), findsOneWidget);
  });
}
