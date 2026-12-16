import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/auth/presentation/screens/auth_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/set_new_password_screen.dart';
import '../../features/details_screen/presentation/screens/place_details_screen.dart';
import '../../features/home/data/repositories/places_repository.dart';
import '../../features/home/presentation/home_navigation.dart';
import '../../features/home/presentation/screens/all_categories_screen.dart';
import '../../features/home/presentation/screens/category_details_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/notifications_screen.dart';
import '../../features/home/presentation/screens/search_results_screen.dart';
import '../../features/interests/presentation/screens/interests_screen.dart';
import '../../features/main/presentation/screens/main_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/smart_trip/data/models/ticket_category.dart';
import '../../features/smart_trip/data/repositories/trips_repository.dart';
import '../../features/smart_trip/presentation/screens/active_trip_screen.dart';
import '../../features/smart_trip/presentation/screens/create_trip_screen.dart';
import '../../features/smart_trip/presentation/screens/edit_trip_screen.dart';
import '../../features/smart_trip/presentation/screens/generating_plan_screen.dart';
import '../../features/smart_trip/presentation/screens/memories_screen.dart';
import '../../features/smart_trip/presentation/screens/my_trips_screen.dart';
import '../../features/smart_trip/presentation/screens/plan_review_screen.dart';
import '../../features/smart_trip/presentation/screens/trip_folder_screen.dart';
import '../../features/smart_trip/presentation/smart_trip_navigation.dart';
import '../services/photo_picker.dart';
import '../../providers/active_trip_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/category_details_provider.dart';
import '../../providers/create_trip_provider.dart';
import '../../providers/edit_trip_provider.dart';
import '../../providers/memories_provider.dart';
import '../../providers/plan_generation_provider.dart';
import '../../providers/place_details_provider.dart';
import '../../providers/plan_review_provider.dart';
import '../../providers/search_provider.dart';
import '../../providers/directions_provider.dart';
import '../services/location_service.dart';
import '../services/camera_source.dart';
import '../../providers/scan_provider.dart';
import '../../features/scan/data/repositories/scan_repository.dart';
import '../../features/scan/presentation/scan_navigation.dart';
import '../../features/scan/presentation/screens/camera_screen.dart';
import '../../features/scan/presentation/screens/recent_scans_screen.dart';
import '../../features/scan/presentation/screens/scan_result_screen.dart';
import '../../features/directions/data/repositories/directions_repository.dart';
import '../../features/directions/presentation/directions_navigation.dart';
import '../../features/directions/presentation/screens/choose_point_screen.dart';
import '../../features/directions/presentation/screens/get_directions_screen.dart';
import '../../features/directions/presentation/screens/route_detail_screen.dart';
import '../../features/hotels/data/repositories/hotels_repository.dart';
import '../../features/hotels/presentation/hotels_navigation.dart';
import '../../features/hotels/presentation/screens/hotel_details_screen.dart';
import '../../features/hotels/presentation/screens/hotel_search_screen.dart';
import '../../features/hotels/presentation/screens/hotels_screen.dart';
import '../../features/reviews/data/repositories/reports_repository.dart';
import '../../features/reviews/presentation/reviews_navigation.dart';
import '../../features/reviews/presentation/screens/all_reviews_screen.dart';
import '../../features/reviews/presentation/screens/review_posted_screen.dart';
import '../../features/reviews/presentation/screens/visitor_photo_screen.dart';
import '../../features/reviews/presentation/screens/write_review_screen.dart';
import '../../providers/hotels_provider.dart';
import '../../providers/reviews_provider.dart';
import '../../providers/place_lists_provider.dart';
import '../../features/home/presentation/screens/most_searched_screen.dart';
import '../../features/home/presentation/screens/related_places_screen.dart';
import '../models/review.dart';
import '../resources/strings.dart';
import '../../features/interests/data/repositories/interests_repository.dart';
import '../../features/profile/data/repositories/profile_repository.dart';
import '../../features/profile/presentation/screens/change_password_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/help_center_screen.dart';
import '../../features/profile/presentation/screens/my_discoveries_screen.dart';
import '../../features/profile/presentation/screens/my_interests_screen.dart';
import '../../features/profile/presentation/screens/my_reviews_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/saved_screen.dart';
import '../../features/profile/presentation/screens/settings_screens.dart';
import '../../providers/profile_provider.dart';

