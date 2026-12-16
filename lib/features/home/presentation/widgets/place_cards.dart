import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/landmark_cards.dart';
import '../../../../providers/saved_places_provider.dart';
import '../../data/models/place_details_model.dart';
import '../../data/models/place_model.dart';
import '../home_navigation.dart';

/// Place cards wired to the app: tap opens Place details with the place's
/// id, the heart / bookmark toggles it in [SavedPlacesProvider].

LandmarkCardData _data(PlaceModel p, {required bool cityOnly}) =>
    LandmarkCardData(
      name: p.name,
      location: cityOnly ? p.city : p.area,
      rating: p.rating,
      reviewCount: p.reviewCount,
      imageUrl: p.imageUrl,
      searchCount: p.searchCount,
      statusLabel: p.statusLabel,
    );

Future<void> toggleSaved(BuildContext context, String id) async {
  final ok = await context.read<SavedPlacesProvider>().toggle(id);
  if (!ok && context.mounted) showAppSnackBar(context, AppStrings.errorGeneric);
}

/// Most searched rail card.
class PlaceCompactCard extends StatelessWidget {
  const PlaceCompactCard({super.key, required this.place});

  final PlaceModel place;

  @override
  Widget build(BuildContext context) {
    final saved = context.select<SavedPlacesProvider, bool>(
      (p) => p.isSaved(place.id),
    );
    return LandmarkCardCompact(
      data: _data(place, cityOnly: true),
      isSaved: saved,
      onTap: () => openPlaceDetails(context, place.id),
      onSaveTap: () => toggleSaved(context, place.id),
    );
  }
}

/// List row card (search results, category lists).
class PlaceListCard extends StatelessWidget {
  const PlaceListCard({
    super.key,
    required this.place,
    this.showSearches = false,
  });

  final PlaceModel place;

  /// Most searched rows show "12.4k searches" (220:10481).
  final bool showSearches;

  @override
  Widget build(BuildContext context) {
    final saved = context.select<SavedPlacesProvider, bool>(
      (p) => p.isSaved(place.id),
    );
    return LandmarkCardHorizontal(
      data: _data(place, cityOnly: false),
      showSearches: showSearches,
      isSaved: saved,
      onTap: () => openPlaceDetails(context, place.id),
      onSaveTap: () => toggleSaved(context, place.id),
    );
  }
}

/// Related places card on Place details.
class RelatedPlaceCard extends StatelessWidget {
  const RelatedPlaceCard({super.key, required this.related});

  final RelatedPlace related;

  @override
  Widget build(BuildContext context) {
    final id = related.place.id;
    final saved = context.select<SavedPlacesProvider, bool>(
      (p) => p.isSaved(id),
    );
    return LandmarkCardVertical(
      data: _data(related.place, cityOnly: false),
      tag: related.tag,
      priceLabel: related.priceLabel,
      isSaved: saved,
      onTap: () => openPlaceDetails(context, id),
      onSaveTap: () => toggleSaved(context, id),
    );
  }
}
