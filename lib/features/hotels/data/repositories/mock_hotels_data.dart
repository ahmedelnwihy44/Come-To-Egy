import '../../../../core/resources/images.dart';
import '../models/hotel_model.dart';

/// Sample hotels from the design (82:6389, 83:6546). Used until the API is
/// ready.
class MockHotelsData {
  MockHotelsData._();

  static const List<String> cities = [
    'Cairo',
    'Giza',
    'Luxor',
    'Aswan',
    'Hurghada',
    'Sharm El Sheikh',
  ];

  static const List<String> popularCities = [
    'Cairo',
    'Giza',
    'Luxor',
    'Aswan',
    'Hurghada',
    'Sharm El Sheikh',
    'Alexandria',
    'Dahab',
  ];

  static const List<String> recentSearches = [
    'Hotels in Luxor',
    'Nile view Cairo',
    'Nubian Dome Guesthouse',
    'Pyramids view hotel',
    'Hurghada beach resort',
  ];

  static const List<String> recentlyViewed = ['nile_corniche', 'pyramids_view'];

  static const List<HotelModel> hotels = [
    HotelModel(
      id: 'nile_corniche',
      name: 'Nile Corniche Grand Hotel',
      city: 'Cairo',
      area: 'Garden City',
      locationLine: 'Garden City, Cairo · 1.2 km to centre',
      imageUrl: AppImages.hotelNileCorniche,
      rating: 4.7,
      reviewCount: 312,
      stars: 5,
      tags: ['5-star', 'Nile view', 'Pool'],
      recommendedRank: 1,
      distanceToCentreKm: 1.2,
      badge: HotelBadge(label: 'Top rated', tone: HotelBadgeTone.accent),
      amenities: {
        HotelAmenity.wifi,
        HotelAmenity.pool,
        HotelAmenity.restaurant,
        HotelAmenity.airportShuttle,
        HotelAmenity.parking,
      },
      locationTags: {
        HotelLocationTag.nileView,
        HotelLocationTag.nearLandmarks,
        HotelLocationTag.cityCentre,
      },
    ),
    HotelModel(
      id: 'luxor_palm',
      name: 'Luxor Palm Garden Hotel',
      city: 'Luxor',
      area: 'Corniche El Nil',
      locationLine: 'Corniche El Nil, Luxor · 0.8 km to Luxor Temple',
      imageUrl: AppImages.hotelLuxorPalm,
      rating: 4.8,
      reviewCount: 204,
      stars: 5,
      tags: ['5-star', 'Historic', 'Garden'],
      recommendedRank: 2,
      distanceToCentreKm: 0.8,
      badge: HotelBadge(label: 'Historic', tone: HotelBadgeTone.neutral),
      amenities: {
        HotelAmenity.wifi,
        HotelAmenity.pool,
        HotelAmenity.restaurant,
        HotelAmenity.parking,
      },
      locationTags: {
        HotelLocationTag.nileView,
        HotelLocationTag.nearLandmarks,
        HotelLocationTag.cityCentre,
      },
    ),
    HotelModel(
      id: 'nubian_dome',
      name: 'Nubian Dome Guesthouse',
      city: 'Aswan',
      area: 'West Bank',
      locationLine: 'West Bank, Aswan · boat to city 10 min',
      imageUrl: AppImages.hotelNubianDome,
      rating: 4.9,
      reviewCount: 156,
      stars: 3,
      tags: ['3-star', 'Nubian style', 'Breakfast'],
      recommendedRank: 3,
      distanceToCentreKm: 2.5,
      badge: HotelBadge(label: 'Guest favourite', tone: HotelBadgeTone.success),
      amenities: {HotelAmenity.wifi, HotelAmenity.restaurant},
      locationTags: {HotelLocationTag.nileView},
    ),
    HotelModel(
      id: 'pyramids_view',
      name: 'Pyramids View Suites',
      city: 'Giza',
      area: 'Nazlet El Semman',
      locationLine: 'Nazlet El Semman, Giza · 600 m to the Pyramids',
      imageUrl: AppImages.hotelPyramidsView,
      rating: 4.6,
      reviewCount: 289,
      stars: 4,
      tags: ['4-star', 'Pyramids view', 'Free Wi-Fi'],
      recommendedRank: 4,
      distanceToCentreKm: 9,
      amenities: {
        HotelAmenity.wifi,
        HotelAmenity.restaurant,
        HotelAmenity.airportShuttle,
        HotelAmenity.parking,
      },
      locationTags: {HotelLocationTag.nearLandmarks},
    ),
    HotelModel(
      id: 'red_sea_coral',
      name: 'Red Sea Coral Resort',
      city: 'Hurghada',
      area: 'Hurghada',
      locationLine: 'Hurghada · private beach',
      imageUrl: AppImages.hotelRedSeaCoral,
      rating: 4.5,
      reviewCount: 421,
      stars: 5,
      tags: ['5-star', 'Beach', 'All inclusive'],
      recommendedRank: 5,
      distanceToCentreKm: 6,
      amenities: {
        HotelAmenity.wifi,
        HotelAmenity.pool,
        HotelAmenity.restaurant,
        HotelAmenity.airportShuttle,
        HotelAmenity.parking,
      },
      locationTags: {HotelLocationTag.beachfront},
    ),
    HotelModel(
      id: 'naama_bay',
      name: 'Naama Bay Reef Resort',
      city: 'Sharm El Sheikh',
      area: 'Naama Bay',
      locationLine: 'Naama Bay, Sharm El Sheikh · 2 min to the beach',
      imageUrl: AppImages.hotelPoolTerrace,
      rating: 4.4,
      reviewCount: 367,
      stars: 4,
      tags: ['4-star', 'Beach', 'Diving centre'],
      recommendedRank: 6,
      distanceToCentreKm: 1,
      amenities: {
        HotelAmenity.wifi,
        HotelAmenity.pool,
        HotelAmenity.restaurant,
        HotelAmenity.parking,
      },
      locationTags: {HotelLocationTag.beachfront, HotelLocationTag.cityCentre},
    ),
  ];

