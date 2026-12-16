import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';
import '../utils/data_text.dart';
import '../utils/formatters.dart';

/// Every UI text in the app (CLAUDE.md §7: never hard-code UI text).
///
/// The texts live in the ARB files (lib/l10n/app_en.arb, app_ar.arb) and
/// are generated into [AppLocalizations]. This class reads them for the
/// current language, so widgets keep writing `AppStrings.seeAll`.
/// [setLocale] is called by the app whenever the language changes.
class AppStrings {
  AppStrings._();

  static AppLocalizations _l = lookupAppLocalizations(const Locale('en'));

  /// The texts of the current language.
  static AppLocalizations get current => _l;

  /// Switches every text to [locale] (English or Arabic).
  static void setLocale(Locale locale) => _l = lookupAppLocalizations(locale);

  /// True while the app shows Arabic (right to left).
  static bool get isArabic => _l.localeName == 'ar';

  static String get brandPart1 => _l.brandPart1;
  static String get brandPart2 => _l.brandPart2;
  static String get tagline => _l.tagline;
  static String get skip => _l.skip;
  static String get next => _l.next;
  static String get back => _l.back;
  static String get exploreNow => _l.exploreNow;
  static String get onboarding1Title => _l.onboarding1Title;
  static String get onboarding1Body => _l.onboarding1Body;
  static String get onboarding2Title => _l.onboarding2Title;
  static String get onboarding2Body => _l.onboarding2Body;
  static String get onboarding3Title => _l.onboarding3Title;
  static String get onboarding3Body => _l.onboarding3Body;
  static String get onboarding4Title => _l.onboarding4Title;
  static String get onboarding4Body => _l.onboarding4Body;
  static String get interestsTitle => _l.interestsTitle;
  static String get interestsSubtitle => _l.interestsSubtitle;
  static String get continueLabel => _l.continueLabel;
  static String continueSelected(int count) => _l.continueSelected(count);
  static String get interestsEmptyTitle => _l.interestsEmptyTitle;
  static String get interestsEmptyBody => _l.interestsEmptyBody;
  static String get authTitle => _l.authTitle;
  static String get authSubtitle => _l.authSubtitle;
  static String get logIn => _l.logIn;
  static String get signUp => _l.signUp;
  static String get email => _l.email;
  static String get emailHint => _l.emailHint;
  static String get password => _l.password;
  static String get passwordHint => _l.passwordHint;
  static String get passwordNewHint => _l.passwordNewHint;
  static String get confirmPassword => _l.confirmPassword;
  static String get confirmPasswordHint => _l.confirmPasswordHint;
  static String get fullName => _l.fullName;
  static String get fullNameHint => _l.fullNameHint;
  static String get nationality => _l.nationality;
  static String get nationalityHint => _l.nationalityHint;
  static String get phoneNumber => _l.phoneNumber;
  static String get phoneHint => _l.phoneHint;
  static String get rememberMe => _l.rememberMe;
  static String get forgotPasswordLink => _l.forgotPasswordLink;
  static String get orLoginWith => _l.orLoginWith;
  static String get socialComingSoon => _l.socialComingSoon;
  static String get showPassword => _l.showPassword;
  static String get hidePassword => _l.hidePassword;
  static String get selectCountry => _l.selectCountry;
  static String get google => _l.google;
  static String get facebook => _l.facebook;
  static String get apple => _l.apple;
  static String get forgotPasswordTitle => _l.forgotPasswordTitle;
  static String get forgotPasswordHeading => _l.forgotPasswordHeading;
  static String get forgotPasswordBody => _l.forgotPasswordBody;
  static String get emailOrPhone => _l.emailOrPhone;
  static String get emailOrPhoneHint => _l.emailOrPhoneHint;
  static String get sendCode => _l.sendCode;
  static String get backToLogin => _l.backToLogin;
  static String get verificationTitle => _l.verificationTitle;
  static String get verifyHeading => _l.verifyHeading;
  static String otpSentTo(int length) => _l.otpSentTo(length);
  static String get didntGetCode => _l.didntGetCode;
  static String resendIn(String time) => _l.resendIn(tr(time));
  static String get resendCode => _l.resendCode;
  static String get codeResent => _l.codeResent;
  static String get verify => _l.verify;
  static String get newPasswordTitle => _l.newPasswordTitle;
  static String get newPasswordHeading => _l.newPasswordHeading;
  static String get newPasswordBody => _l.newPasswordBody;
  static String get newPassword => _l.newPassword;
  static String get confirmNewPassword => _l.confirmNewPassword;
  static String get savePassword => _l.savePassword;
  static String get passwordUpdated => _l.passwordUpdated;
  static String get errorRequired => _l.errorRequired;
  static String get errorEmailRequired => _l.errorEmailRequired;
  static String get errorEmailInvalid => _l.errorEmailInvalid;
  static String get errorEmailOrPhoneInvalid => _l.errorEmailOrPhoneInvalid;
  static String get errorPasswordRequired => _l.errorPasswordRequired;
  static String get errorPasswordShort => _l.errorPasswordShort;
  static String get errorPasswordWeak => _l.errorPasswordWeak;
  static String get errorPasswordMismatch => _l.errorPasswordMismatch;
  static String get errorNameRequired => _l.errorNameRequired;
  static String get errorNameShort => _l.errorNameShort;
  static String get errorNationalityRequired => _l.errorNationalityRequired;
  static String get errorPhoneRequired => _l.errorPhoneRequired;
  static String get errorPhoneInvalid => _l.errorPhoneInvalid;
  static String errorOtpIncomplete(int length) => _l.errorOtpIncomplete(length);
  static String get errorWrongPassword => _l.errorWrongPassword;
  static String get errorUserNotFound => _l.errorUserNotFound;
  static String get errorEmailTaken => _l.errorEmailTaken;
  static String get errorInvalidOtp => _l.errorInvalidOtp;
  static String get errorOtpExpired => _l.errorOtpExpired;
  static String get errorAccountNotFound => _l.errorAccountNotFound;
  static String get errorNetwork => _l.errorNetwork;
  static String get errorNetworkBody => _l.errorNetworkBody;
  static String get errorGeneric => _l.errorGeneric;
  static String get tryAgain => _l.tryAgain;
  static String get errorLoadTitle => _l.errorLoadTitle;
  static String get errorNotFoundTitle => _l.errorNotFoundTitle;
  static String get errorNotFoundBody => _l.errorNotFoundBody;
  static String get errorOpenLink => _l.errorOpenLink;
  static String get comingSoon => _l.comingSoon;
  static String get navHome => _l.navHome;
  static String get navSmartTrip => _l.navSmartTrip;
  static String get navScan => _l.navScan;
  static String get navHotels => _l.navHotels;
  static String get navProfile => _l.navProfile;
  static String get tabComingSoonBody => _l.tabComingSoonBody;
  static String welcomeBack(String name) => _l.welcomeBack(tr(name));
  static String get welcomeGuest => _l.welcomeGuest;
  static String get exploreEgypt => _l.exploreEgypt;
  static String get notifications => _l.notifications;
  static String get profile => _l.profile;
  static String get searchHint => _l.searchHint;
  static String get filters => _l.filters;
  static String get topRatedTitle => _l.topRatedTitle;
  static String topRatedRank(int rank) => _l.topRatedRank(rank);
  static String get viewDetails => _l.viewDetails;
  static String get categories => _l.categories;
  static String get seeAll => _l.seeAll;
  static String get mostSearched => _l.mostSearched;
  static String searchesCount(String count) => _l.searchesCount(tr(count));
  static String reviewsCount(String count) => _l.reviewsCount(tr(count));
  static String countInBrackets(String count) => _l.countInBrackets(tr(count));
  static String get dot => _l.dot;
  static String get save => _l.save;
  static String get share => _l.share;
  static String get homeEmptyTitle => _l.homeEmptyTitle;
  static String get homeEmptyBody => _l.homeEmptyBody;
  static String get clearSearch => _l.clearSearch;
  static String showingResultsFor(String query) =>
      _l.showingResultsFor(tr(query));
  static String showingPlaces(int count) => _l.showingPlaces(count);
  static String get landmarks => _l.landmarks;
  static String get searchPromptTitle => _l.searchPromptTitle;
  static String get searchPromptBody => _l.searchPromptBody;
  static String get searchEmptyTitle => _l.searchEmptyTitle;
  static String searchEmptyBody(String query) => _l.searchEmptyBody(tr(query));
  static String get filterEmptyBody => _l.filterEmptyBody;
  static String get close => _l.close;
  static String get reset => _l.reset;
  static String get sortBy => _l.sortBy;
  static String get sortRecommended => _l.sortRecommended;
  static String get sortTopRated => _l.sortTopRated;
  static String get sortNearest => _l.sortNearest;
  static String get sortMostSearched => _l.sortMostSearched;
  static String get category => _l.category;
  static String get all => _l.all;
  static String get rating => _l.rating;
  static String get ratingAny => _l.ratingAny;
  static String ratingAtLeast(String value) => _l.ratingAtLeast(tr(value));
  static String get city => _l.city;
  static String get goodToKnow => _l.goodToKnow;
  static String get featureOpenNow => _l.featureOpenNow;
  static String get featureFreeEntry => _l.featureFreeEntry;
  static String get featureFamilyFriendly => _l.featureFamilyFriendly;
  static String get featureWheelchair => _l.featureWheelchair;
  static String get allCategories => _l.allCategories;
  static String allCategoriesIntro(int count) => _l.allCategoriesIntro(count);
  static String get categoryEmptyTitle => _l.categoryEmptyTitle;
  static String get categoryEmptyBody => _l.categoryEmptyBody;
  static String get overview => _l.overview;
  static String get readMore => _l.readMore;
  static String get readLess => _l.readLess;
  static String get timeline => _l.timeline;
  static String get relatedPlaces => _l.relatedPlaces;
  static String get bookTickets => _l.bookTickets;
  static String get ticketsUnavailable => _l.ticketsUnavailable;
  static String get ticketsUnavailableNote => _l.ticketsUnavailableNote;
  static String get openInMaps => _l.openInMaps;
  static String get markAllAsRead => _l.markAllAsRead;
  static String get today => _l.today;
  static String get earlier => _l.earlier;
  static String get justNow => _l.justNow;
  static String minutesAgo(int n) => _l.minutesAgo(n);
  static String hoursAgo(int n) => _l.hoursAgo(n);
  static String get yesterday => _l.yesterday;
  static String daysAgo(int n) => _l.daysAgo(n);
  static String get notificationsEmptyTitle => _l.notificationsEmptyTitle;
  static String get notificationsEmptyBody => _l.notificationsEmptyBody;
  static String get smartTrip => _l.smartTrip;
  static String get myTrips => _l.myTrips;
  static String get activeTrip => _l.activeTrip;
  static String dayOfDays(int day, int days) => _l.dayOfDays(day, days);
  static String placesVisited(int visited, int total) =>
      _l.placesVisited(visited, total);
  static String get budget => _l.budget;
  static String get spent => _l.spent;
  static String get fund => _l.fund;
  static String get openBudgetValue => _l.openBudgetValue;
  static String get openTrip => _l.openTrip;
  static String get planNewTrip => _l.planNewTrip;
  static String get otherTrips => _l.otherTrips;
  static String get tripUpcoming => _l.tripUpcoming;
  static String get tripCompleted => _l.tripCompleted;
  static String get tripNotActive => _l.tripNotActive;
  static String get oneActiveTripNote => _l.oneActiveTripNote;
  static String get memories => _l.memories;
  static String get memoriesSubtitle => _l.memoriesSubtitle;
  static String ticketLabel(String category) => _l.ticketLabel(tr(category));
  static String get tripsEmptyTitle => _l.tripsEmptyTitle;
  static String get tripsEmptyBody => _l.tripsEmptyBody;
  static String get newTrip => _l.newTrip;
  static String wizardStep(int step, int total, String name) =>
      _l.wizardStep(step, total, tr(name));
  static String get stepTripDetails => _l.stepTripDetails;
  static String get stepInterests => _l.stepInterests;
  static String get stepPickPlaces => _l.stepPickPlaces;
  static String get stepBudget => _l.stepBudget;
  static String get planYourTrip => _l.planYourTrip;
  static String get planYourTripBody => _l.planYourTripBody;
  static String get tripName => _l.tripName;
  static String get tripNameHint => _l.tripNameHint;
  static String get tripNameError => _l.tripNameError;
  static String get startDate => _l.startDate;
  static String get numberOfDays => _l.numberOfDays;
  static String get fewerDays => _l.fewerDays;
  static String get moreDays => _l.moreDays;
  static String get egyptian => _l.egyptian;
  static String get foreign => _l.foreign;
  static String get ticketCategory => _l.ticketCategory;
  static String get ticketCategoryBody => _l.ticketCategoryBody;
  static String get ticketTourist => _l.ticketTourist;
  static String get ticketTouristBody => _l.ticketTouristBody;
  static String get ticketForeignStudent => _l.ticketForeignStudent;
  static String get ticketForeignStudentBody => _l.ticketForeignStudentBody;
  static String get ticketEgyptianAdult => _l.ticketEgyptianAdult;
  static String get ticketEgyptianAdultBody => _l.ticketEgyptianAdultBody;
  static String get ticketEgyptianStudent => _l.ticketEgyptianStudent;
  static String get ticketEgyptianStudentBody => _l.ticketEgyptianStudentBody;
  static String get whatToSee => _l.whatToSee;
  static String get whatToSeeBody => _l.whatToSeeBody;
  static String get specificPlaces => _l.specificPlaces;
  static String get specificPlacesBody => _l.specificPlacesBody;
  static String get categoriesBody => _l.categoriesBody;
  static String get noPreference => _l.noPreference;
  static String get noPreferenceBody => _l.noPreferenceBody;
  static String selectedCount(int count) => _l.selectedCount(count);
  static String get searchPlaces => _l.searchPlaces;
  static String get searchPlacesHint => _l.searchPlacesHint;
  static String get removePlace => _l.removePlace;
  static String get addPlace => _l.addPlace;
  static String get noPlacesFound => _l.noPlacesFound;
  static String get searchFailed => _l.searchFailed;
  static String get noBudgetStepNote => _l.noBudgetStepNote;
  static String get generateMyPlan => _l.generateMyPlan;
  static String get setYourBudget => _l.setYourBudget;
  static String get setYourBudgetBody => _l.setYourBudgetBody;
  static String get setABudget => _l.setABudget;
  static String get setABudgetBody => _l.setABudgetBody;
  static String get openBudget => _l.openBudget;
  static String get openBudgetBody => _l.openBudgetBody;
  static String get currency => _l.currency;
  static String get budgetAmount => _l.budgetAmount;
  static String get inEgyptianPounds => _l.inEgyptianPounds;
  static String exchangeRate(String code, String rate) =>
      _l.exchangeRate(tr(code), tr(rate));
  static String perDay(String amount) => _l.perDay(tr(amount));
  static String rateUpdated(String when) => _l.rateUpdated(tr(when));
  static String todayAt(String time) => _l.todayAt(tr(time));
  static String get ratesError => _l.ratesError;
  static String get budgetTrackerNote => _l.budgetTrackerNote;
  static String get buildingTrip => _l.buildingTrip;
  static String buildingTripBody(String ticket) =>
      _l.buildingTripBody(tr(ticket));
  static String pickingPlacesFor(String interests) =>
      _l.pickingPlacesFor(tr(interests));
  static String pickedPlacesFor(int count, String interests) =>
      _l.pickedPlacesFor(count, tr(interests));
  static String get pickingBestPlaces => _l.pickingBestPlaces;
  static String pickedBestPlaces(int count) => _l.pickedBestPlaces(count);
  static String get findingPrices => _l.findingPrices;
  static String foundPrices(int priced, int total) =>
      _l.foundPrices(priced, total);
  static String get checkingBudget => _l.checkingBudget;
  static String get checkedBudget => _l.checkedBudget;
  static String get addingUpCost => _l.addingUpCost;
  static String get addedUpCost => _l.addedUpCost;
  static String get cancel => _l.cancel;
  static String get generateErrorTitle => _l.generateErrorTitle;
  static String get yourPlan => _l.yourPlan;
  static String get moreOptions => _l.moreOptions;
  static String get withinBudget => _l.withinBudget;
  static String get overBudget => _l.overBudget;
  static String get noBudget => _l.noBudget;
  static String get openBudgetBadge => _l.openBudgetBadge;
  static String get expectedCost => _l.expectedCost;
  static String get totalCostOfPlaces => _l.totalCostOfPlaces;
  static String leftInBudget(String amount) => _l.leftInBudget(tr(amount));
  static String overYourBudget(String amount) => _l.overYourBudget(tr(amount));
  static String get lowerTheCost => _l.lowerTheCost;
  static String get lowerTheCostBody => _l.lowerTheCostBody;
  static String get happyWithTotal => _l.happyWithTotal;
  static String get happyWithTotalBody => _l.happyWithTotalBody;
  static String get replaceAPlace => _l.replaceAPlace;
  static String get removeAPlace => _l.removeAPlace;
  static String dayTab(int day) => _l.dayTab(day);
  static String dayTitle(int day, String date) => _l.dayTitle(day, tr(date));
  static String get dayTotal => _l.dayTotal;
  static String get noPlacesThisDay => _l.noPlacesThisDay;
  static String get expected => _l.expected;
  static String get unavailable => _l.unavailable;
  static String get notInBudget => _l.notInBudget;
  static String get unavailableBody => _l.unavailableBody;
  static String get enterPriceManually => _l.enterPriceManually;
  static String get amount => _l.amount;
  static String get egpCode => _l.egpCode;
  static String get replace => _l.replace;
  static String get remove => _l.remove;
  static String mostExpensivePlace(String name) =>
      _l.mostExpensivePlace(tr(name));
  static String get savePlan => _l.savePlan;
  static String get savePlanAnyway => _l.savePlanAnyway;
  static String get planSaved => _l.planSaved;
  static String planSavedBody(String name) => _l.planSavedBody(tr(name));
  static String placeRemoved(String name) => _l.placeRemoved(tr(name));
  static String get undo => _l.undo;
  static String get savePlanError => _l.savePlanError;
  static String replacePlaceTitle(String name) =>
      _l.replacePlaceTitle(tr(name));
  static String replaceBodyPriced(String price, String partOfDay) =>
      _l.replaceBodyPriced(tr(price), tr(partOfDay));
  static String replaceBodyUnpriced(String partOfDay) =>
      _l.replaceBodyUnpriced(tr(partOfDay));
  static String get morning => _l.morning;
  static String get afternoon => _l.afternoon;
  static String get evening => _l.evening;
  static String get searchYourself => _l.searchYourself;
  static String get searchAnyPlaceHint => _l.searchAnyPlaceHint;
  static String get aiSuggestions => _l.aiSuggestions;
  static String noResultsFor(String query) => _l.noResultsFor(tr(query));
  static String get noSuggestions => _l.noSuggestions;
  static String get suggestionsError => _l.suggestionsError;
  static String saves(String amount) => _l.saves(tr(amount));
  static String costsMore(String amount) => _l.costsMore(tr(amount));
  static String newCostWithin(String amount) => _l.newCostWithin(tr(amount));
  static String newCostOver(String amount, String over) =>
      _l.newCostOver(tr(amount), tr(over));
  static String newTotal(String amount) => _l.newTotal(tr(amount));
  static String get editTrip => _l.editTrip;
  static String get tripBudget => _l.tripBudget;
  static String get onTrack => _l.onTrack;
  static String get left => _l.left;
  static String get day => _l.day;
  static String dayXofY(int day, int days) => _l.dayXofY(day, days);
  static String get notStarted => _l.notStarted;
  static String get fundSavedBody => _l.fundSavedBody;
  static String get fundOverBody => _l.fundOverBody;
  static String todayTab(int day) => _l.todayTab(day);
  static String todayTitle(int day, String date) =>
      _l.todayTitle(day, tr(date));
  static String visitedOfPlaces(int visited, int total) =>
      _l.visitedOfPlaces(visited, total);
  static String get planned => _l.planned;
  static String get paid => _l.paid;
  static String get noAmount => _l.noAmount;
  static String expectedPrice(String price) => _l.expectedPrice(tr(price));
  static String get visited => _l.visited;
  static String get pending => _l.pending;
  static String get upcoming => _l.upcoming;
  static String get enterAmount => _l.enterAmount;
  static String lockedUntil(String date) => _l.lockedUntil(tr(date));
  static String toFund(String amount) => _l.toFund(tr(amount));
  static String overPlan(String amount) => _l.overPlan(tr(amount));
  static String get noChange => _l.noChange;
  static String get editAmount => _l.editAmount;
  static String get addMemoryPhoto => _l.addMemoryPhoto;
  static String get getDirections => _l.getDirections;
  static String get markRule => _l.markRule;
  static String get midnightRule => _l.midnightRule;
  static String overPlanNote(String amount) => _l.overPlanNote(tr(amount));
  static String lockedDayNote(String date) => _l.lockedDayNote(tr(date));
  static String get noPlacesLeft => _l.noPlacesLeft;
  static String get trackSaveError => _l.trackSaveError;
  static String visitedOn(String when, String expected) =>
      _l.visitedOn(tr(when), tr(expected));
  static String get todayLower => _l.todayLower;
  static String get amountYouPaid => _l.amountYouPaid;
  static String paidLessNote(String amount) => _l.paidLessNote(tr(amount));
  static String paidMoreNote(String amount) => _l.paidMoreNote(tr(amount));
  static String get paidSameNote => _l.paidSameNote;
  static String get saveAmount => _l.saveAmount;
  static String get undoVisit => _l.undoVisit;
  static String get undoVisitNote => _l.undoVisitNote;
  static String get midnightCairo => _l.midnightCairo;
  static String dayIsOver(int day) => _l.dayIsOver(day);
  static String didntVisit(String name, String expected) =>
      _l.didntVisit(tr(name), tr(expected));
  static String placeXofY(int index, int total) => _l.placeXofY(index, total);
  static String get skipIt => _l.skipIt;
  static String skipItBody(String expected, String newBudget) =>
      _l.skipItBody(tr(expected), tr(newBudget));
  static String skipItBodyOpen(String expected) =>
      _l.skipItBodyOpen(tr(expected));
  static String get moveToAnotherDay => _l.moveToAnotherDay;
  static String moveBody(String budget) => _l.moveBody(tr(budget));
  static String get moveBodyOpen => _l.moveBodyOpen;
  static String get confirm => _l.confirm;
  static String movePlaceTitle(String name) => _l.movePlaceTitle(tr(name));
  static String movePlaceBody(String expected) =>
      _l.movePlaceBody(tr(expected));
  static String get dayBudget => _l.dayBudget;
  static String totalStays(String budget) => _l.totalStays(tr(budget));
  static String moveToDay(int day) => _l.moveToDay(day);
  static String get editNoteNotStarted => _l.editNoteNotStarted;
  static String get editNoteNoDaysLeft => _l.editNoteNoDaysLeft;
  static String get editNoteFinished => _l.editNoteFinished;
  static String get startDateLocked => _l.startDateLocked;
  static String budgetWas(String amount) => _l.budgetWas(tr(amount));
  static String budgetWasConverted(String amount, String egp) =>
      _l.budgetWasConverted(tr(amount), tr(egp));
  static String get budgetWasOpen => _l.budgetWasOpen;
  static String get budgetOpenHint => _l.budgetOpenHint;
  static String budgetRaiseNote(String change) =>
      _l.budgetRaiseNote(tr(change));
  static String budgetLowerNote(String change) =>
      _l.budgetLowerNote(tr(change));
  static String budgetLowerFromFund(String change) =>
      _l.budgetLowerFromFund(tr(change));
  static String budgetBelowSpent(String spent) =>
      _l.budgetBelowSpent(tr(spent));
  static String budgetCutTooBig(String max) => _l.budgetCutTooBig(tr(max));
  static String get budgetOpenedNote => _l.budgetOpenedNote;
  static String budgetSetNote(String egp) => _l.budgetSetNote(tr(egp));
  static String aboutEgp(String change, String egp) =>
      _l.aboutEgp(tr(change), tr(egp));
  static String get interests => _l.interests;
  static String get change => _l.change;
  static String get interestsSheetBody => _l.interestsSheetBody;
  static String get done => _l.done;
  static String get saveChanges => _l.saveChanges;
  static String get tripUpdated => _l.tripUpdated;
  static String get whichDayToReduce => _l.whichDayToReduce;
  static String whichDayToReduceBody(String cut) =>
      _l.whichDayToReduceBody(tr(cut));
  static String budgetFloorNote(String spent) => _l.budgetFloorNote(tr(spent));
  static String reduceDay(int day) => _l.reduceDay(day);
  static String get myDiscoveries => _l.myDiscoveries;
  static String get noPhotosYet => _l.noPhotosYet;
  static String noPhotosYetStatus(String status) =>
      _l.noPhotosYetStatus(tr(status));
  static String get tripMemories => _l.tripMemories;
  static String get activeBadge => _l.activeBadge;
  static String get memoriesNote => _l.memoriesNote;
  static String get allDays => _l.allDays;
  static String get add => _l.add;
  static String get addPhotos => _l.addPhotos;
  static String get scanTag => _l.scanTag;
  static String get addPhotosTo => _l.addPhotosTo;
  static String get addPhotosToBody => _l.addPhotosToBody;
  static String get choosePhotos => _l.choosePhotos;
  static String get view => _l.view;
  static String get addPhotosError => _l.addPhotosError;
  static String photoXofY(int index, int total) => _l.photoXofY(index, total);
  static String memoryPhotoLabel(String place, int index) =>
      _l.memoryPhotoLabel(tr(place), index);
  static String get fromLabel => _l.fromLabel;
  static String get toLabel => _l.toLabel;
  static String get myLocation => _l.myLocation;
  static String pointDay(String area, int day) => _l.pointDay(tr(area), day);
  static String pointInCity(String name, String city) =>
      _l.pointInCity(tr(name), tr(city));
  static String get swapPoints => _l.swapPoints;
  static String withinCity(String city) => _l.withinCity(tr(city));
  static String betweenCities(String from, String to, int km) =>
      _l.betweenCities(tr(from), tr(to), km);
  static String get recommendedBadge => _l.recommendedBadge;
  static String get modeMetro => _l.modeMetro;
  static String get modeRide => _l.modeRide;
  static String get modeTaxi => _l.modeTaxi;
  static String get modeFlight => _l.modeFlight;
  static String get modeTrain => _l.modeTrain;
  static String get modeSleeper => _l.modeSleeper;
  static String lineLabel(int line) => _l.lineLabel(line);
  static String get rideOptionLine => _l.rideOptionLine;
  static String get taxiOptionLine => _l.taxiOptionLine;
  static String flightOptionLine(String airline, String from, String to) =>
      _l.flightOptionLine(tr(airline), tr(from), tr(to));
  static String trainOptionLine(String hub, String city) =>
      _l.trainOptionLine(tr(hub), tr(city));
  static String sleeperOptionLine(String city) =>
      _l.sleeperOptionLine(tr(city));
  static String durationMinutes(int n) => _l.durationMinutes(n);
  static String aboutHours(int h) => _l.aboutHours(h);
  static String metroRecommendedSlower(int n) => _l.metroRecommendedSlower(n);
  static String get metroRecommendedFaster => _l.metroRecommendedFaster;
  static String get rideRecommendedNoMetro => _l.rideRecommendedNoMetro;
  static String rideRecommendedFaster(int n) => _l.rideRecommendedFaster(n);
  static String taxiRecommended(String city) => _l.taxiRecommended(tr(city));
  static String get flightRecommended => _l.flightRecommended;
  static String get trainRecommended => _l.trainRecommended;
  static String get flightTimeOnly => _l.flightTimeOnly;
  static String get openInGoogleMaps => _l.openInGoogleMaps;
  static String get locationOff => _l.locationOff;
  static String get locationOffHint => _l.locationOffHint;
  static String get turnOnLocation => _l.turnOnLocation;
  static String get turnOnLocationBody => _l.turnOnLocationBody;
  static String get chooseAStartPoint => _l.chooseAStartPoint;
  static String get noWaysTitle => _l.noWaysTitle;
  static String get noWaysBody => _l.noWaysBody;
  static String get changeStartPoint => _l.changeStartPoint;
  static String get offlineBody => _l.offlineBody;
  static String get routesErrorTitle => _l.routesErrorTitle;
  static String get routesErrorBody => _l.routesErrorBody;
  static String get samePlaceNote => _l.samePlaceNote;
  static String get chooseStartPoint => _l.chooseStartPoint;
  static String get whereTo => _l.whereTo;
  static String get searchStartPoint => _l.searchStartPoint;
  static String get searchAnyCity => _l.searchAnyCity;
  static String get myHotel => _l.myHotel;
  static String get airportShortcut => _l.airportShortcut;
  static String get savedShortcut => _l.savedShortcut;
  static String get useMyLocation => _l.useMyLocation;
  static String get searchDifferentCity => _l.searchDifferentCity;
  static String get noPointsFound => _l.noPointsFound;
  static String get noPointsFoundBody => _l.noPointsFoundBody;
  static String get noHotelYet => _l.noHotelYet;
  static String get yourRoute => _l.yourRoute;
  static String walkToStation(String station) => _l.walkToStation(tr(station));
  static String getOffAndWalk(String station) => _l.getOffAndWalk(tr(station));
  static String walkDetail(int minutes, String distance) =>
      _l.walkDetail(minutes, tr(distance));
  static String takeLine(int line, String towards) =>
      _l.takeLine(line, tr(towards));
  static String changeAt(String station, int line) =>
      _l.changeAt(tr(station), line);
  static String changeDetail(String color, int line, int minutes) =>
      _l.changeDetail(tr(color), line, minutes);
  static String get youHaveArrived => _l.youHaveArrived;
  static String get metroTicketNote => _l.metroTicketNote;
  static String get metroWomenNote => _l.metroWomenNote;
  static String get byCar => _l.byCar;
  static String get bookYourRide => _l.bookYourRide;
  static String get openUber => _l.openUber;
  static String get openCareem => _l.openCareem;
  static String get openUberBody => _l.openUberBody;
  static String get openCareemBody => _l.openCareemBody;
  static String get rideFareNote => _l.rideFareNote;
  static String get showDriver => _l.showDriver;
  static String get howToTakeTaxi => _l.howToTakeTaxi;
  static String get taxiStep1 => _l.taxiStep1;
  static String get taxiStep2 => _l.taxiStep2;
  static String get taxiStep3 => _l.taxiStep3;
  static String get tripDetails => _l.tripDetails;
  static String get flightSubtitle => _l.flightSubtitle;
  static String get trainSubtitle => _l.trainSubtitle;
  static String get sleeperSubtitle => _l.sleeperSubtitle;
  static String get airlineLabel => _l.airlineLabel;
  static String get ticketsLabel => _l.ticketsLabel;
  static String get cabinLabel => _l.cabinLabel;
  static String get thenLabel => _l.thenLabel;
  static String get trainTickets => _l.trainTickets;
  static String get sleeperCabin => _l.sleeperCabin;
  static String onwardTaxi(String place, int minutes) =>
      _l.onwardTaxi(tr(place), minutes);
  static String onwardRide(String place, int minutes) =>
      _l.onwardRide(tr(place), minutes);
  static String get flightNote => _l.flightNote;
  static String get trainNote => _l.trainNote;
  static String get sleeperNote => _l.sleeperNote;
  static String get scanTitle => _l.scanTitle;
  static String get scanning => _l.scanning;
  static String get scanHint => _l.scanHint;
  static String get galleryLabel => _l.galleryLabel;
  static String get recentLabel => _l.recentLabel;
  static String get tapToScan => _l.tapToScan;
  static String get closeScan => _l.closeScan;
  static String get flashOn => _l.flashOn;
  static String get flashOff => _l.flashOff;
  static String get identifyingTitle => _l.identifyingTitle;
  static String get identifyingBody => _l.identifyingBody;
  static String get notRecognizedTitle => _l.notRecognizedTitle;
  static String get notRecognizedBody => _l.notRecognizedBody;
  static String get scanTip1 => _l.scanTip1;
  static String get scanTip2 => _l.scanTip2;
  static String get scanTip3 => _l.scanTip3;
  static String get searchByName => _l.searchByName;
  static String get cameraUnavailableTitle => _l.cameraUnavailableTitle;
  static String get cameraUnavailableBody => _l.cameraUnavailableBody;
  static String get cameraDeniedTitle => _l.cameraDeniedTitle;
  static String get cameraDeniedBody => _l.cameraDeniedBody;
  static String get identifyOffline => _l.identifyOffline;
  static String get identifyFailed => _l.identifyFailed;
  static String recognizedMatch(int percent) => _l.recognizedMatch(percent);
  static String get inActiveTrip => _l.inActiveTrip;
  static String get inUpcomingTrip => _l.inUpcomingTrip;
  static String get inPastTrip => _l.inPastTrip;
  static String tripStopLine(int day, String date, String stop) =>
      _l.tripStopLine(day, tr(date), tr(stop));
  static String get keepWithTrip => _l.keepWithTrip;
  static String get addToTripMemories => _l.addToTripMemories;
  static String get saveToDiscoveriesInstead => _l.saveToDiscoveriesInstead;
  static String get notInTrips => _l.notInTrips;
  static String get saveItToDiscoveries => _l.saveItToDiscoveries;
  static String get personalCollection => _l.personalCollection;
  static String get notInTripBody => _l.notInTripBody;
  static String get saveToDiscoveries => _l.saveToDiscoveries;
  static String get planTripWithPlace => _l.planTripWithPlace;
  static String savedToDayMemories(int day) => _l.savedToDayMemories(day);
  static String get savedToDiscoveries => _l.savedToDiscoveries;
  static String photoAddedToTrip(String trip) => _l.photoAddedToTrip(tr(trip));
  static String get photoSavedToDiscoveries => _l.photoSavedToDiscoveries;
  static String get addToTripSheetBody => _l.addToTripSheetBody;
  static String recognizedName(String name) => _l.recognizedName(tr(name));
  static String tripOptionLine(String status, String stop, int day) =>
      _l.tripOptionLine(tr(status), tr(stop), day);
  static String get activeTripLabel => _l.activeTripLabel;
  static String get upcomingTripLabel => _l.upcomingTripLabel;
  static String get pastTripLabel => _l.pastTripLabel;
  static String get discoveriesOptionLine => _l.discoveriesOptionLine;
  static String get saveToTripMemories => _l.saveToTripMemories;
  static String discoveriesSheetBody(String name) =>
      _l.discoveriesSheetBody(tr(name));
  static String get planTripOption => _l.planTripOption;
  static String get planNewTripLine => _l.planNewTripLine;
  static String get saveScanFailed => _l.saveScanFailed;
  static String get scanAgain => _l.scanAgain;
  static String get recentScans => _l.recentScans;
  static String get filterSavedToTrips => _l.filterSavedToTrips;
  static String get filterDiscoveries => _l.filterDiscoveries;
  static String get filterNotSaved => _l.filterNotSaved;
  static String get badgeSavedToTrip => _l.badgeSavedToTrip;
  static String get badgeInDiscoveries => _l.badgeInDiscoveries;
  static String get badgeNotSaved => _l.badgeNotSaved;
  static String get recentScansNote => _l.recentScansNote;
  static String get clearRecentScans => _l.clearRecentScans;
  static String get clearRecentTitle => _l.clearRecentTitle;
  static String get clearRecentBody => _l.clearRecentBody;
  static String get clear => _l.clear;
  static String get clearRecentFailed => _l.clearRecentFailed;
  static String get noScansTitle => _l.noScansTitle;
  static String get noScansBody => _l.noScansBody;
  static String get noScansInFilter => _l.noScansInFilter;
  static String get noScansInFilterBody => _l.noScansInFilterBody;
  static String scanRowLine(String location, String when) =>
      _l.scanRowLine(tr(location), tr(when));
  static String get findYourStay => _l.findYourStay;
  static String get hotelsInEgypt => _l.hotelsInEgypt;
  static String get hotelSearchHint => _l.hotelSearchHint;
  static String get sortNearestCentre => _l.sortNearestCentre;
  static String get sortMostReviewed => _l.sortMostReviewed;
  static String get hotelClass => _l.hotelClass;
  static String starsLabel(int stars) => _l.starsLabel(stars);
  static String get guestRating => _l.guestRating;
  static String ratingPlus(String rating) => _l.ratingPlus(tr(rating));
  static String get amenities => _l.amenities;
  static String get location => _l.location;
  static String get amenityWifi => _l.amenityWifi;
  static String get amenityPool => _l.amenityPool;
  static String get amenityRestaurant => _l.amenityRestaurant;
  static String get amenityAirportShuttle => _l.amenityAirportShuttle;
  static String get amenityParking => _l.amenityParking;
  static String get locationNileView => _l.locationNileView;
  static String get locationNearLandmarks => _l.locationNearLandmarks;
  static String get locationBeachfront => _l.locationBeachfront;
  static String get locationCityCentre => _l.locationCityCentre;
  static String get noHotelsTitle => _l.noHotelsTitle;
  static String get noHotelsBody => _l.noHotelsBody;
  static String get clearFilters => _l.clearFilters;
  static String get recentSearches => _l.recentSearches;
  static String get clearAll => _l.clearAll;
  static String get popularCities => _l.popularCities;
  static String get recentlyViewed => _l.recentlyViewed;
  static String removeRecentSearch(String query) =>
      _l.removeRecentSearch(tr(query));
  static String get noRecentSearches => _l.noRecentSearches;
  static String hotelClassBadge(int stars) => _l.hotelClassBadge(stars);
  static String photosCounter(int index, int total) =>
      _l.photosCounter(index, total);
  static String get aboutThisHotel => _l.aboutThisHotel;
  static String seeAllCount(int count) => _l.seeAllCount(count);
  static String get showLess => _l.showLess;
  static String get nearbyLandmarks => _l.nearbyLandmarks;
  static String get ratingsAndReviews => _l.ratingsAndReviews;
  static String percent(int value) => _l.percent(value);
  static String get writeReview => _l.writeReview;
  static String get filterWithPhotos => _l.filterWithPhotos;
  static String get filterCouples => _l.filterCouples;
  static String get filterFamilies => _l.filterFamilies;
  static String helpfulCount(int count) => _l.helpfulCount(count);
  static String get markHelpful => _l.markHelpful;
  static String reviewMeta(String country, String travelType, String date) =>
      _l.reviewMeta(tr(country), tr(travelType), tr(date));
  static String get yourReviewTag => _l.yourReviewTag;
  static String get noReviewsTitle => _l.noReviewsTitle;
  static String get noReviewsInFilter => _l.noReviewsInFilter;
  static String get bookOnBooking => _l.bookOnBooking;
  static String get ratingExcellent => _l.ratingExcellent;
  static String get ratingVeryGood => _l.ratingVeryGood;
  static String get ratingGood => _l.ratingGood;
  static String get ratingFair => _l.ratingFair;
  static String get ratingPoor => _l.ratingPoor;
  static String starsOutOfFive(int stars) => _l.starsOutOfFive(stars);
  static String get travelSolo => _l.travelSolo;
  static String get travelCouple => _l.travelCouple;
  static String get travelFamily => _l.travelFamily;
  static String get travelFriends => _l.travelFriends;
  static String get travelBusiness => _l.travelBusiness;
  static String get howWasYourStay => _l.howWasYourStay;
  static String get tapToRate => _l.tapToRate;
  static String get rateTheDetails => _l.rateTheDetails;
  static String get detailCleanliness => _l.detailCleanliness;
  static String get detailLocation => _l.detailLocation;
  static String get detailStaff => _l.detailStaff;
  static String get detailValue => _l.detailValue;
  static String get youTravelledAs => _l.youTravelledAs;
  static String get reviewTitleLabel => _l.reviewTitleLabel;
  static String get reviewTitleHint => _l.reviewTitleHint;
  static String get yourReview => _l.yourReview;
  static String get reviewTextHint => _l.reviewTextHint;
  static String get reviewTextHelper => _l.reviewTextHelper;
  static String charCount(int used, int max) => _l.charCount(used, max);
  static String get removePhoto => _l.removePhoto;
  static String photosLimitReached(int max) => _l.photosLimitReached(max);
  static String get postReview => _l.postReview;
  static String get postReviewFailed => _l.postReviewFailed;
  static String get thanksForReview => _l.thanksForReview;
  static String reviewIsLive(int stars, String name) =>
      _l.reviewIsLive(stars, tr(name));
  static String get backToHotel => _l.backToHotel;
  static String get seeMyReviews => _l.seeMyReviews;
  static String get howWasYourVisit => _l.howWasYourVisit;
  static String get youVisitedAs => _l.youVisitedAs;
  static String get reviewTitleHintVisit => _l.reviewTitleHintVisit;
  static String get backToPlace => _l.backToPlace;
  static String whatVisitorsSay(String place) => _l.whatVisitorsSay(tr(place));
  static String whatGuestsSay(String hotel) => _l.whatGuestsSay(tr(hotel));
  static String get report => _l.report;
  static String get reportReview => _l.reportReview;
  static String get reportReviewBody => _l.reportReviewBody;
  static String get reportPhoto => _l.reportPhoto;
  static String get reportPhotoBody => _l.reportPhotoBody;
  static String get reasonOffensive => _l.reasonOffensive;
  static String get reasonOffensiveBody => _l.reasonOffensiveBody;
  static String get reasonSpamReview => _l.reasonSpamReview;
  static String get reasonSpamReviewBody => _l.reasonSpamReviewBody;
  static String get reasonWrongPhoto => _l.reasonWrongPhoto;
  static String get reasonWrongPhotoBody => _l.reasonWrongPhotoBody;
  static String get reasonNotThisPlace => _l.reasonNotThisPlace;
  static String get reasonNotThisPlaceBody => _l.reasonNotThisPlaceBody;
  static String get reasonInappropriate => _l.reasonInappropriate;
  static String get reasonInappropriateBody => _l.reasonInappropriateBody;
  static String get reasonSpamPhoto => _l.reasonSpamPhoto;
  static String get reasonSpamPhotoBody => _l.reasonSpamPhotoBody;
  static String get reasonOther => _l.reasonOther;
  static String get reasonOtherBody => _l.reasonOtherBody;
  static String get submitReport => _l.submitReport;
  static String get reportFailed => _l.reportFailed;
  static String get thanksForReporting => _l.thanksForReporting;
  static String get reportSentBody => _l.reportSentBody;
  static String photoCounter(int index, int total) =>
      _l.photoCounter(index, total);
  static String visitorPhotoMeta(String country, String date, String title) =>
      _l.visitorPhotoMeta(tr(country), tr(date), tr(title));
  static String get visitorPhotoHint => _l.visitorPhotoHint;
  static String relatedPlacesIntro(String place) =>
      _l.relatedPlacesIntro(tr(place));
  static String get mostSearchedIntro => _l.mostSearchedIntro;
  static String get periodWeek => _l.periodWeek;
  static String get periodMonth => _l.periodMonth;
  static String get periodAllTime => _l.periodAllTime;
  static String rankLabel(int rank) => _l.rankLabel(rank);
  static String get noPlacesListBody => _l.noPlacesListBody;
  static String get profileEditButton => _l.profileEditButton;
  static String get menuSaved => _l.menuSaved;
  static String get menuMyReviews => _l.menuMyReviews;
  static String get menuMyInterests => _l.menuMyInterests;
  static String get menuLanguage => _l.menuLanguage;
  static String get languageEnglish => _l.languageEnglish;
  static String get languageArabic => _l.languageArabic;
  static String get languageEnglishLabel => _l.languageEnglishLabel;
  static String get languageArabicLabel => _l.languageArabicLabel;
  static String get menuChangePassword => _l.menuChangePassword;
  static String get menuPrivacy => _l.menuPrivacy;
  static String get menuHelpCenter => _l.menuHelpCenter;
  static String get menuAbout => _l.menuAbout;
  static String get menuTerms => _l.menuTerms;
  static String get menuDeleteAccount => _l.menuDeleteAccount;
  static String get menuLogout => _l.menuLogout;
  static String get profileLoadFailed => _l.profileLoadFailed;
  static String get editProfileTitle => _l.editProfileTitle;
  static String get changePhoto => _l.changePhoto;
  static String get fullNameLabel => _l.fullNameLabel;
  static String get phoneLabel => _l.phoneLabel;
  static String get profilePhoneHint => _l.profilePhoneHint;
  static String get countryLabel => _l.countryLabel;
  static String get countryHint => _l.countryHint;
  static String get dateOfBirthLabel => _l.dateOfBirthLabel;
  static String get dateOfBirthHint => _l.dateOfBirthHint;
  static String get profilePrivacyNote => _l.profilePrivacyNote;
  static String get profileSaved => _l.profileSaved;
  static String get profileSaveFailed => _l.profileSaveFailed;
  static String get savedTitle => _l.savedTitle;
  static String savedPlacesTab(int n) => _l.savedPlacesTab(n);
  static String savedHotelsTab(int n) => _l.savedHotelsTab(n);
  static String get removeFromSaved => _l.removeFromSaved;
  static String get removedFromSaved => _l.removedFromSaved;
  static String get savedPlacesEmptyTitle => _l.savedPlacesEmptyTitle;
  static String get savedPlacesEmptyBody => _l.savedPlacesEmptyBody;
  static String get savedHotelsEmptyTitle => _l.savedHotelsEmptyTitle;
  static String get savedHotelsEmptyBody => _l.savedHotelsEmptyBody;
  static String get myReviewsTitle => _l.myReviewsTitle;
  static String get statReviews => _l.statReviews;
  static String get statPhotos => _l.statPhotos;
  static String get statHelpfulVotes => _l.statHelpfulVotes;
  static String get filterLandmarks => _l.filterLandmarks;
  static String get filterHotels => _l.filterHotels;
  static String get tagHotel => _l.tagHotel;
  static String get tagLandmark => _l.tagLandmark;
  static String foundHelpful(int n) => _l.foundHelpful(n);
  static String get edit => _l.edit;
  static String get delete => _l.delete;
  static String get reviewOptions => _l.reviewOptions;
  static String openTarget(String name) => _l.openTarget(tr(name));
  static String get reviewDeleted => _l.reviewDeleted;
  static String get reviewDeleteFailed => _l.reviewDeleteFailed;
  static String get myReviewsEmptyTitle => _l.myReviewsEmptyTitle;
  static String get myReviewsEmptyBody => _l.myReviewsEmptyBody;
  static String get myReviewsFilterEmpty => _l.myReviewsFilterEmpty;
  static String get myInterestsTitle => _l.myInterestsTitle;
  static String get myInterestsIntro => _l.myInterestsIntro;
  static String interestsSelectedNote(int n) => _l.interestsSelectedNote(n);
  static String get interestsMinNote => _l.interestsMinNote;
  static String get saveInterests => _l.saveInterests;
  static String get interestsSaved => _l.interestsSaved;
  static String get interestsSaveFailed => _l.interestsSaveFailed;
  static String get sortNewest => _l.sortNewest;
  static String get sortByPlace => _l.sortByPlace;
  static String get sortByCity => _l.sortByCity;
  static String discoveryMeta(String date, String city) =>
      _l.discoveryMeta(tr(date), tr(city));
  static String get scanNewPlace => _l.scanNewPlace;
  static String get discoveriesEmptyTitle => _l.discoveriesEmptyTitle;
  static String get discoveriesEmptyBody => _l.discoveriesEmptyBody;
  static String get notificationsTitle => _l.notificationsTitle;
  static String get groupSmartTrip => _l.groupSmartTrip;
  static String get groupCommunity => _l.groupCommunity;
  static String get groupOther => _l.groupOther;
  static String get setTripReminders => _l.setTripReminders;
  static String get setTripRemindersBody => _l.setTripRemindersBody;
  static String get setBudgetAlerts => _l.setBudgetAlerts;
  static String get setBudgetAlertsBody => _l.setBudgetAlertsBody;
  static String get setMidnightSummary => _l.setMidnightSummary;
  static String get setMidnightSummaryBody => _l.setMidnightSummaryBody;
  static String get setReviewReplies => _l.setReviewReplies;
  static String get setReviewRepliesBody => _l.setReviewRepliesBody;
  static String get setSavedPlaces => _l.setSavedPlaces;
  static String get setSavedPlacesBody => _l.setSavedPlacesBody;
  static String get setHotelDeals => _l.setHotelDeals;
  static String get setHotelDealsBody => _l.setHotelDealsBody;
  static String get setEmailUpdates => _l.setEmailUpdates;
  static String get setEmailUpdatesBody => _l.setEmailUpdatesBody;
  static String get settingSaveFailed => _l.settingSaveFailed;
  static String get changePasswordTitle => _l.changePasswordTitle;
  static String get changePasswordIntro => _l.changePasswordIntro;
  static String get currentPassword => _l.currentPassword;
  static String get currentPasswordHint => _l.currentPasswordHint;
  static String get newPasswordHint => _l.newPasswordHint;
  static String get retypeNewPassword => _l.retypeNewPassword;
  static String get ruleMinLength => _l.ruleMinLength;
  static String get ruleNumber => _l.ruleNumber;
  static String get ruleSymbol => _l.ruleSymbol;
  static String get wrongCurrentPassword => _l.wrongCurrentPassword;
  static String get forgotCurrentPassword => _l.forgotCurrentPassword;
  static String get updatePassword => _l.updatePassword;
  static String get passwordChanged => _l.passwordChanged;
  static String get passwordChangeFailed => _l.passwordChangeFailed;
  static String get privacyTitle => _l.privacyTitle;
  static String get groupMyProfile => _l.groupMyProfile;
  static String get groupDataPermissions => _l.groupDataPermissions;
  static String get groupYourData => _l.groupYourData;
  static String get setShowName => _l.setShowName;
  static String get setShowNameBody => _l.setShowNameBody;
  static String get setShowCountry => _l.setShowCountry;
  static String get setPublicPhotos => _l.setPublicPhotos;
  static String get setPublicPhotosBody => _l.setPublicPhotosBody;
  static String get setLocation => _l.setLocation;
  static String get setLocationBody => _l.setLocationBody;
  static String get setCamera => _l.setCamera;
  static String get setCameraBody => _l.setCameraBody;
  static String get setScanHistory => _l.setScanHistory;
  static String get setScanHistoryBody => _l.setScanHistoryBody;
  static String get downloadMyData => _l.downloadMyData;
  static String get downloadMyDataBody => _l.downloadMyDataBody;
  static String get privacyPolicy => _l.privacyPolicy;
  static String get helpCenterTitle => _l.helpCenterTitle;
  static String get helpSearchHint => _l.helpSearchHint;
  static String get groupFaq => _l.groupFaq;
  static String get groupContact => _l.groupContact;
  static String get groupAbout => _l.groupAbout;
  static String get emailSupport => _l.emailSupport;
  static String emailSupportBody(String email) =>
      _l.emailSupportBody(tr(email));
  static String get touristHotline => _l.touristHotline;
  static String touristHotlineBody(String number) =>
      _l.touristHotlineBody(tr(number));
  static String appVersion(String version) => _l.appVersion(tr(version));
  static String get termsOfUse => _l.termsOfUse;
  static String get noHelpResults => _l.noHelpResults;
  static String get deleteAccountTitle => _l.deleteAccountTitle;
  static String get deleteAccountBody => _l.deleteAccountBody;
  static String get typeDeleteToConfirm => _l.typeDeleteToConfirm;
  static String get deleteAccountButton => _l.deleteAccountButton;
  static String get deleteAccountFailed => _l.deleteAccountFailed;
  static String get logoutTitle => _l.logoutTitle;
  static String get logoutBody => _l.logoutBody;
  static String get logoutButton => _l.logoutButton;
  static String get logoutFailed => _l.logoutFailed;

