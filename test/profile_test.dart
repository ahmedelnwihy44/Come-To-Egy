import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/models/load_state.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/hotels/data/repositories/hotels_repository.dart';
import 'package:come_to_egy/features/hotels/data/repositories/mock_hotels_repository.dart';
import 'package:come_to_egy/features/interests/data/repositories/interests_repository.dart';
import 'package:come_to_egy/features/interests/data/repositories/mock_interests_repository.dart';
import 'package:come_to_egy/features/profile/data/models/profile_models.dart';
import 'package:come_to_egy/features/profile/data/repositories/mock_profile_data.dart';
import 'package:come_to_egy/features/profile/data/repositories/mock_profile_repository.dart';
import 'package:come_to_egy/features/profile/data/repositories/profile_repository.dart';
import 'package:come_to_egy/features/profile/presentation/screens/profile_screen.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/mock_trips_repository.dart';
import 'package:come_to_egy/features/smart_trip/data/repositories/trips_repository.dart';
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
import 'package:come_to_egy/features/reviews/data/repositories/reports_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'helpers/fake_photo_picker.dart';

final _now = DateTime(2026, 12, 15, 10);

MockProfileRepository _repo({int fail = 0}) => MockProfileRepository(
  delay: Duration.zero,
  failNextRequests: fail,
  clock: () => _now,
);

