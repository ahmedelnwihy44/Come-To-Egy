// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get brandPart1 => 'ComeTo';

  @override
  String get brandPart2 => 'Egy';

  @override
  String get tagline => 'Your smart travel companion in Egypt';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get exploreNow => 'Explore Now';

  @override
  String get onboarding1Title => 'Discover Egypt Like Never Before';

  @override
  String get onboarding1Body =>
      'Explore 7,000 years of history, from the Pyramids of Giza to the temples of Luxor, all in one app.';

  @override
  String get onboarding2Title => 'Plan Your Trip with AI';

  @override
  String get onboarding2Body =>
      'Tell us your budget, days and interests. We build a day-by-day plan and track every pound you spend.';

  @override
  String get onboarding3Title => 'Point, Snap, Discover';

  @override
  String get onboarding3Body =>
      'Aim your camera at any landmark to learn its name, history and rating in seconds.';

  @override
  String get onboarding4Title => 'Stay, Rate and Share';

  @override
  String get onboarding4Body =>
      'Book trusted hotels, read real reviews from travellers and share your own photos and ratings.';

  @override
  String get interestsTitle => 'What are you into?';

  @override
  String get interestsSubtitle =>
      'Pick at least 3 so we can suggest places and trips you’ll love.';

  @override
  String get continueLabel => 'Continue';

  @override
  String continueSelected(int count) {
    return 'Continue · $count selected';
  }

  @override
  String get interestsEmptyTitle => 'No interests yet';

  @override
  String get interestsEmptyBody =>
      'We couldn’t find any categories right now. Please try again.';

  @override
  String get authTitle => 'Get Started now';

  @override
  String get authSubtitle => 'Create an account or log in to explore Egypt';

  @override
  String get logIn => 'Log In';

  @override
  String get signUp => 'Sign Up';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get passwordNewHint => 'At least 8 characters';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Re-enter your password';

  @override
  String get fullName => 'Full Name';

  @override
  String get fullNameHint => 'Your full name';

  @override
  String get nationality => 'Nationality';

  @override
  String get nationalityHint => 'Select your nationality';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get phoneHint => '1512 3456789';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get orLoginWith => 'Or login with';

  @override
  String get socialComingSoon => 'Social sign-in is coming soon.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get selectCountry => 'Select country';

  @override
  String get google => 'Google';

  @override
  String get facebook => 'Facebook';

  @override
  String get apple => 'Apple';

  @override
  String get forgotPasswordTitle => 'Forgot password';

  @override
  String get forgotPasswordHeading => 'Forgot your password?';

  @override
  String get forgotPasswordBody =>
      'Enter the email or phone number linked to your account and we will send you a reset code.';

  @override
  String get emailOrPhone => 'Email or phone';

  @override
  String get emailOrPhoneHint => 'name@example.com or +20…';

  @override
  String get sendCode => 'Send code';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get verificationTitle => 'Verification';

  @override
  String get verifyHeading => 'Verify it’s you';

  @override
  String otpSentTo(int length) {
    return 'Enter the $length-digit code we sent to ';
  }

  @override
  String get didntGetCode => 'Didn’t get a code? ';

  @override
  String resendIn(String time) {
    return 'Resend in $time';
  }

  @override
  String get resendCode => 'Resend code';

  @override
  String get codeResent => 'We sent you a new code.';

  @override
  String get verify => 'Verify';

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get newPasswordHeading => 'Set a new password';

  @override
  String get newPasswordBody =>
      'Use at least 8 characters with a mix of letters and numbers.';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get savePassword => 'Save password';

  @override
  String get passwordUpdated =>
      'Password updated. Log in with your new password.';

  @override
  String get errorRequired => 'This field is required';

  @override
  String get errorEmailRequired => 'Email is required';

  @override
  String get errorEmailInvalid => 'Enter a valid email, like name@example.com';

  @override
  String get errorEmailOrPhoneInvalid => 'Enter a valid email or phone number';

  @override
  String get errorPasswordRequired => 'Password is required';

  @override
  String get errorPasswordShort => 'Use at least 8 characters';

  @override
  String get errorPasswordWeak => 'Use a mix of letters and numbers';

  @override
  String get errorPasswordMismatch => 'Passwords don’t match';

  @override
  String get errorNameRequired => 'Full name is required';

  @override
  String get errorNameShort => 'Enter at least 2 characters';

  @override
  String get errorNationalityRequired => 'Select your nationality';

  @override
  String get errorPhoneRequired => 'Phone number is required';

  @override
  String get errorPhoneInvalid => 'Enter a valid phone number';

  @override
  String errorOtpIncomplete(int length) {
    return 'Enter all $length digits';
  }

  @override
  String get errorWrongPassword => 'Incorrect password. Please try again.';

  @override
  String get errorUserNotFound => 'No account found with this email.';

  @override
  String get errorEmailTaken => 'An account with this email already exists.';

  @override
  String get errorInvalidOtp =>
      'That code isn’t right. Check it and try again.';

  @override
  String get errorOtpExpired => 'This code has expired. Request a new one.';

  @override
  String get errorAccountNotFound =>
      'We couldn’t find an account with this email or phone.';

  @override
  String get errorNetwork => 'You’re offline';

  @override
  String get errorNetworkBody =>
      'Connect to Wi-Fi or mobile data and try again.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get errorLoadTitle => 'Couldn’t load this page';

  @override
  String get errorNotFoundTitle => 'Place not found';

  @override
  String get errorNotFoundBody =>
      'This place may have been removed. Go back and pick another one.';

  @override
  String get errorOpenLink => 'Couldn’t open the link. Please try again.';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get navHome => 'Home';

  @override
  String get navSmartTrip => 'Smart Trip';

  @override
  String get navScan => 'Scan';

  @override
  String get navHotels => 'Hotels';

  @override
  String get navProfile => 'Profile';

  @override
  String get tabComingSoonBody =>
      'This part of the app is coming in the next update.';

  @override
  String welcomeBack(String name) {
    return 'Welcome back, $name';
  }

  @override
  String get welcomeGuest => 'Welcome to Egypt';

  @override
  String get exploreEgypt => 'Explore Egypt';

  @override
  String get notifications => 'Notifications';

  @override
  String get profile => 'Profile';

  @override
  String get searchHint => 'Search landmarks or categories';

  @override
  String get filters => 'Filters';

  @override
  String get topRatedTitle => 'Top rated in Egypt';

  @override
  String topRatedRank(int rank) {
    return '#$rank Top rated in Egypt';
  }

  @override
  String get viewDetails => 'View details';

  @override
  String get categories => 'Categories';

  @override
  String get seeAll => 'See all';

  @override
  String get mostSearched => 'Most searched';

  @override
  String searchesCount(String count) {
    return '· $count searches';
  }

  @override
  String reviewsCount(String count) {
    return '($count reviews)';
  }

  @override
  String countInBrackets(String count) {
    return '($count)';
  }

  @override
  String get dot => '·';

  @override
  String get save => 'Save';

  @override
  String get share => 'Share';

  @override
  String get homeEmptyTitle => 'Nothing to explore yet';

  @override
  String get homeEmptyBody =>
      'We couldn’t find any places right now. Please try again.';

  @override
  String get clearSearch => 'Clear search';

  @override
  String showingResultsFor(String query) {
    return 'Showing results for “$query”';
  }

  @override
  String showingPlaces(int count) {
    return 'Showing $count places';
  }

  @override
  String get landmarks => 'Landmarks';

  @override
  String get searchPromptTitle => 'Search Egypt';

  @override
  String get searchPromptBody =>
      'Type a landmark, city or category, like “temple”.';

  @override
  String get searchEmptyTitle => 'No results found';

  @override
  String searchEmptyBody(String query) {
    return 'We couldn’t find anything for “$query”. Check the spelling or try another word.';
  }

  @override
  String get filterEmptyBody =>
      'No places match these filters. Try removing some.';

  @override
  String get close => 'Close';

  @override
  String get reset => 'Reset';

  @override
  String get sortBy => 'Sort by';

  @override
  String get sortRecommended => 'Recommended';

  @override
  String get sortTopRated => 'Top rated';

  @override
  String get sortNearest => 'Nearest to me';

  @override
  String get sortMostSearched => 'Most searched';

  @override
  String get category => 'Category';

  @override
  String get all => 'All';

  @override
  String get rating => 'Rating';

  @override
  String get ratingAny => 'Any';

  @override
  String ratingAtLeast(String value) {
    return '$value+';
  }

  @override
  String get city => 'City';

  @override
  String get goodToKnow => 'Good to know';

  @override
  String get featureOpenNow => 'Open now';

  @override
  String get featureFreeEntry => 'Free entry';

  @override
  String get featureFamilyFriendly => 'Family friendly';

  @override
  String get featureWheelchair => 'Wheelchair access';

  @override
  String get allCategories => 'All categories';

  @override
  String allCategoriesIntro(int count) {
    return '$count categories to explore across Egypt. Pick one to see its landmarks.';
  }

  @override
  String get categoryEmptyTitle => 'No places here yet';

  @override
  String get categoryEmptyBody => 'Try another city or check back soon.';

  @override
  String get overview => 'Overview';

  @override
  String get readMore => 'Read more';

  @override
  String get readLess => 'Read less';

  @override
  String get timeline => 'Timeline';

  @override
  String get relatedPlaces => 'Related places';

  @override
  String get bookTickets => 'Book tickets';

  @override
  String get ticketsUnavailable => 'Tickets unavailable';

  @override
  String get ticketsUnavailableNote =>
      'No tickets found for this place on egymonuments.com right now';

  @override
  String get openInMaps => 'Open in Google Maps';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get today => 'Today';

  @override
  String get earlier => 'Earlier';

  @override
  String get justNow => 'Now';

  @override
  String minutesAgo(int n) {
    return '$n min';
  }

  @override
  String hoursAgo(int n) {
    return '$n h';
  }

  @override
  String get yesterday => 'Yesterday';

  @override
  String daysAgo(int n) {
    return '$n days';
  }

  @override
  String get notificationsEmptyTitle => 'No notifications yet';

  @override
  String get notificationsEmptyBody =>
      'Trip updates, bookings and tips will show up here.';

  @override
  String get smartTrip => 'Smart Trip';

  @override
  String get myTrips => 'My Trips';

  @override
  String get activeTrip => 'Active trip';

  @override
  String dayOfDays(int day, int days) {
    return 'Day $day of $days';
  }

  @override
  String placesVisited(int visited, int total) {
    return '$visited of $total places visited';
  }

  @override
  String get budget => 'Budget';

  @override
  String get spent => 'Spent';

  @override
  String get fund => 'Fund';

  @override
  String get openBudgetValue => 'Open';

  @override
  String get openTrip => 'Open trip';

  @override
  String get planNewTrip => 'Plan a new trip';

  @override
  String get otherTrips => 'Other trips';

  @override
  String get tripUpcoming => 'Upcoming';

  @override
  String get tripCompleted => 'Completed';

  @override
  String get tripNotActive => 'Not active';

  @override
  String get oneActiveTripNote =>
      'Only one trip can be active at a time. Activating another trip pauses this one.';

  @override
  String get memories => 'Memories';

  @override
  String get memoriesSubtitle => 'Trip photos and My Discoveries';

  @override
  String ticketLabel(String category) {
    return '$category ticket';
  }

  @override
  String get tripsEmptyTitle => 'No trips yet';

  @override
  String get tripsEmptyBody =>
      'Tell us your days, interests and budget, and our AI will plan your trip day by day.';

  @override
  String get newTrip => 'New trip';

  @override
  String wizardStep(int step, int total, String name) {
    return 'Step $step of $total · $name';
  }

  @override
  String get stepTripDetails => 'Trip details';

  @override
  String get stepInterests => 'Interests';

  @override
  String get stepPickPlaces => 'Pick places';

  @override
  String get stepBudget => 'Budget';

  @override
  String get planYourTrip => 'Plan your trip';

  @override
  String get planYourTripBody =>
      'Tell us the basics and our AI will build a day-by-day plan for you.';

  @override
  String get tripName => 'Trip name';

  @override
  String get tripNameHint => 'e.g. Cairo & Luxor Highlights';

  @override
  String get tripNameError => 'Give your trip a name';

  @override
  String get startDate => 'Start date';

  @override
  String get numberOfDays => 'Number of days';

  @override
  String get fewerDays => 'Fewer days';

  @override
  String get moreDays => 'More days';

  @override
  String get egyptian => 'Egyptian';

  @override
  String get foreign => 'Foreign';

  @override
  String get ticketCategory => 'Ticket category';

  @override
  String get ticketCategoryBody =>
      'Pick the one that matches you, so we get the right ticket prices.';

  @override
  String get ticketTourist => 'Tourist';

  @override
  String get ticketTouristBody => 'Standard prices for foreign visitors';

  @override
  String get ticketForeignStudent => 'Foreign Student';

  @override
  String get ticketForeignStudentBody =>
      'Reduced prices with an international student card';

  @override
  String get ticketEgyptianAdult => 'Egyptian Adult';

  @override
  String get ticketEgyptianAdultBody => 'Egyptian prices with your national ID';

  @override
  String get ticketEgyptianStudent => 'Egyptian Student';

  @override
  String get ticketEgyptianStudentBody =>
      'Reduced prices with an Egyptian student ID';

  @override
  String get whatToSee => 'What do you want to see?';

  @override
  String get whatToSeeBody => 'Choose how the AI should pick places for you.';

  @override
  String get specificPlaces => 'Specific places';

  @override
  String get specificPlacesBody => 'Pick landmarks by name';

  @override
  String get categoriesBody => 'Choose the kinds of places you like';

  @override
  String get noPreference => 'No preference';

  @override
  String get noPreferenceBody => 'Let the AI choose the best places for you';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get searchPlaces => 'Search places';

  @override
  String get searchPlacesHint => 'Search landmarks by name';

  @override
  String get removePlace => 'Remove place';

  @override
  String get addPlace => 'Add place';

  @override
  String get noPlacesFound => 'No landmarks found. Try another name.';

  @override
  String get searchFailed => 'Couldn’t search right now.';

  @override
  String get noBudgetStepNote =>
      'No budget step here. The cost is worked out from the places you picked. If the total is too high, you can replace or remove places in the plan.';

  @override
  String get generateMyPlan => 'Generate my plan';

  @override
  String get setYourBudget => 'Set your budget';

  @override
  String get setYourBudgetBody =>
      'Optional. Enter it in your own currency and we’ll convert it to Egyptian pounds.';

  @override
  String get setABudget => 'Set a budget';

  @override
  String get setABudgetBody => 'The AI keeps the plan within it';

  @override
  String get openBudget => 'Open budget';

  @override
  String get openBudgetBody =>
      'No limit. Places aren’t filtered by price, and the plan’s expected prices become your baseline.';

  @override
  String get currency => 'Currency';

  @override
  String get budgetAmount => 'Budget amount';

  @override
  String get inEgyptianPounds => 'In Egyptian pounds';

  @override
  String exchangeRate(String code, String rate) {
    return '1 $code = $rate EGP';
  }

  @override
  String perDay(String amount) {
    return '$amount / day';
  }

  @override
  String rateUpdated(String when) {
    return 'Rate updated $when';
  }

  @override
  String todayAt(String time) {
    return 'today, $time';
  }

  @override
  String get ratesError => 'Couldn’t load today’s exchange rate.';

  @override
  String get budgetTrackerNote =>
      'The budget tracker works either way: it compares what you actually pay with the expected price of each place.';

  @override
  String get buildingTrip => 'Building your trip…';

  @override
  String buildingTripBody(String ticket) {
    return 'Our AI is choosing places and checking today’s ticket prices for $ticket tickets.';
  }

  @override
  String pickingPlacesFor(String interests) {
    return 'Picking places for $interests';
  }

  @override
  String pickedPlacesFor(int count, String interests) {
    return 'Picked $count places for $interests';
  }

  @override
  String get pickingBestPlaces => 'Picking the best places for you';

  @override
  String pickedBestPlaces(int count) {
    return 'Picked $count places for you';
  }

  @override
  String get findingPrices => 'Finding today’s ticket prices';

  @override
  String foundPrices(int priced, int total) {
    return 'Found prices for $priced of $total places';
  }

  @override
  String get checkingBudget => 'Checking the plan against your budget';

  @override
  String get checkedBudget => 'Checked the plan against your budget';

  @override
  String get addingUpCost => 'Adding up the expected cost';

  @override
  String get addedUpCost => 'Added up the expected cost';

  @override
  String get cancel => 'Cancel';

  @override
  String get generateErrorTitle => 'Couldn’t build your trip';

  @override
  String get yourPlan => 'Your plan';

  @override
  String get moreOptions => 'More options';

  @override
  String get withinBudget => 'Within budget';

  @override
  String get overBudget => 'Over budget';

  @override
  String get noBudget => 'No budget';

  @override
  String get openBudgetBadge => 'Open budget';

  @override
  String get expectedCost => 'Expected cost';

  @override
  String get totalCostOfPlaces => 'Total cost of your places';

  @override
  String leftInBudget(String amount) {
    return '$amount left in your budget';
  }

  @override
  String overYourBudget(String amount) {
    return '$amount over your budget';
  }

  @override
  String get lowerTheCost => 'Lower the cost';

  @override
  String get lowerTheCostBody =>
      'Replace an expensive place with a cheaper AI suggestion, or remove a place you don’t need.';

  @override
  String get happyWithTotal => 'Happy with this total?';

  @override
  String get happyWithTotalBody =>
      'If it’s too much, replace an expensive place or remove one to bring the total down.';

  @override
  String get replaceAPlace => 'Replace a place';

  @override
  String get removeAPlace => 'Remove a place';

  @override
  String dayTab(int day) {
    return 'Day $day';
  }

  @override
  String dayTitle(int day, String date) {
    return 'Day $day · $date';
  }

  @override
  String get dayTotal => 'Day total';

  @override
  String get noPlacesThisDay => 'No places on this day yet.';

  @override
  String get expected => 'Expected';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get notInBudget => 'Not in budget';

  @override
  String get unavailableBody =>
      'We couldn’t find a price for this place, so it isn’t counted in your budget. Add it yourself if you know it.';

  @override
  String get enterPriceManually => 'Enter price manually';

  @override
  String get amount => 'Amount';

  @override
  String get egpCode => 'EGP';

  @override
  String get replace => 'Replace';

  @override
  String get remove => 'Remove';

  @override
  String mostExpensivePlace(String name) {
    return '$name is the most expensive place in your plan';
  }

  @override
  String get savePlan => 'Save plan';

  @override
  String get savePlanAnyway => 'Save plan anyway';

  @override
  String get planSaved => 'Plan saved';

  @override
  String planSavedBody(String name) {
    return '$name is in My trips.';
  }

  @override
  String placeRemoved(String name) {
    return '$name removed from your plan';
  }

  @override
  String get undo => 'Undo';

  @override
  String get savePlanError => 'Couldn’t save your plan. Please try again.';

  @override
  String replacePlaceTitle(String name) {
    return 'Replace $name';
  }

  @override
  String replaceBodyPriced(String price, String partOfDay) {
    return 'It costs $price. Pick a cheaper place suggested by AI for the same $partOfDay.';
  }

  @override
  String replaceBodyUnpriced(String partOfDay) {
    return 'Pick another place suggested by AI for the same $partOfDay.';
  }

  @override
  String get morning => 'morning';

  @override
  String get afternoon => 'afternoon';

  @override
  String get evening => 'evening';

  @override
  String get searchYourself => 'Or search for a place yourself';

  @override
  String get searchAnyPlaceHint => 'Search any place, e.g. Khan el-Khalili';

  @override
  String get aiSuggestions => 'AI suggestions';

  @override
  String noResultsFor(String query) {
    return 'No places found for “$query”';
  }

  @override
  String get noSuggestions => 'No cheaper places found. Try searching for one.';

  @override
  String get suggestionsError => 'Couldn’t load suggestions.';

  @override
  String saves(String amount) {
    return 'Saves $amount';
  }

  @override
  String costsMore(String amount) {
    return '$amount more';
  }

  @override
  String newCostWithin(String amount) {
    return 'New expected cost: $amount · within your budget';
  }

  @override
  String newCostOver(String amount, String over) {
    return 'New expected cost: $amount · still $over over your budget';
  }

  @override
  String newTotal(String amount) {
    return 'New total: $amount';
  }

  @override
  String get editTrip => 'Edit trip';

  @override
  String get tripBudget => 'Trip budget';

  @override
  String get onTrack => 'On track';

  @override
  String get left => 'Left';

  @override
  String get day => 'Day';

  @override
  String dayXofY(int day, int days) {
    return '$day of $days';
  }

  @override
  String get notStarted => '—';

  @override
  String get fundSavedBody =>
      'Saved when you pay less. Used for your next days.';

  @override
  String get fundOverBody =>
      'You paid more than planned. This is the extra you need.';

  @override
  String todayTab(int day) {
    return 'Day $day · Today';
  }

  @override
  String todayTitle(int day, String date) {
    return 'Day $day · Today, $date';
  }

  @override
  String visitedOfPlaces(int visited, int total) {
    return '$visited of $total places visited';
  }

  @override
  String get planned => 'Planned';

  @override
  String get paid => 'Paid';

  @override
  String get noAmount => '—';

  @override
  String expectedPrice(String price) {
    return 'Expected $price';
  }

  @override
  String get visited => 'Visited';

  @override
  String get pending => 'Pending';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get enterAmount => 'Enter amount';

  @override
  String lockedUntil(String date) {
    return 'Locked until $date';
  }

  @override
  String toFund(String amount) {
    return '+$amount to fund';
  }

  @override
  String overPlan(String amount) {
    return '−$amount over plan';
  }

  @override
  String get noChange => 'No change';

  @override
  String get editAmount => 'Edit amount';

  @override
  String get addMemoryPhoto => 'Add a memory photo';

  @override
  String get getDirections => 'Get directions';

  @override
  String get markRule =>
      'You can mark places for today and past days only. Tap the pencil to edit or undo an amount.';

  @override
  String get midnightRule =>
      'Places you don’t mark by midnight (Cairo time) will be skipped or moved to another day. We’ll ask you first.';

  @override
  String overPlanNote(String amount) {
    return 'You’re $amount over your plan. Spend a little less on the next days, or raise the budget from Edit trip.';
  }

  @override
  String lockedDayNote(String date) {
    return 'This day hasn’t started yet. You can mark places as visited from $date.';
  }

  @override
  String get noPlacesLeft => 'No places on this day.';

  @override
  String get trackSaveError => 'Couldn’t save that. Please try again.';

  @override
  String visitedOn(String when, String expected) {
    return 'Visited $when · Expected $expected';
  }

  @override
  String get todayLower => 'today';

  @override
  String get amountYouPaid => 'Amount you paid';

  @override
  String paidLessNote(String amount) {
    return 'You paid $amount less than expected, so $amount goes to your fund.';
  }

  @override
  String paidMoreNote(String amount) {
    return 'You paid $amount more than expected, so $amount comes out of your fund.';
  }

  @override
  String get paidSameNote =>
      'You paid the expected price, so your fund doesn’t change.';

  @override
  String get saveAmount => 'Save amount';

  @override
  String get undoVisit => 'Undo visit';

  @override
  String get undoVisitNote =>
      'Undo clears the amount and marks the place as not visited.';

  @override
  String get midnightCairo => '12:00 AM · Cairo time';

  @override
  String dayIsOver(int day) {
    return 'Day $day is over';
  }

  @override
  String didntVisit(String name, String expected) {
    return 'You didn’t visit $name (expected $expected). What should we do with it?';
  }

  @override
  String placeXofY(int index, int total) {
    return 'Place $index of $total';
  }

  @override
  String get skipIt => 'Skip it';

  @override
  String skipItBody(String expected, String newBudget) {
    return '$expected goes to your fund for the next days. Your total budget drops to $newBudget.';
  }

  @override
  String skipItBodyOpen(String expected) {
    return '$expected goes to your fund for the next days.';
  }

  @override
  String get moveToAnotherDay => 'Move to another day';

  @override
  String moveBody(String budget) {
    return 'Pick a day for it. That day’s budget goes up, and your total stays $budget.';
  }

  @override
  String get moveBodyOpen => 'Pick a day for it. That day’s budget goes up.';

  @override
  String get confirm => 'Confirm';

  @override
  String movePlaceTitle(String name) {
    return 'Move $name';
  }

  @override
  String movePlaceBody(String expected) {
    return 'Choose the day you want to visit it. Expected cost $expected.';
  }

  @override
  String get dayBudget => 'Day budget';

  @override
  String totalStays(String budget) {
    return 'Your total budget stays $budget.';
  }

  @override
  String moveToDay(int day) {
    return 'Move to Day $day';
  }

  @override
  String get editNoteNotStarted =>
      'Your trip hasn’t started yet, so you can change anything. The AI will update the plan to match.';

  @override
  String get editNoteNoDaysLeft =>
      'Changes only affect days that haven’t happened yet. Add a day and the AI will plan it.';

  @override
  String get editNoteFinished =>
      'This trip is over, so only its name can change.';

  @override
  String get startDateLocked => 'Can’t be changed after the trip starts';

  @override
  String budgetWas(String amount) {
    return 'Was $amount';
  }

  @override
  String budgetWasConverted(String amount, String egp) {
    return 'Was $amount ($egp)';
  }

  @override
  String get budgetWasOpen => 'Was an open budget';

  @override
  String get budgetOpenHint => 'Open budget';

  @override
  String budgetRaiseNote(String change) {
    return '$change will be added to your fund, ready for any day.';
  }

  @override
  String budgetLowerNote(String change) {
    return '$change. Choose which day to reduce.';
  }

  @override
  String budgetLowerFromFund(String change) {
    return '$change comes out of the extra budget in your fund.';
  }

  @override
  String budgetBelowSpent(String spent) {
    return 'The budget can’t go below what you’ve spent so far ($spent).';
  }

  @override
  String budgetCutTooBig(String max) {
    return 'That’s more than an upcoming day costs. You can lower the budget by up to $max.';
  }

  @override
  String get budgetOpenedNote =>
      'With an open budget the AI plans without a limit. Your fund still tracks what you saved.';

  @override
  String budgetSetNote(String egp) {
    return 'The AI will keep the days it updates within $egp in total.';
  }

  @override
  String aboutEgp(String change, String egp) {
    return '$change (about $egp)';
  }

  @override
  String get interests => 'Interests';

  @override
  String get change => 'Change';

  @override
  String get interestsSheetBody => 'The AI uses them for the days it updates.';

  @override
  String get done => 'Done';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get tripUpdated => 'Trip updated';

  @override
  String get whichDayToReduce => 'Which day should we reduce?';

  @override
  String whichDayToReduceBody(String cut) {
    return 'You lowered the budget by $cut. Pick an upcoming day and the AI will re-plan it to fit.';
  }

  @override
  String budgetFloorNote(String spent) {
    return 'You’ve spent $spent so far, so the budget can’t go below that.';
  }

  @override
  String reduceDay(int day) {
    return 'Reduce Day $day';
  }

  @override
  String get myDiscoveries => 'My Discoveries';

  @override
  String get noPhotosYet => 'No photos yet';

  @override
  String noPhotosYetStatus(String status) {
    return 'No photos yet · $status';
  }

  @override
  String get tripMemories => 'Trip memories';

  @override
  String get activeBadge => 'Active';

  @override
  String get memoriesNote =>
      'After you mark a place as visited, you can add photos or a souvenir picture to that trip’s memories.';

  @override
  String get allDays => 'All days';

  @override
  String get add => 'Add';

  @override
  String get addPhotos => 'Add photos';

  @override
  String get scanTag => 'Scan';

  @override
  String get addPhotosTo => 'Add photos to…';

  @override
  String get addPhotosToBody => 'Pick the place these photos are from.';

  @override
  String get choosePhotos => 'Choose photos';

  @override
  String get view => 'View';

  @override
  String get addPhotosError =>
      'Couldn’t add your photos. Check your connection and try again.';

  @override
  String photoXofY(int index, int total) {
    return 'Photo $index of $total';
  }

  @override
  String memoryPhotoLabel(String place, int index) {
    return '$place, photo $index';
  }

  @override
  String get fromLabel => 'From';

  @override
  String get toLabel => 'To';

  @override
  String get myLocation => 'My location';

  @override
  String pointDay(String area, int day) {
    return '$area · Day $day';
  }

  @override
  String pointInCity(String name, String city) {
    return '$name · $city';
  }

  @override
  String get swapPoints => 'Swap start and destination';

  @override
  String withinCity(String city) {
    return 'Within $city · times change with traffic';
  }

  @override
  String betweenCities(String from, String to, int km) {
    return '$from → $to · about $km km';
  }

  @override
  String get recommendedBadge => 'Recommended';

  @override
  String get modeMetro => 'Metro';

  @override
  String get modeRide => 'Uber / Careem';

  @override
  String get modeTaxi => 'Taxi';

  @override
  String get modeFlight => 'Flight';

  @override
  String get modeTrain => 'Train';

  @override
  String get modeSleeper => 'Sleeper train';

  @override
  String lineLabel(int line) {
    return 'Line $line';
  }

  @override
  String get rideOptionLine => 'Opens the Uber or Careem app';

  @override
  String get taxiOptionLine => 'White taxi · ask for the meter';

  @override
  String flightOptionLine(String airline, String from, String to) {
    return '$airline · $from → $to';
  }

  @override
  String trainOptionLine(String hub, String city) {
    return '$hub → $city';
  }

  @override
  String sleeperOptionLine(String city) {
    return 'Overnight from $city · beds included';
  }

  @override
  String durationMinutes(int n) {
    return '$n min';
  }

  @override
  String aboutHours(int h) {
    return 'About $h h';
  }

  @override
  String metroRecommendedSlower(int n) {
    return 'Metro is recommended: it is the cheapest way and only $n min slower than a car.';
  }

  @override
  String get metroRecommendedFaster =>
      'Metro is recommended: it is the cheapest way, and as fast as a car.';

  @override
  String get rideRecommendedNoMetro =>
      'Uber / Careem is recommended: there is no metro station close by, and you see the fare before you ride.';

  @override
  String rideRecommendedFaster(int n) {
    return 'Uber / Careem is recommended: it is about $n min faster than the metro.';
  }

  @override
  String taxiRecommended(String city) {
    return 'A white taxi is the easiest way to get around $city. Ask for the meter before you go.';
  }

  @override
  String get flightRecommended =>
      'Flight is recommended: the train is cheaper, but it takes much longer.';

  @override
  String get trainRecommended =>
      'Train is recommended: there are no direct flights between these cities.';

  @override
  String get flightTimeOnly =>
      'Flight time only. Plan about 2 hours at the airport before you fly.';

  @override
  String get openInGoogleMaps => 'Open in Google Maps';

  @override
  String get locationOff => 'Location is off';

  @override
  String get locationOffHint => 'Turn it on or choose a start point';

  @override
  String get turnOnLocation => 'Turn on location';

  @override
  String get turnOnLocationBody =>
      'We need your location to find ways to get there. You can also choose a start point yourself.';

  @override
  String get chooseAStartPoint => 'Choose a start point';

  @override
  String get noWaysTitle => 'No ways found';

  @override
  String get noWaysBody =>
      'We couldn’t find a metro, ride, taxi, train or flight for this trip. Try another start point, or check the route in Google Maps.';

  @override
  String get changeStartPoint => 'Change start point';

  @override
  String get offlineBody =>
      'Connect to Wi-Fi or mobile data to see ways to get there.';

  @override
  String get routesErrorTitle => 'Couldn’t load routes';

  @override
  String get routesErrorBody =>
      'The maps service isn’t responding right now. Please try again in a moment.';

  @override
  String get samePlaceNote =>
      'Start and destination are the same place. Change one of them to see ways to get there.';

  @override
  String get chooseStartPoint => 'Choose start point';

  @override
  String get whereTo => 'Where to?';

  @override
  String get searchStartPoint => 'Search start point';

  @override
  String get searchAnyCity => 'Search any city';

  @override
  String get myHotel => 'My hotel';

  @override
  String get airportShortcut => 'Airport';

  @override
  String get savedShortcut => 'Saved';

  @override
  String get useMyLocation => 'Use my current location';

  @override
  String get searchDifferentCity => 'Search in a different city';

  @override
  String get noPointsFound => 'No places found';

  @override
  String get noPointsFoundBody =>
      'Try another name, or search in a different city.';

  @override
  String get noHotelYet => 'No hotel saved for this city yet.';

  @override
  String get yourRoute => 'Your route';

  @override
  String walkToStation(String station) {
    return 'Walk to $station station';
  }

  @override
  String getOffAndWalk(String station) {
    return 'Get off at $station and walk';
  }

  @override
  String walkDetail(int minutes, String distance) {
    return '$minutes min · $distance';
  }

  @override
  String takeLine(int line, String towards) {
    return 'Take Line $line towards $towards';
  }

  @override
  String changeAt(String station, int line) {
    return 'Change at $station to Line $line';
  }

  @override
  String changeDetail(String color, int line, int minutes) {
    return 'Follow the $color Line $line signs · $minutes min';
  }

  @override
  String get youHaveArrived => 'You have arrived';

  @override
  String get metroTicketNote =>
      'Buy a ticket at the station window and keep it. You need it to exit.';

  @override
  String get metroWomenNote =>
      'The middle cars of each train are for women only.';

  @override
  String get byCar => 'By car · depends on traffic';

  @override
  String get bookYourRide => 'Book your ride';

  @override
  String get openUber => 'Open Uber';

  @override
  String get openCareem => 'Open Careem';

  @override
  String get openUberBody => 'Opens the Uber app with your destination';

  @override
  String get openCareemBody => 'Opens the Careem app with your destination';

  @override
  String get rideFareNote =>
      'You see the fare inside Uber or Careem before you confirm the ride.';

  @override
  String get showDriver => 'Show this to the driver';

  @override
  String get howToTakeTaxi => 'How to take a taxi';

  @override
  String get taxiStep1 => 'Stop a white taxi on the street.';

  @override
  String get taxiStep2 => 'Show the driver the address above.';

  @override
  String get taxiStep3 => 'Ask the driver to turn on the meter before you go.';

  @override
  String get tripDetails => 'Trip details';

  @override
  String get flightSubtitle => 'Flight time · several flights a day';

  @override
  String get trainSubtitle => 'Daytime trains · several a day';

  @override
  String get sleeperSubtitle => 'Overnight · leaves in the evening';

  @override
  String get airlineLabel => 'Airline';

  @override
  String get ticketsLabel => 'Tickets';

  @override
  String get cabinLabel => 'Cabin';

  @override
  String get thenLabel => 'Then';

  @override
  String get trainTickets =>
      'At the station window or the Egyptian National Railways app';

  @override
  String get sleeperCabin => 'Private cabin with beds, dinner and breakfast';

  @override
  String onwardTaxi(String place, int minutes) {
    return 'Taxi to $place, about $minutes min';
  }

  @override
  String onwardRide(String place, int minutes) {
    return 'Taxi or Uber/Careem to $place, about $minutes min';
  }

  @override
  String get flightNote =>
      'Be at the airport about 2 hours before your flight.';

  @override
  String get trainNote => 'Bring your passport. You need it to buy a ticket.';

  @override
  String get sleeperNote =>
      'Book a few days early. Cabins sell out in the high season.';

  @override
  String get scanTitle => 'Scan a landmark';

  @override
  String get scanning => 'Scanning…';

  @override
  String get scanHint => 'Point at a landmark, statue or artifact';

  @override
  String get galleryLabel => 'Gallery';

  @override
  String get recentLabel => 'Recent';

  @override
  String get tapToScan => 'Tap to scan';

  @override
  String get closeScan => 'Close scan';

  @override
  String get flashOn => 'Turn on the flash';

  @override
  String get flashOff => 'Turn off the flash';

  @override
  String get identifyingTitle => 'Identifying landmark…';

  @override
  String get identifyingBody =>
      'Matching your photo with thousands of Egyptian landmarks and artifacts';

  @override
  String get notRecognizedTitle => 'We couldn’t recognize this';

  @override
  String get notRecognizedBody =>
      'No landmark matched this photo. Try again with these tips:';

  @override
  String get scanTip1 => 'Fit the whole landmark or statue inside the frame';

  @override
  String get scanTip2 => 'Move closer and avoid glare from glass cases';

  @override
  String get scanTip3 => 'Use daylight, or turn on the flash indoors';

  @override
  String get searchByName => 'Search by name';

  @override
  String get cameraUnavailableTitle => 'Camera not available';

  @override
  String get cameraUnavailableBody =>
      'You can still pick a photo of a landmark from your gallery.';

  @override
  String get cameraDeniedTitle => 'Allow camera access';

  @override
  String get cameraDeniedBody =>
      'Turn on camera access for ComeToEgy in your phone settings, or pick a photo from your gallery.';

  @override
  String get identifyOffline =>
      'You’re offline. Connect to the internet and try again.';

  @override
  String get identifyFailed =>
      'Couldn’t identify this photo. Please try again.';

  @override
  String recognizedMatch(int percent) {
    return 'Recognized · $percent% match';
  }

  @override
  String get inActiveTrip => 'In your active trip';

  @override
  String get inUpcomingTrip => 'In your upcoming trip';

  @override
  String get inPastTrip => 'In a trip you went on';

  @override
  String tripStopLine(int day, String date, String stop) {
    return 'Day $day · $date · $stop';
  }

  @override
  String get keepWithTrip =>
      'Keep the photo you just scanned with this trip’s memories.';

  @override
  String get addToTripMemories => 'Add to trip memories';

  @override
  String get saveToDiscoveriesInstead => 'Save to My Discoveries instead';

  @override
  String get notInTrips => 'Not in any of your trips';

  @override
  String get saveItToDiscoveries => 'Save it to My Discoveries';

  @override
  String get personalCollection => 'Your personal collection in Profile';

  @override
  String get notInTripBody =>
      'This place isn’t in a trip you’re on, went on or planned, so the photo can go to My Discoveries.';

  @override
  String get saveToDiscoveries => 'Save to My Discoveries';

  @override
  String get planTripWithPlace => 'Plan a trip with this place';

  @override
  String savedToDayMemories(int day) {
    return 'Saved to Day $day memories';
  }

  @override
  String get savedToDiscoveries => 'Saved to My Discoveries';

  @override
  String photoAddedToTrip(String trip) {
    return 'Photo added to $trip';
  }

  @override
  String get photoSavedToDiscoveries => 'Photo saved to My Discoveries';

  @override
  String get addToTripSheetBody =>
      'This landmark is part of a trip you’re on, went on or planned. Where should we save the photo?';

  @override
  String recognizedName(String name) {
    return 'Recognized · $name';
  }

  @override
  String tripOptionLine(String status, String stop, int day) {
    return '$status · $stop, Day $day';
  }

  @override
  String get activeTripLabel => 'Active trip';

  @override
  String get upcomingTripLabel => 'Upcoming trip';

  @override
  String get pastTripLabel => 'Past trip';

  @override
  String get discoveriesOptionLine => 'For photos that aren’t part of a trip';

  @override
  String get saveToTripMemories => 'Save to trip memories';

  @override
  String discoveriesSheetBody(String name) {
    return '$name isn’t part of any of your trips. We’ll keep this photo in My Discoveries in your Profile.';
  }

  @override
  String get planTripOption => 'Plan a new trip with this place';

  @override
  String get planNewTripLine => 'Start a Smart Trip and save the photo there';

  @override
  String get saveScanFailed => 'Couldn’t save your photo. Please try again.';

  @override
  String get scanAgain => 'Scan again';

  @override
  String get recentScans => 'Recent scans';

  @override
  String get filterSavedToTrips => 'Saved to trips';

  @override
  String get filterDiscoveries => 'Discoveries';

  @override
  String get filterNotSaved => 'Not saved';

  @override
  String get badgeSavedToTrip => 'Saved to trip';

  @override
  String get badgeInDiscoveries => 'In Discoveries';

  @override
  String get badgeNotSaved => 'Not saved';

  @override
  String get recentScansNote =>
      'Scans stay here for 30 days. Photos you saved stay in your trip Memories or My Discoveries.';

  @override
  String get clearRecentScans => 'Clear recent scans';

  @override
  String get clearRecentTitle => 'Clear recent scans?';

  @override
  String get clearRecentBody =>
      'Your scans will be removed from this list. Photos you saved stay in your trip Memories or My Discoveries.';

  @override
  String get clear => 'Clear';

  @override
  String get clearRecentFailed =>
      'Couldn’t clear your scans. Please try again.';

  @override
  String get noScansTitle => 'No scans yet';

  @override
  String get noScansBody =>
      'Point your camera at a landmark, statue or artifact to learn about it.';

  @override
  String get noScansInFilter => 'No scans here';

  @override
  String get noScansInFilterBody => 'Try another filter.';

  @override
  String scanRowLine(String location, String when) {
    return '$location · $when';
  }

  @override
  String get findYourStay => 'Find your stay';

  @override
  String get hotelsInEgypt => 'Hotels in Egypt';

  @override
  String get hotelSearchHint => 'Search hotels, cities or areas';

  @override
  String get sortNearestCentre => 'Nearest to centre';

  @override
  String get sortMostReviewed => 'Most reviewed';

  @override
  String get hotelClass => 'Hotel class';

  @override
  String starsLabel(int stars) {
    return '$stars stars';
  }

  @override
  String get guestRating => 'Guest rating';

  @override
  String ratingPlus(String rating) {
    return '$rating+';
  }

  @override
  String get amenities => 'Amenities';

  @override
  String get location => 'Location';

  @override
  String get amenityWifi => 'Free Wi-Fi';

  @override
  String get amenityPool => 'Pool';

  @override
  String get amenityRestaurant => 'Restaurant';

  @override
  String get amenityAirportShuttle => 'Airport shuttle';

  @override
  String get amenityParking => 'Parking';

  @override
  String get locationNileView => 'Nile view';

  @override
  String get locationNearLandmarks => 'Near landmarks';

  @override
  String get locationBeachfront => 'Beachfront';

  @override
  String get locationCityCentre => 'City centre';

  @override
  String get noHotelsTitle => 'No hotels found';

  @override
  String get noHotelsBody =>
      'Try another city, another search or fewer filters.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get recentSearches => 'Recent searches';

  @override
  String get clearAll => 'Clear all';

  @override
  String get popularCities => 'Popular cities';

  @override
  String get recentlyViewed => 'Recently viewed';

  @override
  String removeRecentSearch(String query) {
    return 'Remove $query';
  }

  @override
  String get noRecentSearches => 'Hotels and places you search for show here.';

  @override
  String hotelClassBadge(int stars) {
    return '$stars-star hotel';
  }

  @override
  String photosCounter(int index, int total) {
    return '$index / $total photos';
  }

  @override
  String get aboutThisHotel => 'About this hotel';

  @override
  String seeAllCount(int count) {
    return 'See all $count';
  }

  @override
  String get showLess => 'Show less';

  @override
  String get nearbyLandmarks => 'Nearby landmarks';

  @override
  String get ratingsAndReviews => 'Ratings & reviews';

  @override
  String percent(int value) {
    return '$value%';
  }

  @override
  String get writeReview => 'Write a review';

  @override
  String get filterWithPhotos => 'With photos';

  @override
  String get filterCouples => 'Couples';

  @override
  String get filterFamilies => 'Families';

  @override
  String helpfulCount(int count) {
    return 'Helpful ($count)';
  }

  @override
  String get markHelpful => 'Mark as helpful';

  @override
  String reviewMeta(String country, String travelType, String date) {
    return '$country · $travelType · $date';
  }

  @override
  String get yourReviewTag => 'Your review';

  @override
  String get noReviewsTitle => 'No reviews yet';

  @override
  String get noReviewsInFilter => 'No reviews match this filter.';

  @override
  String get bookOnBooking => 'Book on Booking.com';

  @override
  String get ratingExcellent => 'Excellent';

  @override
  String get ratingVeryGood => 'Very good';

  @override
  String get ratingGood => 'Good';

  @override
  String get ratingFair => 'Fair';

  @override
  String get ratingPoor => 'Poor';

  @override
  String starsOutOfFive(int stars) {
    return '$stars out of 5 stars';
  }

  @override
  String get travelSolo => 'Solo';

  @override
  String get travelCouple => 'Couple';

  @override
  String get travelFamily => 'Family';

  @override
  String get travelFriends => 'Friends';

  @override
  String get travelBusiness => 'Business';

  @override
  String get howWasYourStay => 'How was your stay?';

  @override
  String get tapToRate => 'Tap a star to rate';

  @override
  String get rateTheDetails => 'Rate the details';

  @override
  String get detailCleanliness => 'Cleanliness';

  @override
  String get detailLocation => 'Location';

  @override
  String get detailStaff => 'Staff';

  @override
  String get detailValue => 'Value for money';

  @override
  String get youTravelledAs => 'You travelled as';

  @override
  String get reviewTitleLabel => 'Title';

  @override
  String get reviewTitleHint => 'Sum up your stay';

  @override
  String get yourReview => 'Your review';

  @override
  String get reviewTextHint => 'What did you like? What could be better?';

  @override
  String get reviewTextHelper =>
      'Tell other travellers what you liked and what could be better.';

  @override
  String charCount(int used, int max) {
    return '$used / $max';
  }

  @override
  String get removePhoto => 'Remove photo';

  @override
  String photosLimitReached(int max) {
    return 'You can add up to $max photos.';
  }

  @override
  String get postReview => 'Post review';

  @override
  String get postReviewFailed => 'Couldn’t post your review. Please try again.';

  @override
  String get thanksForReview => 'Thanks for your review!';

  @override
  String reviewIsLive(int stars, String name) {
    return 'Your $stars-star review of $name is now live. Other travellers can read it and see your photos.';
  }

  @override
  String get backToHotel => 'Back to hotel';

  @override
  String get seeMyReviews => 'See my reviews';

  @override
  String get howWasYourVisit => 'How was your visit?';

  @override
  String get youVisitedAs => 'You visited as';

  @override
  String get reviewTitleHintVisit => 'Sum up your visit';

  @override
  String get backToPlace => 'Back to place';

  @override
  String whatVisitorsSay(String place) {
    return '$place · what visitors say';
  }

  @override
  String whatGuestsSay(String hotel) {
    return '$hotel · what guests say';
  }

  @override
  String get report => 'Report';

  @override
  String get reportReview => 'Report this review';

  @override
  String get reportReviewBody =>
      'Tell us what’s wrong. Our team checks every report, and the reviewer won’t see who sent it.';

  @override
  String get reportPhoto => 'Report this photo';

  @override
  String get reportPhotoBody =>
      'Why should we check this photo? The person who posted it won’t see who reported it.';

  @override
  String get reasonOffensive => 'Offensive or abusive';

  @override
  String get reasonOffensiveBody => 'Insults, hate speech or harassment';

  @override
  String get reasonSpamReview => 'Spam or fake review';

  @override
  String get reasonSpamReviewBody => 'Ads, links or a review that isn’t real';

  @override
  String get reasonWrongPhoto => 'Wrong or inappropriate photo';

  @override
  String get reasonWrongPhotoBody =>
      'Not of this place, or not suitable to show';

  @override
  String get reasonNotThisPlace => 'Not of this place';

  @override
  String get reasonNotThisPlaceBody => 'The photo shows somewhere else';

  @override
  String get reasonInappropriate => 'Inappropriate or offensive';

  @override
  String get reasonInappropriateBody => 'Nudity, violence or hateful content';

  @override
  String get reasonSpamPhoto => 'Spam or advertising';

  @override
  String get reasonSpamPhotoBody => 'Watermarks, ads or contact details';

  @override
  String get reasonOther => 'Something else';

  @override
  String get reasonOtherBody => 'Tell us in a few words';

  @override
  String get submitReport => 'Submit report';

  @override
  String get reportFailed => 'Couldn’t send your report. Please try again.';

  @override
  String get thanksForReporting => 'Thanks for reporting';

  @override
  String get reportSentBody =>
      'Our team will check it within 24 hours and remove it if it breaks the community rules. You’ll get a notification when it’s done.';

  @override
  String photoCounter(int index, int total) {
    return '$index / $total';
  }

  @override
  String visitorPhotoMeta(String country, String date, String title) {
    return '$country · $date · from the review “$title”';
  }

  @override
  String get visitorPhotoHint =>
      'Photo looks wrong? Tap the flag to report it.';

  @override
  String relatedPlacesIntro(String place) {
    return 'Places near $place and similar spots you may like.';
  }

  @override
  String get mostSearchedIntro =>
      'The places travelers search for most in ComeToEgy.';

  @override
  String get periodWeek => 'This week';

  @override
  String get periodMonth => 'This month';

  @override
  String get periodAllTime => 'All time';

  @override
  String rankLabel(int rank) {
    return 'Number $rank';
  }

  @override
  String get noPlacesListBody => 'Check back soon for new places.';

  @override
  String get profileEditButton => 'Edit Profile';

  @override
  String get menuSaved => 'Saved';

  @override
  String get menuMyReviews => 'My Reviews';

  @override
  String get menuMyInterests => 'My Interests';

  @override
  String get menuLanguage => 'Language';

  @override
  String get languageEnglish => 'EN';

  @override
  String get languageArabic => 'عربي';

  @override
  String get languageEnglishLabel => 'English';

  @override
  String get languageArabicLabel => 'Arabic';

  @override
  String get menuChangePassword => 'Change Password';

  @override
  String get menuPrivacy => 'Privacy';

  @override
  String get menuHelpCenter => 'Help Center';

  @override
  String get menuAbout => 'About ComeToEgy';

  @override
  String get menuTerms => 'Terms & Policies';

  @override
  String get menuDeleteAccount => 'Delete Account';

  @override
  String get menuLogout => 'Logout';

  @override
  String get profileLoadFailed => 'Couldn’t load your profile';

  @override
  String get editProfileTitle => 'Edit profile';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get profilePhoneHint => 'Add a phone number';

  @override
  String get countryLabel => 'Country';

  @override
  String get countryHint => 'Choose your country';

  @override
  String get dateOfBirthLabel => 'Date of birth';

  @override
  String get dateOfBirthHint => 'DD / MM / YYYY';

  @override
  String get profilePrivacyNote =>
      'Your name and country show on the reviews you write. Your email and phone stay private.';

  @override
  String get profileSaved => 'Profile updated';

  @override
  String get profileSaveFailed =>
      'Couldn’t save your profile. Please try again.';

  @override
  String get savedTitle => 'Saved';

  @override
  String savedPlacesTab(int n) {
    return 'Places ($n)';
  }

  @override
  String savedHotelsTab(int n) {
    return 'Hotels ($n)';
  }

  @override
  String get removeFromSaved => 'Remove from saved';

  @override
  String get removedFromSaved => 'Removed from Saved';

  @override
  String get savedPlacesEmptyTitle => 'No saved places yet';

  @override
  String get savedPlacesEmptyBody =>
      'Tap the heart on a landmark to keep it here.';

  @override
  String get savedHotelsEmptyTitle => 'No saved hotels yet';

  @override
  String get savedHotelsEmptyBody =>
      'Tap the heart on a hotel to keep it here.';

  @override
  String get myReviewsTitle => 'My reviews';

  @override
  String get statReviews => 'Reviews';

  @override
  String get statPhotos => 'Photos';

  @override
  String get statHelpfulVotes => 'Helpful votes';

  @override
  String get filterLandmarks => 'Landmarks';

  @override
  String get filterHotels => 'Hotels';

  @override
  String get tagHotel => 'Hotel';

  @override
  String get tagLandmark => 'Landmark';

  @override
  String foundHelpful(int n) {
    return '$n found it helpful';
  }

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get reviewOptions => 'Review options';

  @override
  String openTarget(String name) {
    return 'Open $name';
  }

  @override
  String get reviewDeleted => 'Review deleted';

  @override
  String get reviewDeleteFailed =>
      'Couldn’t delete your review. Please try again.';

  @override
  String get myReviewsEmptyTitle => 'No reviews yet';

  @override
  String get myReviewsEmptyBody =>
      'Reviews you write for landmarks and hotels show here.';

  @override
  String get myReviewsFilterEmpty => 'No reviews in this filter.';

  @override
  String get myInterestsTitle => 'My interests';

  @override
  String get myInterestsIntro =>
      'Pick what you love. We use it to suggest places on Home and to plan your Smart Trips.';

  @override
  String interestsSelectedNote(int n) {
    return '$n selected · your Home suggestions update when you save';
  }

  @override
  String get interestsMinNote => 'Pick at least 3 interests';

  @override
  String get saveInterests => 'Save interests';

  @override
  String get interestsSaved => 'Interests saved';

  @override
  String get interestsSaveFailed =>
      'Couldn’t save your interests. Please try again.';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortByPlace => 'By place';

  @override
  String get sortByCity => 'By city';

  @override
  String discoveryMeta(String date, String city) {
    return '$date · $city';
  }

  @override
  String get scanNewPlace => 'Scan a new place';

  @override
  String get discoveriesEmptyTitle => 'No discoveries yet';

  @override
  String get discoveriesEmptyBody =>
      'Scan a landmark outside your trips and save it here.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get groupSmartTrip => 'SMART TRIP';

  @override
  String get groupCommunity => 'COMMUNITY';

  @override
  String get groupOther => 'OTHER';

  @override
  String get setTripReminders => 'Trip reminders';

  @override
  String get setTripRemindersBody => 'Next place and start time for each day';

  @override
  String get setBudgetAlerts => 'Budget alerts';

  @override
  String get setBudgetAlertsBody => 'When you spend more than the day’s budget';

  @override
  String get setMidnightSummary => 'Midnight day summary';

  @override
  String get setMidnightSummaryBody =>
      'Asks about unvisited places at 12:00 AM';

  @override
  String get setReviewReplies => 'Replies to my reviews';

  @override
  String get setReviewRepliesBody => 'Helpful votes and comments';

  @override
  String get setSavedPlaces => 'Saved places';

  @override
  String get setSavedPlacesBody => 'New photos and reviews on places I saved';

  @override
  String get setHotelDeals => 'Hotel deals';

  @override
  String get setHotelDealsBody => 'Price drops on hotels I saved';

  @override
  String get setEmailUpdates => 'Email updates';

  @override
  String get setEmailUpdatesBody => 'News and tips about travelling in Egypt';

  @override
  String get settingSaveFailed =>
      'Couldn’t save this setting. Please try again.';

  @override
  String get changePasswordTitle => 'Change password';

  @override
  String get changePasswordIntro =>
      'Use at least 8 characters with a number and a symbol.';

  @override
  String get currentPassword => 'Current password';

  @override
  String get currentPasswordHint => 'Enter your current password';

  @override
  String get newPasswordHint => 'Enter a new password';

  @override
  String get retypeNewPassword => 'Re-type new password';

  @override
  String get ruleMinLength => 'At least 8 characters';

  @override
  String get ruleNumber => 'Contains a number';

  @override
  String get ruleSymbol => 'Contains a symbol (! @ # …)';

  @override
  String get wrongCurrentPassword => 'Your current password is incorrect';

  @override
  String get forgotCurrentPassword => 'Forgot your current password?';

  @override
  String get updatePassword => 'Update password';

  @override
  String get passwordChanged => 'Password updated';

  @override
  String get passwordChangeFailed =>
      'Couldn’t update your password. Please try again.';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get groupMyProfile => 'MY PROFILE';

  @override
  String get groupDataPermissions => 'DATA & PERMISSIONS';

  @override
  String get groupYourData => 'YOUR DATA';

  @override
  String get setShowName => 'Show my name on reviews';

  @override
  String get setShowNameBody => 'Off shows you as “ComeToEgy traveller”';

  @override
  String get setShowCountry => 'Show my country';

  @override
  String get setPublicPhotos => 'Public review photos';

  @override
  String get setPublicPhotosBody => 'Others can see photos you add to reviews';

  @override
  String get setLocation => 'Location access';

  @override
  String get setLocationBody => 'Used for navigation and nearby places';

  @override
  String get setCamera => 'Camera access';

  @override
  String get setCameraBody => 'Needed for landmark recognition';

  @override
  String get setScanHistory => 'Keep scan history';

  @override
  String get setScanHistoryBody => 'Shows in Recent scans';

  @override
  String get downloadMyData => 'Download my data';

  @override
  String get downloadMyDataBody => 'Trips, reviews and photos as a file';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get helpCenterTitle => 'Help center';

  @override
  String get helpSearchHint => 'Search help articles';

  @override
  String get groupFaq => 'FREQUENT QUESTIONS';

  @override
  String get groupContact => 'CONTACT US';

  @override
  String get groupAbout => 'ABOUT';

  @override
  String get emailSupport => 'Email support';

  @override
  String emailSupportBody(String email) {
    return '$email · reply within 24 h';
  }

  @override
  String get touristHotline => 'Tourist police hotline';

  @override
  String touristHotlineBody(String number) {
    return '$number · free, 24 hours';
  }

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get termsOfUse => 'Terms of use';

  @override
  String get noHelpResults => 'No answers match your search.';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'This removes your trips, memories, saved places and reviews for good. You can’t undo this.';

  @override
  String get typeDeleteToConfirm => 'Type DELETE to confirm';

  @override
  String get deleteAccountButton => 'Delete account';

  @override
  String get deleteAccountFailed =>
      'Couldn’t delete your account. Please try again.';

  @override
  String get logoutTitle => 'Log out of ComeToEgy?';

  @override
  String get logoutBody =>
      'Your trips, memories and reviews stay saved. Log in again any time to pick up where you left off.';

  @override
  String get logoutButton => 'Log out';

  @override
  String get logoutFailed => 'Couldn’t log out. Please try again.';

  @override
  String resultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String matchesInCategory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches in this category',
      one: '1 match in this category',
    );
    return '$_temp0';
  }

  @override
  String showPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count places',
      one: 'Show 1 place',
    );
    return '$_temp0';
  }

  @override
  String placesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
    );
    return '$_temp0';
  }

  @override
  String memoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count memories',
      one: '1 memory',
    );
    return '$_temp0';
  }

  @override
  String daysCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String placesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places selected',
      one: '1 place selected',
    );
    return '$_temp0';
  }

  @override
  String splitAcrossDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Split across $days days',
      one: 'For 1 day',
    );
    return '$_temp0';
  }

  @override
  String checkingYourPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Checking your $count places',
      one: 'Checking your place',
    );
    return '$_temp0';
  }

  @override
  String checkedYourPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Checked your $count places',
      one: 'Checked your place',
    );
    return '$_temp0';
  }

  @override
  String arrangingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Arranging places across $days days',
      one: 'Arranging places across 1 day',
    );
    return '$_temp0';
  }

  @override
  String arrangedDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Arranged places across $days days',
      one: 'Arranged places across 1 day',
    );
    return '$_temp0';
  }

  @override
  String placesYouPicked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places you picked',
      one: '1 place you picked',
    );
    return '$_temp0';
  }

  @override
  String unpricedNote(int count, String where) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count places have no price, so they aren’t counted in $where. Review them before you save the plan.',
      one:
          '1 place has no price, so it isn’t counted in $where. Review it before you save the plan.',
    );
    return '$_temp0';
  }

  @override
  String get unpricedWhereBudget => 'your budget';

  @override
  String get unpricedWhereTotal => 'your total';

  @override
  String dayCityLine(String city, String detail) {
    return '$city · $detail';
  }

  @override
  String resultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results for “$query”',
      one: '1 result for “$query”',
    );
    return '$_temp0';
  }

  @override
  String editNoteDay(int day) {
    return 'Changes only affect days that haven’t happened yet. The AI will update Day $day and keep what you already visited.';
  }

  @override
  String editNoteDays(int from, int to) {
    return 'Changes only affect days that haven’t happened yet. The AI will update Days $from–$to and keep what you already visited.';
  }

  @override
  String myDiscoveriesBody(String photos) {
    return 'Photos you took with Scan that aren’t part of a trip · $photos';
  }

  @override
  String photosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String photosAdded(int count, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos added to Day $day memories',
      one: 'Photo added to Day $day memories',
    );
    return '$_temp0';
  }

  @override
  String waysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ways to get there',
      one: '1 way to get there',
    );
    return '$_temp0';
  }

  @override
  String stopsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n stops',
      one: '1 stop',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int h) {
    return '$h h';
  }

  @override
  String durationHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String kilometers(String value) {
    return '$value km';
  }

  @override
  String metersValue(int m) {
    return '$m m';
  }

  @override
  String stopsList(String stops) {
    return 'Stops: $stops';
  }

  @override
  String get colorRed => 'red';

  @override
  String get colorYellow => 'yellow';

  @override
  String get colorGreen => 'green';

  @override
  String changesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n changes',
      one: '1 change',
      zero: 'no changes',
    );
    return '$_temp0';
  }

  @override
  String hotelsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hotels found',
      one: '1 hotel found',
    );
    return '$_temp0';
  }

  @override
  String get sharmShort => 'Sharm';

  @override
  String showHotels(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count hotels',
      one: 'Show 1 hotel',
    );
    return '$_temp0';
  }

  @override
  String reviewsTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$total reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get noReviewsBodyHotel => 'Be the first to review this hotel.';

  @override
  String get noReviewsBodyPlace => 'Be the first to review this place.';

  @override
  String rateStars(int stars) {
    String _temp0 = intl.Intl.pluralLogic(
      stars,
      locale: localeName,
      other: 'Rate $stars stars',
      one: 'Rate 1 star',
    );
    return '$_temp0';
  }

  @override
  String get reviewVisibilityNoteHotel =>
      'Your review shows with your name and country on this hotel and in Profile › My Reviews.';

  @override
  String get reviewVisibilityNotePlace =>
      'Your review shows with your name and country on this place and in Profile › My Reviews.';

  @override
  String reviewDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String discoveriesSummary(String photos, String places) {
    return 'Photos you scanned at places that aren’t in any of your trips. $photos · $places';
  }

  @override
  String get weekdayMon => 'Mon';

  @override
  String get weekdayTue => 'Tue';

  @override
  String get weekdayWed => 'Wed';

  @override
  String get weekdayThu => 'Thu';

  @override
  String get weekdayFri => 'Fri';

  @override
  String get weekdaySat => 'Sat';

  @override
  String get weekdaySun => 'Sun';

  @override
  String get monthJan => 'Jan';

  @override
  String get monthFeb => 'Feb';

  @override
  String get monthMar => 'Mar';

  @override
  String get monthApr => 'Apr';

  @override
  String get monthMay => 'May';

  @override
  String get monthJun => 'Jun';

  @override
  String get monthJul => 'Jul';

  @override
  String get monthAug => 'Aug';

  @override
  String get monthSep => 'Sep';

  @override
  String get monthOct => 'Oct';

  @override
  String get monthNov => 'Nov';

  @override
  String get monthDec => 'Dec';

  @override
  String dateFull(String weekday, int day, String month, int year) {
    return '$weekday, $day $month $year';
  }

  @override
  String dateWeekdayDayMonth(String weekday, int day, String month) {
    return '$weekday $day $month';
  }

  @override
  String get timeAm => 'AM';

  @override
  String get timePm => 'PM';

  @override
  String compactThousands(String value) {
    return '${value}k';
  }

  @override
  String egpAmount(String amount) {
    return 'EGP $amount';
  }

  @override
  String shortHours(int h) {
    return '${h}h';
  }

  @override
  String shortMinutes(int m) {
    return '${m}m';
  }

  @override
  String shortHoursMinutes(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String get routeArrow => '→';

  @override
  String get deleteConfirmWord => 'DELETE';
}
