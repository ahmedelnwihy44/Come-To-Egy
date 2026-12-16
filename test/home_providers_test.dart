import 'package:come_to_egy/core/models/load_state.dart';
import 'package:come_to_egy/core/utils/formatters.dart';
import 'package:come_to_egy/features/home/data/models/place_filters.dart';
import 'package:come_to_egy/features/home/data/models/place_model.dart';
import 'package:come_to_egy/features/home/data/repositories/mock_places_repository.dart';
import 'package:come_to_egy/providers/categories_provider.dart';
import 'package:come_to_egy/providers/category_details_provider.dart';
import 'package:come_to_egy/providers/filters_provider.dart';
import 'package:come_to_egy/providers/home_provider.dart';
import 'package:come_to_egy/providers/main_nav_provider.dart';
import 'package:come_to_egy/providers/notifications_provider.dart';
import 'package:come_to_egy/providers/place_details_provider.dart';
import 'package:come_to_egy/providers/saved_places_provider.dart';
import 'package:come_to_egy/providers/search_provider.dart';
import 'package:come_to_egy/core/models/review.dart';
import 'package:come_to_egy/features/home/data/repositories/places_repository.dart';
import 'package:come_to_egy/features/reviews/data/repositories/reports_repository.dart';
import 'package:flutter_test/flutter_test.dart';

MockPlacesRepository _repo({int fail = 0, DateTime Function()? clock}) =>
    MockPlacesRepository(
      delay: Duration.zero,
      failNextRequests: fail,
      clock: clock,
    );

