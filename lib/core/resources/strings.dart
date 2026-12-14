/// UI strings (English). Temporary home until Arabic localization (ARB files)
/// is set up; then these move to app_en.arb / app_ar.arb.
class AppStrings {
  AppStrings._();

  // Brand
  static const String brandPart1 = 'ComeTo';
  static const String brandPart2 = 'Egy';
  static const String tagline = 'Your smart travel companion in Egypt';

  // Onboarding
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String back = 'Back';
  static const String exploreNow = 'Explore Now';

  static const String onboarding1Title = 'Discover Egypt Like Never Before';
  static const String onboarding1Body =
      'Explore 7,000 years of history, from the Pyramids of Giza to the temples of Luxor, all in one app.';
  static const String onboarding2Title = 'Plan Your Trip with AI';
  static const String onboarding2Body =
      'Tell us your budget, days and interests. We build a day-by-day plan and track every pound you spend.';
  static const String onboarding3Title = 'Point, Snap, Discover';
  static const String onboarding3Body =
      'Aim your camera at any landmark to learn its name, history and rating in seconds.';
  static const String onboarding4Title = 'Stay, Rate and Share';
  static const String onboarding4Body =
      'Book trusted hotels, read real reviews from travellers and share your own photos and ratings.';

  // Pick interests (24:809)
  static const String interestsTitle = 'What are you into?';
  static const String interestsSubtitle =
      'Pick at least 3 so we can suggest places and trips you’ll love.';
  static const String continueLabel = 'Continue';
  static String continueSelected(int count) => 'Continue · $count selected';
  static const String interestsEmptyTitle = 'No interests yet';
  static const String interestsEmptyBody =
      'We couldn’t find any categories right now. Please try again.';

  // Auth: Log In / Sign Up (21:453, 21:551)
  static const String authTitle = 'Get Started now';
  static const String authSubtitle =
      'Create an account or log in to explore Egypt';
  static const String logIn = 'Log In';
  static const String signUp = 'Sign Up';
  static const String email = 'Email';
  static const String emailHint = 'name@example.com';
  static const String password = 'Password';
  static const String passwordHint = 'Enter your password';
  static const String passwordNewHint = 'At least 8 characters';
  static const String confirmPassword = 'Confirm password';
  static const String confirmPasswordHint = 'Re-enter your password';
  static const String fullName = 'Full Name';
  static const String fullNameHint = 'Your full name';
  static const String nationality = 'Nationality';
  static const String nationalityHint = 'Select your nationality';
  static const String phoneNumber = 'Phone Number';
  static const String phoneHint = '1512 3456789';
  static const String rememberMe = 'Remember me';
  static const String forgotPasswordLink = 'Forgot password?';
  static const String orLoginWith = 'Or login with';
  static const String socialComingSoon = 'Social sign-in is coming soon.';
  static const String showPassword = 'Show password';
  static const String hidePassword = 'Hide password';
  static const String selectCountry = 'Select country';
  static const String google = 'Google';
  static const String facebook = 'Facebook';
  static const String apple = 'Apple';

  // Forgot password (21:776)
  static const String forgotPasswordTitle = 'Forgot password';
  static const String forgotPasswordHeading = 'Forgot your password?';
  static const String forgotPasswordBody =
      'Enter the email or phone number linked to your account and we will send you a reset code.';
  static const String emailOrPhone = 'Email or phone';
  static const String emailOrPhoneHint = 'name@example.com or +20…';
  static const String sendCode = 'Send code';
  static const String backToLogin = 'Back to login';

  // Verify OTP (21:720)
  static const String verificationTitle = 'Verification';
  static const String verifyHeading = 'Verify it’s you';
  static String otpSentTo(int length) =>
      'Enter the $length-digit code we sent to ';
  static const String didntGetCode = 'Didn’t get a code? ';
  static String resendIn(String time) => 'Resend in $time';
  static const String resendCode = 'Resend code';
  static const String codeResent = 'We sent you a new code.';
  static const String verify = 'Verify';

  // Set new password (21:839)
  static const String newPasswordTitle = 'New password';
  static const String newPasswordHeading = 'Set a new password';
  static const String newPasswordBody =
      'Use at least 8 characters with a mix of letters and numbers.';
  static const String newPassword = 'New password';
  static const String confirmNewPassword = 'Confirm new password';
  static const String savePassword = 'Save password';
  static const String passwordUpdated =
      'Password updated. Log in with your new password.';

  // Validation
  static const String errorRequired = 'This field is required';
  static const String errorEmailRequired = 'Email is required';
  static const String errorEmailInvalid =
      'Enter a valid email, like name@example.com';
  static const String errorEmailOrPhoneInvalid =
      'Enter a valid email or phone number';
  static const String errorPasswordRequired = 'Password is required';
  static const String errorPasswordShort = 'Use at least 8 characters';
  static const String errorPasswordWeak = 'Use a mix of letters and numbers';
  static const String errorPasswordMismatch = 'Passwords don’t match';
  static const String errorNameRequired = 'Full name is required';
  static const String errorNameShort = 'Enter at least 2 characters';
  static const String errorNationalityRequired = 'Select your nationality';
  static const String errorPhoneRequired = 'Phone number is required';
  static const String errorPhoneInvalid = 'Enter a valid phone number';
  static String errorOtpIncomplete(int length) => 'Enter all $length digits';