  static String resultsCount(int count) => _l.resultsCount(count);
  static String matchesInCategory(int count) => _l.matchesInCategory(count);
  static String showPlaces(int count) => _l.showPlaces(count);
  static String placesCount(int count) => _l.placesCount(count);
  static String memoriesCount(int count) => _l.memoriesCount(count);
  static String daysCount(int days) => _l.daysCount(days);
  static String placesSelected(int count) => _l.placesSelected(count);
  static String splitAcrossDays(int days) => _l.splitAcrossDays(days);
  static String checkingYourPlaces(int count) => _l.checkingYourPlaces(count);
  static String checkedYourPlaces(int count) => _l.checkedYourPlaces(count);
  static String arrangingDays(int days) => _l.arrangingDays(days);
  static String arrangedDays(int days) => _l.arrangedDays(days);
  static String placesYouPicked(int count) => _l.placesYouPicked(count);
  static String unpricedNote(int count, {required bool hasBudget}) =>
      _l.unpricedNote(
        count,
        hasBudget ? _l.unpricedWhereBudget : _l.unpricedWhereTotal,
      );
  static String dayCityLine(String city, String detail) =>
      city.isEmpty ? detail : _l.dayCityLine(city, detail);
  static String resultsFor(int count, String query) =>
      _l.resultsFor(count, query);
  static String editNoteDays(int from, int to) =>
      from == to ? _l.editNoteDay(from) : _l.editNoteDays(from, to);
  static String myDiscoveriesBody(int count) =>
      _l.myDiscoveriesBody(photosCount(count));
  static String photosCount(int count) => _l.photosCount(count);
  static String folderCount(int photos, int places) =>
      '${photosCount(photos)} · ${placesCount(places)}';
  static String photosAdded(int count, int day) => _l.photosAdded(count, day);
  static String waysCount(int n) => _l.waysCount(n);
  static String metroOptionLine(String lines, int stops) =>
      '$lines · ${stopsCount(stops)}';
  static String stopsCount(int n) => _l.stopsCount(n);
  static String durationHoursMinutes(int h, int m) =>
      m == 0 ? _l.durationHours(h) : _l.durationHoursMinutes(h, m);
  static String distanceKm(double km) =>
      _l.kilometers(km < 5 ? km.toStringAsFixed(1) : '${km.round()}');
  static String meters(int m) => m < 1000
      ? _l.metersValue(m)
      : _l.kilometers((m / 1000).toStringAsFixed(1));
  static String rideDetail(int stops, int minutes) =>
      '${stopsCount(stops)} · ${durationMinutes(minutes)}';
  static String stopsList(List<String> stops) =>
      _l.stopsList(stops.join(' · '));
  static String metroLineColor(int line) => switch (line) {
    1 => _l.colorRed,
    2 => _l.colorYellow,
    3 => _l.colorGreen,
    _ => '',
  };
  static String metroSummary(int stops, int changes) =>
      '${stopsCount(stops)} · ${_l.changesCount(changes)}';
  static String hotelsFound(int count) => _l.hotelsFound(count);
  static String cityChipLabel(String city) =>
      city == 'Sharm El Sheikh' ? _l.sharmShort : city;
  static String showHotels(int count) => _l.showHotels(count);
  static String reviewsTotal(int count) =>
      _l.reviewsTotal(count, Formatters.thousands(count));
  static String noReviewsBody({required bool hotel}) =>
      hotel ? _l.noReviewsBodyHotel : _l.noReviewsBodyPlace;
  static String rateStars(int stars) => _l.rateStars(stars);
  static String reviewVisibilityNote({required bool hotel}) =>
      hotel ? _l.reviewVisibilityNoteHotel : _l.reviewVisibilityNotePlace;
  static String dateOfBirthValue(int d, int m, int y) =>
      '${d.toString().padLeft(2, '0')} / ${m.toString().padLeft(2, '0')} / $y';
  static String placeMeta(String city, String category) =>
      category.isEmpty ? city : '$city · $category';
  static String reviewDaysAgo(int days) => switch (days) {
    0 => today,
    1 => yesterday,
    _ => _l.reviewDaysAgo(days),
  };
  static String discoveriesSummary(int photos, int places) =>
      _l.discoveriesSummary(photosCount(photos), placesCount(places));

