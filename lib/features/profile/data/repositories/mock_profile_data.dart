import '../../../../core/resources/images.dart';
import '../models/profile_models.dart';

/// Sample content from the Figma Profile frames (section 13), used until
/// the API is ready.
class MockProfileData {
  MockProfileData._();

  static final UserProfile profile = UserProfile(
    id: 'user_sara',
    fullName: 'Sara Ahmed',
    email: 'sara.ahmed@example.com',
    phone: '+44 7700 900123',
    countryCode: 'GB',
    dateOfBirth: DateTime(1998, 3, 14),
  );

  /// The mock account's password (Change password checks it).
  static const String password = 'Sara@2026';

  /// Saved (88:7142): 6 places and 2 hotels.
  static const Set<String> savedIds = {
    'karnak_temple',
    'khan_el_khalili',
    'abu_simbel',
    'hanging_church',
    'grand_egyptian_museum',
    'citadel_of_saladin',
    'nile_corniche',
    'luxor_palm',
  };

  /// My interests (88:7485): 5 selected.
  static const Set<String> interestIds = {
    'pharaonic',
    'museums',
    'temples',
    'historic_streets',
    'nature_beaches',
  };

  static const Map<SettingKey, bool> settings = {
    SettingKey.tripReminders: true,
    SettingKey.budgetAlerts: true,
    SettingKey.midnightSummary: true,
    SettingKey.reviewReplies: true,
    SettingKey.savedPlaces: false,
    SettingKey.hotelDeals: false,
    SettingKey.emailUpdates: false,
    SettingKey.showNameOnReviews: true,
    SettingKey.showCountry: true,
    SettingKey.publicReviewPhotos: true,
    SettingKey.locationAccess: true,
    SettingKey.cameraAccess: true,
    SettingKey.keepScanHistory: true,
  };

  /// My reviews (88:7304): 5 reviews, 11 photos, 62 helpful votes.
  static List<MyReview> reviews(DateTime now) => [
    MyReview(
      id: 'my_review_1',
      target: ReviewTarget.hotel,
      targetId: 'nile_corniche',
      targetName: 'Nile Corniche Grand Hotel',
      targetImageUrl: AppImages.hotelNileCorniche,
      date: now.subtract(const Duration(days: 2)),
      rating: 4,
      title: 'Waking up to the Nile',
      text:
          'Our balcony looked right over the river. Staff helped us book a felucca and the breakfast was great.',
      photos: const [AppImages.hotelNileCorniche, AppImages.hotelPoolTerrace],
      helpfulCount: 24,
    ),
    MyReview(
      id: 'my_review_2',
      target: ReviewTarget.landmark,
      targetId: 'karnak_temple',
      targetName: 'Karnak Temple',
      targetImageUrl: AppImages.placeKarnak,
      date: DateTime(now.year, now.month, 1),
      rating: 5,
      title: 'Go early for the Hypostyle Hall',
      text:
          'We arrived at 6 AM and had the columns almost to ourselves. Bring water and a hat.',
      photos: const [AppImages.placeKarnak],
      helpfulCount: 31,
    ),
    MyReview(
      id: 'my_review_3',
      target: ReviewTarget.landmark,
      targetId: 'khan_el_khalili',
      targetName: 'Khan el-Khalili',
      targetImageUrl: AppImages.nearbyKhanElKhalili,
      date: DateTime(now.year, now.month, 1),
      rating: 4,
      title: 'Fun, but bargain hard',
      text:
          'Great for lanterns and spices. Prices drop a lot if you walk away once.',
      helpfulCount: 7,
    ),
    MyReview(
      id: 'my_review_4',
      target: ReviewTarget.hotel,
      targetId: 'luxor_palm',
      targetName: 'Luxor Palm Garden Hotel',
      targetImageUrl: AppImages.hotelLuxorPalm,
      date: DateTime(now.year, now.month - 1, 20),
      rating: 5,
      title: 'A garden by the Corniche',
      text:
          'Quiet rooms, a big pool among the palms and Luxor Temple a short walk away.',
      photos: const [
        AppImages.hotelLuxorPalm,
        AppImages.hotelPoolTerrace,
        AppImages.placeLuxorTemple,
        AppImages.placeKarnak,
        AppImages.placeHatshepsut,
      ],
    ),
    MyReview(
      id: 'my_review_5',
      target: ReviewTarget.landmark,
      targetId: 'pyramids_of_giza',
      targetName: 'Pyramids of Giza',
      targetImageUrl: AppImages.placePyramids,
      date: DateTime(now.year, now.month - 1, 12),
      rating: 5,
      title: 'Worth the early start',
      text:
          'Get there at opening time and walk to the panorama point before the tour buses arrive.',
      photos: const [
        AppImages.placePyramids,
        AppImages.placeSphinx,
        AppImages.placeGem,
      ],
    ),
  ];

