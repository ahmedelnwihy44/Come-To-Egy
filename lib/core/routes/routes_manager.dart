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
import '../../providers/category_details_provider.dart';
import '../../providers/place_details_provider.dart';
import '../../providers/search_provider.dart';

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

  // 6.5 Category details (one template for all categories)
  static const String categoryDetails = '/category-details';

  // 6.6 Place details
  static const String placeDetails = '/place-details';

  // 6.7 Smart Trip
  static const String myTrips = '/my-trips';
  static const String createTripDetails = '/create-trip/details';
  static const String createTripInterests = '/create-trip/interests';
  static const String createTripBudget = '/create-trip/budget';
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
  static const String identifying = '/identifying';
  static const String notRecognized = '/not-recognized';
  static const String scanResult = '/scan-result';
  static const String recentScans = '/recent-scans';

  // 6.9 Hotels
  static const String hotels = '/hotels';
  static const String hotelSearch = '/hotel-search';
  static const String hotelDetails = '/hotel-details';
  static const String writeReview = '/write-review';
  static const String reviewPosted = '/review-posted';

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
            )..load(),
            child: const PlaceDetailsScreen(),
          ),
        );

      // Smart Trip
      case myTrips:
        return _placeholder(settings, 'My trips');
      case createTripDetails:
        return _placeholder(settings, 'Create trip · Details');
      case createTripInterests:
        return _placeholder(settings, 'Create trip · Interests');
      case createTripBudget:
        return _placeholder(settings, 'Create trip · Budget');
      case generatingPlan:
        return _placeholder(settings, 'Generating plan');
      case planReview:
        return _placeholder(settings, 'Plan review');
      case activeTrip:
        return _placeholder(settings, 'Active trip');
      case editTrip:
        return _placeholder(settings, 'Edit trip');
      case memories:
        return _placeholder(settings, 'Memories');
      case tripFolder:
        return _placeholder(settings, 'Trip folder');

      // Directions
      case getDirections:
        return _placeholder(settings, 'Get directions');
      case chooseStartPoint:
        return _placeholder(settings, 'Choose start point');
      case chooseDestination:
        return _placeholder(settings, 'Choose destination');
      case routeMetro:
        return _placeholder(settings, 'Metro route');
      case routeUberCareem:
        return _placeholder(settings, 'Uber / Careem');
      case routeTaxi:
        return _placeholder(settings, 'Taxi');
      case routeFlight:
        return _placeholder(settings, 'Flight');
      case routeTrain:
        return _placeholder(settings, 'Train');
      case routeSleeperTrain:
        return _placeholder(settings, 'Sleeper train');

      // Scan
      case camera:
        return _placeholder(settings, 'Camera');
      case identifying:
        return _placeholder(settings, 'Identifying');
      case notRecognized:
        return _placeholder(settings, 'Not recognized');
      case scanResult:
        return _placeholder(settings, 'Scan result');
      case recentScans:
        return _placeholder(settings, 'Recent scans');

      // Hotels
      case hotels:
        return _placeholder(settings, 'Hotels');
      case hotelSearch:
        return _placeholder(settings, 'Hotel search');
      case hotelDetails:
        return _placeholder(settings, 'Hotel details');
      case writeReview:
        return _placeholder(settings, 'Write a review');
      case reviewPosted:
        return _placeholder(settings, 'Review posted');

      // Profile
      case profile:
        return _placeholder(settings, 'Profile');
      case editProfile:
        return _placeholder(settings, 'Edit profile');
      case saved:
        return _placeholder(settings, 'Saved');
      case myReviews:
        return _placeholder(settings, 'My reviews');
      case myInterests:
        return _placeholder(settings, 'My interests');
      case myDiscoveries:
        return _placeholder(settings, 'My Discoveries');
      case notificationSettings:
        return _placeholder(settings, 'Notification settings');
      case changePassword:
        return _placeholder(settings, 'Change password');
      case privacy:
        return _placeholder(settings, 'Privacy');
      case helpCenter:
        return _placeholder(settings, 'Help center');
      case aboutApp:
        return _placeholder(settings, 'About ComeToEgy');
      case termsAndPolicies:
        return _placeholder(settings, 'Terms & Policies');

      default:
        return _placeholder(settings, 'Route not found');
    }
  }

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