  // Date, time and number words used by Formatters.
  static List<String> get weekdaysShort => [
    _l.weekdayMon,
    _l.weekdayTue,
    _l.weekdayWed,
    _l.weekdayThu,
    _l.weekdayFri,
    _l.weekdaySat,
    _l.weekdaySun,
  ];
  static List<String> get monthsShort => [
    _l.monthJan,
    _l.monthFeb,
    _l.monthMar,
    _l.monthApr,
    _l.monthMay,
    _l.monthJun,
    _l.monthJul,
    _l.monthAug,
    _l.monthSep,
    _l.monthOct,
    _l.monthNov,
    _l.monthDec,
  ];
  static String dateFull(String weekday, int day, String month, int year) =>
      _l.dateFull(weekday, day, month, year);
  static String dateWeekdayDayMonth(String weekday, int day, String month) =>
      _l.dateWeekdayDayMonth(weekday, day, month);
  static String get timeAm => _l.timeAm;
  static String get timePm => _l.timePm;
  static String compactThousands(String value) => _l.compactThousands(value);
  static String egpAmount(String amount) => _l.egpAmount(amount);
  static String shortHours(int h) => _l.shortHours(h);
  static String shortMinutes(int m) => _l.shortMinutes(m);
  static String shortHoursMinutes(int h, int m) => _l.shortHoursMinutes(h, m);

  /// Arrow between the legs of a route; points left in Arabic.
  static String get routeArrow => _l.routeArrow;

  /// The word typed to confirm Delete account (98:8379).
  static String get deleteConfirmWord => _l.deleteConfirmWord;
}
