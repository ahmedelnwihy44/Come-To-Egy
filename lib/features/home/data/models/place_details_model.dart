import '../../../../core/models/review.dart';
import 'place_model.dart';

/// Icon shown in a quick fact card.
enum FactIcon {
  clock,
  landmark,
  pyramids,
  footprints,
  hourglass,
  weight,
  ruler,
}

/// Quick fact card, e.g. "c. 2560 BC" / "Built".
class PlaceFact {
  const PlaceFact({
    required this.icon,
    required this.value,
    required this.label,
  });

  final FactIcon icon;
  final String value;
  final String label;

  factory PlaceFact.fromJson(Map<String, dynamic> json) => PlaceFact(
    icon: FactIcon.values.byName(json['icon'] as String),
    value: json['value'] as String,
    label: json['label'] as String,
  );

  Map<String, dynamic> toJson() => {
    'icon': icon.name,
    'value': value,
    'label': label,
  };
}

/// One row of the Timeline card.
class TimelineEvent {
  const TimelineEvent({required this.year, required this.event});

  final String year;
  final String event;

  factory TimelineEvent.fromJson(Map<String, dynamic> json) => TimelineEvent(
    year: json['year'] as String,
    event: json['event'] as String,
  );

  Map<String, dynamic> toJson() => {'year': year, 'event': event};
}

/// Related place card: the place plus a tag ("Next door") and price label.
class RelatedPlace {
  const RelatedPlace({required this.place, required this.tag, this.priceLabel});

  final PlaceModel place;
  final String tag;

  /// e.g. "EGP 1,700", "Included", "Free". Null hides the price.
  final String? priceLabel;

  factory RelatedPlace.fromJson(Map<String, dynamic> json) => RelatedPlace(
    place: PlaceModel.fromJson(json['place'] as Map<String, dynamic>),
    tag: json['tag'] as String,
    priceLabel: json['price_label'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'place': place.toJson(),
    'tag': tag,
    'price_label': priceLabel,
  };
}

/// Everything the Place details screen (126:9827) shows.
class PlaceDetailsModel {
  const PlaceDetailsModel({
    required this.place,
    required this.categoryBadge,
    required this.locationLabel,
    required this.mapsQuery,
    this.eraBadge,
    this.ticketsUrl,
    this.facts = const [],
    this.overview,
    this.timeline = const [],
    this.related = const [],
    this.ratingShares = const [],
    this.reviews = const [],
  });

  final PlaceModel place;

  /// e.g. "Pharaonic · Landmark".
  final String categoryBadge;

  /// e.g. "4th Dynasty".
  final String? eraBadge;

  /// e.g. "Giza Plateau · Giza".
  final String locationLabel;

  /// Text searched in Google Maps when the location link is tapped.
  final String mapsQuery;

  /// egymonuments.com page. Null = "Tickets unavailable" (126:10063).
  final String? ticketsUrl;
  final List<PlaceFact> facts;
  final String? overview;
  final List<TimelineEvent> timeline;
  final List<RelatedPlace> related;

  /// Ratings & reviews (270:10731): percent per star, 5 first.
  final List<int> ratingShares;

  /// Newest first.
  final List<Review> reviews;

  bool get hasTickets => ticketsUrl != null && ticketsUrl!.isNotEmpty;

  factory PlaceDetailsModel.fromJson(Map<String, dynamic> json) =>
      PlaceDetailsModel(
        place: PlaceModel.fromJson(json['place'] as Map<String, dynamic>),
        categoryBadge: json['category_badge'] as String,
        eraBadge: json['era_badge'] as String?,
        locationLabel: json['location_label'] as String,
        mapsQuery: json['maps_query'] as String,
        ticketsUrl: json['tickets_url'] as String?,
        facts: ((json['facts'] as List?) ?? const [])
            .map((f) => PlaceFact.fromJson(f as Map<String, dynamic>))
            .toList(),
        overview: json['overview'] as String?,
        timeline: ((json['timeline'] as List?) ?? const [])
            .map((e) => TimelineEvent.fromJson(e as Map<String, dynamic>))
            .toList(),
        related: ((json['related'] as List?) ?? const [])
            .map((r) => RelatedPlace.fromJson(r as Map<String, dynamic>))
            .toList(),
        ratingShares: [
          for (final s in (json['rating_shares'] as List?) ?? const [])
            s as int,
        ],
        reviews: ((json['reviews'] as List?) ?? const [])
            .map((r) => Review.fromJson(r as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'place': place.toJson(),
    'category_badge': categoryBadge,
    'era_badge': eraBadge,
    'location_label': locationLabel,
    'maps_query': mapsQuery,
    'tickets_url': ticketsUrl,
    'facts': facts.map((f) => f.toJson()).toList(),
    'overview': overview,
    'timeline': timeline.map((e) => e.toJson()).toList(),
    'related': related.map((r) => r.toJson()).toList(),
    'rating_shares': ratingShares,
    'reviews': reviews.map((r) => r.toJson()).toList(),
  };
}
