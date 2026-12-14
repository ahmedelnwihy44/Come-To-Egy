import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/utils/formatters.dart';
import 'package:come_to_egy/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/models/create_trip_request.dart';
import 'package:come_to_egy/features/smart_trip/data/models/trip_plan.dart';
import 'package:come_to_egy/features/smart_trip/data/models/ticket_category.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/presentation/smart_trip_navigation.dart';
import 'package:come_to_egy/providers/auth_provider.dart';
import 'package:come_to_egy/providers/create_trip_provider.dart';
import 'package:come_to_egy/providers/main_nav_provider.dart';
import 'package:come_to_egy/providers/my_trips_provider.dart';
import 'package:come_to_egy/providers/notifications_provider.dart';
import 'package:come_to_egy/providers/plan_review_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

Widget _app(
  String initialRoute, {
  MockTripsRepository? tripsRepo,
  Object? arguments,
}) {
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
        RoutesManager.onGenerateRoute(
          RouteSettings(name: initialRoute, arguments: arguments),
        ),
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
    expect(find.text(AppStrings.yourPlan), findsOneWidget);
    expect(find.text(AppStrings.withinBudget), findsOneWidget);
    expect(find.text('EGP 46,850'), findsOneWidget);
    expect(find.text(AppStrings.leftInBudget('EGP 3,150')), findsOneWidget);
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

  group('PlanReviewProvider', () {
    test('over budget: replace, remove + undo, manual price', () async {
      final repo = _fastRepo(fitToBudget: false);
      final provider = PlanReviewProvider(repo, await _makePlan(repo, 40000));
      await provider.load();
      var plan = provider.plan!;

      expect(plan.placeCount, 12);
      expect(plan.expectedCostEgp, 46850);
      expect(plan.unpricedCount, 1);
      expect(plan.budgetStatus, PlanBudgetStatus.over);
      expect(plan.mostExpensive!.name, 'Abu Simbel Day Trip');
      expect(provider.day!.totalEgp, 10000);
      expect(provider.nextDay!.dayNumber, 2);

      // Replace Nile Dinner Cruise (6,100) with the first AI suggestion.
      final cruise = plan.days[0].places[3];
      final options = await repo.getReplacementSuggestions(plan.id, cruise.id);
      expect(options.map((o) => o.name), [
        'Felucca Sunset Ride',
        'Al-Muizz Street Evening Walk',
        'Citadel of Saladin',
      ]);
      provider.replacePlace(cruise.id, options.first);
      plan = provider.plan!;
      expect(plan.days[0].places[3].name, 'Felucca Sunset Ride');
      expect(plan.days[0].places[3].startMinutes, cruise.startMinutes);
      expect(plan.expectedCostEgp, 46850 - 6100 + 900);

      // Remove the most expensive place, then undo.
      final top = plan.mostExpensive!;
      final removed = provider.removePlace(top.id)!;
      expect(provider.plan!.expectedCostEgp, 41650 - 17750);
      expect(provider.plan!.budgetStatus, PlanBudgetStatus.within);
      provider.undoRemove(removed);
      expect(provider.plan!.expectedCostEgp, 41650);

      // A manual price counts in the cost; clearing it removes it again.
      final sphinx = provider.plan!.days[0].places[1];
      expect(sphinx.isUnavailable, isTrue);
      provider.setManualPrice(sphinx.id, 540);
      expect(provider.plan!.unpricedCount, 0);
      expect(provider.plan!.expectedCostEgp, 41650 + 540);
      provider.setManualPrice(sphinx.id, null);
      expect(provider.plan!.unpricedCount, 1);
    });

    test('the planner fits the plan to the budget', () async {
      final repo = _fastRepo();
      final provider = PlanReviewProvider(repo, await _makePlan(repo, 40000));
      await provider.load();
      final plan = provider.plan!;

      // Abu Simbel (17,750) is swapped for the next cheaper Aswan place.
      expect(plan.budgetStatus, PlanBudgetStatus.within);
      expect(plan.expectedCostEgp, 46850 - 17750 + 550);
      expect(plan.placeCount, 12);
      expect(plan.days[4].places.single.name, 'Philae Temple');
      expect(plan.days[4].places.single.startMinutes, 540);

      // A budget that already covers the plan changes nothing.
      final roomy = PlanReviewProvider(repo, await _makePlan(repo, 50000));
      await roomy.load();
      expect(roomy.plan!.expectedCostEgp, 46850);
      expect(
        roomy.plan!.places.map((p) => p.name),
        contains('Abu Simbel Day Trip'),
      );
    });

    test('a budget too small for any plan stays over budget', () async {
      final repo = _fastRepo();
      final provider = PlanReviewProvider(repo, await _makePlan(repo, 1000));
      await provider.load();
      final plan = provider.plan!;
      expect(plan.budgetStatus, PlanBudgetStatus.over);
      expect(plan.expectedCostEgp, lessThan(46850));
      expect(plan.days.every((d) => d.places.isNotEmpty), isTrue);
    });

    test('open budget is not changed', () async {
      final repo = _fastRepo();
      final provider = PlanReviewProvider(repo, await _makePlan(repo, null));
      await provider.load();
      expect(provider.plan!.budgetStatus, PlanBudgetStatus.openBudget);
      expect(provider.plan!.expectedCostEgp, 46850);
    });

    test('specific places: no budget, places spread over the days', () async {
      final repo = _fastRepo();
      final id = await _makePlan(
        repo,
        null,
        mode: InterestMode.specificPlaces,
        days: 2,
        placeIds: const [
          'pyramids_of_giza',
          'grand_egyptian_museum',
          'karnak_temple',
          'valley_of_the_kings',
        ],
      );
      final provider = PlanReviewProvider(repo, id);
      await provider.load();
      final plan = provider.plan!;
      expect(plan.budgetStatus, PlanBudgetStatus.noBudget);
      expect(plan.days.map((d) => d.places.length), [2, 2]);
      expect(plan.days[1].city, 'Luxor');
      expect(plan.expectedCostEgp, 2200 + 1700 + 600 + 750);
    });

    test('save adds an upcoming trip to My trips', () async {
      final repo = _fastRepo();
      final provider = PlanReviewProvider(repo, await _makePlan(repo, 50000));
      await provider.load();
      final tripId = await provider.save();
      final trips = await repo.getTrips();
      expect(trips.any((t) => t.id == tripId), isTrue);
    });
  });

  testWidgets('Plan review over budget: replace a place from the sheet', (
    tester,
  ) async {
    final repo = _fastRepo(fitToBudget: false);
    final id = (await tester.runAsync(() => _makePlan(repo, 40000)))!;
    await tester.pumpWidget(
      _app(
        RoutesManager.planReview,
        tripsRepo: repo,
        arguments: PlanReviewArgs(id),
      ),
    );
    await _settle(tester);

    expect(find.text(AppStrings.overBudget), findsOneWidget);
    expect(find.text(AppStrings.overYourBudget('EGP 6,850')), findsOneWidget);
    expect(find.text(AppStrings.lowerTheCost), findsOneWidget);
    expect(find.text(AppStrings.unpricedNote(1, hasBudget: true)), findsOne);
    expect(find.text('Day 1 · Thu 12 Mar'), findsOneWidget);
    expect(find.text(AppStrings.savePlanAnyway), findsOneWidget);

    // Replace on the Nile Dinner Cruise row (4th Replace action).
    final replace = find.text(AppStrings.replace).at(3);
    await tester.ensureVisible(replace);
    await tester.tap(replace);
    await _settle(tester);
    expect(
      find.text(AppStrings.replacePlaceTitle('Nile Dinner Cruise')),
      findsOneWidget,
    );
    expect(find.text(AppStrings.saves('EGP 5,200')), findsOneWidget);

    await tester.tap(find.text('Felucca Sunset Ride'));
    await _settle(tester);
    expect(
      find.text(AppStrings.newCostOver('EGP 41,650', 'EGP 1,650')),
      findsOneWidget,
    );

    // Search replaces the suggestions with results.
    await tester.enterText(
      find.widgetWithText(TextField, AppStrings.searchAnyPlaceHint),
      'Khan el',
    );
    await tester.pump(const Duration(milliseconds: 300));
    await _settle(tester);
    expect(find.text(AppStrings.resultsFor(2, 'Khan el')), findsOneWidget);
    await tester.tap(find.text('Khan el-Khalili Bazaar'));
    await _settle(tester);

    final confirm = find.descendant(
      of: find.byType(BottomSheet),
      matching: find.text(AppStrings.replace),
    );
    await tester.tap(confirm);
    await _settle(tester);
    expect(find.text('Khan el-Khalili Bazaar'), findsOneWidget);
    expect(find.text('Nile Dinner Cruise'), findsNothing);
    expect(find.text(AppStrings.featureFreeEntry), findsOneWidget);
  });

  testWidgets('Plan review: remove with Undo, then save the plan', (
    tester,
  ) async {
    final repo = _fastRepo();
    final id = (await tester.runAsync(() => _makePlan(repo, 50000)))!;
    await tester.pumpWidget(
      _app(
        RoutesManager.planReview,
        tripsRepo: repo,
        arguments: PlanReviewArgs(id),
      ),
    );
    await _settle(tester);
    expect(find.text(AppStrings.withinBudget), findsOneWidget);
    expect(find.text(AppStrings.lowerTheCost), findsNothing);

    // Remove the Pyramids, then Undo.
    final remove = find.text(AppStrings.remove).first;
    await tester.ensureVisible(remove);
    await tester.tap(remove);
    await _settle(tester);
    expect(find.text('Pyramids of Giza'), findsNothing);
    expect(
      find.text(AppStrings.placeRemoved('Pyramids of Giza')),
      findsOneWidget,
    );
    await tester.tap(find.text(AppStrings.undo));
    await _settle(tester);
    expect(find.text('Pyramids of Giza'), findsOneWidget);

    // The collapsed next day opens that day.
    final nextDay = find.text('Day 2 · Fri 13 Mar');
    await tester.ensureVisible(nextDay);
    await tester.tap(nextDay);
    await _settle(tester);
    expect(find.text('Coptic Museum'), findsOneWidget);

    await _tapButton(tester, AppStrings.savePlan);
    final trips = (await tester.runAsync(repo.getTrips))!;
    expect(trips.any((t) => t.id == 'trip_$id'), isTrue);
  });
}

/// [fitToBudget] false keeps plans over the budget (the fallback state).
MockTripsRepository _fastRepo({bool fitToBudget = true}) => MockTripsRepository(
  delay: Duration.zero,
  stepDelay: Duration.zero,
  fitPlansToBudget: fitToBudget,
);

/// Runs the mock AI planner and returns the new plan id.
Future<String> _makePlan(
  MockTripsRepository repo,
  int? budgetEgp, {
  InterestMode mode = InterestMode.categories,
  int days = 5,
  List<String> placeIds = const [],
}) async {
  final updates = await repo
      .generatePlan(
        CreateTripRequest(
          name: 'Cairo & Luxor Highlights',
          startDate: DateTime(2026, 3, 12),
          days: days,
          ticketCategory: TicketCategory.tourist,
          interestMode: mode,
          categoryIds: mode == InterestMode.categories
              ? const ['pharaonic']
              : const [],
          placeIds: placeIds,
          budgetEgp: budgetEgp,
        ),
      )
      .toList();
  return updates.last.planId!;
}
