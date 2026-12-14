import '../../../../core/resources/images.dart';
import '../models/memories.dart';

/// Sample memory photos per trip and stop (Figma 50:5396, 50:5510).
/// Cairo & Luxor Highlights has 9 photos (one taken with Scan); Aswan &
/// Abu Simbel has 18 on 6 places. Islamic Cairo Weekend has none yet.

/// Photos already in My Discoveries (Scan photos outside any trip).
const int mockDiscoveriesCount = 7;

Map<String, List<MemoryPhoto>> mockMemoryPhotos(String tripId) {
  var n = 0;
  List<MemoryPhoto> photos(List<String> images, {int scanAt = -1}) => [
    for (var i = 0; i < images.length; i++)
      MemoryPhoto(
        id: '${tripId}_photo_${++n}',
        imageUrl: images[i],
        fromScan: i == scanAt,
      ),
  ];

  return switch (tripId) {
    'trip_cairo_luxor' => {
      'pyramids_of_giza': photos([
        AppImages.placePyramids,
        AppImages.placeSphinx,
        AppImages.placeWhiteDesert,
      ]),
      'grand_egyptian_museum': photos([
        AppImages.placeGem,
        AppImages.placeValleyOfKings,
      ], scanAt: 1),
      'nile_dinner_cruise': photos([AppImages.placeNileCruise]),
      'hanging_church': photos([
        AppImages.placeHangingChurch,
        AppImages.placeCitadel,
        AppImages.placeMuizz,
      ]),
    },
    'trip_aswan' => {
      'philae_temple': photos([
        AppImages.placePhilae,
        AppImages.placeEdfu,
        AppImages.placeLuxorTemple,
      ]),
      'felucca_sunset_ride': photos([
        AppImages.placeNileCruise,
        AppImages.placePhilae,
        AppImages.placeKarnak,
      ]),
      'abu_simbel': photos([
        AppImages.placeAbuSimbel,
        AppImages.placeHatshepsut,
        AppImages.placeValleyOfKings,
      ], scanAt: 0),
      'temple_of_edfu': photos([
        AppImages.placeEdfu,
        AppImages.placeKarnak,
        AppImages.placeLuxorTemple,
      ]),
      'kom_ombo_temple': photos([
        AppImages.placeKarnak,
        AppImages.placeEdfu,
        AppImages.placePhilae,
      ]),
      'aswan_high_dam': photos([
        AppImages.placeNileCruise,
        AppImages.placeAbuSimbel,
        AppImages.placeWhiteDesert,
      ]),
    },
    _ => {},
  };
}