/// Route names for every screen in CLAUDE.md §6, plus [onGenerateRoute].
///
/// Bottom sheets and dialogs (Filters, Replace place, Edit amount, Move place,
/// Lower budget, Choose where to save, Delete account, Log out, Midnight prompt)
/// are not routes; they are shown with showModalBottomSheet / showDialog.
/// Error and empty states (e.g. GPS off, No internet) are states of a screen,
/// not separate routes.
class RoutesManager {
  RoutesManager._();

  // 6.1 Splash
  static const String splash = '/';

  // 6.2 Onboarding
  static const String onboarding = '/onboarding';
  static const String pickInterests = '/pick-interests';

  // 6.3 Auth
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String verifyOtp = '/verify-otp';
  static const String forgotPassword = '/forgot-password';
  static const String setNewPassword = '/set-new-password';

  // Main shell (bottom nav: Home, Smart Trip, Scan, Hotels, Profile)
  static const String main = '/main';

  // 6.4 Home
  static const String home = '/home';
  static const String searchResults = '/search-results';
  static const String allCategories = '/all-categories';
  static const String notifications = '/notifications';
  static const String mostSearched = '/most-searched';

  // 6.5 Category details (one template for all categories)
  static const String categoryDetails = '/category-details';

  // 6.6 Place details
  static const String placeDetails = '/place-details';
  static const String relatedPlaces = '/related-places';

  // 6.7 Smart Trip
  static const String myTrips = '/my-trips';
  // One route for the whole wizard (details → interests → budget).
  static const String createTrip = '/create-trip';
  static const String generatingPlan = '/generating-plan';
  static const String planReview = '/plan-review';
  static const String activeTrip = '/active-trip';
  static const String editTrip = '/edit-trip';
  static const String memories = '/memories';
  static const String tripFolder = '/trip-folder';

  // 6.7 Get directions
  static const String getDirections = '/directions';
  static const String chooseStartPoint = '/directions/start-point';
  static const String chooseDestination = '/directions/destination';
  static const String routeMetro = '/directions/metro';
  static const String routeUberCareem = '/directions/uber-careem';
  static const String routeTaxi = '/directions/taxi';
  static const String routeFlight = '/directions/flight';
  static const String routeTrain = '/directions/train';
  static const String routeSleeperTrain = '/directions/sleeper-train';

  // 6.8 Scan / Camera recognition
  static const String camera = '/camera';
  static const String scanResult = '/scan-result';
  static const String recentScans = '/recent-scans';

  // 6.9 Hotels
  static const String hotels = '/hotels';
  static const String hotelSearch = '/hotel-search';
  static const String hotelDetails = '/hotel-details';

  // Reviews, places (6c) and hotels
  static const String writeReview = '/write-review';
  static const String reviewPosted = '/review-posted';
  static const String allReviews = '/all-reviews';
  static const String visitorPhoto = '/visitor-photo';

  // 6.10 Profile
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String saved = '/saved';
  static const String myReviews = '/my-reviews';
  static const String myInterests = '/my-interests';
  static const String myDiscoveries = '/my-discoveries';
  static const String notificationSettings = '/notification-settings';
  static const String changePassword = '/change-password';
  static const String privacy = '/privacy';
  static const String helpCenter = '/help-center';
  static const String aboutApp =
      '/about'; // in Profile menu, no Figma frame yet
  static const String termsAndPolicies =
      '/terms'; // in Profile menu, no Figma frame yet

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Splash & Onboarding
      case splash:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
      case onboarding:
        return _fade(settings, const OnboardingScreen());
      case pickInterests:
        return _page(settings, const InterestsScreen());

      // Auth
      case login:
        return _page(settings, const AuthScreen());
      case signUp:
        return _page(settings, const AuthScreen(initialTab: AuthTab.signUp));
      case verifyOtp:
        return _page(settings, const OtpScreen());
      case forgotPassword:
        return _page(settings, const ForgotPasswordScreen());
      case setNewPassword:
        return _page(settings, const SetNewPasswordScreen());

      // Main shell: bottom nav + tabs
      case main:
        return _fade(settings, const MainScreen());

