import '../../../../core/models/review.dart';
import '../../../../core/resources/images.dart';
import '../models/category_model.dart';
import '../models/notification_model.dart';
import '../models/place_details_model.dart';
import '../models/place_model.dart';

/// Sample content from the Figma frames (Home 36:813, categories 37:1233 to
/// 39:2586, search 37:979, place details 126:9827 / 126:10063,
/// notifications 110:12215). Mock only: real values come from the backend.
class MockPlacesData {
  MockPlacesData._();

  static const String ticketsUrl = 'https://egymonuments.com';

  /// Categories whose places sell tickets on egymonuments.com in the mock.
  static const Set<String> ticketedCategories = {
    'pharaonic',
    'temples',
    'museums',
    'greco_roman',
  };

  // ---------------------------------------------------------------------------
  // Categories (All categories 109:11875, in Figma order)
  // ---------------------------------------------------------------------------

  static const List<CategoryModel> categories = [
    CategoryModel(
      id: 'pharaonic',
      name: 'Pharaonic',
      shortName: 'Pharaonic',
      title: 'Pharaonic Egypt',
      description:
          'Walk among the wonders of ancient Egypt: pyramids, royal tombs and colossal statues left by the pharaohs.',
      imageUrl: AppImages.placePyramids,
      placeCount: 32,
      countLabel: '32 places',
      areasLabel: 'Giza, Luxor, Aswan',
      cities: ['Giza', 'Luxor', 'Aswan'],
    ),
    CategoryModel(
      id: 'islamic',
      name: 'Islamic & Religious',
      shortName: 'Islamic',
      title: 'Islamic & Religious',
      description:
          'Grand mosques, fortified citadels and sacred sites that tell a thousand years of faith and history.',
      imageUrl: AppImages.placeCitadel,
      placeCount: 28,
      countLabel: '28 places',
      areasLabel: 'Cairo, Sinai, Alexandria',
      cities: ['Cairo', 'Sinai', 'Alexandria'],
    ),
    CategoryModel(
      id: 'coptic',
      name: 'Coptic',
      shortName: 'Coptic',
      title: 'Coptic Heritage',
      description:
          'Ancient churches, monasteries and icons from one of the oldest Christian communities in the world.',
      imageUrl: AppImages.placeHangingChurch,
      placeCount: 14,
      countLabel: '14 places',
      areasLabel: 'Old Cairo, Red Sea',
      cities: ['Old Cairo', 'Red Sea', 'Beheira'],
    ),
    CategoryModel(
      id: 'temples',
      name: 'Temples',
      shortName: 'Temples',
      title: 'Ancient Temples',
      description:
          'Colossal columns, carved walls and sacred lakes along the Nile, from Karnak to Abu Simbel.',
      imageUrl: AppImages.placeKarnak,
      placeCount: 21,
      countLabel: '21 places',
      areasLabel: 'Luxor, Aswan, Edfu',
      cities: ['Luxor', 'Aswan', 'Edfu'],
    ),
    CategoryModel(
      id: 'museums',
      name: 'Museums',
      shortName: 'Museums',
      title: 'Museums',
      description:
          'See royal treasures, mummies and everyday objects from 5,000 years of Egyptian history.',
      imageUrl: AppImages.placeGem,
      placeCount: 18,
      countLabel: '18 places',
      areasLabel: 'Cairo, Giza, Luxor',
      cities: ['Cairo', 'Giza', 'Luxor'],
    ),
    CategoryModel(
      id: 'nile_cruises',
      name: 'Nile Cruises',
      shortName: 'Nile',
      title: 'Nile Cruises',
      description:
          'Float past temples and palm-lined banks on a cruise ship, a dahabiya or a classic felucca.',
      imageUrl: AppImages.placeNileCruise,
      placeCount: 12,
      countLabel: '12 trips',
      areasLabel: 'Luxor, Aswan, Cairo',
      cities: ['Luxor', 'Aswan', 'Cairo'],
    ),
    CategoryModel(
      id: 'sea_beaches',
      name: 'Sea & Beaches',
      shortName: 'Beaches',
      title: 'Sea & Beaches',
      description:
          'Coral reefs, clear water and golden shores for diving, snorkeling or simply relaxing.',
      imageUrl: AppImages.placeRasMohammed,
      placeCount: 16,
      countLabel: '16 places',
      areasLabel: 'Red Sea, Sinai, North Coast',
      cities: ['Red Sea', 'Sinai', 'North Coast'],
    ),
    CategoryModel(
      id: 'free_tours',
      name: 'Free Tours',
      shortName: 'Tours',
      title: 'Free Tours',
      description:
          'Self-guided and open adventures: deserts, oases and mountain trails you can explore your own way.',
      imageUrl: AppImages.placeWhiteDesert,
      placeCount: 10,
      countLabel: '10 tours',
      areasLabel: 'Deserts, oases, mountains',
      cities: ['Western Desert', 'Sinai', 'Fayoum'],
    ),
    CategoryModel(
      id: 'historic_streets',
      name: 'Historic Streets',
      shortName: 'Streets',
      title: 'Historic Streets',
      description:
          'Stroll through living history: medieval lanes, old bazaars and grand downtown boulevards.',
      imageUrl: AppImages.placeMuizz,
      placeCount: 9,
      countLabel: '9 places',
      areasLabel: 'Cairo, Rosetta, Alexandria',
      cities: ['Cairo', 'Rosetta', 'Alexandria'],
    ),
    CategoryModel(
      id: 'greco_roman',
      name: 'Greco-Roman',
      shortName: 'Greco-Roman',
      title: 'Greco-Roman',
      description:
          'Theatres, catacombs and columns from the age of the Ptolemies and Rome, centred on Alexandria.',
      imageUrl: AppImages.placeKomElDikka,
      placeCount: 11,
      countLabel: '11 places',
      areasLabel: 'Alexandria, Aswan',
      cities: ['Alexandria', 'Aswan', 'Fayoum'],
    ),
  ];

