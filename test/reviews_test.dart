import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/core/widgets/reviews/review_card.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/home/presentation/home_navigation.dart';
import 'package:come_to_egy/features/hotels/data/repositories/hotels_repository.dart';
import 'package:come_to_egy/features/hotels/data/repositories/mock_hotels_repository.dart';
import 'package:come_to_egy/features/reviews/data/repositories/reports_repository.dart';
import 'package:come_to_egy/features/reviews/presentation/screens/all_reviews_screen.dart';
import 'package:come_to_egy/features/reviews/presentation/screens/visitor_photo_screen.dart';
import 'package:come_to_egy/providers/saved_places_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'helpers/fake_photo_picker.dart';

final _navigator = GlobalKey<NavigatorState>();

Widget _app(MockReportsRepository reports) {
  final places = MockPlacesRepository(delay: Duration.zero);
  return MultiProvider(
    providers: [
      Provider<PlacesRepository>.value(value: places),
      ChangeNotifierProvider(create: (_) => SavedPlacesProvider(places)),
      Provider<HotelsRepository>.value(
        value: MockHotelsRepository(delay: Duration.zero),
      ),
      Provider<PhotoPicker>.value(value: FakePhotoPicker()),
      Provider<ReportsRepository>.value(value: reports),
    ],
    child: MaterialApp(
      navigatorKey: _navigator,
      theme: ThemeManager.light,
      onGenerateRoute: RoutesManager.onGenerateRoute,
      home: const Scaffold(),
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _openPyramids(WidgetTester tester) async {
  _navigator.currentState!.pushNamed(
    RoutesManager.placeDetails,
    arguments: const PlaceDetailsArgs('pyramids_of_giza'),
  );
  await _settle(tester);
}

void main() {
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

  testWidgets('Place details: reviews, report a review, All reviews', (
    tester,
  ) async {
    final reports = MockReportsRepository(delay: Duration.zero);
    await tester.pumpWidget(_app(reports));
    await _openPyramids(tester);

    await tester.scrollUntilVisible(
      find.text(AppStrings.ratingsAndReviews),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(AppStrings.writeReview), findsOneWidget);

    final report = find.text(AppStrings.report).first;
    await tester.scrollUntilVisible(
      report,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(report);
    await _settle(tester);
    expect(find.text(AppStrings.reportReview), findsOneWidget);
    await tester.tap(find.text(AppStrings.reasonSpamReview));
    await _settle(tester);
    await tester.tap(find.text(AppStrings.submitReport));
    await _settle(tester);
    expect(find.text(AppStrings.thanksForReporting), findsOneWidget);
    expect(reports.sent, hasLength(1));
    await tester.tap(find.text(AppStrings.done));
    await _settle(tester);

    // "See all" next to Ratings & reviews opens All reviews.
    final header = find.ancestor(
      of: find.text(AppStrings.ratingsAndReviews),
      matching: find.byType(Row),
    );
    final seeAll = find.descendant(
      of: header.first,
      matching: find.text(AppStrings.seeAll),
    );
    await tester.ensureVisible(seeAll);
    await _settle(tester);
    await tester.tap(seeAll);
    await _settle(tester);
    expect(find.byType(AllReviewsScreen), findsOneWidget);
    expect(
      find.text(AppStrings.whatVisitorsSay('Pyramids of Giza')),
      findsOneWidget,
    );
    expect(find.byType(ReviewCard), findsWidgets);
  });

  testWidgets('Visitor photo: counter and report the photo', (tester) async {
    final reports = MockReportsRepository(delay: Duration.zero);
    await tester.pumpWidget(_app(reports));
    await _openPyramids(tester);

    await tester.scrollUntilVisible(
      find.byType(ReviewCard).first,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    // The first review of Pyramids has photos; open the first.
    final card = tester.widget<ReviewCard>(find.byType(ReviewCard).first);
    expect(card.review.photos, isNotEmpty);
    card.onPhotoTap!(0);
    await _settle(tester);
    expect(find.byType(VisitorPhotoScreen), findsOneWidget);
    expect(
      find.text(AppStrings.photoCounter(1, card.review.photos.length)),
      findsOneWidget,
    );
    expect(find.text(AppStrings.visitorPhotoHint), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(AppStrings.reportPhoto));
    await _settle(tester);
    await tester.tap(find.text(AppStrings.reasonNotThisPlace));
    await _settle(tester);
    await tester.tap(find.text(AppStrings.submitReport));
    await _settle(tester);
    expect(find.text(AppStrings.thanksForReporting), findsOneWidget);
    expect(reports.sent, hasLength(1));
  });

  testWidgets('Most searched: ranked list and period chips', (tester) async {
    await tester.pumpWidget(_app(MockReportsRepository()));
    _navigator.currentState!.pushNamed(RoutesManager.mostSearched);
    await _settle(tester);

    expect(find.text(AppStrings.mostSearchedIntro), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('Pyramids of Giza'), findsOneWidget);
    await tester.tap(find.text(AppStrings.periodAllTime));
    await _settle(tester);
    expect(find.text('Pyramids of Giza'), findsOneWidget);
  });

  testWidgets('Related places page', (tester) async {
    await tester.pumpWidget(_app(MockReportsRepository()));
    _navigator.currentState!.pushNamed(
      RoutesManager.relatedPlaces,
      arguments: const RelatedPlacesArgs(
        placeId: 'pyramids_of_giza',
        placeName: 'Pyramids of Giza',
      ),
    );
    await _settle(tester);
    expect(
      find.text(AppStrings.relatedPlacesIntro('Pyramids of Giza')),
      findsOneWidget,
    );
    expect(find.text('Great Sphinx'), findsOneWidget);
  });
}