      // Home (inside the Home tab navigator, except Place details)
      case home:
        return _page(settings, const HomeScreen());
      case searchResults:
        final args = settings.arguments as SearchArgs? ?? const SearchArgs();
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                SearchProvider(context.read<PlacesRepository>()),
            child: SearchResultsScreen(args: args),
          ),
        );
      case allCategories:
        return _page(settings, const AllCategoriesScreen());
      case notifications:
        return _page(settings, const NotificationsScreen());
      case categoryDetails:
        final args = settings.arguments as CategoryDetailsArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => CategoryDetailsProvider(
              context.read<PlacesRepository>(),
              args.categoryId,
            )..load(),
            child: const CategoryDetailsScreen(),
          ),
        );
      case placeDetails:
        final args = settings.arguments as PlaceDetailsArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => PlaceDetailsProvider(
              context.read<PlacesRepository>(),
              args.placeId,
              reports: context.read<ReportsRepository>(),
            )..load(),
            child: const PlaceDetailsScreen(),
          ),
        );
      case relatedPlaces:
        final args = settings.arguments as RelatedPlacesArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => RelatedPlacesProvider(
              context.read<PlacesRepository>(),
              args.placeId,
            )..load(),
            child: RelatedPlacesScreen(placeName: args.placeName),
          ),
        );
      case mostSearched:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                MostSearchedProvider(context.read<PlacesRepository>())..load(),
            child: const MostSearchedScreen(),
          ),
        );

      // Smart Trip
      case myTrips:
        return _page(settings, const MyTripsScreen());
      case createTrip:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => CreateTripProvider(
              context.read<TripsRepository>(),
              context.read<PlacesRepository>(),
              travellerType: _travellerTypeOf(context),
            ),
            child: const CreateTripScreen(),
          ),
        );
      case generatingPlan:
        final args = settings.arguments as GeneratePlanArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => PlanGenerationProvider(
              context.read<TripsRepository>(),
              args.request,
            ),
            child: GeneratingPlanScreen(categoryNames: args.categoryNames),
          ),
        );
      case planReview:
        final args = settings.arguments as PlanReviewArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                PlanReviewProvider(context.read<TripsRepository>(), args.planId)
                  ..load(),
            child: const PlanReviewScreen(),
          ),
        );
      case activeTrip:
        final args = settings.arguments as TripArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => ActiveTripProvider(
              context.read<TripsRepository>(),
              args.tripId,
              photoPicker: context.read<PhotoPicker>(),
            )..load(),
            child: const ActiveTripScreen(),
          ),
        );
      case editTrip:
        final args = settings.arguments as TripArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => EditTripProvider(
              context.read<TripsRepository>(),
              context.read<PlacesRepository>(),
              args.tripId,
            )..load(),
            child: const EditTripScreen(),
          ),
        );
      case memories:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                MemoriesProvider(context.read<TripsRepository>())..load(),
            child: const MemoriesScreen(),
          ),
        );
      case tripFolder:
        final args = settings.arguments as TripArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => TripFolderProvider(
              context.read<TripsRepository>(),
              context.read<PhotoPicker>(),
              args.tripId,
            )..load(),
            child: const TripFolderScreen(),
          ),
        );

      // Directions
      case getDirections:
        final args = settings.arguments as DirectionsArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => DirectionsProvider(
              context.read<DirectionsRepository>(),
              context.read<TripsRepository>(),
              context.read<LocationService>(),
              tripId: args.tripId,
              stopId: args.stopId,
            )..load(),
            child: const GetDirectionsScreen(),
          ),
        );
      case chooseStartPoint:
      case chooseDestination:
        final args = settings.arguments as ChoosePointArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => ChoosePointProvider(
              context.read<DirectionsRepository>(),
              isStart: args.isStart,
              other: args.other,
              tripPoints: args.tripPoints,
              myLocation: args.myLocation,
            )..load(),
            child: const ChoosePointScreen(),
          ),
        );
      case routeMetro:
      case routeUberCareem:
      case routeTaxi:
      case routeFlight:
      case routeTrain:
      case routeSleeperTrain:
        return _page(
          settings,
          RouteDetailScreen(args: settings.arguments as RouteDetailArgs),
        );

      // Scan
      // Identifying and Not recognized are states of the camera screen.
      case camera:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => ScanProvider(
              context.read<ScanRepository>(),
              context.read<CameraSource>(),
              context.read<PhotoPicker>(),
            )..load(),
            child: const CameraScreen(),
          ),
        );
      case scanResult:
        final args = settings.arguments as ScanResultArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => ScanResultProvider(
              context.read<ScanRepository>(),
              context.read<TripsRepository>(),
              scan: args.scan,
              photo: args.photo,
            )..load(),
            child: const ScanResultScreen(),
          ),
        );
      case recentScans:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                RecentScansProvider(context.read<ScanRepository>())..load(),
            child: const RecentScansScreen(),
          ),
        );

      // Hotels
      case hotels:
        return _page(settings, const HotelsScreen());
      case hotelSearch:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                HotelSearchProvider(context.read<HotelsRepository>())..load(),
            child: const HotelSearchScreen(),
          ),
        );
      case hotelDetails:
        final args = settings.arguments as HotelDetailsArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => HotelDetailsProvider(
              context.read<HotelsRepository>(),
              args.hotelId,
              reports: context.read<ReportsRepository>(),
            )..load(),
            child: const HotelDetailsScreen(),
          ),
        );
      case writeReview:
        final args = settings.arguments as WriteReviewArgs;
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) {
              final subject = args.subject;
              final hotels = context.read<HotelsRepository>();
              final places = context.read<PlacesRepository>();
              return WriteReviewProvider(
                context.read<PhotoPicker>(),
                subject,
                (draft) => switch (subject.kind) {
                  ReviewSubjectKind.hotel => hotels.postReview(
                    subject.id,
                    draft,
                  ),
                  ReviewSubjectKind.place => places.postPlaceReview(
                    subject.id,
                    draft,
                  ),
                },
              );
            },
            child: const WriteReviewScreen(),
          ),
        );
      case reviewPosted:
        final args = settings.arguments as ReviewPostedArgs;
        return _page(settings, ReviewPostedScreen(args: args));
      case allReviews:
        final args = settings.arguments as AllReviewsArgs;
        return _page(
          settings,
          ChangeNotifierProvider<ReviewsController>.value(
            value: args.reviews,
            child: const AllReviewsScreen(),
          ),
        );
      case visitorPhoto:
        final args = settings.arguments as VisitorPhotoArgs;
        return _page(settings, VisitorPhotoScreen(args: args));

      // Profile
      case profile:
        return _page(settings, const ProfileScreen());
      case editProfile:
        return _page(
          settings,
          Builder(
            builder: (context) {
              final profile = context.read<ProfileProvider>().profile;
              if (profile == null) {
                return const ProfileScreen();
              }
              return ChangeNotifierProvider(
                create: (context) => EditProfileProvider(
                  context.read<ProfileRepository>(),
                  context.read<PhotoPicker>(),
                  profile,
                ),
                child: const EditProfileScreen(),
              );
            },
          ),
        );
      case saved:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => SavedProvider(
              context.read<PlacesRepository>(),
              context.read<HotelsRepository>(),
            )..load(),
            child: const SavedScreen(),
          ),
        );
      case myReviews:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                MyReviewsProvider(context.read<ProfileRepository>())..load(),
            child: const MyReviewsScreen(),
          ),
        );
      case myInterests:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) => MyInterestsProvider(
              context.read<InterestsRepository>(),
              context.read<ProfileRepository>(),
            )..load(),
            child: const MyInterestsScreen(),
          ),
        );
      case myDiscoveries:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                DiscoveriesProvider(context.read<ProfileRepository>())..load(),
            child: const MyDiscoveriesScreen(),
          ),
        );
      case notificationSettings:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                SettingsProvider(context.read<ProfileRepository>())..load(),
            child: const NotificationSettingsScreen(),
          ),
        );
      case changePassword:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                ChangePasswordProvider(context.read<ProfileRepository>()),
            child: const ChangePasswordScreen(),
          ),
        );
      case privacy:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                SettingsProvider(context.read<ProfileRepository>())..load(),
            child: const PrivacyScreen(),
          ),
        );
      case helpCenter:
        return _page(
          settings,
          ChangeNotifierProvider(
            create: (context) =>
                HelpCenterProvider(context.read<ProfileRepository>())..load(),
            child: const HelpCenterScreen(),
          ),
        );
      case aboutApp:
        return _placeholder(settings, AppStrings.menuAbout);
      case termsAndPolicies:
        return _placeholder(settings, AppStrings.menuTerms);

      default:
        return _placeholder(settings, AppStrings.comingSoon);
    }
  }

  /// Egyptian when the signed-in user's nationality is Egypt, else Foreign.
  static TravellerType _travellerTypeOf(BuildContext context) =>
      context.read<AuthProvider>().user?.nationality == 'EG'
      ? TravellerType.egyptian
      : TravellerType.foreign;

  static MaterialPageRoute<dynamic> _page(
    RouteSettings settings,
    Widget page,
  ) => MaterialPageRoute(settings: settings, builder: (_) => page);

  /// Cross-fade transition (used from Splash into Onboarding).
  static PageRouteBuilder<dynamic> _fade(RouteSettings settings, Widget page) {
    return PageRouteBuilder(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    );
  }

  /// Temporary screen used until the real screen is built.
  static MaterialPageRoute<dynamic> _placeholder(
    RouteSettings settings,
    String title,
  ) {
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(child: Text(settings.name ?? '')),
      ),
    );
  }
}