void main() {
  group('HomeProvider', () {
    test('loads top rated, categories and most searched', () async {
      final provider = HomeProvider(_repo());
      await provider.load();

      expect(provider.state, LoadState.loaded);
      final data = provider.data!;
      expect(data.topRated, hasLength(5));
      expect(data.topRated.first.id, 'pyramids_of_giza');
      expect(data.categories.map((c) => c.shortName), [
        'Pharaonic',
        'Islamic',
        'Coptic',
        'Temples',
        'Museums',
      ]);
      expect(data.mostSearched.map((p) => p.name), [
        'Pyramids of Giza',
        'Karnak Temple',
        'Abu Simbel Temples',
        'Grand Egyptian Museum',
        'Al-Muizz Street',
      ]);
    });

    test('shows the offline error, then recovers on Try again', () async {
      final provider = HomeProvider(_repo(fail: 1));
      await provider.ensureLoaded();
      expect(provider.state, LoadState.error);
      expect(provider.isNetworkError, isTrue);

      await provider.ensureLoaded();
      expect(provider.state, LoadState.loaded);
    });
  });

  group('SearchProvider', () {
    test('"temple" finds the Temples category first and 7 landmarks', () async {
      final provider = SearchProvider(_repo());
      await provider.search('temple');

      expect(provider.state, LoadState.loaded);
      expect(provider.categories.first.category.id, 'temples');
      expect(provider.categories.first.byName, isTrue);
      expect(provider.places.first.name, 'Karnak Temple');
      expect(provider.places, hasLength(7));
    });

    test('unknown query is empty, "offline" is a network error', () async {
      final provider = SearchProvider(_repo());
      await provider.search('xyzzy');
      expect(provider.state, LoadState.empty);

      await provider.search('offline');
      expect(provider.state, LoadState.error);
      expect(provider.isNetworkError, isTrue);
    });

    test('typing searches after the debounce; clearing resets', () async {
      final provider = SearchProvider(_repo(), debounce: Duration.zero);
      provider.onQueryChanged('luxor');
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(provider.state, LoadState.loaded);
      expect(
        provider.places.every(
          (p) => p.city == 'Luxor' || p.area.contains('Luxor'),
        ),
        isTrue,
      );

      provider.onQueryChanged('');
      expect(provider.state, LoadState.initial);
      expect(provider.places, isEmpty);
    });

    test('filter mode sorts by most searched', () async {
      final provider = SearchProvider(_repo());
      await provider.applyFilters(
        const PlaceFilters(sort: PlaceSort.mostSearched),
      );

      expect(provider.isFilterMode, isTrue);
      final counts = provider.places.map((p) => p.searchCount).toList();
      expect(counts, [...counts]..sort((a, b) => b.compareTo(a)));
    });
  });

  group('CategoryDetailsProvider', () {
    test('loads a category and filters by city chip', () async {
      final provider = CategoryDetailsProvider(_repo(), 'pharaonic');
      await provider.load();
      expect(provider.state, LoadState.loaded);
      expect(provider.category!.title, 'Pharaonic Egypt');
      expect(provider.places, hasLength(5));

      await provider.selectCity('Luxor');
      expect(provider.city, 'Luxor');
      expect(provider.places.map((p) => p.city).toSet(), {'Luxor'});

      await provider.selectCity(null);
      expect(provider.places, hasLength(5));
    });

    test('unknown category is "not found"', () async {
      final provider = CategoryDetailsProvider(_repo(), 'nope');
      await provider.load();
      expect(provider.state, LoadState.error);
      expect(provider.isNotFound, isTrue);
    });
  });

  test('CategoriesProvider loads all 10 categories', () async {
    final provider = CategoriesProvider(_repo());
    await provider.ensureLoaded();
    expect(provider.categories, hasLength(10));
  });

  group('PlaceDetailsProvider', () {
    test('Pyramids has tickets and the full Figma content', () async {
      final provider = PlaceDetailsProvider(
        _repo(),
        'pyramids_of_giza',
        reports: MockReportsRepository(delay: Duration.zero),
      );
      await provider.load();

      final d = provider.details!;
      expect(d.hasTickets, isTrue);
      expect(d.facts, hasLength(3));
      expect(d.timeline, hasLength(5));
      expect(d.related.map((r) => r.place.name), [
        'Great Sphinx',
        'Grand Egyptian Museum',
      ]);
    });

    test('Al-Muizz Street has no tickets link', () async {
      final provider = PlaceDetailsProvider(
        _repo(),
        'al_muizz_street',
        reports: MockReportsRepository(delay: Duration.zero),
      );
      await provider.load();
      expect(provider.details!.hasTickets, isFalse);
      expect(provider.details!.categoryBadge, 'Historic street · Islamic');
    });

    test('every place opens with its own data', () async {
      final repo = _repo();
      final provider = PlaceDetailsProvider(
        repo,
        'philae_temple',
        reports: MockReportsRepository(delay: Duration.zero),
      );
      await provider.load();
      expect(provider.details!.place.name, 'Philae Temple');
      expect(provider.details!.related, isNotEmpty);
    });

    test('Pyramids reviews: filter, helpful and report', () async {
      final provider = PlaceDetailsProvider(
        _repo(),
        'pyramids_of_giza',
        reports: MockReportsRepository(delay: Duration.zero),
      );
      await provider.load();
      final reviews = provider.reviews;
      expect(reviews.subject.isHotel, isFalse);
      expect(reviews.reviews, hasLength(4));
      expect(reviews.shares, [86, 9, 3, 1, 1]);
      expect(
        reviews.preview(PlaceDetailsProvider.reviewsPreview),
        hasLength(2),
      );

      reviews.setFilter(ReviewFilter.withPhotos);
      expect(reviews.filtered.every((r) => r.photos.isNotEmpty), isTrue);

      final first = reviews.filtered.first;
      final before = reviews.helpfulCount(first);
      expect(await reviews.toggleHelpful(first), isTrue);
      expect(reviews.helpfulCount(first), before + 1);
      expect(reviews.isHelpful(first.id), isTrue);

      expect(
        await reviews.reportReview(first, ReviewReportReason.spam),
        isTrue,
      );
    });

    test('posting a place review puts it first', () async {
      final repo = _repo();
      final review = await repo.postPlaceReview(
        'pyramids_of_giza',
        const ReviewDraft(
          rating: 5,
          travelType: TravelType.solo,
          title: 'Amazing',
          text: 'Go early.',
        ),
      );
      final d = await repo.getPlaceDetails('pyramids_of_giza');
      expect(d.reviews.first.id, review.id);
      expect(d.reviews.first.isMine, isTrue);
    });

    test('related places and most searched', () async {
      final repo = _repo();
      final related = await repo.getRelatedPlaces('pyramids_of_giza');
      expect(related, isNotEmpty);
      expect(related.any((p) => p.id == 'pyramids_of_giza'), isFalse);
      expect(related.first.name, 'Great Sphinx');

      final week = await repo.getMostSearched(SearchPeriod.week);
      final all = await repo.getMostSearched(SearchPeriod.allTime);
      expect(week, hasLength(10));
      expect(all.first.searchCount, greaterThan(week.first.searchCount));
    });

    test('unknown place is "not found"; overview toggles', () async {
      final provider = PlaceDetailsProvider(
        _repo(),
        'nope',
        reports: MockReportsRepository(delay: Duration.zero),
      );
      await provider.load();
      expect(provider.isNotFound, isTrue);

      provider.toggleOverview();
      expect(provider.overviewExpanded, isTrue);
    });
  });

  group('FiltersProvider', () {
    test('counts matching places as chips change', () async {
      final provider = FiltersProvider(_repo());
      await provider.load();
      final all = provider.count!;
      expect(provider.options!.cities, contains('Giza'));

      provider.toggleCategory('temples');
      await Future<void>.delayed(Duration.zero);
      expect(provider.count, lessThan(all));

      provider.setMinRating(4.9);
      provider.toggleFeature(PlaceFeature.openNow);
      await Future<void>.delayed(Duration.zero);
      expect(provider.filters.minRating, 4.9);
      expect(provider.canApply, isTrue);

      provider.reset();
      await Future<void>.delayed(Duration.zero);
      expect(provider.filters.isDefault, isTrue);
      expect(provider.count, all);
    });
  });

  group('NotificationsProvider', () {
    final now = DateTime(2026, 3, 12, 18);

    test('groups Today / Earlier and marks items read', () async {
      final provider = NotificationsProvider(
        _repo(clock: () => now),
        clock: () => now,
      );
      await provider.load();

      expect(provider.today, hasLength(3));
      expect(provider.earlier, hasLength(4));
      expect(provider.unreadCount, 3);

      await provider.markRead('n1');
      expect(provider.unreadCount, 2);

      await provider.markAllRead();
      expect(provider.unreadCount, 0);
    });

    test('reverts when marking read fails', () async {
      final repo = _repo(clock: () => now);
      final provider = NotificationsProvider(repo, clock: () => now);
      await provider.load();
      repo.failNextRequests = 1;

      final ok = await provider.markAllRead();
      expect(ok, isFalse);
      expect(provider.unreadCount, 3);
    });
  });

  group('SavedPlacesProvider', () {
    test('toggles, and reverts on failure', () async {
      final repo = _repo();
      final provider = SavedPlacesProvider(repo);
      await provider.ensureLoaded();

      expect(await provider.toggle('karnak_temple'), isTrue);
      expect(provider.isSaved('karnak_temple'), isTrue);

      repo.failNextRequests = 1;
      expect(await provider.toggle('karnak_temple'), isFalse);
      expect(provider.isSaved('karnak_temple'), isTrue);
    });
  });

  test('MainNavProvider switches tabs and resets to Home', () {
    final provider = MainNavProvider();
    provider.select(MainTab.hotels);
    expect(provider.tab, MainTab.hotels);
    provider.reset();
    expect(provider.tab, MainTab.home);
  });

  test('Formatters: compact counts, ratings and notification ages', () {
    expect(Formatters.compactCount(48200), '48.2k');
    expect(Formatters.compactCount(9000), '9k');
    expect(Formatters.compactCount(900), '900');
    expect(Formatters.rating(4.9), '4.9');

    final now = DateTime(2026, 3, 12, 18);
    expect(
      Formatters.relativeTime(now.subtract(const Duration(minutes: 10)), now),
      '10 min',
    );
    expect(
      Formatters.relativeTime(now.subtract(const Duration(hours: 3)), now),
      '3 h',
    );
    expect(
      Formatters.relativeTime(now.subtract(const Duration(days: 1)), now),
      'Yesterday',
    );
    expect(
      Formatters.relativeTime(now.subtract(const Duration(days: 3)), now),
      '3 days',
    );
  });
}