  static HotelModel hotel(String id) => hotels.firstWhere((h) => h.id == id);

  static String bookingUrl(HotelModel h) => Uri.https(
    'www.booking.com',
    '/searchresults.html',
    {'ss': '${h.name}, ${h.city}'},
  ).toString();

  static const _cairoAmenities = [
    HotelAmenityItem(icon: AmenityIcon.wifi, label: 'Free Wi-Fi'),
    HotelAmenityItem(icon: AmenityIcon.pool, label: 'Rooftop pool'),
    HotelAmenityItem(icon: AmenityIcon.restaurant, label: '3 restaurants'),
    HotelAmenityItem(icon: AmenityIcon.plane, label: 'Airport shuttle'),
    HotelAmenityItem(icon: AmenityIcon.car, label: 'Free parking'),
    HotelAmenityItem(icon: AmenityIcon.card, label: 'Pay at hotel'),
    HotelAmenityItem(icon: AmenityIcon.restaurant, label: 'Breakfast buffet'),
    HotelAmenityItem(icon: AmenityIcon.pool, label: 'Spa & sauna'),
  ];

  static const _basicAmenities = [
    HotelAmenityItem(icon: AmenityIcon.wifi, label: 'Free Wi-Fi'),
    HotelAmenityItem(icon: AmenityIcon.restaurant, label: 'Restaurant'),
    HotelAmenityItem(icon: AmenityIcon.card, label: 'Pay at hotel'),
  ];

  static const _resortAmenities = [
    HotelAmenityItem(icon: AmenityIcon.wifi, label: 'Free Wi-Fi'),
    HotelAmenityItem(icon: AmenityIcon.pool, label: '3 pools'),
    HotelAmenityItem(icon: AmenityIcon.restaurant, label: '5 restaurants'),
    HotelAmenityItem(icon: AmenityIcon.plane, label: 'Airport shuttle'),
    HotelAmenityItem(icon: AmenityIcon.car, label: 'Free parking'),
    HotelAmenityItem(icon: AmenityIcon.card, label: 'Pay at hotel'),
    HotelAmenityItem(icon: AmenityIcon.pool, label: 'Private beach'),
  ];

