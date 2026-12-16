import 'package:come_to_egy/config/theme_manager.dart';
import 'package:come_to_egy/core/models/load_state.dart';
import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/services/photo_picker.dart';
import 'package:come_to_egy/core/widgets/rating_stars.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/hotels/data/models/hotel_model.dart';
import 'package:come_to_egy/features/hotels/data/repositories/hotels_repository.dart';
import 'package:come_to_egy/features/hotels/data/repositories/mock_hotels_repository.dart';
import 'package:come_to_egy/features/hotels/presentation/screens/hotels_screen.dart';
import 'package:come_to_egy/features/hotels/presentation/widgets/hotel_card.dart';
import 'package:come_to_egy/features/reviews/data/repositories/reports_repository.dart';
import 'package:come_to_egy/providers/hotels_provider.dart';
import 'package:come_to_egy/providers/reviews_provider.dart';
import 'package:come_to_egy/providers/saved_places_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'helpers/fake_photo_picker.dart';

MockHotelsRepository _repo() => MockHotelsRepository(
  delay: Duration.zero,
  clock: () => DateTime(2026, 12, 14),
);

Widget _app(MockHotelsRepository hotels, {PhotoPicker? picker}) {
  final places = MockPlacesRepository(delay: Duration.zero);
  return MultiProvider(
    providers: [
      Provider<PlacesRepository>.value(value: places),
      ChangeNotifierProvider(create: (_) => SavedPlacesProvider(places)),
      Provider<HotelsRepository>.value(value: hotels),
      Provider<PhotoPicker>.value(value: picker ?? FakePhotoPicker()),
      Provider<ReportsRepository>.value(
        value: MockReportsRepository(delay: Duration.zero),
      ),
      ChangeNotifierProvider(create: (_) => HotelsListProvider(hotels)),
    ],
    child: MaterialApp(
      theme: ThemeManager.light,
      onGenerateRoute: RoutesManager.onGenerateRoute,
      home: const HotelsScreen(),
    ),
  );
}

/// Skeletons animate forever, so pump a few frames instead of settling.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  await _settle(tester);
}