  // Errors returned by the backend (mapped from error codes)
  static const String errorWrongPassword =
      'Incorrect password. Please try again.';
  static const String errorUserNotFound = 'No account found with this email.';
  static const String errorEmailTaken =
      'An account with this email already exists.';
  static const String errorInvalidOtp =
      'That code isn’t right. Check it and try again.';
  static const String errorOtpExpired =
      'This code has expired. Request a new one.';
  static const String errorAccountNotFound =
      'We couldn’t find an account with this email or phone.';
  static const String errorNetwork = 'You’re offline';
  static const String errorNetworkBody =
      'Connect to Wi-Fi or mobile data and try again.';
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String tryAgain = 'Try again';

  static const String errorLoadTitle = 'Couldn’t load this page';
  static const String errorNotFoundTitle = 'Place not found';
  static const String errorNotFoundBody =
      'This place may have been removed. Go back and pick another one.';
  static const String errorOpenLink =
      'Couldn’t open the link. Please try again.';
  static const String comingSoon = 'Coming soon';

  // Bottom Nav (6:363)
  static const String navHome = 'Home';
  static const String navSmartTrip = 'Smart Trip';
  static const String navScan = 'Scan';
  static const String navHotels = 'Hotels';
  static const String navProfile = 'Profile';
  static const String tabComingSoonBody =
      'This part of the app is coming in the next update.';

  // Home (36:813)
  static String welcomeBack(String name) => 'Welcome back, $name';
  static const String welcomeGuest = 'Welcome to Egypt';
  static const String exploreEgypt = 'Explore Egypt';
  static const String notifications = 'Notifications';
  static const String profile = 'Profile';
  static const String searchHint = 'Search landmarks or categories';
  static const String filters = 'Filters';
  static const String topRatedTitle = 'Top rated in Egypt';
  static String topRatedRank(int rank) => '#$rank Top rated in Egypt';
  static const String viewDetails = 'View details';
  static const String categories = 'Categories';
  static const String seeAll = 'See all';
  static const String mostSearched = 'Most searched';
  static String searchesCount(String count) => '· $count searches';
  static String reviewsCount(String count) => '($count reviews)';
  static String countInBrackets(String count) => '($count)';
  static const String dot = '·';
  static const String save = 'Save';
  static const String share = 'Share';
  static const String homeEmptyTitle = 'Nothing to explore yet';
  static const String homeEmptyBody =
      'We couldn’t find any places right now. Please try again.';

  // Search results (37:979)
  static const String clearSearch = 'Clear search';
  static String showingResultsFor(String query) =>
      'Showing results for “$query”';
  static String showingPlaces(int count) => 'Showing $count places';
  static const String landmarks = 'Landmarks';
  static String resultsCount(int count) =>
      count == 1 ? '1 result' : '$count results';
  static String matchesInCategory(int count) => count == 1
      ? '1 match in this category'
      : '$count matches in this category';
  static const String searchPromptTitle = 'Search Egypt';
  static const String searchPromptBody =
      'Type a landmark, city or category, like “temple”.';
  static const String searchEmptyTitle = 'No results found';
  static String searchEmptyBody(String query) =>
      'We couldn’t find anything for “$query”. Check the spelling or try another word.';
  static const String filterEmptyBody =
      'No places match these filters. Try removing some.';

  // Filters sheet (110:11989)
  static const String close = 'Close';
  static const String reset = 'Reset';
  static const String sortBy = 'Sort by';
  static const String sortRecommended = 'Recommended';
  static const String sortTopRated = 'Top rated';
  static const String sortNearest = 'Nearest to me';
  static const String sortMostSearched = 'Most searched';
  static const String category = 'Category';
  static const String all = 'All';
  static const String rating = 'Rating';
  static const String ratingAny = 'Any';
  static String ratingAtLeast(String value) => '$value+';
  static const String city = 'City';
  static const String goodToKnow = 'Good to know';
  static const String featureOpenNow = 'Open now';
  static const String featureFreeEntry = 'Free entry';
  static const String featureFamilyFriendly = 'Family friendly';
  static const String featureWheelchair = 'Wheelchair access';
  static String showPlaces(int count) =>
      count == 1 ? 'Show 1 place' : 'Show $count places';

  // All categories (109:11875)
  static const String allCategories = 'All categories';
  static String allCategoriesIntro(int count) =>
      '$count categories to explore across Egypt. Pick one to see its landmarks.';

  // Category details (37:1233)
  static String placesCount(int count) =>
      count == 1 ? '1 place' : '$count places';
  static const String categoryEmptyTitle = 'No places here yet';
  static const String categoryEmptyBody =
      'Try another city or check back soon.';

  // Place details (126:9827, 126:10063)
  static const String overview = 'Overview';
  static const String readMore = 'Read more';
  static const String readLess = 'Read less';
  static const String timeline = 'Timeline';
  static const String relatedPlaces = 'Related places';
  static const String bookTickets = 'Book tickets';
  static const String ticketsUnavailable = 'Tickets unavailable';
  static const String ticketsUnavailableNote =
      'No tickets found for this place on egymonuments.com right now';
  static const String openInMaps = 'Open in Google Maps';

  // Notifications (110:12215)
  static const String markAllAsRead = 'Mark all as read';
  static const String today = 'Today';
  static const String earlier = 'Earlier';
  static const String justNow = 'Now';
  static String minutesAgo(int n) => '$n min';
  static String hoursAgo(int n) => '$n h';
  static const String yesterday = 'Yesterday';
  static String daysAgo(int n) => '$n days';
  static const String notificationsEmptyTitle = 'No notifications yet';
  static const String notificationsEmptyBody =
      'Trip updates, bookings and tips will show up here.';
}