Widget _app(MockProfileRepository profile) {
  final places = MockPlacesRepository(
    delay: Duration.zero,
    savedIds: MockProfileData.savedIds,
  );
  final trips = MockTripsRepository(delay: Duration.zero);
  final hotels = MockHotelsRepository(delay: Duration.zero);
  final interests = MockInterestsRepository(delay: Duration.zero);
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AuthProvider(MockAuthRepository())),
      Provider<InterestsRepository>.value(value: interests),
      ChangeNotifierProvider(create: (_) => InterestsProvider(interests)),
      Provider<PlacesRepository>.value(value: places),
      Provider<ReportsRepository>.value(
        value: MockReportsRepository(delay: Duration.zero),
      ),
      ChangeNotifierProvider(create: (_) => MainNavProvider()),
      ChangeNotifierProvider(create: (_) => HomeProvider(places)),
      ChangeNotifierProvider(create: (_) => CategoriesProvider(places)),
      ChangeNotifierProvider(create: (_) => NotificationsProvider(places)),
      ChangeNotifierProvider(create: (_) => SavedPlacesProvider(places)),
      Provider<TripsRepository>.value(value: trips),
      ChangeNotifierProvider(create: (_) => MyTripsProvider(trips)),
      Provider<HotelsRepository>.value(value: hotels),
      ChangeNotifierProvider(create: (_) => HotelsListProvider(hotels)),
      Provider<PhotoPicker>.value(value: FakePhotoPicker()),
      Provider<ProfileRepository>.value(value: profile),
      ChangeNotifierProvider(create: (_) => ProfileProvider(profile)),
    ],
    child: MaterialApp(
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

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _openProfile(
  WidgetTester tester,
  MockProfileRepository repo,
) async {
  await tester.pumpWidget(_app(repo));
  await _settle(tester);
  await tester.tap(find.text(AppStrings.navProfile));
  await _settle(tester);
}

Future<void> _tapMenu(WidgetTester tester, String label) async {
  final row = find.text(label).hitTestable();
  final list = find.descendant(
    of: find.byType(ProfileScreen),
    matching: find.byType(Scrollable),
  );
  // Rows under the floating bottom nav can't be tapped, so scroll until the
  // row itself is hittable.
  for (var i = 0; i < 20 && row.evaluate().isEmpty; i++) {
    await tester.drag(list.first, const Offset(0, -120));
    await tester.pump();
  }
  await tester.tap(row);
  await _settle(tester);
}

void main() {
  group('ProfileProvider', () {
    test('loads the profile and switches language', () async {
      final p = ProfileProvider(_repo());
      await p.load();
      expect(p.state, LoadState.loaded);
      expect(p.profile!.fullName, MockProfileData.profile.fullName);
      expect(p.locale, const Locale('en'));
      p.setLanguage(AppLanguage.arabic);
      expect(p.locale, const Locale('ar'));
    });

    test('shows an error and recovers on retry', () async {
      final p = ProfileProvider(_repo(fail: 1));
      await p.load();
      expect(p.state, LoadState.error);
      expect(p.isNetworkError, isTrue);
      await p.load();
      expect(p.state, LoadState.loaded);
    });

    test('delete account empties the profile', () async {
      final repo = _repo();
      final p = ProfileProvider(repo);
      await p.load();
      expect(await p.deleteAccount(), isTrue);
      expect(repo.isDeleted, isTrue);
    });
  });

  group('EditProfileProvider', () {
    test('validates name and email only after save', () async {
      final form = EditProfileProvider(
        _repo(),
        FakePhotoPicker(),
        MockProfileData.profile,
      );
      expect(form.nameMissing, isFalse);
      final saved = await form.save(name: ' ', email: 'bad', phone: '');
      expect(saved, isNull);
      expect(form.nameMissing, isTrue);
      expect(form.emailInvalid, isTrue);
    });

    test('saves changed fields and a new photo', () async {
      final form = EditProfileProvider(
        _repo(),
        FakePhotoPicker(),
        MockProfileData.profile,
      );
      await form.pickPhoto();
      form.setCountry('EG');
      final saved = await form.save(
        name: 'Sara A.',
        email: 'sara@example.com',
        phone: '+20 100 000 0000',
      );
      expect(saved, isNotNull);
      expect(saved!.fullName, 'Sara A.');
      expect(saved.countryCode, 'EG');
      expect(saved.photoUrl, isNotNull);
    });
  });

  group('MyReviewsProvider', () {
    test('totals, filter, delete and undo', () async {
      final p = MyReviewsProvider(_repo());
      await p.load();
      expect(p.reviewCount, 5);
      expect(p.photoCount, 11);
      expect(p.helpfulCount, 62);

      p.setFilter(MyReviewsFilter.hotels);
      expect(p.visible.every((r) => r.target == ReviewTarget.hotel), isTrue);
      p.setFilter(MyReviewsFilter.all);

      final first = p.visible.first;
      expect(await p.delete(first), isTrue);
      expect(p.reviewCount, 4);
      expect(await p.restore(first), isTrue);
      expect(p.reviewCount, 5);
      expect(p.visible.first.id, first.id);
    });

    test('a failed delete puts the review back', () async {
      final repo = _repo();
      final p = MyReviewsProvider(repo);
      await p.load();
      repo.failNextRequests = 1;
      expect(await p.delete(p.visible.first), isFalse);
      expect(p.reviewCount, 5);
    });
  });

  group('MyInterestsProvider', () {
    test('needs at least 3 and saves', () async {
      final repo = _repo();
      final p = MyInterestsProvider(
        MockInterestsRepository(delay: Duration.zero),
        repo,
      );
      await p.load();
      expect(p.selectedCount, MockProfileData.interestIds.length);
      for (final id in MockProfileData.interestIds.skip(2)) {
        p.toggle(id);
      }
      expect(p.canSave, isFalse);
      p.toggle(MockProfileData.interestIds.last);
      expect(p.canSave, isTrue);
      expect(p.hasChanges, isTrue);
      expect(await p.save(), isTrue);
      expect(await repo.getInterestIds(), hasLength(3));
    });
  });

  group('DiscoveriesProvider', () {
    test('counts and sorts', () async {
      final p = DiscoveriesProvider(_repo());
      await p.load();
      expect(p.photoCount, 7);
      expect(p.placeCount, 7);
      p.setSort(DiscoverySort.byPlace);
      final names = p.items.map((d) => d.name).toList();
      expect(names, [...names]..sort());
      p.setSort(DiscoverySort.byCity);
      final cities = p.items.map((d) => d.city).toList();
      expect(cities, [...cities]..sort());
    });
  });

  group('SettingsProvider', () {
    test('toggles and reverts on failure', () async {
      final repo = _repo();
      final p = SettingsProvider(repo);
      await p.load();
      expect(p.value(SettingKey.tripReminders), isTrue);
      expect(p.value(SettingKey.hotelDeals), isFalse);

      expect(await p.toggle(SettingKey.hotelDeals), isTrue);
      expect(p.value(SettingKey.hotelDeals), isTrue);

      repo.failNextRequests = 1;
      expect(await p.toggle(SettingKey.tripReminders), isFalse);
      expect(p.value(SettingKey.tripReminders), isTrue);
    });
  });

  group('ChangePasswordProvider', () {
    test('live rules, mismatch, wrong current and success', () async {
      final p = ChangePasswordProvider(_repo());
      p.setNew('abc');
      expect(p.hasMinLength || p.hasNumber || p.hasSymbol, isFalse);
      p.setNew('abcdefg1!');
      expect(p.rulesMet, isTrue);
      p.setConfirm('abcdefg1?');
      expect(p.confirmMismatch, isTrue);
      expect(p.canSubmit, isFalse);
      p.setConfirm('abcdefg1!');

      p.setCurrent('nope');
      expect(await p.submit(), ChangePasswordResult.wrongPassword);
      expect(p.wrongCurrent, isTrue);

      p.setCurrent(MockProfileData.password);
      expect(p.wrongCurrent, isFalse);
      expect(await p.submit(), ChangePasswordResult.success);
    });
  });

  group('HelpCenterProvider', () {
    test('first answer open, one at a time, search', () async {
      final p = HelpCenterProvider(_repo());
      await p.load();
      final faqs = p.faqs;
      expect(p.isExpanded(faqs.first.id), isTrue);
      p.toggle(faqs[1].id);
      expect(p.isExpanded(faqs.first.id), isFalse);
      expect(p.isExpanded(faqs[1].id), isTrue);
      p.toggle(faqs[1].id);
      expect(p.isExpanded(faqs[1].id), isFalse);

      p.setQuery('zzzz-nothing');
      expect(p.faqs, isEmpty);
      p.setQuery('');
      expect(p.faqs, hasLength(faqs.length));
    });
  });

  group('Profile screens', () {
    setUp(() {
      final view = TestWidgetsFlutterBinding.ensureInitialized()
          .platformDispatcher
          .views
          .first;
      view.physicalSize = const Size(1125, 2436);
      view.devicePixelRatio = 3;
    });

    tearDown(() {
      final view =
          TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
      view.resetPhysicalSize();
      view.resetDevicePixelRatio();
    });

    testWidgets('Profile tab shows the user and the menu', (tester) async {
      await _openProfile(tester, _repo());
      expect(find.text(MockProfileData.profile.fullName), findsOneWidget);
      expect(find.text(MockProfileData.profile.email), findsOneWidget);
      expect(find.text(AppStrings.profileEditButton), findsOneWidget);
      expect(find.text(AppStrings.menuMyReviews), findsOneWidget);
    });

    testWidgets('My reviews: totals and delete with Undo', (tester) async {
      await _openProfile(tester, _repo());
      await _tapMenu(tester, AppStrings.menuMyReviews);
      expect(find.text(AppStrings.myReviewsTitle), findsOneWidget);
      expect(find.text('62'), findsOneWidget);
      expect(find.text('11'), findsOneWidget);

      await tester.tap(find.text(AppStrings.delete).first);
      await _settle(tester);
      expect(find.text(AppStrings.reviewDeleted), findsOneWidget);
      expect(find.text('4'), findsOneWidget);

      await tester.tap(find.text(AppStrings.undo));
      await _settle(tester);
      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('Notification settings toggle a row', (tester) async {
      final repo = _repo();
      await _openProfile(tester, repo);
      await _tapMenu(tester, AppStrings.notifications);
      expect(find.text(AppStrings.groupSmartTrip), findsOneWidget);

      await tester.tap(find.text(AppStrings.setHotelDeals));
      await _settle(tester);
      expect((await repo.getSettings())[SettingKey.hotelDeals], isTrue);
    });

    testWidgets('Delete account needs DELETE typed', (tester) async {
      // The test font is wider than Cairo; give Log in room for its
      // "Remember me · Forgot password?" row.
      tester.view.physicalSize = const Size(1500, 2436);
      final repo = _repo();
      await _openProfile(tester, repo);
      await _tapMenu(tester, AppStrings.menuDeleteAccount);
      expect(find.text(AppStrings.deleteAccountTitle), findsOneWidget);

      final button = find.widgetWithText(
        FilledButton,
        AppStrings.deleteAccountButton,
      );
      expect(tester.widget<FilledButton>(button).onPressed, isNull);

      await tester.enterText(find.byType(TextField).last, 'DELETE');
      await tester.pump();
      expect(tester.widget<FilledButton>(button).onPressed, isNotNull);

      await tester.tap(button);
      await _settle(tester);
      expect(repo.isDeleted, isTrue);
      expect(find.text(AppStrings.logIn), findsWidgets);
    });

    testWidgets('Log out goes back to Log in', (tester) async {
      // The test font is wider than Cairo; give Log in room for its
      // "Remember me · Forgot password?" row.
      tester.view.physicalSize = const Size(1500, 2436);
      await _openProfile(tester, _repo());
      await _tapMenu(tester, AppStrings.menuLogout);
      expect(find.text(AppStrings.logoutTitle), findsOneWidget);

      await tester.tap(find.text(AppStrings.logoutButton));
      await _settle(tester);
      expect(find.text(AppStrings.logIn), findsWidgets);
      expect(find.text(AppStrings.menuMyReviews), findsNothing);
    });
  });
}
