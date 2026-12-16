import '../utils/formatters.dart';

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

  // Smart Trip: My trips (46:2941)
  static const String smartTrip = 'Smart Trip';
  static const String myTrips = 'My Trips';
  static const String activeTrip = 'Active trip';
  static String dayOfDays(int day, int days) => 'Day $day of $days';
  static String placesVisited(int visited, int total) =>
      '$visited of $total places visited';
  static const String budget = 'Budget';
  static const String spent = 'Spent';
  static const String fund = 'Fund';
  static const String openBudgetValue = 'Open';
  static const String openTrip = 'Open trip';
  static const String planNewTrip = 'Plan a new trip';
  static const String otherTrips = 'Other trips';
  static const String tripUpcoming = 'Upcoming';
  static const String tripCompleted = 'Completed';
  static const String tripNotActive = 'Not active';
  static String memoriesCount(int count) =>
      count == 1 ? '1 memory' : '$count memories';
  static const String oneActiveTripNote =
      'Only one trip can be active at a time. Activating another trip pauses this one.';
  static const String memories = 'Memories';
  static const String memoriesSubtitle = 'Trip photos and My Discoveries';
  static String daysCount(int days) => days == 1 ? '1 day' : '$days days';
  static String ticketLabel(String category) => '$category ticket';
  static const String tripsEmptyTitle = 'No trips yet';
  static const String tripsEmptyBody =
      'Tell us your days, interests and budget, and our AI will plan your trip day by day.';

  // Smart Trip: Create trip wizard (46:3138, 115:9525, 46:3254, 46:3357, 46:3490)
  static const String newTrip = 'New trip';
  static String wizardStep(int step, int total, String name) =>
      'Step $step of $total · $name';
  static const String stepTripDetails = 'Trip details';
  static const String stepInterests = 'Interests';
  static const String stepPickPlaces = 'Pick places';
  static const String stepBudget = 'Budget';
  static const String planYourTrip = 'Plan your trip';
  static const String planYourTripBody =
      'Tell us the basics and our AI will build a day-by-day plan for you.';
  static const String tripName = 'Trip name';
  static const String tripNameHint = 'e.g. Cairo & Luxor Highlights';
  static const String tripNameError = 'Give your trip a name';
  static const String startDate = 'Start date';
  static const String numberOfDays = 'Number of days';
  static const String fewerDays = 'Fewer days';
  static const String moreDays = 'More days';
  static const String egyptian = 'Egyptian';
  static const String foreign = 'Foreign';
  static const String ticketCategory = 'Ticket category';
  static const String ticketCategoryBody =
      'Pick the one that matches you, so we get the right ticket prices.';
  static const String ticketTourist = 'Tourist';
  static const String ticketTouristBody =
      'Standard prices for foreign visitors';
  static const String ticketForeignStudent = 'Foreign Student';
  static const String ticketForeignStudentBody =
      'Reduced prices with an international student card';
  static const String ticketEgyptianAdult = 'Egyptian Adult';
  static const String ticketEgyptianAdultBody =
      'Egyptian prices with your national ID';
  static const String ticketEgyptianStudent = 'Egyptian Student';
  static const String ticketEgyptianStudentBody =
      'Reduced prices with an Egyptian student ID';

  static const String whatToSee = 'What do you want to see?';
  static const String whatToSeeBody =
      'Choose how the AI should pick places for you.';
  static const String specificPlaces = 'Specific places';
  static const String specificPlacesBody = 'Pick landmarks by name';
  static const String categoriesBody = 'Choose the kinds of places you like';
  static const String noPreference = 'No preference';
  static const String noPreferenceBody =
      'Let the AI choose the best places for you';
  static String selectedCount(int count) => '$count selected';
  static const String searchPlaces = 'Search places';
  static const String searchPlacesHint = 'Search landmarks by name';
  static String placesSelected(int count) =>
      count == 1 ? '1 place selected' : '$count places selected';
  static const String removePlace = 'Remove place';
  static const String addPlace = 'Add place';
  static const String noPlacesFound = 'No landmarks found. Try another name.';
  static const String searchFailed = 'Couldn’t search right now.';
  static const String noBudgetStepNote =
      'No budget step here. The cost is worked out from the places you picked. If the total is too high, you can replace or remove places in the plan.';
  static const String generateMyPlan = 'Generate my plan';

  static const String setYourBudget = 'Set your budget';
  static const String setYourBudgetBody =
      'Optional. Enter it in your own currency and we’ll convert it to Egyptian pounds.';
  static const String setABudget = 'Set a budget';
  static const String setABudgetBody = 'The AI keeps the plan within it';
  static const String openBudget = 'Open budget';
  static const String openBudgetBody =
      'No limit. Places aren’t filtered by price, and the plan’s expected prices become your baseline.';
  static const String currency = 'Currency';
  static const String budgetAmount = 'Budget amount';
  static const String inEgyptianPounds = 'In Egyptian pounds';
  static String exchangeRate(String code, String rate) => '1 $code = $rate EGP';
  static String splitAcrossDays(int days) =>
      days == 1 ? 'For 1 day' : 'Split across $days days';
  static String perDay(String amount) => '$amount / day';
  static String rateUpdated(String when) => 'Rate updated $when';
  static String todayAt(String time) => 'today, $time';
  static const String ratesError = 'Couldn’t load today’s exchange rate.';
  static const String budgetTrackerNote =
      'The budget tracker works either way: it compares what you actually pay with the expected price of each place.';

  // Smart Trip: Generating plan (46:3583)
  static const String buildingTrip = 'Building your trip…';
  static String buildingTripBody(String ticket) =>
      'Our AI is choosing places and checking today’s ticket prices for $ticket tickets.';
  static String pickingPlacesFor(String interests) =>
      'Picking places for $interests';
  static String pickedPlacesFor(int count, String interests) =>
      'Picked $count places for $interests';
  static String checkingYourPlaces(int count) =>
      count == 1 ? 'Checking your place' : 'Checking your $count places';
  static String checkedYourPlaces(int count) =>
      count == 1 ? 'Checked your place' : 'Checked your $count places';
  static const String pickingBestPlaces = 'Picking the best places for you';
  static String pickedBestPlaces(int count) => 'Picked $count places for you';
  static const String findingPrices = 'Finding today’s ticket prices';
  static String foundPrices(int priced, int total) =>
      'Found prices for $priced of $total places';
  static String arrangingDays(int days) => days == 1
      ? 'Arranging places across 1 day'
      : 'Arranging places across $days days';
  static String arrangedDays(int days) => days == 1
      ? 'Arranged places across 1 day'
      : 'Arranged places across $days days';
  static const String checkingBudget = 'Checking the plan against your budget';
  static const String checkedBudget = 'Checked the plan against your budget';
  static const String addingUpCost = 'Adding up the expected cost';
  static const String addedUpCost = 'Added up the expected cost';
  static const String cancel = 'Cancel';
  static const String generateErrorTitle = 'Couldn’t build your trip';

  // Smart Trip: Plan review (47:3278, 47:3506, 47:3751)
  static const String yourPlan = 'Your plan';
  static const String moreOptions = 'More options';
  static String placesYouPicked(int count) =>
      count == 1 ? '1 place you picked' : '$count places you picked';
  static const String withinBudget = 'Within budget';
  static const String overBudget = 'Over budget';
  static const String noBudget = 'No budget';
  static const String openBudgetBadge = 'Open budget';
  static const String expectedCost = 'Expected cost';
  static const String totalCostOfPlaces = 'Total cost of your places';
  static String leftInBudget(String amount) => '$amount left in your budget';
  static String overYourBudget(String amount) => '$amount over your budget';
  static String unpricedNote(int count, {required bool hasBudget}) {
    final where = hasBudget ? 'your budget' : 'your total';
    return count == 1
        ? '1 place has no price, so it isn’t counted in $where. Review it before you save the plan.'
        : '$count places have no price, so they aren’t counted in $where. Review them before you save the plan.';
  }

  static const String lowerTheCost = 'Lower the cost';
  static const String lowerTheCostBody =
      'Replace an expensive place with a cheaper AI suggestion, or remove a place you don’t need.';
  static const String happyWithTotal = 'Happy with this total?';
  static const String happyWithTotalBody =
      'If it’s too much, replace an expensive place or remove one to bring the total down.';
  static const String replaceAPlace = 'Replace a place';
  static const String removeAPlace = 'Remove a place';
  static String dayTab(int day) => 'Day $day';
  static String dayTitle(int day, String date) => 'Day $day · $date';
  static String dayCityLine(String city, String detail) =>
      city.isEmpty ? detail : '$city · $detail';
  static const String dayTotal = 'Day total';
  static const String noPlacesThisDay = 'No places on this day yet.';
  static const String expected = 'Expected';
  static const String unavailable = 'Unavailable';
  static const String notInBudget = 'Not in budget';
  static const String unavailableBody =
      'We couldn’t find a price for this place, so it isn’t counted in your budget. Add it yourself if you know it.';
  static const String enterPriceManually = 'Enter price manually';
  static const String amount = 'Amount';
  static const String egpCode = 'EGP';
  static const String replace = 'Replace';
  static const String remove = 'Remove';
  static String mostExpensivePlace(String name) =>
      '$name is the most expensive place in your plan';
  static const String savePlan = 'Save plan';
  static const String savePlanAnyway = 'Save plan anyway';
  static const String planSaved = 'Plan saved';
  static String planSavedBody(String name) => '$name is in My trips.';
  static String placeRemoved(String name) => '$name removed from your plan';
  static const String undo = 'Undo';
  static const String savePlanError =
      'Couldn’t save your plan. Please try again.';

  // Smart Trip: Replace place sheet (47:3909, 115:9648)
  static String replacePlaceTitle(String name) => 'Replace $name';
  static String replaceBodyPriced(String price, String partOfDay) =>
      'It costs $price. Pick a cheaper place suggested by AI for the same $partOfDay.';
  static String replaceBodyUnpriced(String partOfDay) =>
      'Pick another place suggested by AI for the same $partOfDay.';
  static const String morning = 'morning';
  static const String afternoon = 'afternoon';
  static const String evening = 'evening';
  static const String searchYourself = 'Or search for a place yourself';
  static const String searchAnyPlaceHint =
      'Search any place, e.g. Khan el-Khalili';
  static const String aiSuggestions = 'AI suggestions';
  static String resultsFor(int count, String query) =>
      count == 1 ? '1 result for “$query”' : '$count results for “$query”';
  static String noResultsFor(String query) => 'No places found for “$query”';
  static const String noSuggestions =
      'No cheaper places found. Try searching for one.';
  static const String suggestionsError = 'Couldn’t load suggestions.';
  static String saves(String amount) => 'Saves $amount';
  static String costsMore(String amount) => '$amount more';
  static String newCostWithin(String amount) =>
      'New expected cost: $amount · within your budget';
  static String newCostOver(String amount, String over) =>
      'New expected cost: $amount · still $over over your budget';
  static String newTotal(String amount) => 'New total: $amount';

  // Smart Trip: Active trip (49:3879 … 49:4706)
  static const String editTrip = 'Edit trip';
  static const String tripBudget = 'Trip budget';
  static const String onTrack = 'On track';
  static const String left = 'Left';
  static const String day = 'Day';
  static String dayXofY(int day, int days) => '$day of $days';
  static const String notStarted = '—';
  static const String fundSavedBody =
      'Saved when you pay less. Used for your next days.';
  static const String fundOverBody =
      'You paid more than planned. This is the extra you need.';
  static String todayTab(int day) => 'Day $day · Today';
  static String todayTitle(int day, String date) => 'Day $day · Today, $date';
  static String visitedOfPlaces(int visited, int total) =>
      '$visited of $total places visited';
  static const String planned = 'Planned';
  static const String paid = 'Paid';
  static const String noAmount = '—';
  static String expectedPrice(String price) => 'Expected $price';
  static const String visited = 'Visited';
  static const String pending = 'Pending';
  static const String upcoming = 'Upcoming';
  static const String enterAmount = 'Enter amount';
  static String lockedUntil(String date) => 'Locked until $date';
  static String toFund(String amount) => '+$amount to fund';
  static String overPlan(String amount) => '−$amount over plan';
  static const String noChange = 'No change';
  static const String editAmount = 'Edit amount';
  static const String addMemoryPhoto = 'Add a memory photo';
  static const String getDirections = 'Get directions';
  static const String markRule =
      'You can mark places for today and past days only. Tap the pencil to edit or undo an amount.';
  static const String midnightRule =
      'Places you don’t mark by midnight (Cairo time) will be skipped or moved to another day. We’ll ask you first.';
  static String overPlanNote(String amount) =>
      'You’re $amount over your plan. Spend a little less on the next days, or raise the budget from Edit trip.';
  static String lockedDayNote(String date) =>
      'This day hasn’t started yet. You can mark places as visited from $date.';
  static const String noPlacesLeft = 'No places on this day.';
  static const String trackSaveError = 'Couldn’t save that. Please try again.';

  // Smart Trip: Edit or undo amount sheet (49:4368)
  static String visitedOn(String when, String expected) =>
      'Visited $when · Expected $expected';
  static const String todayLower = 'today';
  static const String amountYouPaid = 'Amount you paid';
  static String paidLessNote(String amount) =>
      'You paid $amount less than expected, so $amount goes to your fund.';
  static String paidMoreNote(String amount) =>
      'You paid $amount more than expected, so $amount comes out of your fund.';
  static const String paidSameNote =
      'You paid the expected price, so your fund doesn’t change.';
  static const String saveAmount = 'Save amount';
  static const String undoVisit = 'Undo visit';
  static const String undoVisitNote =
      'Undo clears the amount and marks the place as not visited.';

  // Smart Trip: Midnight prompt (49:4918) and Move sheet (49:5046)
  static const String midnightCairo = '12:00 AM · Cairo time';
  static String dayIsOver(int day) => 'Day $day is over';
  static String didntVisit(String name, String expected) =>
      'You didn’t visit $name (expected $expected). What should we do with it?';
  static String placeXofY(int index, int total) => 'Place $index of $total';
  static const String skipIt = 'Skip it';
  static String skipItBody(String expected, String newBudget) =>
      '$expected goes to your fund for the next days. Your total budget drops to $newBudget.';
  static String skipItBodyOpen(String expected) =>
      '$expected goes to your fund for the next days.';
  static const String moveToAnotherDay = 'Move to another day';
  static String moveBody(String budget) =>
      'Pick a day for it. That day’s budget goes up, and your total stays $budget.';
  static const String moveBodyOpen =
      'Pick a day for it. That day’s budget goes up.';
  static const String confirm = 'Confirm';
  static String movePlaceTitle(String name) => 'Move $name';
  static String movePlaceBody(String expected) =>
      'Choose the day you want to visit it. Expected cost $expected.';
  static const String dayBudget = 'Day budget';
  static String totalStays(String budget) => 'Your total budget stays $budget.';
  static String moveToDay(int day) => 'Move to Day $day';

  // Edit trip (50:5124, 50:5240)
  static String editNoteDays(int from, int to) =>
      'Changes only affect days that haven’t happened yet. The AI will '
      'update ${from == to ? 'Day $from' : 'Days $from–$to'} and keep what '
      'you already visited.';
  static const String editNoteNotStarted =
      'Your trip hasn’t started yet, so you can change anything. The AI will '
      'update the plan to match.';
  static const String editNoteNoDaysLeft =
      'Changes only affect days that haven’t happened yet. Add a day and the '
      'AI will plan it.';
  static const String editNoteFinished =
      'This trip is over, so only its name can change.';
  static const String startDateLocked =
      'Can’t be changed after the trip starts';
  static String budgetWas(String amount) => 'Was $amount';
  static String budgetWasConverted(String amount, String egp) =>
      'Was $amount ($egp)';
  static const String budgetWasOpen = 'Was an open budget';
  static const String budgetOpenHint = 'Open budget';
  static String budgetRaiseNote(String change) =>
      '$change will be added to your fund, ready for any day.';
  static String budgetLowerNote(String change) =>
      '$change. Choose which day to reduce.';
  static String budgetLowerFromFund(String change) =>
      '$change comes out of the extra budget in your fund.';
  static String budgetBelowSpent(String spent) =>
      'The budget can’t go below what you’ve spent so far ($spent).';
  static String budgetCutTooBig(String max) =>
      'That’s more than an upcoming day costs. You can lower the budget by '
      'up to $max.';
  static const String budgetOpenedNote =
      'With an open budget the AI plans without a limit. Your fund still '
      'tracks what you saved.';
  static String budgetSetNote(String egp) =>
      'The AI will keep the days it updates within $egp in total.';
  static String aboutEgp(String change, String egp) => '$change (about $egp)';
  static const String interests = 'Interests';
  static const String change = 'Change';
  static const String interestsSheetBody =
      'The AI uses them for the days it updates.';
  static const String done = 'Done';
  static const String saveChanges = 'Save changes';
  static const String tripUpdated = 'Trip updated';
  static const String whichDayToReduce = 'Which day should we reduce?';
  static String whichDayToReduceBody(String cut) =>
      'You lowered the budget by $cut. Pick an upcoming day and the AI will '
      're-plan it to fit.';
  static String budgetFloorNote(String spent) =>
      'You’ve spent $spent so far, so the budget can’t go below that.';
  static String reduceDay(int day) => 'Reduce Day $day';

  // Memories (50:5396, 50:5510)
  static const String myDiscoveries = 'My Discoveries';
  static String myDiscoveriesBody(int count) =>
      'Photos you took with Scan that aren’t part of a trip · '
      '${photosCount(count)}';
  static String photosCount(int count) =>
      count == 1 ? '1 photo' : '$count photos';
  static String folderCount(int photos, int places) =>
      '${photosCount(photos)} · ${placesCount(places)}';
  static const String noPhotosYet = 'No photos yet';
  static String noPhotosYetStatus(String status) => 'No photos yet · $status';
  static const String tripMemories = 'Trip memories';
  static const String activeBadge = 'Active';
  static const String memoriesNote =
      'After you mark a place as visited, you can add photos or a souvenir '
      'picture to that trip’s memories.';
  static const String allDays = 'All days';
  static const String add = 'Add';
  static const String addPhotos = 'Add photos';
  static const String scanTag = 'Scan';
  static const String addPhotosTo = 'Add photos to…';
  static const String addPhotosToBody = 'Pick the place these photos are from.';
  static const String choosePhotos = 'Choose photos';
  static String photosAdded(int count, int day) =>
      '${count == 1 ? 'Photo' : '$count photos'} added to Day $day memories';
  static const String view = 'View';
  static const String addPhotosError =
      'Couldn’t add your photos. Check your connection and try again.';
  static String photoXofY(int index, int total) => 'Photo $index of $total';
  static String memoryPhotoLabel(String place, int index) =>
      '$place, photo $index';

  // Get directions (section 14)
  static const String fromLabel = 'From';
  static const String toLabel = 'To';
  static const String myLocation = 'My location';
  static String pointDay(String area, int day) => '$area · Day $day';
  static String pointInCity(String name, String city) => '$name · $city';
  static const String swapPoints = 'Swap start and destination';
  static String waysCount(int n) =>
      n == 1 ? '1 way to get there' : '$n ways to get there';
  static String withinCity(String city) =>
      'Within $city · times change with traffic';
  static String betweenCities(String from, String to, int km) =>
      '$from → $to · about $km km';
  static const String recommendedBadge = 'Recommended';
  static const String modeMetro = 'Metro';
  static const String modeRide = 'Uber / Careem';
  static const String modeTaxi = 'Taxi';
  static const String modeFlight = 'Flight';
  static const String modeTrain = 'Train';
  static const String modeSleeper = 'Sleeper train';
  static String metroOptionLine(String lines, int stops) =>
      '$lines · ${stopsCount(stops)}';
  static String lineLabel(int line) => 'Line $line';
  static String stopsCount(int n) => n == 1 ? '1 stop' : '$n stops';
  static const String rideOptionLine = 'Opens the Uber or Careem app';
  static const String taxiOptionLine = 'White taxi · ask for the meter';
  static String flightOptionLine(String airline, String from, String to) =>
      '$airline · $from → $to';
  static String trainOptionLine(String hub, String city) => '$hub → $city';
  static String sleeperOptionLine(String city) =>
      'Overnight from $city · beds included';
  static String durationMinutes(int n) => '$n min';
  static String durationHoursMinutes(int h, int m) =>
      m == 0 ? '$h h' : '$h h $m min';
  static String aboutHours(int h) => 'About $h h';
  static String metroRecommendedSlower(int n) =>
      'Metro is recommended: it is the cheapest way and only $n min slower than a car.';
  static const String metroRecommendedFaster =
      'Metro is recommended: it is the cheapest way, and as fast as a car.';
  static const String rideRecommendedNoMetro =
      'Uber / Careem is recommended: there is no metro station close by, and you see the fare before you ride.';
  static String rideRecommendedFaster(int n) =>
      'Uber / Careem is recommended: it is about $n min faster than the metro.';
  static String taxiRecommended(String city) =>
      'A white taxi is the easiest way to get around $city. Ask for the meter before you go.';
  static const String flightRecommended =
      'Flight is recommended: the train is cheaper, but it takes much longer.';
  static const String trainRecommended =
      'Train is recommended: there are no direct flights between these cities.';
  static const String flightTimeOnly =
      'Flight time only. Plan about 2 hours at the airport before you fly.';
  static const String openInGoogleMaps = 'Open in Google Maps';
  static const String locationOff = 'Location is off';
  static const String locationOffHint = 'Turn it on or choose a start point';
  static const String turnOnLocation = 'Turn on location';
  static const String turnOnLocationBody =
      'We need your location to find ways to get there. You can also choose a start point yourself.';
  static const String chooseAStartPoint = 'Choose a start point';
  static const String noWaysTitle = 'No ways found';
  static const String noWaysBody =
      'We couldn’t find a metro, ride, taxi, train or flight for this trip. Try another start point, or check the route in Google Maps.';
  static const String changeStartPoint = 'Change start point';
  static const String offlineBody =
      'Connect to Wi-Fi or mobile data to see ways to get there.';
  static const String routesErrorTitle = 'Couldn’t load routes';
  static const String routesErrorBody =
      'The maps service isn’t responding right now. Please try again in a moment.';
  static const String samePlaceNote =
      'Start and destination are the same place. Change one of them to see ways to get there.';
  static const String chooseStartPoint = 'Choose start point';
  static const String whereTo = 'Where to?';
  static const String searchStartPoint = 'Search start point';
  static const String searchAnyCity = 'Search any city';
  static const String myHotel = 'My hotel';
  static const String airportShortcut = 'Airport';
  static const String savedShortcut = 'Saved';
  static const String useMyLocation = 'Use my current location';
  static const String searchDifferentCity = 'Search in a different city';
  static String distanceKm(double km) =>
      km < 5 ? '${km.toStringAsFixed(1)} km' : '${km.round()} km';
  static const String noPointsFound = 'No places found';
  static const String noPointsFoundBody =
      'Try another name, or search in a different city.';
  static const String noHotelYet = 'No hotel saved for this city yet.';
  static const String yourRoute = 'Your route';
  static String walkToStation(String station) => 'Walk to $station station';
  static String getOffAndWalk(String station) => 'Get off at $station and walk';
  static String walkDetail(int minutes, String distance) =>
      '$minutes min · $distance';
  static String meters(int m) =>
      m < 1000 ? '$m m' : '${(m / 1000).toStringAsFixed(1)} km';
  static String takeLine(int line, String towards) =>
      'Take Line $line towards $towards';
  static String rideDetail(int stops, int minutes) =>
      '${stopsCount(stops)} · $minutes min';
  static String stopsList(List<String> stops) => 'Stops: ${stops.join(' · ')}';
  static String changeAt(String station, int line) =>
      'Change at $station to Line $line';
  static String changeDetail(String color, int line, int minutes) =>
      'Follow the $color Line $line signs · $minutes min';
  static String metroLineColor(int line) => switch (line) {
    1 => 'red',
    2 => 'yellow',
    3 => 'green',
    _ => '',
  };
  static const String youHaveArrived = 'You have arrived';
  static String metroSummary(int stops, int changes) =>
      '${stopsCount(stops)} · ${changes == 0
          ? 'no changes'
          : changes == 1
          ? '1 change'
          : '$changes changes'}';
  static const String metroTicketNote =
      'Buy a ticket at the station window and keep it. You need it to exit.';
  static const String metroWomenNote =
      'The middle cars of each train are for women only.';
  static const String byCar = 'By car · depends on traffic';
  static const String bookYourRide = 'Book your ride';
  static const String openUber = 'Open Uber';
  static const String openCareem = 'Open Careem';
  static const String openUberBody = 'Opens the Uber app with your destination';
  static const String openCareemBody =
      'Opens the Careem app with your destination';
  static const String rideFareNote =
      'You see the fare inside Uber or Careem before you confirm the ride.';
  static const String showDriver = 'Show this to the driver';
  static const String howToTakeTaxi = 'How to take a taxi';
  static const String taxiStep1 = 'Stop a white taxi on the street.';
  static const String taxiStep2 = 'Show the driver the address above.';
  static const String taxiStep3 =
      'Ask the driver to turn on the meter before you go.';
  static const String tripDetails = 'Trip details';
  static const String flightSubtitle = 'Flight time · several flights a day';
  static const String trainSubtitle = 'Daytime trains · several a day';
  static const String sleeperSubtitle = 'Overnight · leaves in the evening';
  static const String airlineLabel = 'Airline';
  static const String ticketsLabel = 'Tickets';
  static const String cabinLabel = 'Cabin';
  static const String thenLabel = 'Then';
  static const String trainTickets =
      'At the station window or the Egyptian National Railways app';
  static const String sleeperCabin =
      'Private cabin with beds, dinner and breakfast';
  static String onwardTaxi(String place, int minutes) =>
      'Taxi to $place, about $minutes min';
  static String onwardRide(String place, int minutes) =>
      'Taxi or Uber/Careem to $place, about $minutes min';
  static const String flightNote =
      'Be at the airport about 2 hours before your flight.';
  static const String trainNote =
      'Bring your passport. You need it to buy a ticket.';
  static const String sleeperNote =
      'Book a few days early. Cabins sell out in the high season.';

  // Scan (section 11)
  static const String scanTitle = 'Scan a landmark';
  static const String scanning = 'Scanning…';
  static const String scanHint = 'Point at a landmark, statue or artifact';
  static const String galleryLabel = 'Gallery';
  static const String recentLabel = 'Recent';
  static const String tapToScan = 'Tap to scan';
  static const String closeScan = 'Close scan';
  static const String flashOn = 'Turn on the flash';
  static const String flashOff = 'Turn off the flash';
  static const String identifyingTitle = 'Identifying landmark…';
  static const String identifyingBody =
      'Matching your photo with thousands of Egyptian landmarks and artifacts';
  static const String notRecognizedTitle = 'We couldn’t recognize this';
  static const String notRecognizedBody =
      'No landmark matched this photo. Try again with these tips:';
  static const String scanTip1 =
      'Fit the whole landmark or statue inside the frame';
  static const String scanTip2 = 'Move closer and avoid glare from glass cases';
  static const String scanTip3 = 'Use daylight, or turn on the flash indoors';
  static const String searchByName = 'Search by name';
  static const String cameraUnavailableTitle = 'Camera not available';
  static const String cameraUnavailableBody =
      'You can still pick a photo of a landmark from your gallery.';
  static const String cameraDeniedTitle = 'Allow camera access';
  static const String cameraDeniedBody =
      'Turn on camera access for ComeToEgy in your phone settings, or pick a photo from your gallery.';
  static const String identifyOffline =
      'You’re offline. Connect to the internet and try again.';
  static const String identifyFailed =
      'Couldn’t identify this photo. Please try again.';
  static String recognizedMatch(int percent) => 'Recognized · $percent% match';
  static const String inActiveTrip = 'In your active trip';
  static const String inUpcomingTrip = 'In your upcoming trip';
  static const String inPastTrip = 'In a trip you went on';
  static String tripStopLine(int day, String date, String stop) =>
      'Day $day · $date · $stop';
  static const String keepWithTrip =
      'Keep the photo you just scanned with this trip’s memories.';
  static const String addToTripMemories = 'Add to trip memories';
  static const String saveToDiscoveriesInstead =
      'Save to My Discoveries instead';
  static const String notInTrips = 'Not in any of your trips';
  static const String saveItToDiscoveries = 'Save it to My Discoveries';
  static const String personalCollection =
      'Your personal collection in Profile';
  static const String notInTripBody =
      'This place isn’t in a trip you’re on, went on or planned, so the photo can go to My Discoveries.';
  static const String saveToDiscoveries = 'Save to My Discoveries';
  static const String planTripWithPlace = 'Plan a trip with this place';
  static String savedToDayMemories(int day) => 'Saved to Day $day memories';
  static const String savedToDiscoveries = 'Saved to My Discoveries';
  static String photoAddedToTrip(String trip) => 'Photo added to $trip';
  static const String photoSavedToDiscoveries = 'Photo saved to My Discoveries';
  static const String addToTripSheetBody =
      'This landmark is part of a trip you’re on, went on or planned. Where should we save the photo?';
  static String recognizedName(String name) => 'Recognized · $name';
  static String tripOptionLine(String status, String stop, int day) =>
      '$status · $stop, Day $day';
  static const String activeTripLabel = 'Active trip';
  static const String upcomingTripLabel = 'Upcoming trip';
  static const String pastTripLabel = 'Past trip';
  static const String discoveriesOptionLine =
      'For photos that aren’t part of a trip';
  static const String saveToTripMemories = 'Save to trip memories';
  static String discoveriesSheetBody(String name) =>
      '$name isn’t part of any of your trips. We’ll keep this photo in My Discoveries in your Profile.';
  static const String planTripOption = 'Plan a new trip with this place';
  static const String planNewTripLine =
      'Start a Smart Trip and save the photo there';
  static const String saveScanFailed =
      'Couldn’t save your photo. Please try again.';
  static const String scanAgain = 'Scan again';
  static const String recentScans = 'Recent scans';
  static const String filterSavedToTrips = 'Saved to trips';
  static const String filterDiscoveries = 'Discoveries';
  static const String filterNotSaved = 'Not saved';
  static const String badgeSavedToTrip = 'Saved to trip';
  static const String badgeInDiscoveries = 'In Discoveries';
  static const String badgeNotSaved = 'Not saved';
  static const String recentScansNote =
      'Scans stay here for 30 days. Photos you saved stay in your trip Memories or My Discoveries.';
  static const String clearRecentScans = 'Clear recent scans';
  static const String clearRecentTitle = 'Clear recent scans?';
  static const String clearRecentBody =
      'Your scans will be removed from this list. Photos you saved stay in your trip Memories or My Discoveries.';
  static const String clear = 'Clear';
  static const String clearRecentFailed =
      'Couldn’t clear your scans. Please try again.';
  static const String noScansTitle = 'No scans yet';
  static const String noScansBody =
      'Point your camera at a landmark, statue or artifact to learn about it.';
  static const String noScansInFilter = 'No scans here';
  static const String noScansInFilterBody = 'Try another filter.';
  static String scanRowLine(String location, String when) =>
      '$location · $when';
  // Hotels: List (82:6389), Search (95:7997), Filters (95:8162)
  static const String findYourStay = 'Find your stay';
  static const String hotelsInEgypt = 'Hotels in Egypt';
  static const String hotelSearchHint = 'Search hotels, cities or areas';
  static String hotelsFound(int count) =>
      count == 1 ? '1 hotel found' : '$count hotels found';
  static String cityChipLabel(String city) =>
      city == 'Sharm El Sheikh' ? 'Sharm' : city;
  static const String sortNearestCentre = 'Nearest to centre';
  static const String sortMostReviewed = 'Most reviewed';
  static const String hotelClass = 'Hotel class';
  static String starsLabel(int stars) => '$stars stars';
  static const String guestRating = 'Guest rating';
  static String ratingPlus(String rating) => '$rating+';
  static const String amenities = 'Amenities';
  static const String location = 'Location';
  static const String amenityWifi = 'Free Wi-Fi';
  static const String amenityPool = 'Pool';
  static const String amenityRestaurant = 'Restaurant';
  static const String amenityAirportShuttle = 'Airport shuttle';
  static const String amenityParking = 'Parking';
  static const String locationNileView = 'Nile view';
  static const String locationNearLandmarks = 'Near landmarks';
  static const String locationBeachfront = 'Beachfront';
  static const String locationCityCentre = 'City centre';
  static String showHotels(int count) =>
      count == 1 ? 'Show 1 hotel' : 'Show $count hotels';
  static const String noHotelsTitle = 'No hotels found';
  static const String noHotelsBody =
      'Try another city, another search or fewer filters.';
  static const String clearFilters = 'Clear filters';
  static const String recentSearches = 'Recent searches';
  static const String clearAll = 'Clear all';
  static const String popularCities = 'Popular cities';
  static const String recentlyViewed = 'Recently viewed';
  static String removeRecentSearch(String query) => 'Remove $query';
  static const String noRecentSearches =
      'Hotels and places you search for show here.';

  // Hotels: Details (83:6546)
  static String hotelClassBadge(int stars) => '$stars-star hotel';
  static String photosCounter(int index, int total) => '$index / $total photos';
  static const String aboutThisHotel = 'About this hotel';
  static String seeAllCount(int count) => 'See all $count';
  static const String showLess = 'Show less';
  static const String nearbyLandmarks = 'Nearby landmarks';
  static const String ratingsAndReviews = 'Ratings & reviews';
  static String reviewsTotal(int count) =>
      count == 1 ? '1 review' : '${Formatters.thousands(count)} reviews';
  static String percent(int value) => '$value%';
  static const String writeReview = 'Write a review';
  static const String filterWithPhotos = 'With photos';
  static const String filterCouples = 'Couples';
  static const String filterFamilies = 'Families';
  static String helpfulCount(int count) => 'Helpful ($count)';
  static const String markHelpful = 'Mark as helpful';
  static String reviewMeta(String country, String travelType, String date) =>
      '$country · $travelType · $date';
  static const String yourReviewTag = 'Your review';
  static const String noReviewsTitle = 'No reviews yet';
  static String noReviewsBody({required bool hotel}) =>
      'Be the first to review this ${hotel ? 'hotel' : 'place'}.';
  static const String noReviewsInFilter = 'No reviews match this filter.';
  static const String bookOnBooking = 'Book on Booking.com';
  static const String ratingExcellent = 'Excellent';
  static const String ratingVeryGood = 'Very good';
  static const String ratingGood = 'Good';
  static const String ratingFair = 'Fair';
  static const String ratingPoor = 'Poor';
  static String starsOutOfFive(int stars) => '$stars out of 5 stars';
  static String rateStars(int stars) =>
      stars == 1 ? 'Rate 1 star' : 'Rate $stars stars';

  // Hotels: Write a review (85:6694), Review posted (85:6865)
  static const String travelSolo = 'Solo';
  static const String travelCouple = 'Couple';
  static const String travelFamily = 'Family';
  static const String travelFriends = 'Friends';
  static const String travelBusiness = 'Business';
  static const String howWasYourStay = 'How was your stay?';
  static const String tapToRate = 'Tap a star to rate';
  static const String rateTheDetails = 'Rate the details';
  static const String detailCleanliness = 'Cleanliness';
  static const String detailLocation = 'Location';
  static const String detailStaff = 'Staff';
  static const String detailValue = 'Value for money';
  static const String youTravelledAs = 'You travelled as';
  static const String reviewTitleLabel = 'Title';
  static const String reviewTitleHint = 'Sum up your stay';
  static const String yourReview = 'Your review';
  static const String reviewTextHint =
      'What did you like? What could be better?';
  static const String reviewTextHelper =
      'Tell other travellers what you liked and what could be better.';
  static String charCount(int used, int max) => '$used / $max';
  static const String removePhoto = 'Remove photo';
  static String photosLimitReached(int max) => 'You can add up to $max photos.';
  static String reviewVisibilityNote({required bool hotel}) =>
      'Your review shows with your name and country on this ${hotel ? 'hotel' : 'place'} and in Profile › My Reviews.';
  static const String postReview = 'Post review';
  static const String postReviewFailed =
      'Couldn’t post your review. Please try again.';
  static const String thanksForReview = 'Thanks for your review!';
  static String reviewIsLive(int stars, String name) =>
      'Your $stars-star review of $name is now live. Other travellers can read it and see your photos.';
  static const String backToHotel = 'Back to hotel';
  static const String seeMyReviews = 'See my reviews';

  // Place reviews (6c): Write a review (271:10909), Review posted
  // (271:11074), All reviews (345:11407 / 351:11882)
  static const String howWasYourVisit = 'How was your visit?';
  static const String youVisitedAs = 'You visited as';
  static const String reviewTitleHintVisit = 'Sum up your visit';
  static const String backToPlace = 'Back to place';
  static String whatVisitorsSay(String place) => '$place · what visitors say';
  static String whatGuestsSay(String hotel) => '$hotel · what guests say';

  // Report a review (272:10861), a photo (272:11152), Report sent (272:11256)
  static const String report = 'Report';
  static const String reportReview = 'Report this review';
  static const String reportReviewBody =
      'Tell us what’s wrong. Our team checks every report, and the reviewer won’t see who sent it.';
  static const String reportPhoto = 'Report this photo';
  static const String reportPhotoBody =
      'Why should we check this photo? The person who posted it won’t see who reported it.';
  static const String reasonOffensive = 'Offensive or abusive';
  static const String reasonOffensiveBody =
      'Insults, hate speech or harassment';
  static const String reasonSpamReview = 'Spam or fake review';
  static const String reasonSpamReviewBody =
      'Ads, links or a review that isn’t real';
  static const String reasonWrongPhoto = 'Wrong or inappropriate photo';
  static const String reasonWrongPhotoBody =
      'Not of this place, or not suitable to show';
  static const String reasonNotThisPlace = 'Not of this place';
  static const String reasonNotThisPlaceBody = 'The photo shows somewhere else';
  static const String reasonInappropriate = 'Inappropriate or offensive';
  static const String reasonInappropriateBody =
      'Nudity, violence or hateful content';
  static const String reasonSpamPhoto = 'Spam or advertising';
  static const String reasonSpamPhotoBody =
      'Watermarks, ads or contact details';
  static const String reasonOther = 'Something else';
  static const String reasonOtherBody = 'Tell us in a few words';
  static const String submitReport = 'Submit report';
  static const String reportFailed =
      'Couldn’t send your report. Please try again.';
  static const String thanksForReporting = 'Thanks for reporting';
  static const String reportSentBody =
      'Our team will check it within 24 hours and remove it if it breaks the community rules. You’ll get a notification when it’s done.';

  // Visitor photo (272:11124)
  static String photoCounter(int index, int total) => '$index / $total';
  static String visitorPhotoMeta(String country, String date, String title) =>
      '$country · $date · from the review “$title”';
  static const String visitorPhotoHint =
      'Photo looks wrong? Tap the flag to report it.';

  // Related places (345:11550)
  static String relatedPlacesIntro(String place) =>
      'Places near $place and similar spots you may like.';

  // Most searched (220:10481)
  static const String mostSearchedIntro =
      'The places travelers search for most in ComeToEgy.';
  static const String periodWeek = 'This week';
  static const String periodMonth = 'This month';
  static const String periodAllTime = 'All time';
  static String rankLabel(int rank) => 'Number $rank';
  static const String noPlacesListBody = 'Check back soon for new places.';

  // Profile (section 13)
  static const String profileEditButton = 'Edit Profile';
  static const String menuSaved = 'Saved';
  static const String menuMyReviews = 'My Reviews';
  static const String menuMyInterests = 'My Interests';
  static const String menuLanguage = 'Language';
  static const String languageEnglish = 'EN';
  static const String languageArabic = 'عربي';
  static const String languageEnglishLabel = 'English';
  static const String languageArabicLabel = 'Arabic';
  static const String menuChangePassword = 'Change Password';
  static const String menuPrivacy = 'Privacy';
  static const String menuHelpCenter = 'Help Center';
  static const String menuAbout = 'About ComeToEgy';
  static const String menuTerms = 'Terms & Policies';
  static const String menuDeleteAccount = 'Delete Account';
  static const String menuLogout = 'Logout';
  static const String profileLoadFailed = 'Couldn’t load your profile';

  // Edit profile (88:7041)
  static const String editProfileTitle = 'Edit profile';
  static const String changePhoto = 'Change photo';
  static const String fullNameLabel = 'Full name';
  static const String phoneLabel = 'Phone';
  static const String profilePhoneHint = 'Add a phone number';
  static const String countryLabel = 'Country';
  static const String countryHint = 'Choose your country';
  static const String dateOfBirthLabel = 'Date of birth';
  static const String dateOfBirthHint = 'DD / MM / YYYY';
  static String dateOfBirthValue(int d, int m, int y) =>
      '${d.toString().padLeft(2, '0')} / ${m.toString().padLeft(2, '0')} / $y';
  static const String profilePrivacyNote =
      'Your name and country show on the reviews you write. Your email and phone stay private.';
  static const String profileSaved = 'Profile updated';
  static const String profileSaveFailed =
      'Couldn’t save your profile. Please try again.';

  // Saved (88:7142)
  static const String savedTitle = 'Saved';
  static String savedPlacesTab(int n) => 'Places ($n)';
  static String savedHotelsTab(int n) => 'Hotels ($n)';
  static const String removeFromSaved = 'Remove from saved';
  static const String removedFromSaved = 'Removed from Saved';
  static const String savedPlacesEmptyTitle = 'No saved places yet';
  static const String savedPlacesEmptyBody =
      'Tap the heart on a landmark to keep it here.';
  static const String savedHotelsEmptyTitle = 'No saved hotels yet';
  static const String savedHotelsEmptyBody =
      'Tap the heart on a hotel to keep it here.';
  static String placeMeta(String city, String category) =>
      category.isEmpty ? city : '$city · $category';

  // My reviews (88:7304)
  static const String myReviewsTitle = 'My reviews';
  static const String statReviews = 'Reviews';
  static const String statPhotos = 'Photos';
  static const String statHelpfulVotes = 'Helpful votes';
  static const String filterLandmarks = 'Landmarks';
  static const String filterHotels = 'Hotels';
  static const String tagHotel = 'Hotel';
  static const String tagLandmark = 'Landmark';
  static String reviewDaysAgo(int days) => switch (days) {
    0 => 'Today',
    1 => 'Yesterday',
    _ => '$days days ago',
  };
  static String foundHelpful(int n) => '$n found it helpful';
  static const String edit = 'Edit';
  static const String delete = 'Delete';
  static const String reviewOptions = 'Review options';
  static String openTarget(String name) => 'Open $name';
  static const String reviewDeleted = 'Review deleted';
  static const String reviewDeleteFailed =
      'Couldn’t delete your review. Please try again.';
  static const String myReviewsEmptyTitle = 'No reviews yet';
  static const String myReviewsEmptyBody =
      'Reviews you write for landmarks and hotels show here.';
  static const String myReviewsFilterEmpty = 'No reviews in this filter.';

  // My interests (88:7485)
  static const String myInterestsTitle = 'My interests';
  static const String myInterestsIntro =
      'Pick what you love. We use it to suggest places on Home and to plan your Smart Trips.';
  static String interestsSelectedNote(int n) =>
      '$n selected · your Home suggestions update when you save';
  static const String interestsMinNote = 'Pick at least 3 interests';
  static const String saveInterests = 'Save interests';
  static const String interestsSaved = 'Interests saved';
  static const String interestsSaveFailed =
      'Couldn’t save your interests. Please try again.';

  // My Discoveries (88:7577)
  static String discoveriesSummary(int photos, int places) =>
      'Photos you scanned at places that aren’t in any of your trips. '
      '${photos == 1 ? '1 photo' : '$photos photos'} · '
      '${places == 1 ? '1 place' : '$places places'}';
  static const String sortNewest = 'Newest';
  static const String sortByPlace = 'By place';
  static const String sortByCity = 'By city';
  static String discoveryMeta(String date, String city) => '$date · $city';
  static const String scanNewPlace = 'Scan a new place';
  static const String discoveriesEmptyTitle = 'No discoveries yet';
  static const String discoveriesEmptyBody =
      'Scan a landmark outside your trips and save it here.';

  // Notification settings (89:7600)
  static const String notificationsTitle = 'Notifications';
  static const String groupSmartTrip = 'SMART TRIP';
  static const String groupCommunity = 'COMMUNITY';
  static const String groupOther = 'OTHER';
  static const String setTripReminders = 'Trip reminders';
  static const String setTripRemindersBody =
      'Next place and start time for each day';
  static const String setBudgetAlerts = 'Budget alerts';
  static const String setBudgetAlertsBody =
      'When you spend more than the day’s budget';
  static const String setMidnightSummary = 'Midnight day summary';
  static const String setMidnightSummaryBody =
      'Asks about unvisited places at 12:00 AM';
  static const String setReviewReplies = 'Replies to my reviews';
  static const String setReviewRepliesBody = 'Helpful votes and comments';
  static const String setSavedPlaces = 'Saved places';
  static const String setSavedPlacesBody =
      'New photos and reviews on places I saved';
  static const String setHotelDeals = 'Hotel deals';
  static const String setHotelDealsBody = 'Price drops on hotels I saved';
  static const String setEmailUpdates = 'Email updates';
  static const String setEmailUpdatesBody =
      'News and tips about travelling in Egypt';
  static const String settingSaveFailed =
      'Couldn’t save this setting. Please try again.';

  // Change password (89:7713)
  static const String changePasswordTitle = 'Change password';
  static const String changePasswordIntro =
      'Use at least 8 characters with a number and a symbol.';
  static const String currentPassword = 'Current password';
  static const String currentPasswordHint = 'Enter your current password';
  static const String newPasswordHint = 'Enter a new password';
  static const String retypeNewPassword = 'Re-type new password';
  static const String ruleMinLength = 'At least 8 characters';
  static const String ruleNumber = 'Contains a number';
  static const String ruleSymbol = 'Contains a symbol (! @ # …)';
  static const String wrongCurrentPassword =
      'Your current password is incorrect';
  static const String forgotCurrentPassword = 'Forgot your current password?';
  static const String updatePassword = 'Update password';
  static const String passwordChanged = 'Password updated';
  static const String passwordChangeFailed =
      'Couldn’t update your password. Please try again.';

  // Privacy (89:7798)
  static const String privacyTitle = 'Privacy';
  static const String groupMyProfile = 'MY PROFILE';
  static const String groupDataPermissions = 'DATA & PERMISSIONS';
  static const String groupYourData = 'YOUR DATA';
  static const String setShowName = 'Show my name on reviews';
  static const String setShowNameBody =
      'Off shows you as “ComeToEgy traveller”';
  static const String setShowCountry = 'Show my country';
  static const String setPublicPhotos = 'Public review photos';
  static const String setPublicPhotosBody =
      'Others can see photos you add to reviews';
  static const String setLocation = 'Location access';
  static const String setLocationBody = 'Used for navigation and nearby places';
  static const String setCamera = 'Camera access';
  static const String setCameraBody = 'Needed for landmark recognition';
  static const String setScanHistory = 'Keep scan history';
  static const String setScanHistoryBody = 'Shows in Recent scans';
  static const String downloadMyData = 'Download my data';
  static const String downloadMyDataBody =
      'Trips, reviews and photos as a file';
  static const String privacyPolicy = 'Privacy policy';

  // Help center (89:7918)
  static const String helpCenterTitle = 'Help center';
  static const String helpSearchHint = 'Search help articles';
  static const String groupFaq = 'FREQUENT QUESTIONS';
  static const String groupContact = 'CONTACT US';
  static const String groupAbout = 'ABOUT';
  static const String emailSupport = 'Email support';
  static String emailSupportBody(String email) => '$email · reply within 24 h';
  static const String touristHotline = 'Tourist police hotline';
  static String touristHotlineBody(String number) => '$number · free, 24 hours';
  static String appVersion(String version) => 'Version $version';
  static const String termsOfUse = 'Terms of use';
  static const String noHelpResults = 'No answers match your search.';

  // Delete account (98:8379)
  static const String deleteAccountTitle = 'Delete your account?';
  static const String deleteAccountBody =
      'This removes your trips, memories, saved places and reviews for good. You can’t undo this.';
  static const String typeDeleteToConfirm = 'Type DELETE to confirm';
  static const String deleteAccountButton = 'Delete account';
  static const String deleteAccountFailed =
      'Couldn’t delete your account. Please try again.';

  // Log out (98:8519)
  static const String logoutTitle = 'Log out of ComeToEgy?';
  static const String logoutBody =
      'Your trips, memories and reviews stay saved. Log in again any time to pick up where you left off.';
  static const String logoutButton = 'Log out';
  static const String logoutFailed = 'Couldn’t log out. Please try again.';
}