  static List<HotelReview> _reviews(String hotelId) => switch (hotelId) {
    'nile_corniche' => [
      HotelReview(
        id: 'r_nc_1',
        authorName: 'Lena M.',
        country: 'Germany',
        travelType: TravelType.couple,
        date: DateTime(2026, 11, 8),
        rating: 5,
        title: 'Waking up to the Nile',
        text:
            'Our balcony looked right over the river. Staff helped us book a felucca and the breakfast was great. Walking to the Egyptian Museum was easy.',
        photos: const [AppImages.hotelNileCorniche, AppImages.hotelPoolTerrace],
        helpfulCount: 24,
      ),
      HotelReview(
        id: 'r_nc_2',
        authorName: 'Omar K.',
        country: 'Jordan',
        travelType: TravelType.family,
        date: DateTime(2026, 10, 19),
        rating: 4,
        title: 'Great location, busy lobby',
        text:
            'Perfect for seeing Cairo with kids. Rooms are big and clean. The lobby gets crowded in the evening and Wi-Fi was slow on our floor.',
        helpfulCount: 9,
      ),
      HotelReview(
        id: 'r_nc_3',
        authorName: 'Yuki T.',
        country: 'Japan',
        travelType: TravelType.solo,
        date: DateTime(2026, 9, 27),
        rating: 5,
        title: 'Rooftop pool sunset',
        text:
            'Watching the sunset from the rooftop pool was the best part of my trip. Very safe for solo travellers.',
        photos: const [AppImages.hotelPyramidsView],
        helpfulCount: 15,
      ),
      HotelReview(
        id: 'r_nc_4',
        authorName: 'Sofia R.',
        country: 'Spain',
        travelType: TravelType.friends,
        date: DateTime(2026, 9, 3),
        rating: 4,
        title: 'Good base for downtown',
        text:
            'We walked to Tahrir and took taxis everywhere else. The rooftop bar is lovely at night. Breakfast gets busy after 9.',
        helpfulCount: 4,
      ),
      HotelReview(
        id: 'r_nc_5',
        authorName: 'David L.',
        country: 'United Kingdom',
        travelType: TravelType.business,
        date: DateTime(2026, 8, 14),
        rating: 3,
        title: 'Fine for a work trip',
        text:
            'Quiet room and a good desk, but the airport shuttle was 30 minutes late.',
        helpfulCount: 2,
      ),
    ],
    _ => [
      HotelReview(
        id: 'r_${hotelId}_1',
        authorName: 'Anna P.',
        country: 'Italy',
        travelType: TravelType.couple,
        date: DateTime(2026, 11, 2),
        rating: 5,
        title: 'Would stay again',
        text:
            'Friendly staff, spotless room and a great breakfast. The location made sightseeing easy.',
        photos: [hotel(hotelId).imageUrl],
        helpfulCount: 11,
      ),
      HotelReview(
        id: 'r_${hotelId}_2',
        authorName: 'Karim H.',
        country: 'Egypt',
        travelType: TravelType.family,
        date: DateTime(2026, 10, 5),
        rating: 4,
        title: 'Good value for families',
        text:
            'Kids loved it. The rooms are simple but comfortable, and the team helped us plan our day trips.',
        helpfulCount: 3,
      ),
    ],
  };

