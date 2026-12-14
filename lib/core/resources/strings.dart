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
}
