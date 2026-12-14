import '../../../../core/resources/images.dart';
import '../../../home/data/models/place_details_model.dart';
import '../../../home/data/models/place_model.dart';
import '../../../home/data/repositories/mock_places_data.dart';
import '../models/scan_record.dart';

/// Sample data for Scan (Figma section 11). Real data comes from the
/// backend: the recognizer's answer is matched to a landmark or artifact
/// in our database.

/// An artifact or statue: not a place on its own, it is shown in a museum
/// or site ([hostPlaceId]) that trips can contain.
class MockArtifact {
  const MockArtifact({
    required this.place,
    required this.hostPlaceId,
    required this.details,
  });

  final PlaceModel place;
  final String hostPlaceId;
  final PlaceDetailsModel details;
}

const _goldenMask = PlaceModel(
  id: 'golden_mask_tutankhamun',
  name: 'Golden Mask of Tutankhamun',
  categoryIds: ['pharaonic', 'museums'],
  city: 'Giza',
  area: 'Grand Egyptian Museum',
  rating: 4.9,
  reviewCount: 21400,
  imageUrl: AppImages.placeGoldenMask,
  statusLabel: 'Open now',
);

PlaceModel _place(String id) =>
    MockPlacesData.places.firstWhere((p) => p.id == id);

/// Artifacts the recognizer can match (67:5495).
final Map<String, MockArtifact> mockArtifacts = {
  _goldenMask.id: MockArtifact(
    place: _goldenMask,
    hostPlaceId: 'grand_egyptian_museum',
    details: PlaceDetailsModel(
      place: _goldenMask,
      categoryBadge: 'Pharaonic · Artifact',
      eraBadge: '18th Dynasty',
      locationLabel: 'Grand Egyptian Museum · Giza',
      mapsQuery: 'Grand Egyptian Museum, Giza, Egypt',
      ticketsUrl: MockPlacesData.ticketsUrl,
      facts: const [
        PlaceFact(icon: FactIcon.hourglass, value: 'c. 1323 BC', label: 'Era'),
        PlaceFact(icon: FactIcon.weight, value: '10.2 kg', label: 'Solid gold'),
        PlaceFact(icon: FactIcon.ruler, value: '54 cm', label: 'Height'),
      ],
      overview:
          'Made for the boy king Tutankhamun, the mask is two layers of high-karat gold inlaid with lapis lazuli, quartz and colored glass. It covered the face of the royal mummy so the king\'s spirit could recognize his body in the afterlife.',
      timeline: const [
        TimelineEvent(
          year: '1332 BC',
          event: 'Tutankhamun becomes king at around nine years old',
        ),
        TimelineEvent(
          year: '1323 BC',
          event: 'Buried with the mask in tomb KV62, Valley of the Kings',
        ),
        TimelineEvent(
          year: '1922',
          event: 'Howard Carter discovers the sealed tomb',
        ),
        TimelineEvent(
          year: '1925',
          event: 'The mask is lifted from the royal mummy',
        ),
        TimelineEvent(
          year: '2025',
          event:
              'Shown in the Tutankhamun galleries of the Grand Egyptian Museum',
        ),
      ],
      related: [
        RelatedPlace(
          place: _place('valley_of_the_kings'),
          tag: 'Its tomb',
          priceLabel: 'EGP 750',
        ),
        RelatedPlace(
          place: _place('grand_egyptian_museum'),
          tag: 'Museum',
          priceLabel: 'EGP 1,700',
        ),
      ],
    ),
  ),
};

/// Other names the recognizer may answer with.
const Map<String, String> mockScanAliases = {
  'tutankhamun mask': 'golden_mask_tutankhamun',
  'mask of tutankhamun': 'golden_mask_tutankhamun',
  'tutankhamun s golden mask': 'golden_mask_tutankhamun',
  'king tut mask': 'golden_mask_tutankhamun',
  'great pyramid': 'pyramids_of_giza',
  'great pyramid of giza': 'pyramids_of_giza',
  'pyramids': 'pyramids_of_giza',
  'giza pyramids': 'pyramids_of_giza',
  'sphinx': 'great_sphinx',
  'great sphinx': 'great_sphinx',
  'karnak': 'karnak_temple',
  'abu simbel temples': 'abu_simbel',
  'mortuary temple of hatshepsut': 'temple_of_hatshepsut',
  'deir el bahari': 'temple_of_hatshepsut',
};

/// Recent scans (76:6167), relative to [now].
List<ScanRecord> mockRecentScans(DateTime now) {
  DateTime at(int daysAgo, int hour, int minute) {
    final d = DateTime(now.year, now.month, now.day - daysAgo, hour, minute);
    // Keep today's samples in the past.
    return d.isAfter(now) ? now.subtract(Duration(minutes: 5 + hour)) : d;
  }

  ScanRecord scan(
    String id,
    PlaceModel place,
    DateTime when,
    ScanSaveStatus status, {
    String? host,
    String? location,
  }) => ScanRecord(
    id: id,
    placeId: place.id,
    name: place.name,
    locationLabel: location ?? place.area,
    city: place.city,
    photoUrl: place.imageUrl ?? '',
    matchPercent: 96,
    scannedAt: when,
    hostPlaceId: host,
    status: status,
    tripId: status == ScanSaveStatus.savedToTrip ? 'trip_cairo_luxor' : null,
    tripName: status == ScanSaveStatus.savedToTrip
        ? 'Cairo & Luxor Highlights'
        : null,
    dayNumber: status == ScanSaveStatus.savedToTrip ? 1 : null,
  );

  return [
    scan(
      'scan_seed_1',
      _goldenMask,
      at(0, 16, 12),
      ScanSaveStatus.savedToTrip,
      host: 'grand_egyptian_museum',
    ),
    scan(
      'scan_seed_2',
      _place('great_sphinx'),
      at(0, 11, 30),
      ScanSaveStatus.savedToTrip,
    ),
    scan(
      'scan_seed_3',
      _place('temple_of_hatshepsut'),
      at(1, 18, 5),
      ScanSaveStatus.discoveries,
    ),
    scan(
      'scan_seed_4',
      _place('luxor_temple'),
      at(1, 14, 40),
      ScanSaveStatus.notSaved,
    ),
    scan(
      'scan_seed_5',
      _place('philae_temple'),
      at(16, 10, 0),
      ScanSaveStatus.discoveries,
      location: 'Aswan',
    ),
    scan(
      'scan_seed_6',
      _place('abu_simbel'),
      at(17, 9, 0),
      ScanSaveStatus.savedToTrip,
      location: 'Aswan',
    ),
    // Older than 30 days: no longer listed.
    scan(
      'scan_seed_old',
      _place('karnak_temple'),
      at(40, 9, 0),
      ScanSaveStatus.notSaved,
    ),
  ];
}
