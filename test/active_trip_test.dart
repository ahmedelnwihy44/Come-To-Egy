import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/models/load_state.dart';
import 'package:come_to_egy/core/resources/dimens.dart';
import 'package:come_to_egy/core/resources/images.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/core/widgets/app_icon.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/models/active_trip.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/presentation/smart_trip_navigation.dart';
import 'package:come_to_egy/providers/active_trip_provider.dart';
import 'package:come_to_egy/providers/my_trips_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'helpers/fake_photo_picker.dart';

const _tripId = 'trip_cairo_luxor';

/// Day 2 of the trip: Fri 13 Mar 2026, so day 1 is Thu 12 Mar (Figma).
final _day2 = DateTime(2026, 3, 13, 10);

MockTripsRepository _repo(DateTime Function() clock, {int fail = 0}) =>
    MockTripsRepository(
      delay: Duration.zero,
      stepDelay: Duration.zero,
      failNextRequests: fail,
      clock: clock,
    );

Widget _app(MockTripsRepository repo, {FakePhotoPicker? picker}) =>
    MultiProvider(
      providers: [
        Provider<TripsRepository>.value(value: repo),
        Provider<PlacesRepository>.value(
          value: MockPlacesRepository(delay: Duration.zero),
        ),
        Provider<PhotoPicker>.value(value: picker ?? FakePhotoPicker()),
        ChangeNotifierProvider(create: (_) => MyTripsProvider(repo)),
      ],
      child: MaterialApp(
        theme: ThemeManager.light,
        onGenerateInitialRoutes: (_) => [
          RoutesManager.onGenerateRoute(
            const RouteSettings(
              name: RoutesManager.activeTrip,
              arguments: TripArgs(_tripId),
            ),
          ),
        ],
        onGenerateRoute: RoutesManager.onGenerateRoute,
      ),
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

/// The small pencils on visited places (not the Edit trip button).
final _editPencils = find.byWidgetPredicate(
  (w) =>
      w is AppIcon && w.asset == AppIcons.pencil && w.size == AppSizes.iconSm,
);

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

  group('ActiveTrip', () {
    test('budget, fund and days on day 2', () async {
      final trip = await _repo(() => _day2).getActiveTrip(_tripId);
      expect(trip.todayIndex, 1);
      expect(trip.currentDayNumber, 2);
      expect(trip.timingOf(0), DayTiming.past);
      expect(trip.timingOf(1), DayTiming.today);
      expect(trip.timingOf(2), DayTiming.future);
      expect(trip.canMark(1), isTrue);
      expect(trip.canMark(2), isFalse);
      expect(trip.spentEgp, 9600);
      expect(trip.leftEgp, 40400);
      expect(trip.fundEgp, 550);
      expect(trip.isOverBudget, isFalse);
      expect(trip.placeCount, 14);
      expect(trip.visitedCount, 4);
      expect(trip.days[0].plannedEgp, 10000);
      expect(trip.days[0].paidEgp, 9500);
      expect(trip.days[1].plannedEgp, 1000);
      expect(trip.overduePlaces, isEmpty);
      expect(trip.moveTargets, [1, 2, 3, 4]);
    });

    test('paying more puts the trip over budget', () async {
      final trip = (await _repo(() => _day2).getActiveTrip(_tripId))
          .withPaid('pyramids_of_giza', 2200)
          .withPaid('grand_egyptian_museum', 1700)
          .withPaid('nile_dinner_cruise', 6600);
      expect(trip.days[0].paidEgp, 10500);
      // −500 on day 1, +50 on day 2.
      expect(trip.fundEgp, -450);
      expect(trip.isOverBudget, isTrue);
    });

    test('skip lowers the budget and fills the fund; move keeps it', () async {
      final trip = (await _repo(() => _day2).getActiveTrip(
        _tripId,
      )).withSkipped('citadel_of_saladin').withMoved('al_muizz_street', 2);
      expect(trip.fundEgp, 550 + 550);
      expect(trip.currentBudgetEgp, 49450);
      expect(trip.days[1].shownPlaces.map((p) => p.name), [
        'The Hanging Church',
      ]);
      expect(trip.days[2].plannedEgp, 1850 + 300);
      expect(trip.days[2].places.last.isPending, isTrue);
    });
  });

  group('ActiveTripProvider', () {
    test('mark, edit and undo a visit', () async {
      final repo = _repo(() => _day2);
      final provider = ActiveTripProvider(repo, _tripId);
      await provider.load();
      expect(provider.state, LoadState.loaded);
      expect(provider.selectedDay, 1);

      expect(await provider.markVisited('citadel_of_saladin', 500), isTrue);
      expect(provider.trip!.fundEgp, 600);
      expect(provider.changed, isTrue);
      expect(await provider.markVisited('citadel_of_saladin', 700), isTrue);
      expect(provider.trip!.fundEgp, 400);
      expect(await provider.undoVisit('citadel_of_saladin'), isTrue);
      expect(provider.trip!.fundEgp, 550);

      // Saved on the backend: My trips sees it.
      final trips = await repo.getTrips();
      expect(trips.first.visitedCount, 4);
      expect(trips.first.spentEgp, 9600);
    });

    test('a failed save is undone', () async {
      final repo = _repo(() => _day2);
      final provider = ActiveTripProvider(repo, _tripId);
      await provider.load();
      repo.failNextRequests = 1;
      expect(await provider.markVisited('citadel_of_saladin', 500), isFalse);
      expect(provider.trip!.placeOf('citadel_of_saladin')!.isPending, isTrue);
      expect(provider.trip!.fundEgp, 550);
    });

    test('places left on a past day are overdue', () async {
      var now = _day2;
      final repo = _repo(() => now);
      await repo.getActiveTrip(_tripId);
      now = DateTime(2026, 3, 14, 0, 5);
      final provider = ActiveTripProvider(repo, _tripId);
      await provider.load();
      expect(provider.selectedDay, 2);
      expect(provider.trip!.overduePlaces.map((p) => p.name), [
        'Citadel of Saladin',
        'Al-Muizz Street',
      ]);
      await provider.skip('citadel_of_saladin');
      await provider.move('al_muizz_street', 2);
      expect(provider.trip!.overduePlaces, isEmpty);
      expect(provider.trip!.currentBudgetEgp, 49450);
    });
  });

  testWidgets('Active trip: today, past and future days', (tester) async {
    await tester.pumpWidget(_app(_repo(() => _day2)));
    await _settle(tester);

    expect(find.text('Cairo & Luxor Highlights'), findsOneWidget);
    expect(find.text('EGP 50,000'), findsOneWidget);
    expect(find.text(AppStrings.onTrack), findsOneWidget);
    expect(find.text('+EGP 550'), findsOneWidget);
    expect(find.text(AppStrings.dayXofY(2, 5)), findsOneWidget);
    expect(find.text(AppStrings.todayTab(2)), findsOneWidget);
    expect(find.text(AppStrings.todayTitle(2, 'Fri 13 Mar')), findsOneWidget);
    expect(find.text('Old Cairo · 1 of 3 places visited'), findsOneWidget);
    expect(find.text(AppStrings.toFund('50')), findsOneWidget);
    expect(find.text(AppStrings.pending), findsNWidgets(2));
    expect(find.text(AppStrings.midnightRule), findsOneWidget);

    // Entering an amount marks Citadel of Saladin visited.
    final field = find.widgetWithText(TextField, AppStrings.enterAmount).first;
    await tester.ensureVisible(field);
    await tester.enterText(field, '500');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await _settle(tester);
    expect(find.text(AppStrings.pending), findsOneWidget);
    expect(find.text(AppStrings.toFund('50')), findsNWidgets(2));
    expect(find.text('+EGP 600'), findsOneWidget);
    expect(find.text('Old Cairo · 2 of 3 places visited'), findsOneWidget);

    // A future day is locked.
    await _tap(tester, find.text(AppStrings.dayTab(3)));
    expect(find.text(AppStrings.dayTitle(3, 'Sat 14 Mar')), findsOneWidget);
    expect(find.text(AppStrings.lockedDayNote('Sat 14 Mar')), findsOneWidget);
    expect(find.text(AppStrings.lockedUntil('Sat 14 Mar')), findsNWidgets(3));
    expect(find.text(AppStrings.upcoming), findsNWidgets(3));
    expect(find.text(AppStrings.getDirections), findsNothing);

    // A past day shows what was paid.
    await _tap(tester, find.text(AppStrings.dayTab(1)));
    expect(find.text('Giza · 3 of 3 places visited'), findsOneWidget);
    expect(find.text('EGP 9,500'), findsOneWidget);
    expect(find.text(AppStrings.toFund('200')), findsNWidgets(2));
    expect(find.text(AppStrings.toFund('100')), findsOneWidget);
    expect(find.text(AppStrings.markRule), findsOneWidget);
  });

  testWidgets('Active trip: edit an amount, go over budget, undo', (
    tester,
  ) async {
    await tester.pumpWidget(_app(_repo(() => _day2)));
    await _settle(tester);
    await _tap(tester, find.text(AppStrings.dayTab(1)));

    // Pyramids of Giza: paid 2,700 instead of 2,000.
    await _tap(tester, _editPencils.first);
    expect(
      find.text(AppStrings.visitedOn('Thu 12 Mar', 'EGP 2,200')),
      findsOneWidget,
    );
    expect(find.text(AppStrings.paidLessNote('EGP 200')), findsOneWidget);
    final amount = find.descendant(
      of: find.byType(BottomSheet),
      matching: find.byType(TextField),
    );
    await tester.enterText(amount, '2700');
    await tester.pump();
    expect(find.text(AppStrings.paidMoreNote('EGP 500')), findsOneWidget);
    await _tap(tester, find.text(AppStrings.saveAmount));

    expect(find.text(AppStrings.overPlan('500')), findsOneWidget);
    expect(find.text(AppStrings.overBudget), findsOneWidget);
    expect(find.text('−EGP 150'), findsOneWidget);
    expect(find.text(AppStrings.fundOverBody), findsOneWidget);
    expect(find.text(AppStrings.overPlanNote('EGP 150')), findsOneWidget);

    // Undo visit: Pyramids of Giza is pending again.
    await _tap(tester, _editPencils.first);
    await _tap(tester, find.text(AppStrings.undoVisit));
    expect(find.text(AppStrings.pending), findsOneWidget);
    expect(find.text('Giza · 2 of 3 places visited'), findsOneWidget);
    expect(find.text('+EGP 350'), findsOneWidget);
  });

  testWidgets('Active trip: midnight prompt skips and moves places', (
    tester,
  ) async {
    var now = _day2;
    final repo = _repo(() => now);
    await tester.runAsync(() => repo.getActiveTrip(_tripId));
    now = DateTime(2026, 3, 14, 0, 5);

    await tester.pumpWidget(_app(repo));
    await _settle(tester);

    // Citadel of Saladin: Skip it (selected by default).
    expect(find.text(AppStrings.dayIsOver(2)), findsOneWidget);
    expect(find.text(AppStrings.placeXofY(1, 2)), findsOneWidget);
    expect(
      find.text(AppStrings.skipItBody('EGP 550', 'EGP 49,450')),
      findsOneWidget,
    );
    await _tap(tester, find.text(AppStrings.confirm));

    // Al-Muizz Street: Move to another day → Day 3 (today).
    expect(find.text(AppStrings.placeXofY(2, 2)), findsOneWidget);
    await _tap(tester, find.text(AppStrings.moveToAnotherDay));
    await _tap(tester, find.text(AppStrings.confirm));
    expect(find.text(AppStrings.movePlaceTitle('Al-Muizz Street')), findsOne);
    expect(find.text(AppStrings.totalStays('EGP 49,450')), findsOneWidget);
    await _tap(tester, find.text(AppStrings.moveToDay(3)));

    expect(find.text(AppStrings.dayIsOver(2)), findsNothing);
    expect(find.text('EGP 49,450'), findsOneWidget);
    expect(find.text(AppStrings.todayTitle(3, 'Sat 14 Mar')), findsOneWidget);
    expect(find.text('Al-Muizz Street'), findsOneWidget);
    expect(find.text('Luxor · 0 of 4 places visited'), findsOneWidget);
  });
}