  static HotelDetailsModel details(String hotelId) {
    final h = hotel(hotelId);
    final (about, amenities, nearby, shares, highlight) = switch (hotelId) {
      'nile_corniche' => (
        'A classic five-star hotel right on the Nile, a short walk from Tahrir Square and the Egyptian Museum. Most rooms have a balcony over the river, and there are three restaurants, a rooftop pool and a spa. The hotel can arrange felucca rides, airport pick-ups and guided day trips to Giza and Saqqara.',
        _cairoAmenities,
        const [
          NearbyLandmark(
            name: 'Egyptian Museum',
            line: 'Tahrir · 7 min walk',
            distanceKm: 0.6,
            imageUrl: AppImages.nearbyEgyptianMuseum,
            placeId: 'egyptian_museum',
          ),
          NearbyLandmark(
            name: 'Khan el-Khalili',
            line: 'Islamic Cairo · 12 min by car',
            distanceKm: 4.1,
            imageUrl: AppImages.nearbyKhanElKhalili,
            placeId: 'khan_el_khalili',
          ),
          NearbyLandmark(
            name: 'Al-Azhar Mosque',
            line: 'Islamic Cairo · 14 min by car',
            distanceKm: 4.5,
            imageUrl: AppImages.nearbyAlAzhar,
            placeId: 'al_azhar_mosque',
          ),
        ],
        const [72, 18, 6, 3, 1],
        'Nile view',
      ),
      'luxor_palm' => (
        'A grand hotel from the 1880s in a palm garden on the Corniche, a few minutes on foot from Luxor Temple. Rooms keep their historic style, and the pool sits among the gardens.',
        _cairoAmenities.take(6).toList(),
        const [
          NearbyLandmark(
            name: 'Luxor Temple',
            line: 'East Bank · 10 min walk',
            distanceKm: 0.8,
            imageUrl: AppImages.placeLuxorTemple,
            placeId: 'luxor_temple',
          ),
          NearbyLandmark(
            name: 'Karnak Temple',
            line: 'East Bank · 8 min by car',
            distanceKm: 2.9,
            imageUrl: AppImages.placeKarnak,
            placeId: 'karnak_temple',
          ),
          NearbyLandmark(
            name: 'Valley of the Kings',
            line: 'West Bank · 35 min by car',
            distanceKm: 14,
            imageUrl: AppImages.placeValleyOfKings,
            placeId: 'valley_of_the_kings',
          ),
        ],
        const [80, 14, 4, 1, 1],
        'Garden',
      ),
      'nubian_dome' => (
        'A family-run guesthouse in a Nubian village on the West Bank, with domed rooms painted in bright colours. Breakfast is served on the roof terrace, and a boat takes you to the city in 10 minutes.',
        _basicAmenities,
        const [
          NearbyLandmark(
            name: 'Philae Temple',
            line: 'Agilkia Island · 25 min by car and boat',
            distanceKm: 9.5,
            imageUrl: AppImages.placePhilae,
            placeId: 'philae_temple',
          ),
          NearbyLandmark(
            name: 'Felucca sunset sail',
            line: 'Aswan Corniche · 10 min by boat',
            distanceKm: 1.2,
            imageUrl: AppImages.placeNileCruise,
            placeId: 'felucca_sunset_sail',
          ),
        ],
        const [88, 8, 2, 1, 1],
        'Nubian style',
      ),
      'pyramids_view' => (
        'Modern suites 600 m from the Pyramids entrance, with a roof terrace that looks straight at the Great Pyramid. The team can arrange camel rides and early entry tours.',
        _basicAmenities,
        const [
          NearbyLandmark(
            name: 'Pyramids of Giza',
            line: 'Giza Plateau · 8 min walk',
            distanceKm: 0.6,
            imageUrl: AppImages.placePyramids,
            placeId: 'pyramids_of_giza',
          ),
          NearbyLandmark(
            name: 'Great Sphinx',
            line: 'Giza Plateau · 10 min walk',
            distanceKm: 0.8,
            imageUrl: AppImages.placeSphinx,
            placeId: 'great_sphinx',
          ),
          NearbyLandmark(
            name: 'Grand Egyptian Museum',
            line: 'Giza · 6 min by car',
            distanceKm: 2.4,
            imageUrl: AppImages.placeGem,
            placeId: 'grand_egyptian_museum',
          ),
        ],
        const [66, 22, 8, 3, 1],
        'Pyramids view',
      ),
      _ => (
        'A beach resort on the Red Sea with its own reef, pools and restaurants. Snorkelling gear and diving trips can be booked at the beach desk.',
        _resortAmenities,
        const [
          NearbyLandmark(
            name: 'Ras Mohammed',
            line: 'South Sinai · boat trip',
            distanceKm: 25,
            imageUrl: AppImages.placeRasMohammed,
            placeId: 'ras_mohammed',
          ),
        ],
        const [60, 25, 9, 4, 2],
        'Beach',
      ),
    };

    return HotelDetailsModel(
      hotel: h,
      photos: {h.imageUrl, AppImages.hotelPoolTerrace}.toList(),
      address: switch (hotelId) {
        'nile_corniche' => 'Corniche El Nil, Garden City · Cairo',
        _ when h.area == h.city => h.city,
        _ => '${h.area} · ${h.city}',
      },
      about: about,
      amenities: amenities,
      nearby: nearby,
      ratingShares: shares,
      reviews: _reviews(hotelId),
      bookingUrl: bookingUrl(h),
      highlightTag: highlight,
    );
  }
}