  /// Home Categories row (5 mini tiles, Figma order).
  static const List<String> homeCategoryIds = [
    'pharaonic',
    'islamic',
    'coptic',
    'temples',
    'museums',
  ];

  /// Filters sheet category chips (Figma 110:11989).
  static const List<String> filterCategoryIds = [
    'pharaonic',
    'islamic',
    'temples',
    'museums',
    'sea_beaches',
  ];

  static const List<String> filterCities = [
    'Cairo',
    'Giza',
    'Luxor',
    'Aswan',
    'Alexandria',
    'Red Sea',
  ];

  static const List<double> filterRatings = [4.0, 4.5];

  // ---------------------------------------------------------------------------
  // Places (category order from the Figma category frames)
  // ---------------------------------------------------------------------------

  static const _open = 'Open now';
  static const _openNow = {PlaceFeature.openNow};

  static const List<PlaceModel> places = [
    // Pharaonic (37:1233)
    PlaceModel(
      id: 'pyramids_of_giza',
      name: 'Pyramids of Giza',
      categoryIds: ['pharaonic'],
      city: 'Giza',
      area: 'Giza Plateau',
      rating: 4.9,
      reviewCount: 48200,
      searchCount: 12400,
      imageUrl: AppImages.placePyramids,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'great_sphinx',
      name: 'Great Sphinx',
      categoryIds: ['pharaonic'],
      city: 'Giza',
      area: 'Giza Plateau',
      rating: 4.8,
      reviewCount: 31500,
      searchCount: 4100,
      imageUrl: AppImages.placeSphinx,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'valley_of_the_kings',
      name: 'Valley of the Kings',
      categoryIds: ['pharaonic'],
      city: 'Luxor',
      area: 'Luxor · West Bank',
      rating: 4.8,
      reviewCount: 18900,
      searchCount: 3900,
      imageUrl: AppImages.placeValleyOfKings,
      statusLabel: _open,
      features: _openNow,
    ),
    PlaceModel(
      id: 'abu_simbel',
      name: 'Abu Simbel Temples',
      categoryIds: ['pharaonic', 'temples'],
      city: 'Aswan',
      area: 'Aswan · Lake Nasser',
      rating: 4.9,
      reviewCount: 15100,
      searchCount: 8100,
      imageUrl: AppImages.placeAbuSimbel,
      statusLabel: _open,
      features: _openNow,
    ),
    PlaceModel(
      id: 'temple_of_hatshepsut',
      name: 'Temple of Hatshepsut',
      categoryIds: ['pharaonic'],
      city: 'Luxor',
      area: 'Luxor · West Bank',
      rating: 4.7,
      reviewCount: 7200,
      searchCount: 2600,
      imageUrl: AppImages.placeHatshepsut,
      statusLabel: _open,
      features: _openNow,
    ),

    // Islamic & Religious (39:1362)
    PlaceModel(
      id: 'citadel_of_saladin',
      name: 'Citadel of Saladin',
      categoryIds: ['islamic'],
      city: 'Cairo',
      area: 'Cairo · Citadel',
      rating: 4.8,
      reviewCount: 22300,
      searchCount: 3400,
      imageUrl: AppImages.placeCitadel,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'al_azhar_mosque',
      name: 'Al-Azhar Mosque',
      categoryIds: ['islamic'],
      city: 'Cairo',
      area: 'Cairo · Al-Azhar',
      rating: 4.8,
      reviewCount: 14700,
      searchCount: 1900,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'sultan_hassan_mosque',
      name: 'Sultan Hassan Mosque',
      categoryIds: ['islamic'],
      city: 'Cairo',
      area: 'Cairo · Al-Khalifa',
      rating: 4.8,
      reviewCount: 9100,
      searchCount: 1500,
      statusLabel: _open,
      features: _openNow,
    ),
    PlaceModel(
      id: 'ibn_tulun_mosque',
      name: 'Ibn Tulun Mosque',
      categoryIds: ['islamic'],
      city: 'Cairo',
      area: 'Cairo · Sayeda Zeinab',
      rating: 4.7,
      reviewCount: 6300,
      searchCount: 900,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'st_catherines_monastery',
      name: 'St. Catherine’s Monastery',
      categoryIds: ['islamic'],
      city: 'Sinai',
      area: 'South Sinai',
      rating: 4.8,
      reviewCount: 8800,
      searchCount: 1200,
      statusLabel: _open,
      features: _openNow,
    ),

    // Coptic (39:1515)
    PlaceModel(
      id: 'hanging_church',
      name: 'The Hanging Church',
      categoryIds: ['coptic'],
      city: 'Old Cairo',
      area: 'Old Cairo',
      rating: 4.8,
      reviewCount: 11200,
      searchCount: 2100,
      imageUrl: AppImages.placeHangingChurch,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'coptic_museum',
      name: 'Coptic Museum',
      categoryIds: ['coptic', 'museums'],
      city: 'Old Cairo',
      area: 'Old Cairo',
      rating: 4.7,
      reviewCount: 6900,
      searchCount: 800,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.wheelchair},
    ),
    PlaceModel(
      id: 'abu_serga_church',
      name: 'Abu Serga Church',
      categoryIds: ['coptic'],
      city: 'Old Cairo',
      area: 'Old Cairo',
      rating: 4.6,
      reviewCount: 3400,
      searchCount: 500,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'monastery_of_st_anthony',
      name: 'Monastery of St. Anthony',
      categoryIds: ['coptic'],
      city: 'Red Sea',
      area: 'Red Sea',
      rating: 4.8,
      reviewCount: 2100,
      searchCount: 300,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'wadi_el_natrun',
      name: 'Wadi El Natrun Monasteries',
      categoryIds: ['coptic'],
      city: 'Beheira',
      area: 'Beheira',
      rating: 4.7,
      reviewCount: 1800,
      searchCount: 250,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.freeEntry},
    ),

    // Temples (39:1668)
    PlaceModel(
      id: 'karnak_temple',
      name: 'Karnak Temple',
      categoryIds: ['temples'],
      city: 'Luxor',
      area: 'Luxor · East Bank',
      rating: 4.9,
      reviewCount: 12400,
      searchCount: 9800,
      imageUrl: AppImages.placeKarnak,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'luxor_temple',
      name: 'Luxor Temple',
      categoryIds: ['temples'],
      city: 'Luxor',
      area: 'Luxor · Corniche',
      rating: 4.8,
      reviewCount: 9800,
      searchCount: 3600,
      imageUrl: AppImages.placeLuxorTemple,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.wheelchair},
    ),
    PlaceModel(
      id: 'philae_temple',
      name: 'Philae Temple',
      categoryIds: ['temples'],
      city: 'Aswan',
      area: 'Aswan · Agilkia Island',
      rating: 4.8,
      reviewCount: 5600,
      searchCount: 2300,
      imageUrl: AppImages.placePhilae,
      statusLabel: _open,
      features: _openNow,
    ),
    PlaceModel(
      id: 'temple_of_edfu',
      name: 'Temple of Edfu',
      categoryIds: ['temples'],
      city: 'Edfu',
      area: 'Edfu · Aswan',
      rating: 4.7,
      reviewCount: 4100,
      searchCount: 1400,
      imageUrl: AppImages.placeEdfu,
      statusLabel: _open,
      features: _openNow,
    ),

    // Museums (39:1821)
    PlaceModel(
      id: 'grand_egyptian_museum',
      name: 'Grand Egyptian Museum',
      categoryIds: ['museums'],
      city: 'Giza',
      area: 'Giza · Pyramids',
      rating: 4.9,
      reviewCount: 19600,
      searchCount: 7600,
      imageUrl: AppImages.placeGem,
      statusLabel: _open,
      features: {
        PlaceFeature.openNow,
        PlaceFeature.familyFriendly,
        PlaceFeature.wheelchair,
      },
    ),
    PlaceModel(
      id: 'egyptian_museum',
      name: 'The Egyptian Museum',
      categoryIds: ['museums'],
      city: 'Cairo',
      area: 'Cairo · Tahrir',
      rating: 4.7,
      reviewCount: 25300,
      searchCount: 4300,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'nmec',
      name: 'Nat. Museum of Civilization',
      categoryIds: ['museums'],
      city: 'Cairo',
      area: 'Cairo · Fustat',
      rating: 4.8,
      reviewCount: 8200,
      searchCount: 2000,
      statusLabel: _open,
      features: {
        PlaceFeature.openNow,
        PlaceFeature.familyFriendly,
        PlaceFeature.wheelchair,
      },
    ),
    PlaceModel(
      id: 'luxor_museum',
      name: 'Luxor Museum',
      categoryIds: ['museums'],
      city: 'Luxor',
      area: 'Luxor · Corniche',
      rating: 4.7,
      reviewCount: 3900,
      searchCount: 700,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.wheelchair},
    ),
    PlaceModel(
      id: 'nubian_museum',
      name: 'Nubian Museum',
      categoryIds: ['museums'],
      city: 'Aswan',
      area: 'Aswan',
      rating: 4.7,
      reviewCount: 2700,
      searchCount: 600,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),

    // Nile Cruises (39:1974)
    PlaceModel(
      id: 'luxor_aswan_cruise',
      name: 'Luxor to Aswan, 4 nights',
      categoryIds: ['nile_cruises'],
      city: 'Luxor',
      area: 'Luxor',
      rating: 4.8,
      reviewCount: 3200,
      searchCount: 1100,
      imageUrl: AppImages.placeNileCruise,
      statusLabel: 'Daily',
      features: {PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'felucca_sunset_sail',
      name: 'Felucca sunset sail',
      categoryIds: ['nile_cruises'],
      city: 'Aswan',
      area: 'Aswan',
      rating: 4.9,
      reviewCount: 4500,
      searchCount: 1000,
      statusLabel: 'Daily',
      features: {PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'nile_dinner_cruise',
      name: 'Nile dinner cruise',
      categoryIds: ['nile_cruises'],
      city: 'Cairo',
      area: 'Cairo · Corniche',
      rating: 4.5,
      reviewCount: 6100,
      searchCount: 950,
      statusLabel: 'Daily',
      features: {PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'dahabiya_sailing',
      name: 'Dahabiya sailing',
      categoryIds: ['nile_cruises'],
      city: 'Aswan',
      area: 'Esna to Aswan',
      rating: 4.9,
      reviewCount: 900,
      searchCount: 200,
      statusLabel: 'Weekly',
    ),
    PlaceModel(
      id: 'lake_nasser_cruise',
      name: 'Lake Nasser cruise',
      categoryIds: ['nile_cruises'],
      city: 'Aswan',
      area: 'Aswan · Abu Simbel',
      rating: 4.7,
      reviewCount: 650,
      searchCount: 150,
      statusLabel: 'Weekly',
    ),

    // Sea & Beaches (39:2127)
    PlaceModel(
      id: 'ras_mohammed',
      name: 'Ras Mohammed',
      categoryIds: ['sea_beaches'],
      city: 'Sinai',
      area: 'Sharm El Sheikh',
      rating: 4.9,
      reviewCount: 7700,
      searchCount: 2500,
      imageUrl: AppImages.placeRasMohammed,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'blue_hole',
      name: 'The Blue Hole',
      categoryIds: ['sea_beaches'],
      city: 'Sinai',
      area: 'Dahab',
      rating: 4.8,
      reviewCount: 5200,
      searchCount: 1700,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'giftun_island',
      name: 'Giftun Island',
      categoryIds: ['sea_beaches'],
      city: 'Red Sea',
      area: 'Hurghada',
      rating: 4.7,
      reviewCount: 4900,
      searchCount: 1300,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'abu_dabbab_bay',
      name: 'Abu Dabbab Bay',
      categoryIds: ['sea_beaches'],
      city: 'Red Sea',
      area: 'Marsa Alam',
      rating: 4.8,
      reviewCount: 2400,
      searchCount: 600,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'montaza_beach',
      name: 'Montaza Beach',
      categoryIds: ['sea_beaches'],
      city: 'Alexandria',
      area: 'Alexandria',
      rating: 4.4,
      reviewCount: 3100,
      searchCount: 650,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.familyFriendly},
    ),

    // Free Tours (39:2280)
    PlaceModel(
      id: 'white_desert',
      name: 'White Desert',
      categoryIds: ['free_tours'],
      city: 'Western Desert',
      area: 'Farafra',
      rating: 4.9,
      reviewCount: 2200,
      searchCount: 900,
      imageUrl: AppImages.placeWhiteDesert,
      statusLabel: 'Year-round',
      features: {PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'siwa_oasis',
      name: 'Siwa Oasis',
      categoryIds: ['free_tours'],
      city: 'Western Desert',
      area: 'Matrouh',
      rating: 4.8,
      reviewCount: 3000,
      searchCount: 1200,
      statusLabel: 'Year-round',
      features: {PlaceFeature.freeEntry, PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'mount_sinai_sunrise',
      name: 'Mount Sinai sunrise',
      categoryIds: ['free_tours'],
      city: 'Sinai',
      area: 'South Sinai',
      rating: 4.8,
      reviewCount: 4400,
      searchCount: 1100,
      statusLabel: 'Year-round',
      features: {PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'wadi_el_rayan',
      name: 'Wadi El Rayan',
      categoryIds: ['free_tours'],
      city: 'Fayoum',
      area: 'Fayoum',
      rating: 4.6,
      reviewCount: 1900,
      searchCount: 500,
      statusLabel: 'Year-round',
      features: {PlaceFeature.familyFriendly},
    ),
    PlaceModel(
      id: 'colored_canyon',
      name: 'Colored Canyon',
      categoryIds: ['free_tours'],
      city: 'Sinai',
      area: 'Nuweiba',
      rating: 4.7,
      reviewCount: 1300,
      searchCount: 400,
      statusLabel: 'Year-round',
    ),

    // Historic Streets (39:2433)
    PlaceModel(
      id: 'al_muizz_street',
      name: 'Al-Muizz Street',
      categoryIds: ['historic_streets', 'islamic'],
      city: 'Cairo',
      area: 'Cairo · Gamaleya',
      rating: 4.8,
      reviewCount: 9400,
      searchCount: 5200,
      imageUrl: AppImages.placeMuizz,
      statusLabel: 'Open 24 h',
      features: {
        PlaceFeature.openNow,
        PlaceFeature.freeEntry,
        PlaceFeature.familyFriendly,
      },
    ),
    PlaceModel(
      id: 'khan_el_khalili',
      name: 'Khan El Khalili',
      categoryIds: ['historic_streets'],
      city: 'Cairo',
      area: 'Cairo · Al-Hussein',
      rating: 4.6,
      reviewCount: 28100,
      searchCount: 4000,
      statusLabel: _open,
      features: {
        PlaceFeature.openNow,
        PlaceFeature.freeEntry,
        PlaceFeature.familyFriendly,
      },
    ),
    PlaceModel(
      id: 'bab_zuweila',
      name: 'Bab Zuweila',
      categoryIds: ['historic_streets'],
      city: 'Cairo',
      area: 'Cairo · Islamic Cairo',
      rating: 4.7,
      reviewCount: 3600,
      searchCount: 700,
      statusLabel: _open,
      features: _openNow,
    ),
    PlaceModel(
      id: 'downtown_cairo',
      name: 'Downtown Cairo',
      categoryIds: ['historic_streets'],
      city: 'Cairo',
      area: 'Cairo · Downtown',
      rating: 4.4,
      reviewCount: 5000,
      searchCount: 800,
      statusLabel: _open,
      features: {PlaceFeature.openNow, PlaceFeature.freeEntry},
    ),
    PlaceModel(
      id: 'rashid_old_houses',
      name: 'Old houses of Rashid',
      categoryIds: ['historic_streets'],
      city: 'Rosetta',
      area: 'Rosetta',
      rating: 4.5,
      reviewCount: 800,
      searchCount: 150,
      statusLabel: _open,
      features: _openNow,
    ),

    // Greco-Roman (39:2586)
    PlaceModel(
      id: 'kom_el_dikka',
      name: 'Kom El Dikka Theatre',
      categoryIds: ['greco_roman'],
      city: 'Alexandria',
      area: 'Alexandria',
      rating: 4.6,
      reviewCount: 2900,
      searchCount: 600,
      imageUrl: AppImages.placeKomElDikka,
      statusLabel: _open,
      features: _openNow,
    ),
    PlaceModel(
      id: 'pompeys_pillar',
      name: 'Pompey’s Pillar',
      categoryIds: ['greco_roman'],
      city: 'Alexandria',
      area: 'Alexandria · Karmouz',
      rating: 4.5,
      reviewCount: 4200,
      searchCount: 700,
      statusLabel: _open,
      features: _openNow,
    ),
    PlaceModel(
      id: 'kom_el_shoqafa',
      name: 'Kom El Shoqafa Catacombs',
      categoryIds: ['greco_roman'],
      city: 'Alexandria',
      area: 'Alexandria',
      rating: 4.7,
      reviewCount: 3300,
      searchCount: 500,
      statusLabel: _open,
      features: _openNow,
    ),
    PlaceModel(
      id: 'bibliotheca_alexandrina',
      name: 'Bibliotheca Alexandrina',
      categoryIds: ['greco_roman', 'museums'],
      city: 'Alexandria',
      area: 'Alexandria · Shatby',
      rating: 4.8,
      reviewCount: 12600,
      searchCount: 1800,
      statusLabel: _open,
      features: {
        PlaceFeature.openNow,
        PlaceFeature.familyFriendly,
        PlaceFeature.wheelchair,
      },
    ),
    PlaceModel(
      id: 'temple_of_kom_ombo',
      name: 'Temple of Kom Ombo',
      categoryIds: ['greco_roman'],
      city: 'Aswan',
      area: 'Kom Ombo · Aswan',
      rating: 4.8,
      reviewCount: 6000,
      searchCount: 1000,
      statusLabel: _open,
      features: _openNow,
    ),
  ];

  // ---------------------------------------------------------------------------
  // Full details from Figma (126:9827 Pyramids, 126:10063 Al-Muizz). Other
  // places get details built from their card data (see the mock repository).
  // ---------------------------------------------------------------------------

  static const Map<String, PlaceDetailsExtras> detailsExtras = {
    'pyramids_of_giza': PlaceDetailsExtras(
      categoryBadge: 'Pharaonic · Landmark',
      eraBadge: '4th Dynasty',
      locationLabel: 'Giza Plateau · Giza',
      facts: [
        PlaceFact(icon: FactIcon.clock, value: 'c. 2560 BC', label: 'Built'),
        PlaceFact(
          icon: FactIcon.landmark,
          value: '146 m',
          label: 'Great Pyramid',
        ),
        PlaceFact(
          icon: FactIcon.pyramids,
          value: '3 + Sphinx',
          label: 'Pyramids',
        ),
      ],
      overview:
          'The last surviving wonder of the ancient world. Khufu, Khafre and Menkaure built these royal tombs over three generations, guarded by the Great Sphinx. Walk the plateau, go inside a pyramid and catch the view from the panorama point.',
      timeline: [
        TimelineEvent(
          year: '2560 BC',
          event: 'Khufu completes the Great Pyramid',
        ),
        TimelineEvent(
          year: '2530 BC',
          event: 'Khafre builds his pyramid and the Great Sphinx',
        ),
        TimelineEvent(
          year: '2510 BC',
          event: 'Menkaure adds the third, smallest pyramid',
        ),
        TimelineEvent(
          year: '1979',
          event: 'Listed as a UNESCO World Heritage Site',
        ),
        TimelineEvent(
          year: '2025',
          event: 'The Grand Egyptian Museum opens beside the plateau',
        ),
      ],
      related: [
        RelatedRef('great_sphinx', tag: 'Next door', priceLabel: 'Included'),
        RelatedRef(
          'grand_egyptian_museum',
          tag: '2 km away',
          priceLabel: 'EGP 1,700',
        ),
      ],
    ),
    'al_muizz_street': PlaceDetailsExtras(
      categoryBadge: 'Historic street · Islamic',
      eraBadge: 'Fatimid era',
      locationLabel: 'Gamaleya · Islamic Cairo',
      facts: [
        PlaceFact(icon: FactIcon.clock, value: '969 AD', label: 'Founded'),
        PlaceFact(icon: FactIcon.footprints, value: '1 km', label: 'Length'),
        PlaceFact(icon: FactIcon.landmark, value: '30+', label: 'Monuments'),
      ],
      overview:
          'The grand avenue of Fatimid Cairo, lined with mosques, madrasas, sabils and old houses from a thousand years of history. It is best at sunset, when the lanterns light up the stone facades and the street fills with life.',
      timeline: [
        TimelineEvent(
          year: '969 AD',
          event: 'The Fatimids found Cairo and lay out its main street',
        ),
        TimelineEvent(
          year: '1285',
          event: 'Sultan Qalawun builds his hospital and mosque complex',
        ),
        TimelineEvent(
          year: '1386',
          event: 'Sultan Barquq adds his madrasa and khanqah',
        ),
        TimelineEvent(
          year: '1997',
          event: 'A major restoration of the street begins',
        ),
        TimelineEvent(
          year: '2008',
          event: 'Opens as a pedestrian-friendly open-air museum',
        ),
      ],
      related: [
        RelatedRef(
          'citadel_of_saladin',
          tag: '15 min away',
          priceLabel: 'EGP 550',
        ),
        RelatedRef('hanging_church', tag: 'Old Cairo', priceLabel: 'Free'),
      ],
    ),
  };

  // ---------------------------------------------------------------------------
  // Notifications (110:12215): age of each item relative to "now".
  // ---------------------------------------------------------------------------

  static List<NotificationModel> notifications(DateTime now) => [
    NotificationModel(
      id: 'n1',
      kind: NotificationKind.tripPlan,
      title: 'Your Luxor trip plan is ready',
      body: 'Smart Trip built a 3-day plan within your EGP 6,000 budget.',
      createdAt: now.subtract(const Duration(minutes: 10)),
    ),
    NotificationModel(
      id: 'n2',
      kind: NotificationKind.booking,
      title: 'Booking confirmed',
      body: 'Nile Corniche Grand Hotel, 14 to 17 Jan. Tap to see your booking.',
      createdAt: now.subtract(const Duration(hours: 1)),
    ),
    NotificationModel(
      id: 'n3',
      kind: NotificationKind.budget,
      title: 'Budget alert',
      body: 'You have used 80% of your Cairo trip budget.',
      createdAt: now.subtract(const Duration(hours: 3)),
    ),
    NotificationModel(
      id: 'n4',
      kind: NotificationKind.review,
      title: 'Your review got 12 likes',
      body: 'Travelers found your review of Karnak Temple helpful.',
      createdAt: now.subtract(const Duration(days: 1)),
      isRead: true,
    ),
    NotificationModel(
      id: 'n5',
      kind: NotificationKind.newPlace,
      title: 'New in Pharaonic',
      body: 'Step Pyramid of Djoser was added to the Pharaonic category.',
      createdAt: now.subtract(const Duration(days: 1, hours: 2)),
      isRead: true,
    ),
    NotificationModel(
      id: 'n6',
      kind: NotificationKind.weather,
      title: 'Weather tip for Aswan',
      body: '34°C tomorrow. Visit Philae Temple early in the morning.',
      createdAt: now.subtract(const Duration(days: 2)),
      isRead: true,
    ),
    NotificationModel(
      id: 'n7',
      kind: NotificationKind.translation,
      title: 'Translation pack ready',
      body: 'Arabic offline translation is downloaded and ready to use.',
      createdAt: now.subtract(const Duration(days: 3)),
      isRead: true,
    ),
  ];
}

/// Ratings & reviews on Place details (270:10731) and All reviews
/// (345:11407). Mock only.
class MockPlaceReviews {
  MockPlaceReviews._();

  /// Percent per star, 5 first.
  static List<int> shares(String placeId, double rating) => switch (placeId) {
    'pyramids_of_giza' => const [86, 9, 3, 1, 1],
    _ when rating >= 4.8 => const [80, 13, 4, 2, 1],
    _ when rating >= 4.5 => const [68, 21, 7, 2, 2],
    _ => const [55, 25, 12, 5, 3],
  };

  static List<Review> reviews(String placeId) => switch (placeId) {
    'pyramids_of_giza' => [
      Review(
        id: 'pr_giza_1',
        authorName: 'Sara A.',
        country: 'Canada',
        travelType: TravelType.couple,
        date: DateTime(2026, 11, 8),
        rating: 5,
        title: 'Worth the early start',
        text:
            'We got there at 8 AM before the tour buses. Going inside the '
            'Great Pyramid is tight but unforgettable, and the panorama '
            'point at sunset was the highlight.',
        photos: const [AppImages.placePyramids, AppImages.placeSphinx],
        helpfulCount: 132,
      ),
      Review(
        id: 'pr_giza_2',
        authorName: 'Marco R.',
        country: 'Italy',
        travelType: TravelType.family,
        date: DateTime(2026, 10, 21),
        rating: 4,
        title: 'Amazing, but bring water',
        text:
            'The site is huge, so plan for a lot of walking or take the bus '
            'between stops. Some camel touts are pushy, a firm “no thanks” '
            'works.',
        helpfulCount: 57,
      ),
      Review(
        id: 'pr_giza_3',
        authorName: 'Hana M.',
        country: 'Japan',
        travelType: TravelType.solo,
        date: DateTime(2026, 9, 14),
        rating: 5,
        title: 'Go with a licensed guide',
        text:
            'A guide made the history come alive and kept the touts away. '
            'The sound and light show in the evening is worth staying for.',
        photos: const [AppImages.placePyramids, AppImages.placeSphinx],
        helpfulCount: 41,
      ),
      Review(
        id: 'pr_giza_4',
        authorName: 'Omar K.',
        country: 'Egypt',
        travelType: TravelType.friends,
        date: DateTime(2026, 8, 3),
        rating: 4,
        title: 'Great value with a student card',
        text:
            'We paid the student price and walked down to the Sphinx after. '
            'Go early in summer, it gets very hot by noon.',
        helpfulCount: 23,
      ),
    ],
    _ => const [],
  };
}

/// Hand-written detail fields for a place (mock only).
class PlaceDetailsExtras {
  const PlaceDetailsExtras({
    required this.categoryBadge,
    required this.locationLabel,
    this.eraBadge,
    this.facts = const [],
    this.overview,
    this.timeline = const [],
    this.related = const [],
  });

  final String categoryBadge;
  final String? eraBadge;
  final String locationLabel;
  final List<PlaceFact> facts;
  final String? overview;
  final List<TimelineEvent> timeline;
  final List<RelatedRef> related;
}

/// A related place by id, with its card tag and price.
class RelatedRef {
  const RelatedRef(this.placeId, {required this.tag, this.priceLabel});

  final String placeId;
  final String tag;
  final String? priceLabel;
}
