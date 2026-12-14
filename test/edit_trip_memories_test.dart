import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/models/load_state.dart';
import 'package:come_to_egy/core/resources/images.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/core/widgets/app_top_bar.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/models/active_trip.dart';
import 'package:come_to_egy/features/smart_trip/data/models/ticket_category.dart';
import 'package:come_to_egy/features/smart_trip/data/models/trip_model.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/presentation/screens/trip_folder_screen.dart';
import 'package:come_to_egy/features/smart_trip/presentation/smart_trip_navigation.dart';
import 'package:come_to_egy/features/smart_trip/presentation/widgets/edit_trip_widgets.dart';
import 'package:come_to_egy/providers/edit_trip_provider.dart';
import 'package:come_to_egy/providers/memories_provider.dart';
import 'package:come_to_egy/providers/my_trips_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'helpers/fake_photo_picker.dart';

const _cairoLuxor = 'trip_cairo_luxor';
const _islamicCairo = 'trip_islamic_cairo';
const _aswan = 'trip_aswan';

/// Day 2 of Cairo & Luxor Highlights: Fri 13 Mar 2026 (Figma).
final _day2 = DateTime(2026, 3, 13, 10);

MockTripsRepository _repo({DateTime Function()? clock}) => MockTripsRepository(
  delay: Duration.zero,
  stepDelay: Duration.zero,
  clock: clock ?? () => _day2,
);

final _places = MockPlacesRepository(delay: Duration.zero);

