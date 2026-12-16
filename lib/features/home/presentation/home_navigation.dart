import 'package:flutter/material.dart';

import '../../../core/routes/routes_manager.dart';
import '../data/models/place_filters.dart';

/// Arguments for [RoutesManager.categoryDetails].
class CategoryDetailsArgs {
  const CategoryDetailsArgs(this.categoryId);

  final String categoryId;
}

/// Arguments for [RoutesManager.placeDetails].
class PlaceDetailsArgs {
  const PlaceDetailsArgs(this.placeId);

  final String placeId;
}

/// Arguments for [RoutesManager.searchResults]: a text [query], or the
/// [filters] picked in the Filters sheet. Neither = empty search box.
class SearchArgs {
  const SearchArgs({this.query, this.filters});

  final String? query;
  final PlaceFilters? filters;
}

/// Place details hides the bottom nav (CLAUDE.md §5), so it opens on the
/// root navigator, above the main screen. Works from any screen.
Future<void> openPlaceDetails(BuildContext context, String placeId) =>
    Navigator.of(context, rootNavigator: true).pushNamed(
      RoutesManager.placeDetails,
      arguments: PlaceDetailsArgs(placeId),
    );

/// Arguments for [RoutesManager.relatedPlaces].
class RelatedPlacesArgs {
  const RelatedPlacesArgs({required this.placeId, required this.placeName});

  final String placeId;
  final String placeName;
}

/// Related places (345:11550) opens over Place details, without the nav.
Future<void> openRelatedPlaces(
  BuildContext context, {
  required String placeId,
  required String placeName,
}) => Navigator.of(context, rootNavigator: true).pushNamed(
  RoutesManager.relatedPlaces,
  arguments: RelatedPlacesArgs(placeId: placeId, placeName: placeName),
);

/// Most searched (220:10481) keeps the bottom nav: Home tab navigator.
Future<void> openMostSearched(BuildContext context) =>
    Navigator.of(context).pushNamed(RoutesManager.mostSearched);

/// Category, search and the other Home screens keep the bottom nav, so they
/// open inside the Home tab's navigator.
Future<void> openCategory(BuildContext context, String categoryId) =>
    Navigator.of(context).pushNamed(
      RoutesManager.categoryDetails,
      arguments: CategoryDetailsArgs(categoryId),
    );

Future<void> openSearch(
  BuildContext context, {
  String? query,
  PlaceFilters? filters,
}) => Navigator.of(context).pushNamed(
  RoutesManager.searchResults,
  arguments: SearchArgs(query: query, filters: filters),
);