  /// My Discoveries (88:7577): 7 photos, 7 places.
  static List<Discovery> discoveries(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    DateTime daysAgo(int days, int hour) =>
        today.subtract(Duration(days: days)).add(Duration(hours: hour));
    return [
      Discovery(
        id: 'disc_golden_mask',
        name: 'Golden Mask of Tutankhamun',
        city: 'Giza',
        photoUrl: AppImages.placeGoldenMask,
        scannedAt: daysAgo(0, 16),
      ),
      Discovery(
        id: 'disc_gem',
        name: 'Grand Egyptian Museum',
        city: 'Giza',
        photoUrl: AppImages.placeGem,
        scannedAt: daysAgo(0, 11),
      ),
      Discovery(
        id: 'disc_hanging_church',
        name: 'Hanging Church',
        city: 'Cairo',
        photoUrl: AppImages.placeHangingChurch,
        scannedAt: daysAgo(3, 10),
      ),
      Discovery(
        id: 'disc_muhammad_ali',
        name: 'Muhammad Ali Mosque',
        city: 'Cairo',
        photoUrl: AppImages.placeCitadel,
        scannedAt: daysAgo(4, 17),
      ),
      Discovery(
        id: 'disc_roman_theatre',
        name: 'Roman Theatre',
        city: 'Alexandria',
        photoUrl: AppImages.placeKomElDikka,
        scannedAt: daysAgo(5, 12),
      ),
      Discovery(
        id: 'disc_ras_mohammed',
        name: 'Ras Mohammed',
        city: 'Sharm El Sheikh',
        photoUrl: AppImages.placeRasMohammed,
        scannedAt: daysAgo(6, 9),
      ),
      Discovery(
        id: 'disc_white_desert',
        name: 'White Desert',
        city: 'Farafra',
        photoUrl: AppImages.placeWhiteDesert,
        scannedAt: daysAgo(7, 15),
      ),
    ];
  }

  static const HelpInfo help = HelpInfo(
    supportEmail: 'support@cometoegy.app',
    hotline: '126',
    appVersion: '1.0.0',
    faqs: [
      FaqItem(
        id: 'faq_budget',
        question: 'How does the Smart Trip budget work?',
        answer:
            'Set a total budget when you create a trip. Each day you enter what you paid, and the app moves any savings to your fund or warns you when you go over.',
      ),
      FaqItem(
        id: 'faq_camera',
        question: 'Why didn’t the camera recognise a place?',
        answer:
            'Fit the whole landmark in the frame, move a little closer and scan in daylight. You can also search for the place by name.',
      ),
      FaqItem(
        id: 'faq_hotel',
        question: 'How do I book a hotel?',
        answer:
            'Open a hotel and tap Book on Booking.com. The booking and payment happen on Booking.com.',
      ),
      FaqItem(
        id: 'faq_review',
        question: 'Can I edit or delete my review?',
        answer:
            'Yes. Go to Profile › My Reviews and use Edit or Delete on the review.',
      ),
      FaqItem(
        id: 'faq_internet',
        question: 'Do I need internet for navigation?',
        answer:
            'Directions open in Google Maps, Uber or Careem, which need a connection. Download the offline map of your city in Google Maps before you go.',
      ),
    ],
  );
}