Widget _app(
  MockTripsRepository repo,
  String route, {
  Object? arguments,
  PhotoPicker? picker,
}) => MultiProvider(
  providers: [
    Provider<TripsRepository>.value(value: repo),
    Provider<PlacesRepository>.value(value: _places),
    Provider<PhotoPicker>.value(value: picker ?? FakePhotoPicker()),
    ChangeNotifierProvider(create: (_) => MyTripsProvider(repo)),
  ],
  child: MaterialApp(
    theme: ThemeManager.light,
    onGenerateInitialRoutes: (_) => [
      RoutesManager.onGenerateRoute(
        RouteSettings(name: route, arguments: arguments),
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

TripChanges _changesOf(
  ActiveTrip t, {
  int? budgetEgp,
  int? dayCount,
  int? reduceDay,
  DateTime? startDate,
  String? name,
}) => TripChanges(
  name: name ?? t.name,
  startDate: startDate,
  dayCount: dayCount ?? t.dayCount,
  ticketCategory: t.ticketCategory,
  categoryIds: t.categoryIds,
  budgetCurrency: 'EGP',
  budgetAmount: budgetEgp ?? t.budgetEgp,
  budgetEgp: budgetEgp ?? t.budgetEgp,
  reduceDayNumber: reduceDay,
);

/// Photos in the open trip folder.
int _folderPhotos(WidgetTester tester) => Provider.of<TripFolderProvider>(
  tester.element(find.byType(TripFolderScreen)),
  listen: false,
).memories!.photoCount;

final _editTripButton = find.byWidgetPredicate(
  (w) => w is AppIconButton && w.icon == AppIcons.pencil,
);

final _budgetField = find.descendant(
  of: find.byType(EditBudgetRow),
  matching: find.byType(TextField),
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

  group('Edit trip (mock backend)', () {
    test('raising the budget adds the extra to the Fund', () async {
      final repo = _repo();
      final trip = await repo.getActiveTrip(_cairoLuxor);
      final updated = await repo.updateTrip(
        _cairoLuxor,
        _changesOf(trip, budgetEgp: 60000),
      );
      expect(updated.budgetEgp, 60000);
      expect(updated.extraFundEgp, 10000);
      expect(updated.fundEgp, 10550);
      expect(updated.leftEgp, 50400);
      expect(updated.isOverBudget, isFalse);
    });

    test('lowering takes from added budget first, then from a day', () async {
      final repo = _repo();
      var trip = await repo.getActiveTrip(_cairoLuxor);
      trip = await repo.updateTrip(
        _cairoLuxor,
        _changesOf(trip, budgetEgp: 60000),
      );
      trip = await repo.updateTrip(
        _cairoLuxor,
        _changesOf(trip, budgetEgp: 55000),
      );
      expect(trip.extraFundEgp, 5000);
      expect(trip.days[3].plannedEgp, 8040);

      // 55,000 → 47,500: 5,000 from the Fund, 2,500 off Day 4.
      trip = await repo.updateTrip(
        _cairoLuxor,
        _changesOf(trip, budgetEgp: 47500, reduceDay: 4),
      );
      expect(trip.budgetEgp, 47500);
      expect(trip.extraFundEgp, 0);
      expect(trip.fundEgp, 550);
      expect(trip.days[3].plannedEgp, lessThanOrEqualTo(8040 - 2500));
      expect(
        trip.days[3].places.map((p) => p.name),
        isNot(contains('Luxor Hot Air Balloon')),
      );
      // Days that happened stay as they were.
      expect(trip.days[0].paidEgp, 9500);
      expect(trip.spentEgp, 9600);
    });

    test('rejects a budget below the spent amount or with no day', () async {
      final repo = _repo();
      final trip = await repo.getActiveTrip(_cairoLuxor);
      expect(
        () => repo.updateTrip(_cairoLuxor, _changesOf(trip, budgetEgp: 9000)),
        throwsA(isA<TripsException>()),
      );
      expect(
        () => repo.updateTrip(_cairoLuxor, _changesOf(trip, budgetEgp: 47500)),
        throwsA(isA<TripsException>()),
      );
      // Today (day 2) can't be removed.
      expect(
        () => repo.updateTrip(_cairoLuxor, _changesOf(trip, dayCount: 1)),
        throwsA(isA<TripsException>()),
      );
    });

    test('adds and removes upcoming days', () async {
      final repo = _repo();
      final trip = await repo.getActiveTrip(_cairoLuxor);
      final longer = await repo.updateTrip(
        _cairoLuxor,
        _changesOf(trip, dayCount: 6),
      );
      expect(longer.dayCount, 6);
      expect(longer.days[5].date, DateTime(2026, 3, 17));
      expect(longer.days[5].places, isNotEmpty);
      final ids = longer.days.expand((d) => d.places).map((p) => p.placeId);
      expect(ids.toSet().length, ids.length);

      final shorter = await repo.updateTrip(
        _cairoLuxor,
        _changesOf(longer, dayCount: 2),
      );
      expect(shorter.dayCount, 2);
      expect(shorter.placeCount, 6);
    });

    test('an upcoming trip can move its start date', () async {
      final repo = _repo();
      final trip = await repo.getActiveTrip(_islamicCairo);
      expect(trip.canChangeStartDate, isTrue);
      expect(trip.editableDayIndexes, [0, 1]);
      final moved = await repo.updateTrip(
        _islamicCairo,
        _changesOf(trip, startDate: DateTime(2026, 5, 1)),
      );
      expect(moved.days.map((d) => d.date), [
        DateTime(2026, 5, 1),
        DateTime(2026, 5, 2),
      ]);
    });

    test('a finished trip only changes its name', () async {
      final repo = _repo();
      final trip = await repo.getActiveTrip(_aswan);
      expect(trip.isFinished, isTrue);
      final updated = await repo.updateTrip(
        _aswan,
        _changesOf(trip, name: '  Aswan 2026 ', budgetEgp: 30000),
      );
      expect(updated.name, 'Aswan 2026');
      expect(updated.budgetEgp, 20000);
      final trips = await repo.getTrips();
      expect(trips.last.name, 'Aswan 2026');
    });
  });

  group('EditTripProvider', () {
    Future<EditTripProvider> load() async {
      final provider = EditTripProvider(_repo(), _places, _cairoLuxor);
      await provider.load();
      return provider;
    }

    test('starts from the trip settings', () async {
      final p = await load();
      expect(p.state, LoadState.loaded);
      expect(p.name, 'Cairo & Luxor Highlights');
      expect(p.days, 5);
      expect(p.currency, 'USD');
      expect(p.amount, 1000);
      expect(p.ticketCategory, TicketCategory.tourist);
      expect(p.interestNames, ['Pharaonic', 'Temples', 'Museums']);
      expect(p.hasChanges, isFalse);
      expect(p.canSave, isFalse);
      // Day 2 is today, so the trip can't go below 2 days.
      p.changeDays(-1);
      p.changeDays(-1);
      p.changeDays(-1);
      expect(p.days, 2);
      expect(p.canRemoveDay, isFalse);
    });

    test('works out what the new budget does', () async {
      final p = await load();
      p.setAmount(1200);
      expect(p.budgetChange, BudgetChange.raise);
      expect(p.budgetDeltaEgp, 10000);
      expect(p.budgetDeltaAmount, 200);
      expect(p.canSave, isTrue);

      p.setAmount(950);
      expect(p.budgetChange, BudgetChange.lowerDay);
      expect(p.dayCutEgp, 2500);
      // Day 3 costs EGP 1,850, too little to take 2,500 off.
      expect(p.reduceOptions, [3, 4]);

      p.setAmount(100);
      expect(p.budgetChange, BudgetChange.belowSpent);
      expect(p.canSave, isFalse);

      p.setAmount(500);
      expect(p.budgetChange, BudgetChange.tooBig);
      expect(p.maxCutEgp, 18300);
      expect(p.canSave, isFalse);

      p.setAmount(null);
      expect(p.budgetChange, BudgetChange.open);
    });

    test('saves a lower budget on the chosen day', () async {
      final p = await load();
      p.setAmount(950);
      expect(await p.save(), isFalse, reason: 'needs a day');
      expect(await p.save(reduceDayIndex: 3), isTrue);
      expect(p.trip!.budgetEgp, 47500);
      expect(p.trip!.budgetAmount, 950);
      expect(p.trip!.days[3].plannedEgp, lessThanOrEqualTo(5540));
    });
  });

  group('Memories (mock backend)', () {
    test('folders: active, past, then upcoming', () async {
      final overview = await _repo().getMemories();
      expect(overview.discoveriesCount, 7);
      expect(overview.folders.map((f) => f.name), [
        'Cairo & Luxor Highlights',
        'Aswan & Abu Simbel',
        'Islamic Cairo Weekend',
      ]);
      final cairo = overview.folders.first;
      expect(cairo.status, TripStatus.active);
      expect((cairo.photoCount, cairo.placeCount), (9, 4));
      expect(cairo.coverUrl, AppImages.placePyramids);
      final aswan = overview.folders[1];
      expect((aswan.photoCount, aswan.placeCount), (18, 6));
      expect(overview.folders.last.photoCount, 0);
      expect(overview.folders.last.coverUrl, isNull);
    });

    test('photos go only to visited places', () async {
      final repo = _repo();
      final photos = await FakePhotoPicker(count: 2).pickPhotos();
      final memories = await repo.addMemoryPhotos(
        _cairoLuxor,
        'nile_dinner_cruise',
        photos,
      );
      final cruise = memories.places.firstWhere(
        (p) => p.placeId == 'nile_dinner_cruise',
      );
      expect(cruise.photos, hasLength(3));
      expect(cruise.photos.last.imageUrl, startsWith('data:image/png'));
      expect(memories.photoCount, 11);
      expect(
        () => repo.addMemoryPhotos(_cairoLuxor, 'citadel_of_saladin', photos),
        throwsA(isA<TripsException>()),
      );
    });

    test('TripFolderProvider filters by day and adds photos', () async {
      final picker = FakePhotoPicker();
      final p = TripFolderProvider(_repo(), picker, _cairoLuxor);
      await p.load();
      expect(p.memories!.dayNumbers, [1, 2]);
      expect(p.places, hasLength(4));
      p.selectDay(2);
      expect(p.places.map((m) => m.name), ['The Hanging Church']);

      picker.count = 0;
      final cancelled = await p.addPhotos('hanging_church');
      expect(cancelled.outcome, AddPhotosOutcome.cancelled);
      expect(p.changed, isFalse);

      picker.count = 1;
      final added = await p.addPhotos('hanging_church');
      expect(added.outcome, AddPhotosOutcome.added);
      expect(p.places.single.photos, hasLength(4));
      expect(p.changed, isTrue);
    });
  });

  testWidgets('Edit trip: raise the budget from Active trip', (tester) async {
    await tester.pumpWidget(
      _app(
        _repo(),
        RoutesManager.activeTrip,
        arguments: const TripArgs(_cairoLuxor),
      ),
    );
    await _settle(tester);
    await _tap(tester, _editTripButton);

    expect(find.text(AppStrings.editTrip), findsOneWidget);
    expect(find.text(AppStrings.editNoteDays(3, 5)), findsOneWidget);
    expect(find.text('Thu, 12 Mar 2026'), findsOneWidget);
    expect(find.text(AppStrings.startDateLocked), findsOneWidget);
    expect(find.text(AppStrings.daysCount(5)), findsOneWidget);
    expect(find.text('12 – 16 Mar'), findsOneWidget);
    expect(
      find.text(AppStrings.budgetWasConverted('1,000 USD', 'EGP 50,000')),
      findsOneWidget,
    );
    expect(find.text('Pharaonic'), findsOneWidget);
    expect(find.text(AppStrings.ticketTourist), findsOneWidget);

    await tester.enterText(_budgetField, '1200');
    await tester.pump();
    expect(
      find.text(
        AppStrings.budgetRaiseNote(
          AppStrings.aboutEgp('+200 USD', 'EGP 10,000'),
        ),
      ),
      findsOneWidget,
    );

    await _tap(tester, find.text(AppStrings.saveChanges));
    expect(find.text(AppStrings.editTrip), findsNothing);
    expect(find.text(AppStrings.tripUpdated), findsOneWidget);
    expect(find.text('EGP 60,000'), findsOneWidget);
    expect(find.text('+EGP 10,550'), findsOneWidget);
  });

  testWidgets('Edit trip: lower the budget and pick a day', (tester) async {
    await tester.pumpWidget(
      _app(
        _repo(),
        RoutesManager.activeTrip,
        arguments: const TripArgs(_cairoLuxor),
      ),
    );
    await _settle(tester);
    await _tap(tester, _editTripButton);

    await tester.enterText(_budgetField, '950');
    await tester.pump();
    expect(
      find.text(
        AppStrings.budgetLowerNote(AppStrings.aboutEgp('−50 USD', 'EGP 2,500')),
      ),
      findsOneWidget,
    );

    await _tap(tester, find.text(AppStrings.saveChanges));
    expect(find.text(AppStrings.whichDayToReduce), findsOneWidget);
    expect(
      find.text(AppStrings.whichDayToReduceBody('EGP 2,500')),
      findsOneWidget,
    );
    expect(find.text('Day 4 · Sun 15 Mar'), findsOneWidget);
    expect(find.text('Day 5 · Mon 16 Mar'), findsOneWidget);
    expect(find.text('Day 3 · Sat 14 Mar'), findsNothing);
    expect(find.text('EGP 5,540'), findsOneWidget);
    expect(find.text(AppStrings.budgetFloorNote('EGP 9,600')), findsOneWidget);

    await _tap(tester, find.text(AppStrings.reduceDay(4)));
    expect(find.text(AppStrings.tripUpdated), findsOneWidget);
    expect(find.text('EGP 47,500'), findsOneWidget);
  });

  testWidgets('Edit trip: budget below what was spent', (tester) async {
    await tester.pumpWidget(
      _app(
        _repo(),
        RoutesManager.editTrip,
        arguments: const TripArgs(_cairoLuxor),
      ),
    );
    await _settle(tester);
    await tester.enterText(_budgetField, '100');
    await tester.pump();
    expect(find.text(AppStrings.budgetBelowSpent('EGP 9,600')), findsOneWidget);
    final save = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text(AppStrings.saveChanges),
        matching: find.byType(FilledButton),
      ),
    );
    expect(save.onPressed, isNull);
  });

  testWidgets('Memories: folders, a trip folder and adding photos', (
    tester,
  ) async {
    final picker = FakePhotoPicker(count: 2);
    await tester.pumpWidget(
      _app(_repo(), RoutesManager.memories, picker: picker),
    );
    await _settle(tester);

    expect(find.text(AppStrings.myDiscoveriesBody(7)), findsOneWidget);
    expect(find.text(AppStrings.tripMemories), findsOneWidget);
    expect(find.text(AppStrings.activeBadge), findsOneWidget);
    expect(find.text(AppStrings.folderCount(9, 4)), findsOneWidget);
    expect(find.text(AppStrings.folderCount(18, 6)), findsOneWidget);
    expect(
      find.text(AppStrings.noPhotosYetStatus(AppStrings.tripUpcoming)),
      findsOneWidget,
    );
    expect(find.text(AppStrings.memoriesNote), findsOneWidget);

    await _tap(tester, find.text('Cairo & Luxor Highlights'));
    expect(find.text(AppStrings.allDays), findsOneWidget);
    expect(find.text('Pyramids of Giza'), findsOneWidget);
    expect(find.text(AppStrings.scanTag), findsOneWidget);
    expect(_folderPhotos(tester), 9);

    // Day 2 only: The Hanging Church, then add two photos to it.
    await _tap(tester, find.text(AppStrings.dayTab(2)));
    expect(find.text('Pyramids of Giza'), findsNothing);
    expect(find.text('The Hanging Church'), findsOneWidget);
    await _tap(tester, find.text(AppStrings.add));
    expect(find.text(AppStrings.photosAdded(2, 2)), findsOneWidget);
    expect(_folderPhotos(tester), 11);

    // All days: "Add photos" asks which place.
    await _tap(tester, find.text(AppStrings.allDays));
    picker.count = 1;
    ScaffoldMessenger.of(
      tester.element(find.byType(TripFolderScreen)),
    ).removeCurrentSnackBar();
    await _settle(tester);
    await _tap(tester, find.text(AppStrings.addPhotos));
    expect(find.text(AppStrings.addPhotosTo), findsOneWidget);
    await _tap(
      tester,
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text('Nile Dinner Cruise'),
      ),
    );
    await _tap(tester, find.text(AppStrings.choosePhotos));
    expect(find.text(AppStrings.photosAdded(1, 1)), findsOneWidget);
    expect(_folderPhotos(tester), 12);

    // A photo opens full screen.
    await _tap(tester, find.bySemanticsLabel('Pyramids of Giza, photo 2'));
    expect(find.text(AppStrings.photoXofY(2, 3)), findsOneWidget);
    await _tap(tester, find.bySemanticsLabel(AppStrings.close));

    // Back on Memories the folder count is up to date.
    await _tap(
      tester,
      find.byWidgetPredicate(
        (w) => w is AppIconButton && w.icon == AppIcons.arrowLeft,
      ),
    );
    expect(find.text(AppStrings.folderCount(12, 4)), findsOneWidget);
  });

  testWidgets('Memories: an upcoming trip folder is empty', (tester) async {
    await tester.pumpWidget(
      _app(
        _repo(),
        RoutesManager.tripFolder,
        arguments: const TripArgs(_islamicCairo),
      ),
    );
    await _settle(tester);
    expect(find.text(AppStrings.noPhotosYet), findsOneWidget);
    expect(find.text(AppStrings.memoriesNote), findsOneWidget);
    expect(find.text(AppStrings.addPhotos), findsNothing);
  });

  testWidgets('Active trip: add a memory photo, then view the folder', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        _repo(),
        RoutesManager.activeTrip,
        arguments: const TripArgs(_cairoLuxor),
      ),
    );
    await _settle(tester);
    await _tap(tester, find.text(AppStrings.addMemoryPhoto));
    expect(find.text(AppStrings.photosAdded(1, 2)), findsOneWidget);
    await _tap(tester, find.text(AppStrings.view));
    expect(find.text(AppStrings.allDays), findsOneWidget);
    expect(_folderPhotos(tester), 10);
  });
}