void main() {
  group('MockHotelsRepository', () {
    test('filters by city, search words and sheet filters', () async {
      final repo = _repo();

      final luxor = await repo.getHotels(const HotelFilters(city: 'Luxor'));
      expect(luxor.map((h) => h.id), ['luxor_palm']);

      final nile = await repo.getHotels(
        const HotelFilters(query: 'Nile view Cairo'),
      );
      expect(nile.map((h) => h.id), ['nile_corniche']);

      final beach = await repo.getHotels(
        const HotelFilters(query: 'Hurghada beach resort'),
      );
      expect(beach.map((h) => h.id), ['red_sea_coral']);

      final fiveStarPool = await repo.countHotels(
        const HotelFilters(stars: {5}, amenities: {HotelAmenity.pool}),
      );
      expect(fiveStarPool, 3);

      final rated = await repo.getHotels(
        const HotelFilters(minRating: 4.8, sort: HotelSort.topRated),
      );
      expect(rated.map((h) => h.id), ['nubian_dome', 'luxor_palm']);
    });

    test('recent searches: add moves to the top, remove and clear', () async {
      final repo = _repo();
      await repo.addRecentSearch('Nile view Cairo');
      expect((await repo.getRecentSearches()).first, 'Nile view Cairo');
      await repo.removeRecentSearch('Nile view Cairo');
      expect(
        await repo.getRecentSearches(),
        isNot(contains('Nile view Cairo')),
      );
      await repo.clearRecentSearches();
      expect(await repo.getRecentSearches(), isEmpty);
    });

    test('a posted review shows first and is counted in the rating', () async {
      final repo = _repo();
      final before = await repo.getDetails('nile_corniche');
      await repo.postReview(
        'nile_corniche',
        const ReviewDraft(
          rating: 4,
          detailRatings: {},
          travelType: TravelType.couple,
          title: 'Waking up to the Nile',
          text: 'Lovely balcony.',
        ),
      );
      final after = await repo.getDetails('nile_corniche');
      expect(after.reviews.first.title, 'Waking up to the Nile');
      expect(after.reviews.first.isMine, isTrue);
      expect(after.hotel.reviewCount, before.hotel.reviewCount + 1);
    });

    test('unknown hotel is not found', () async {
      expect(
        () => _repo().getDetails('nope'),
        throwsA(isA<HotelsException>().having((e) => e.isNotFound, 'nf', true)),
      );
    });
  });

  group('Providers', () {
    test('filters sheet counts live and Reset keeps the city', () async {
      final provider = HotelFiltersProvider(
        _repo(),
        initial: const HotelFilters(city: 'Cairo'),
      );
      await pumpEventQueue();
      expect(provider.count, 1);

      provider.toggleStars(3);
      await pumpEventQueue();
      expect(provider.count, 0);
      expect(provider.canApply, isFalse);

      provider.reset();
      await pumpEventQueue();
      expect(provider.filters.city, 'Cairo');
      expect(provider.filters.stars, isEmpty);
      expect(provider.count, 1);
    });

    test('details: error then retry, review filters, helpful', () async {
      final repo = _repo()..failNextRequests = 1;
      final provider = HotelDetailsProvider(
        repo,
        'nile_corniche',
        reports: MockReportsRepository(delay: Duration.zero),
      );
      await provider.load();
      expect(provider.state, LoadState.error);
      expect(provider.isNetworkError, isTrue);

      await provider.load();
      expect(provider.state, LoadState.loaded);
      final reviews = provider.reviews;
      expect(reviews.subject.isHotel, isTrue);
      expect(
        reviews.preview(HotelDetailsProvider.reviewsPreview),
        hasLength(3),
      );
      expect(reviews.filtered.length, greaterThan(3));

      reviews.setFilter(ReviewFilter.withPhotos);
      expect(reviews.filtered.every((r) => r.photos.isNotEmpty), isTrue);
      reviews.setFilter(ReviewFilter.couples);
      expect(reviews.filtered.map((r) => r.authorName), ['Lena M.']);

      final lena = reviews.filtered.first;
      expect(await reviews.toggleHelpful(lena), isTrue);
      expect(reviews.helpfulCount(lena), 25);
      expect(reviews.isHelpful(lena.id), isTrue);
    });

    test(
      'write review: needs stars, who, title and text; 10 photos max',
      () async {
        final picker = FakePhotoPicker(count: 12);
        final repo = _repo();
        final hotel = (await repo.getHotels(const HotelFilters())).first;
        final subject = ReviewSubject(
          kind: ReviewSubjectKind.hotel,
          id: hotel.id,
          name: hotel.name,
          subtitle: hotel.city,
          imageUrl: hotel.imageUrl,
        );
        final provider = WriteReviewProvider(
          picker,
          subject,
          (draft) => repo.postReview(hotel.id, draft),
        );
        expect(provider.hasDetailRatings, isTrue);
        expect(provider.canPost, isFalse);

        provider
          ..setRating(4)
          ..setTravelType(TravelType.couple)
          ..setTitle('Great stay');
        expect(provider.canPost, isFalse);
        provider.setText('Lovely staff.');
        expect(provider.canPost, isTrue);

        expect(await provider.addPhotos(), 2);
        expect(provider.photos, hasLength(WriteReviewProvider.maxPhotos));
        expect(provider.canAddPhotos, isFalse);
        provider.removePhoto(0);
        expect(provider.photos, hasLength(9));

        final review = await provider.post();
        expect(review?.rating, 4);
        expect(review?.photos, hasLength(9));
      },
    );
  });

  testWidgets('List: cards, city chips and the empty state', (tester) async {
    await tester.pumpWidget(_app(_repo()));
    await _settle(tester);

    expect(find.text(AppStrings.hotelsInEgypt), findsOneWidget);
    expect(find.text(AppStrings.hotelsFound(6)), findsOneWidget);
    expect(find.text('Nile Corniche Grand Hotel'), findsOneWidget);

    await tester.tap(find.text('Luxor'));
    await _settle(tester);
    expect(find.text(AppStrings.hotelsFound(1)), findsOneWidget);
    expect(find.byType(HotelCard), findsOneWidget);
    expect(find.text('Luxor Palm Garden Hotel'), findsOneWidget);

    // Filters sheet: Hotel class 3 stars in Luxor leaves nothing to show.
    await tester.tap(find.text(AppStrings.sortRecommended));
    await _settle(tester);
    expect(find.text(AppStrings.hotelClass), findsOneWidget);
    await tester.tap(find.text(AppStrings.starsLabel(3)));
    await _settle(tester);
    expect(find.text(AppStrings.showHotels(0)), findsOneWidget);
    await tester.tap(find.text(AppStrings.starsLabel(5)));
    await _settle(tester);
    await tester.tap(find.text(AppStrings.showHotels(1)));
    await _settle(tester);
    expect(find.text('Luxor Palm Garden Hotel'), findsOneWidget);
  });

  testWidgets('Search: a recent search filters the list; clear it', (
    tester,
  ) async {
    await tester.pumpWidget(_app(_repo()));
    await _settle(tester);

    await tester.tap(find.text(AppStrings.hotelSearchHint));
    await _settle(tester);
    expect(find.text(AppStrings.recentSearches), findsOneWidget);
    expect(find.text(AppStrings.popularCities), findsOneWidget);
    expect(find.text(AppStrings.recentlyViewed), findsOneWidget);

    await tester.tap(find.text('Nubian Dome Guesthouse'));
    await _settle(tester);
    expect(find.text(AppStrings.hotelsInEgypt), findsOneWidget);
    expect(find.text(AppStrings.hotelsFound(1)), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(AppStrings.clearSearch));
    await _settle(tester);
    expect(find.text(AppStrings.hotelsFound(6)), findsOneWidget);
  });

  testWidgets('Details → Write a review → Review posted → back to hotel', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(_repo()));
    await _settle(tester);

    await tester.tap(find.text('Nile Corniche Grand Hotel'));
    await _settle(tester);
    expect(find.text(AppStrings.bookOnBooking), findsOneWidget);
    expect(find.text(AppStrings.hotelClassBadge(5)), findsOneWidget);
    expect(find.text(AppStrings.photosCounter(1, 2)), findsOneWidget);
    expect(find.text('Corniche El Nil, Garden City · Cairo'), findsOneWidget);
    expect(find.text(AppStrings.seeAllCount(8)), findsOneWidget);

    await _tapVisible(tester, find.text(AppStrings.writeReview));
    expect(find.text(AppStrings.howWasYourStay), findsOneWidget);
    expect(find.text(AppStrings.tapToRate), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(AppStrings.rateStars(4)).first);
    await tester.pump();
    expect(find.text(AppStrings.ratingVeryGood), findsOneWidget);

    await _tapVisible(tester, find.text(AppStrings.travelCouple));
    await tester.enterText(
      find.widgetWithText(TextField, AppStrings.reviewTitleHint),
      'Waking up to the Nile',
    );
    await tester.enterText(
      find.widgetWithText(TextField, AppStrings.reviewTextHint),
      'Our balcony looked right over the river.',
    );
    await tester.pump();
    expect(find.text(AppStrings.charCount(40, 500)), findsOneWidget);

    await tester.tap(find.text(AppStrings.postReview));
    await _settle(tester);
    expect(find.text(AppStrings.thanksForReview), findsOneWidget);
    expect(
      find.text(AppStrings.reviewIsLive(4, 'Nile Corniche Grand Hotel')),
      findsOneWidget,
    );

    await tester.tap(find.text(AppStrings.backToHotel));
    await _settle(tester);
    expect(find.text(AppStrings.bookOnBooking), findsOneWidget);
    await tester.ensureVisible(find.text(AppStrings.yourReviewTag));
    expect(find.text(AppStrings.yourReviewTag), findsOneWidget);
    expect(find.byType(RatingStars), findsWidgets);
  });
}
