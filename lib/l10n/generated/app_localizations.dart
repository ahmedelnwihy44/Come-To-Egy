import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @brandPart1.
  ///
  /// In en, this message translates to:
  /// **'ComeTo'**
  String get brandPart1;

  /// No description provided for @brandPart2.
  ///
  /// In en, this message translates to:
  /// **'Egy'**
  String get brandPart2;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Your smart travel companion in Egypt'**
  String get tagline;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @exploreNow.
  ///
  /// In en, this message translates to:
  /// **'Explore Now'**
  String get exploreNow;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Discover Egypt Like Never Before'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Body.
  ///
  /// In en, this message translates to:
  /// **'Explore 7,000 years of history, from the Pyramids of Giza to the temples of Luxor, all in one app.'**
  String get onboarding1Body;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Plan Your Trip with AI'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Body.
  ///
  /// In en, this message translates to:
  /// **'Tell us your budget, days and interests. We build a day-by-day plan and track every pound you spend.'**
  String get onboarding2Body;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Point, Snap, Discover'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Body.
  ///
  /// In en, this message translates to:
  /// **'Aim your camera at any landmark to learn its name, history and rating in seconds.'**
  String get onboarding3Body;

  /// No description provided for @onboarding4Title.
  ///
  /// In en, this message translates to:
  /// **'Stay, Rate and Share'**
  String get onboarding4Title;

  /// No description provided for @onboarding4Body.
  ///
  /// In en, this message translates to:
  /// **'Book trusted hotels, read real reviews from travellers and share your own photos and ratings.'**
  String get onboarding4Body;

  /// No description provided for @interestsTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you into?'**
  String get interestsTitle;

  /// No description provided for @interestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick at least 3 so we can suggest places and trips you’ll love.'**
  String get interestsSubtitle;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @continueSelected.
  ///
  /// In en, this message translates to:
  /// **'Continue · {count} selected'**
  String continueSelected(int count);

  /// No description provided for @interestsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No interests yet'**
  String get interestsEmptyTitle;

  /// No description provided for @interestsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find any categories right now. Please try again.'**
  String get interestsEmptyBody;

  /// No description provided for @authTitle.
  ///
  /// In en, this message translates to:
  /// **'Get Started now'**
  String get authTitle;

  /// No description provided for @authSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account or log in to explore Egypt'**
  String get authSubtitle;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @passwordNewHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get passwordNewHint;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get confirmPasswordHint;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get fullNameHint;

  /// No description provided for @nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get nationality;

  /// No description provided for @nationalityHint.
  ///
  /// In en, this message translates to:
  /// **'Select your nationality'**
  String get nationalityHint;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'1512 3456789'**
  String get phoneHint;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordLink;

  /// No description provided for @orLoginWith.
  ///
  /// In en, this message translates to:
  /// **'Or login with'**
  String get orLoginWith;

  /// No description provided for @socialComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Social sign-in is coming soon.'**
  String get socialComingSoon;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select country'**
  String get selectCountry;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get google;

  /// No description provided for @facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get facebook;

  /// No description provided for @apple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get apple;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordHeading.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotPasswordHeading;

  /// No description provided for @forgotPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the email or phone number linked to your account and we will send you a reset code.'**
  String get forgotPasswordBody;

  /// No description provided for @emailOrPhone.
  ///
  /// In en, this message translates to:
  /// **'Email or phone'**
  String get emailOrPhone;

  /// No description provided for @emailOrPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com or +20…'**
  String get emailOrPhoneHint;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get sendCode;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLogin;

  /// No description provided for @verificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verificationTitle;

  /// No description provided for @verifyHeading.
  ///
  /// In en, this message translates to:
  /// **'Verify it’s you'**
  String get verifyHeading;

  /// No description provided for @otpSentTo.
  ///
  /// In en, this message translates to:
  /// **'Enter the {length}-digit code we sent to '**
  String otpSentTo(int length);

  /// No description provided for @didntGetCode.
  ///
  /// In en, this message translates to:
  /// **'Didn’t get a code? '**
  String get didntGetCode;

  /// No description provided for @resendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {time}'**
  String resendIn(String time);

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @codeResent.
  ///
  /// In en, this message translates to:
  /// **'We sent you a new code.'**
  String get codeResent;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @newPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordTitle;

  /// No description provided for @newPasswordHeading.
  ///
  /// In en, this message translates to:
  /// **'Set a new password'**
  String get newPasswordHeading;

  /// No description provided for @newPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters with a mix of letters and numbers.'**
  String get newPasswordBody;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPassword;

  /// No description provided for @savePassword.
  ///
  /// In en, this message translates to:
  /// **'Save password'**
  String get savePassword;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated. Log in with your new password.'**
  String get passwordUpdated;

  /// No description provided for @errorRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get errorRequired;

  /// No description provided for @errorEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get errorEmailRequired;

  /// No description provided for @errorEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email, like name@example.com'**
  String get errorEmailInvalid;

  /// No description provided for @errorEmailOrPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email or phone number'**
  String get errorEmailOrPhoneInvalid;

  /// No description provided for @errorPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get errorPasswordRequired;

  /// No description provided for @errorPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get errorPasswordShort;

  /// No description provided for @errorPasswordWeak.
  ///
  /// In en, this message translates to:
  /// **'Use a mix of letters and numbers'**
  String get errorPasswordWeak;

  /// No description provided for @errorPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don’t match'**
  String get errorPasswordMismatch;

  /// No description provided for @errorNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full name is required'**
  String get errorNameRequired;

  /// No description provided for @errorNameShort.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 2 characters'**
  String get errorNameShort;

  /// No description provided for @errorNationalityRequired.
  ///
  /// In en, this message translates to:
  /// **'Select your nationality'**
  String get errorNationalityRequired;

  /// No description provided for @errorPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get errorPhoneRequired;

  /// No description provided for @errorPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get errorPhoneInvalid;

  /// No description provided for @errorOtpIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Enter all {length} digits'**
  String errorOtpIncomplete(int length);

  /// No description provided for @errorWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Please try again.'**
  String get errorWrongPassword;

  /// No description provided for @errorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account found with this email.'**
  String get errorUserNotFound;

  /// No description provided for @errorEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get errorEmailTaken;

  /// No description provided for @errorInvalidOtp.
  ///
  /// In en, this message translates to:
  /// **'That code isn’t right. Check it and try again.'**
  String get errorInvalidOtp;

  /// No description provided for @errorOtpExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired. Request a new one.'**
  String get errorOtpExpired;

  /// No description provided for @errorAccountNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find an account with this email or phone.'**
  String get errorAccountNotFound;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'You’re offline'**
  String get errorNetwork;

  /// No description provided for @errorNetworkBody.
  ///
  /// In en, this message translates to:
  /// **'Connect to Wi-Fi or mobile data and try again.'**
  String get errorNetworkBody;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @errorLoadTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load this page'**
  String get errorLoadTitle;

  /// No description provided for @errorNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Place not found'**
  String get errorNotFoundTitle;

  /// No description provided for @errorNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This place may have been removed. Go back and pick another one.'**
  String get errorNotFoundBody;

  /// No description provided for @errorOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open the link. Please try again.'**
  String get errorOpenLink;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSmartTrip.
  ///
  /// In en, this message translates to:
  /// **'Smart Trip'**
  String get navSmartTrip;

  /// No description provided for @navScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get navScan;

  /// No description provided for @navHotels.
  ///
  /// In en, this message translates to:
  /// **'Hotels'**
  String get navHotels;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @tabComingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'This part of the app is coming in the next update.'**
  String get tabComingSoonBody;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, {name}'**
  String welcomeBack(String name);

  /// No description provided for @welcomeGuest.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Egypt'**
  String get welcomeGuest;

  /// No description provided for @exploreEgypt.
  ///
  /// In en, this message translates to:
  /// **'Explore Egypt'**
  String get exploreEgypt;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search landmarks or categories'**
  String get searchHint;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @topRatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Top rated in Egypt'**
  String get topRatedTitle;

  /// No description provided for @topRatedRank.
  ///
  /// In en, this message translates to:
  /// **'#{rank} Top rated in Egypt'**
  String topRatedRank(int rank);

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewDetails;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @mostSearched.
  ///
  /// In en, this message translates to:
  /// **'Most searched'**
  String get mostSearched;

  /// No description provided for @searchesCount.
  ///
  /// In en, this message translates to:
  /// **'· {count} searches'**
  String searchesCount(String count);

  /// No description provided for @reviewsCount.
  ///
  /// In en, this message translates to:
  /// **'({count} reviews)'**
  String reviewsCount(String count);

  /// No description provided for @countInBrackets.
  ///
  /// In en, this message translates to:
  /// **'({count})'**
  String countInBrackets(String count);

  /// No description provided for @dot.
  ///
  /// In en, this message translates to:
  /// **'·'**
  String get dot;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @homeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to explore yet'**
  String get homeEmptyTitle;

  /// No description provided for @homeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find any places right now. Please try again.'**
  String get homeEmptyBody;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @showingResultsFor.
  ///
  /// In en, this message translates to:
  /// **'Showing results for “{query}”'**
  String showingResultsFor(String query);

  /// No description provided for @showingPlaces.
  ///
  /// In en, this message translates to:
  /// **'Showing {count} places'**
  String showingPlaces(int count);

  /// No description provided for @landmarks.
  ///
  /// In en, this message translates to:
  /// **'Landmarks'**
  String get landmarks;

  /// No description provided for @searchPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Egypt'**
  String get searchPromptTitle;

  /// No description provided for @searchPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Type a landmark, city or category, like “temple”.'**
  String get searchPromptBody;

  /// No description provided for @searchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get searchEmptyTitle;

  /// No description provided for @searchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find anything for “{query}”. Check the spelling or try another word.'**
  String searchEmptyBody(String query);

  /// No description provided for @filterEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No places match these filters. Try removing some.'**
  String get filterEmptyBody;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @sortRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get sortRecommended;

  /// No description provided for @sortTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top rated'**
  String get sortTopRated;

  /// No description provided for @sortNearest.
  ///
  /// In en, this message translates to:
  /// **'Nearest to me'**
  String get sortNearest;

  /// No description provided for @sortMostSearched.
  ///
  /// In en, this message translates to:
  /// **'Most searched'**
  String get sortMostSearched;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @ratingAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get ratingAny;

  /// No description provided for @ratingAtLeast.
  ///
  /// In en, this message translates to:
  /// **'{value}+'**
  String ratingAtLeast(String value);

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @goodToKnow.
  ///
  /// In en, this message translates to:
  /// **'Good to know'**
  String get goodToKnow;

  /// No description provided for @featureOpenNow.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get featureOpenNow;

  /// No description provided for @featureFreeEntry.
  ///
  /// In en, this message translates to:
  /// **'Free entry'**
  String get featureFreeEntry;

  /// No description provided for @featureFamilyFriendly.
  ///
  /// In en, this message translates to:
  /// **'Family friendly'**
  String get featureFamilyFriendly;

  /// No description provided for @featureWheelchair.
  ///
  /// In en, this message translates to:
  /// **'Wheelchair access'**
  String get featureWheelchair;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @allCategoriesIntro.
  ///
  /// In en, this message translates to:
  /// **'{count} categories to explore across Egypt. Pick one to see its landmarks.'**
  String allCategoriesIntro(int count);

  /// No description provided for @categoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No places here yet'**
  String get categoryEmptyTitle;

  /// No description provided for @categoryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try another city or check back soon.'**
  String get categoryEmptyBody;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @readLess.
  ///
  /// In en, this message translates to:
  /// **'Read less'**
  String get readLess;

  /// No description provided for @timeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get timeline;

  /// No description provided for @relatedPlaces.
  ///
  /// In en, this message translates to:
  /// **'Related places'**
  String get relatedPlaces;

  /// No description provided for @bookTickets.
  ///
  /// In en, this message translates to:
  /// **'Book tickets'**
  String get bookTickets;

  /// No description provided for @ticketsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Tickets unavailable'**
  String get ticketsUnavailable;

  /// No description provided for @ticketsUnavailableNote.
  ///
  /// In en, this message translates to:
  /// **'No tickets found for this place on egymonuments.com right now'**
  String get ticketsUnavailableNote;

  /// No description provided for @openInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Google Maps'**
  String get openInMaps;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @earlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get earlier;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String minutesAgo(int n);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} h'**
  String hoursAgo(int n);

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} days'**
  String daysAgo(int n);

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Trip updates, bookings and tips will show up here.'**
  String get notificationsEmptyBody;

  /// No description provided for @smartTrip.
  ///
  /// In en, this message translates to:
  /// **'Smart Trip'**
  String get smartTrip;

  /// No description provided for @myTrips.
  ///
  /// In en, this message translates to:
  /// **'My Trips'**
  String get myTrips;

  /// No description provided for @activeTrip.
  ///
  /// In en, this message translates to:
  /// **'Active trip'**
  String get activeTrip;

  /// No description provided for @dayOfDays.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {days}'**
  String dayOfDays(int day, int days);

  /// No description provided for @placesVisited.
  ///
  /// In en, this message translates to:
  /// **'{visited} of {total} places visited'**
  String placesVisited(int visited, int total);

  /// No description provided for @budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budget;

  /// No description provided for @spent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get spent;

  /// No description provided for @fund.
  ///
  /// In en, this message translates to:
  /// **'Fund'**
  String get fund;

  /// No description provided for @openBudgetValue.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openBudgetValue;

  /// No description provided for @openTrip.
  ///
  /// In en, this message translates to:
  /// **'Open trip'**
  String get openTrip;

  /// No description provided for @planNewTrip.
  ///
  /// In en, this message translates to:
  /// **'Plan a new trip'**
  String get planNewTrip;

  /// No description provided for @otherTrips.
  ///
  /// In en, this message translates to:
  /// **'Other trips'**
  String get otherTrips;

  /// No description provided for @tripUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get tripUpcoming;

  /// No description provided for @tripCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get tripCompleted;

  /// No description provided for @tripNotActive.
  ///
  /// In en, this message translates to:
  /// **'Not active'**
  String get tripNotActive;

  /// No description provided for @oneActiveTripNote.
  ///
  /// In en, this message translates to:
  /// **'Only one trip can be active at a time. Activating another trip pauses this one.'**
  String get oneActiveTripNote;

  /// No description provided for @memories.
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get memories;

  /// No description provided for @memoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Trip photos and My Discoveries'**
  String get memoriesSubtitle;

  /// No description provided for @ticketLabel.
  ///
  /// In en, this message translates to:
  /// **'{category} ticket'**
  String ticketLabel(String category);

  /// No description provided for @tripsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No trips yet'**
  String get tripsEmptyTitle;

  /// No description provided for @tripsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tell us your days, interests and budget, and our AI will plan your trip day by day.'**
  String get tripsEmptyBody;

  /// No description provided for @newTrip.
  ///
  /// In en, this message translates to:
  /// **'New trip'**
  String get newTrip;

  /// No description provided for @wizardStep.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total} · {name}'**
  String wizardStep(int step, int total, String name);

  /// No description provided for @stepTripDetails.
  ///
  /// In en, this message translates to:
  /// **'Trip details'**
  String get stepTripDetails;

  /// No description provided for @stepInterests.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get stepInterests;

  /// No description provided for @stepPickPlaces.
  ///
  /// In en, this message translates to:
  /// **'Pick places'**
  String get stepPickPlaces;

  /// No description provided for @stepBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get stepBudget;

  /// No description provided for @planYourTrip.
  ///
  /// In en, this message translates to:
  /// **'Plan your trip'**
  String get planYourTrip;

  /// No description provided for @planYourTripBody.
  ///
  /// In en, this message translates to:
  /// **'Tell us the basics and our AI will build a day-by-day plan for you.'**
  String get planYourTripBody;

  /// No description provided for @tripName.
  ///
  /// In en, this message translates to:
  /// **'Trip name'**
  String get tripName;

  /// No description provided for @tripNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Cairo & Luxor Highlights'**
  String get tripNameHint;

  /// No description provided for @tripNameError.
  ///
  /// In en, this message translates to:
  /// **'Give your trip a name'**
  String get tripNameError;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @numberOfDays.
  ///
  /// In en, this message translates to:
  /// **'Number of days'**
  String get numberOfDays;

  /// No description provided for @fewerDays.
  ///
  /// In en, this message translates to:
  /// **'Fewer days'**
  String get fewerDays;

  /// No description provided for @moreDays.
  ///
  /// In en, this message translates to:
  /// **'More days'**
  String get moreDays;

  /// No description provided for @egyptian.
  ///
  /// In en, this message translates to:
  /// **'Egyptian'**
  String get egyptian;

  /// No description provided for @foreign.
  ///
  /// In en, this message translates to:
  /// **'Foreign'**
  String get foreign;

  /// No description provided for @ticketCategory.
  ///
  /// In en, this message translates to:
  /// **'Ticket category'**
  String get ticketCategory;

  /// No description provided for @ticketCategoryBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the one that matches you, so we get the right ticket prices.'**
  String get ticketCategoryBody;

  /// No description provided for @ticketTourist.
  ///
  /// In en, this message translates to:
  /// **'Tourist'**
  String get ticketTourist;

  /// No description provided for @ticketTouristBody.
  ///
  /// In en, this message translates to:
  /// **'Standard prices for foreign visitors'**
  String get ticketTouristBody;

  /// No description provided for @ticketForeignStudent.
  ///
  /// In en, this message translates to:
  /// **'Foreign Student'**
  String get ticketForeignStudent;

  /// No description provided for @ticketForeignStudentBody.
  ///
  /// In en, this message translates to:
  /// **'Reduced prices with an international student card'**
  String get ticketForeignStudentBody;

  /// No description provided for @ticketEgyptianAdult.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Adult'**
  String get ticketEgyptianAdult;

  /// No description provided for @ticketEgyptianAdultBody.
  ///
  /// In en, this message translates to:
  /// **'Egyptian prices with your national ID'**
  String get ticketEgyptianAdultBody;

  /// No description provided for @ticketEgyptianStudent.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Student'**
  String get ticketEgyptianStudent;

  /// No description provided for @ticketEgyptianStudentBody.
  ///
  /// In en, this message translates to:
  /// **'Reduced prices with an Egyptian student ID'**
  String get ticketEgyptianStudentBody;

  /// No description provided for @whatToSee.
  ///
  /// In en, this message translates to:
  /// **'What do you want to see?'**
  String get whatToSee;

  /// No description provided for @whatToSeeBody.
  ///
  /// In en, this message translates to:
  /// **'Choose how the AI should pick places for you.'**
  String get whatToSeeBody;

  /// No description provided for @specificPlaces.
  ///
  /// In en, this message translates to:
  /// **'Specific places'**
  String get specificPlaces;

  /// No description provided for @specificPlacesBody.
  ///
  /// In en, this message translates to:
  /// **'Pick landmarks by name'**
  String get specificPlacesBody;

  /// No description provided for @categoriesBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the kinds of places you like'**
  String get categoriesBody;

  /// No description provided for @noPreference.
  ///
  /// In en, this message translates to:
  /// **'No preference'**
  String get noPreference;

  /// No description provided for @noPreferenceBody.
  ///
  /// In en, this message translates to:
  /// **'Let the AI choose the best places for you'**
  String get noPreferenceBody;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(int count);

  /// No description provided for @searchPlaces.
  ///
  /// In en, this message translates to:
  /// **'Search places'**
  String get searchPlaces;

  /// No description provided for @searchPlacesHint.
  ///
  /// In en, this message translates to:
  /// **'Search landmarks by name'**
  String get searchPlacesHint;

  /// No description provided for @removePlace.
  ///
  /// In en, this message translates to:
  /// **'Remove place'**
  String get removePlace;

  /// No description provided for @addPlace.
  ///
  /// In en, this message translates to:
  /// **'Add place'**
  String get addPlace;

  /// No description provided for @noPlacesFound.
  ///
  /// In en, this message translates to:
  /// **'No landmarks found. Try another name.'**
  String get noPlacesFound;

  /// No description provided for @searchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t search right now.'**
  String get searchFailed;

  /// No description provided for @noBudgetStepNote.
  ///
  /// In en, this message translates to:
  /// **'No budget step here. The cost is worked out from the places you picked. If the total is too high, you can replace or remove places in the plan.'**
  String get noBudgetStepNote;

  /// No description provided for @generateMyPlan.
  ///
  /// In en, this message translates to:
  /// **'Generate my plan'**
  String get generateMyPlan;

  /// No description provided for @setYourBudget.
  ///
  /// In en, this message translates to:
  /// **'Set your budget'**
  String get setYourBudget;

  /// No description provided for @setYourBudgetBody.
  ///
  /// In en, this message translates to:
  /// **'Optional. Enter it in your own currency and we’ll convert it to Egyptian pounds.'**
  String get setYourBudgetBody;

  /// No description provided for @setABudget.
  ///
  /// In en, this message translates to:
  /// **'Set a budget'**
  String get setABudget;

  /// No description provided for @setABudgetBody.
  ///
  /// In en, this message translates to:
  /// **'The AI keeps the plan within it'**
  String get setABudgetBody;

  /// No description provided for @openBudget.
  ///
  /// In en, this message translates to:
  /// **'Open budget'**
  String get openBudget;

  /// No description provided for @openBudgetBody.
  ///
  /// In en, this message translates to:
  /// **'No limit. Places aren’t filtered by price, and the plan’s expected prices become your baseline.'**
  String get openBudgetBody;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @budgetAmount.
  ///
  /// In en, this message translates to:
  /// **'Budget amount'**
  String get budgetAmount;

  /// No description provided for @inEgyptianPounds.
  ///
  /// In en, this message translates to:
  /// **'In Egyptian pounds'**
  String get inEgyptianPounds;

  /// No description provided for @exchangeRate.
  ///
  /// In en, this message translates to:
  /// **'1 {code} = {rate} EGP'**
  String exchangeRate(String code, String rate);

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'{amount} / day'**
  String perDay(String amount);

  /// No description provided for @rateUpdated.
  ///
  /// In en, this message translates to:
  /// **'Rate updated {when}'**
  String rateUpdated(String when);

  /// No description provided for @todayAt.
  ///
  /// In en, this message translates to:
  /// **'today, {time}'**
  String todayAt(String time);

  /// No description provided for @ratesError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load today’s exchange rate.'**
  String get ratesError;

  /// No description provided for @budgetTrackerNote.
  ///
  /// In en, this message translates to:
  /// **'The budget tracker works either way: it compares what you actually pay with the expected price of each place.'**
  String get budgetTrackerNote;

  /// No description provided for @buildingTrip.
  ///
  /// In en, this message translates to:
  /// **'Building your trip…'**
  String get buildingTrip;

  /// No description provided for @buildingTripBody.
  ///
  /// In en, this message translates to:
  /// **'Our AI is choosing places and checking today’s ticket prices for {ticket} tickets.'**
  String buildingTripBody(String ticket);

  /// No description provided for @pickingPlacesFor.
  ///
  /// In en, this message translates to:
  /// **'Picking places for {interests}'**
  String pickingPlacesFor(String interests);

  /// No description provided for @pickedPlacesFor.
  ///
  /// In en, this message translates to:
  /// **'Picked {count} places for {interests}'**
  String pickedPlacesFor(int count, String interests);

  /// No description provided for @pickingBestPlaces.
  ///
  /// In en, this message translates to:
  /// **'Picking the best places for you'**
  String get pickingBestPlaces;

  /// No description provided for @pickedBestPlaces.
  ///
  /// In en, this message translates to:
  /// **'Picked {count} places for you'**
  String pickedBestPlaces(int count);

  /// No description provided for @findingPrices.
  ///
  /// In en, this message translates to:
  /// **'Finding today’s ticket prices'**
  String get findingPrices;

  /// No description provided for @foundPrices.
  ///
  /// In en, this message translates to:
  /// **'Found prices for {priced} of {total} places'**
  String foundPrices(int priced, int total);

  /// No description provided for @checkingBudget.
  ///
  /// In en, this message translates to:
  /// **'Checking the plan against your budget'**
  String get checkingBudget;

  /// No description provided for @checkedBudget.
  ///
  /// In en, this message translates to:
  /// **'Checked the plan against your budget'**
  String get checkedBudget;

  /// No description provided for @addingUpCost.
  ///
  /// In en, this message translates to:
  /// **'Adding up the expected cost'**
  String get addingUpCost;

  /// No description provided for @addedUpCost.
  ///
  /// In en, this message translates to:
  /// **'Added up the expected cost'**
  String get addedUpCost;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @generateErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t build your trip'**
  String get generateErrorTitle;

  /// No description provided for @yourPlan.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get yourPlan;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @withinBudget.
  ///
  /// In en, this message translates to:
  /// **'Within budget'**
  String get withinBudget;

  /// No description provided for @overBudget.
  ///
  /// In en, this message translates to:
  /// **'Over budget'**
  String get overBudget;

  /// No description provided for @noBudget.
  ///
  /// In en, this message translates to:
  /// **'No budget'**
  String get noBudget;

  /// No description provided for @openBudgetBadge.
  ///
  /// In en, this message translates to:
  /// **'Open budget'**
  String get openBudgetBadge;

  /// No description provided for @expectedCost.
  ///
  /// In en, this message translates to:
  /// **'Expected cost'**
  String get expectedCost;

  /// No description provided for @totalCostOfPlaces.
  ///
  /// In en, this message translates to:
  /// **'Total cost of your places'**
  String get totalCostOfPlaces;

  /// No description provided for @leftInBudget.
  ///
  /// In en, this message translates to:
  /// **'{amount} left in your budget'**
  String leftInBudget(String amount);

  /// No description provided for @overYourBudget.
  ///
  /// In en, this message translates to:
  /// **'{amount} over your budget'**
  String overYourBudget(String amount);

  /// No description provided for @lowerTheCost.
  ///
  /// In en, this message translates to:
  /// **'Lower the cost'**
  String get lowerTheCost;

  /// No description provided for @lowerTheCostBody.
  ///
  /// In en, this message translates to:
  /// **'Replace an expensive place with a cheaper AI suggestion, or remove a place you don’t need.'**
  String get lowerTheCostBody;

  /// No description provided for @happyWithTotal.
  ///
  /// In en, this message translates to:
  /// **'Happy with this total?'**
  String get happyWithTotal;

  /// No description provided for @happyWithTotalBody.
  ///
  /// In en, this message translates to:
  /// **'If it’s too much, replace an expensive place or remove one to bring the total down.'**
  String get happyWithTotalBody;

  /// No description provided for @replaceAPlace.
  ///
  /// In en, this message translates to:
  /// **'Replace a place'**
  String get replaceAPlace;

  /// No description provided for @removeAPlace.
  ///
  /// In en, this message translates to:
  /// **'Remove a place'**
  String get removeAPlace;

  /// No description provided for @dayTab.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String dayTab(int day);

  /// No description provided for @dayTitle.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · {date}'**
  String dayTitle(int day, String date);

  /// No description provided for @dayTotal.
  ///
  /// In en, this message translates to:
  /// **'Day total'**
  String get dayTotal;

  /// No description provided for @noPlacesThisDay.
  ///
  /// In en, this message translates to:
  /// **'No places on this day yet.'**
  String get noPlacesThisDay;

  /// No description provided for @expected.
  ///
  /// In en, this message translates to:
  /// **'Expected'**
  String get expected;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @notInBudget.
  ///
  /// In en, this message translates to:
  /// **'Not in budget'**
  String get notInBudget;

  /// No description provided for @unavailableBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find a price for this place, so it isn’t counted in your budget. Add it yourself if you know it.'**
  String get unavailableBody;

  /// No description provided for @enterPriceManually.
  ///
  /// In en, this message translates to:
  /// **'Enter price manually'**
  String get enterPriceManually;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @egpCode.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get egpCode;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @mostExpensivePlace.
  ///
  /// In en, this message translates to:
  /// **'{name} is the most expensive place in your plan'**
  String mostExpensivePlace(String name);

  /// No description provided for @savePlan.
  ///
  /// In en, this message translates to:
  /// **'Save plan'**
  String get savePlan;

  /// No description provided for @savePlanAnyway.
  ///
  /// In en, this message translates to:
  /// **'Save plan anyway'**
  String get savePlanAnyway;

  /// No description provided for @planSaved.
  ///
  /// In en, this message translates to:
  /// **'Plan saved'**
  String get planSaved;

  /// No description provided for @planSavedBody.
  ///
  /// In en, this message translates to:
  /// **'{name} is in My trips.'**
  String planSavedBody(String name);

  /// No description provided for @placeRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} removed from your plan'**
  String placeRemoved(String name);

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @savePlanError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your plan. Please try again.'**
  String get savePlanError;

  /// No description provided for @replacePlaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace {name}'**
  String replacePlaceTitle(String name);

  /// No description provided for @replaceBodyPriced.
  ///
  /// In en, this message translates to:
  /// **'It costs {price}. Pick a cheaper place suggested by AI for the same {partOfDay}.'**
  String replaceBodyPriced(String price, String partOfDay);

  /// No description provided for @replaceBodyUnpriced.
  ///
  /// In en, this message translates to:
  /// **'Pick another place suggested by AI for the same {partOfDay}.'**
  String replaceBodyUnpriced(String partOfDay);

  /// No description provided for @morning.
  ///
  /// In en, this message translates to:
  /// **'morning'**
  String get morning;

  /// No description provided for @afternoon.
  ///
  /// In en, this message translates to:
  /// **'afternoon'**
  String get afternoon;

  /// No description provided for @evening.
  ///
  /// In en, this message translates to:
  /// **'evening'**
  String get evening;

  /// No description provided for @searchYourself.
  ///
  /// In en, this message translates to:
  /// **'Or search for a place yourself'**
  String get searchYourself;

  /// No description provided for @searchAnyPlaceHint.
  ///
  /// In en, this message translates to:
  /// **'Search any place, e.g. Khan el-Khalili'**
  String get searchAnyPlaceHint;

  /// No description provided for @aiSuggestions.
  ///
  /// In en, this message translates to:
  /// **'AI suggestions'**
  String get aiSuggestions;

  /// No description provided for @noResultsFor.
  ///
  /// In en, this message translates to:
  /// **'No places found for “{query}”'**
  String noResultsFor(String query);

  /// No description provided for @noSuggestions.
  ///
  /// In en, this message translates to:
  /// **'No cheaper places found. Try searching for one.'**
  String get noSuggestions;

  /// No description provided for @suggestionsError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load suggestions.'**
  String get suggestionsError;

  /// No description provided for @saves.
  ///
  /// In en, this message translates to:
  /// **'Saves {amount}'**
  String saves(String amount);

  /// No description provided for @costsMore.
  ///
  /// In en, this message translates to:
  /// **'{amount} more'**
  String costsMore(String amount);

  /// No description provided for @newCostWithin.
  ///
  /// In en, this message translates to:
  /// **'New expected cost: {amount} · within your budget'**
  String newCostWithin(String amount);

  /// No description provided for @newCostOver.
  ///
  /// In en, this message translates to:
  /// **'New expected cost: {amount} · still {over} over your budget'**
  String newCostOver(String amount, String over);

  /// No description provided for @newTotal.
  ///
  /// In en, this message translates to:
  /// **'New total: {amount}'**
  String newTotal(String amount);

  /// No description provided for @editTrip.
  ///
  /// In en, this message translates to:
  /// **'Edit trip'**
  String get editTrip;

  /// No description provided for @tripBudget.
  ///
  /// In en, this message translates to:
  /// **'Trip budget'**
  String get tripBudget;

  /// No description provided for @onTrack.
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get onTrack;

  /// No description provided for @left.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get left;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @dayXofY.
  ///
  /// In en, this message translates to:
  /// **'{day} of {days}'**
  String dayXofY(int day, int days);

  /// No description provided for @notStarted.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get notStarted;

  /// No description provided for @fundSavedBody.
  ///
  /// In en, this message translates to:
  /// **'Saved when you pay less. Used for your next days.'**
  String get fundSavedBody;

  /// No description provided for @fundOverBody.
  ///
  /// In en, this message translates to:
  /// **'You paid more than planned. This is the extra you need.'**
  String get fundOverBody;

  /// No description provided for @todayTab.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · Today'**
  String todayTab(int day);

  /// No description provided for @todayTitle.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · Today, {date}'**
  String todayTitle(int day, String date);

  /// No description provided for @visitedOfPlaces.
  ///
  /// In en, this message translates to:
  /// **'{visited} of {total} places visited'**
  String visitedOfPlaces(int visited, int total);

  /// No description provided for @planned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get planned;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @noAmount.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get noAmount;

  /// No description provided for @expectedPrice.
  ///
  /// In en, this message translates to:
  /// **'Expected {price}'**
  String expectedPrice(String price);

  /// No description provided for @visited.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get visited;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get enterAmount;

  /// No description provided for @lockedUntil.
  ///
  /// In en, this message translates to:
  /// **'Locked until {date}'**
  String lockedUntil(String date);

  /// No description provided for @toFund.
  ///
  /// In en, this message translates to:
  /// **'+{amount} to fund'**
  String toFund(String amount);

  /// No description provided for @overPlan.
  ///
  /// In en, this message translates to:
  /// **'−{amount} over plan'**
  String overPlan(String amount);

  /// No description provided for @noChange.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get noChange;

  /// No description provided for @editAmount.
  ///
  /// In en, this message translates to:
  /// **'Edit amount'**
  String get editAmount;

  /// No description provided for @addMemoryPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a memory photo'**
  String get addMemoryPhoto;

  /// No description provided for @getDirections.
  ///
  /// In en, this message translates to:
  /// **'Get directions'**
  String get getDirections;

  /// No description provided for @markRule.
  ///
  /// In en, this message translates to:
  /// **'You can mark places for today and past days only. Tap the pencil to edit or undo an amount.'**
  String get markRule;

  /// No description provided for @midnightRule.
  ///
  /// In en, this message translates to:
  /// **'Places you don’t mark by midnight (Cairo time) will be skipped or moved to another day. We’ll ask you first.'**
  String get midnightRule;

  /// No description provided for @overPlanNote.
  ///
  /// In en, this message translates to:
  /// **'You’re {amount} over your plan. Spend a little less on the next days, or raise the budget from Edit trip.'**
  String overPlanNote(String amount);

  /// No description provided for @lockedDayNote.
  ///
  /// In en, this message translates to:
  /// **'This day hasn’t started yet. You can mark places as visited from {date}.'**
  String lockedDayNote(String date);

  /// No description provided for @noPlacesLeft.
  ///
  /// In en, this message translates to:
  /// **'No places on this day.'**
  String get noPlacesLeft;

  /// No description provided for @trackSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save that. Please try again.'**
  String get trackSaveError;

  /// No description provided for @visitedOn.
  ///
  /// In en, this message translates to:
  /// **'Visited {when} · Expected {expected}'**
  String visitedOn(String when, String expected);

  /// No description provided for @todayLower.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get todayLower;

  /// No description provided for @amountYouPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount you paid'**
  String get amountYouPaid;

  /// No description provided for @paidLessNote.
  ///
  /// In en, this message translates to:
  /// **'You paid {amount} less than expected, so {amount} goes to your fund.'**
  String paidLessNote(String amount);

  /// No description provided for @paidMoreNote.
  ///
  /// In en, this message translates to:
  /// **'You paid {amount} more than expected, so {amount} comes out of your fund.'**
  String paidMoreNote(String amount);

  /// No description provided for @paidSameNote.
  ///
  /// In en, this message translates to:
  /// **'You paid the expected price, so your fund doesn’t change.'**
  String get paidSameNote;

  /// No description provided for @saveAmount.
  ///
  /// In en, this message translates to:
  /// **'Save amount'**
  String get saveAmount;

  /// No description provided for @undoVisit.
  ///
  /// In en, this message translates to:
  /// **'Undo visit'**
  String get undoVisit;

  /// No description provided for @undoVisitNote.
  ///
  /// In en, this message translates to:
  /// **'Undo clears the amount and marks the place as not visited.'**
  String get undoVisitNote;

  /// No description provided for @midnightCairo.
  ///
  /// In en, this message translates to:
  /// **'12:00 AM · Cairo time'**
  String get midnightCairo;

  /// No description provided for @dayIsOver.
  ///
  /// In en, this message translates to:
  /// **'Day {day} is over'**
  String dayIsOver(int day);

  /// No description provided for @didntVisit.
  ///
  /// In en, this message translates to:
  /// **'You didn’t visit {name} (expected {expected}). What should we do with it?'**
  String didntVisit(String name, String expected);

  /// No description provided for @placeXofY.
  ///
  /// In en, this message translates to:
  /// **'Place {index} of {total}'**
  String placeXofY(int index, int total);

  /// No description provided for @skipIt.
  ///
  /// In en, this message translates to:
  /// **'Skip it'**
  String get skipIt;

  /// No description provided for @skipItBody.
  ///
  /// In en, this message translates to:
  /// **'{expected} goes to your fund for the next days. Your total budget drops to {newBudget}.'**
  String skipItBody(String expected, String newBudget);

  /// No description provided for @skipItBodyOpen.
  ///
  /// In en, this message translates to:
  /// **'{expected} goes to your fund for the next days.'**
  String skipItBodyOpen(String expected);

  /// No description provided for @moveToAnotherDay.
  ///
  /// In en, this message translates to:
  /// **'Move to another day'**
  String get moveToAnotherDay;

  /// No description provided for @moveBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a day for it. That day’s budget goes up, and your total stays {budget}.'**
  String moveBody(String budget);

  /// No description provided for @moveBodyOpen.
  ///
  /// In en, this message translates to:
  /// **'Pick a day for it. That day’s budget goes up.'**
  String get moveBodyOpen;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @movePlaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {name}'**
  String movePlaceTitle(String name);

  /// No description provided for @movePlaceBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the day you want to visit it. Expected cost {expected}.'**
  String movePlaceBody(String expected);

  /// No description provided for @dayBudget.
  ///
  /// In en, this message translates to:
  /// **'Day budget'**
  String get dayBudget;

  /// No description provided for @totalStays.
  ///
  /// In en, this message translates to:
  /// **'Your total budget stays {budget}.'**
  String totalStays(String budget);

  /// No description provided for @moveToDay.
  ///
  /// In en, this message translates to:
  /// **'Move to Day {day}'**
  String moveToDay(int day);

  /// No description provided for @editNoteNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Your trip hasn’t started yet, so you can change anything. The AI will update the plan to match.'**
  String get editNoteNotStarted;

  /// No description provided for @editNoteNoDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'Changes only affect days that haven’t happened yet. Add a day and the AI will plan it.'**
  String get editNoteNoDaysLeft;

  /// No description provided for @editNoteFinished.
  ///
  /// In en, this message translates to:
  /// **'This trip is over, so only its name can change.'**
  String get editNoteFinished;

  /// No description provided for @startDateLocked.
  ///
  /// In en, this message translates to:
  /// **'Can’t be changed after the trip starts'**
  String get startDateLocked;

  /// No description provided for @budgetWas.
  ///
  /// In en, this message translates to:
  /// **'Was {amount}'**
  String budgetWas(String amount);

  /// No description provided for @budgetWasConverted.
  ///
  /// In en, this message translates to:
  /// **'Was {amount} ({egp})'**
  String budgetWasConverted(String amount, String egp);

  /// No description provided for @budgetWasOpen.
  ///
  /// In en, this message translates to:
  /// **'Was an open budget'**
  String get budgetWasOpen;

  /// No description provided for @budgetOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Open budget'**
  String get budgetOpenHint;

  /// No description provided for @budgetRaiseNote.
  ///
  /// In en, this message translates to:
  /// **'{change} will be added to your fund, ready for any day.'**
  String budgetRaiseNote(String change);

  /// No description provided for @budgetLowerNote.
  ///
  /// In en, this message translates to:
  /// **'{change}. Choose which day to reduce.'**
  String budgetLowerNote(String change);

  /// No description provided for @budgetLowerFromFund.
  ///
  /// In en, this message translates to:
  /// **'{change} comes out of the extra budget in your fund.'**
  String budgetLowerFromFund(String change);

  /// No description provided for @budgetBelowSpent.
  ///
  /// In en, this message translates to:
  /// **'The budget can’t go below what you’ve spent so far ({spent}).'**
  String budgetBelowSpent(String spent);

  /// No description provided for @budgetCutTooBig.
  ///
  /// In en, this message translates to:
  /// **'That’s more than an upcoming day costs. You can lower the budget by up to {max}.'**
  String budgetCutTooBig(String max);

  /// No description provided for @budgetOpenedNote.
  ///
  /// In en, this message translates to:
  /// **'With an open budget the AI plans without a limit. Your fund still tracks what you saved.'**
  String get budgetOpenedNote;

  /// No description provided for @budgetSetNote.
  ///
  /// In en, this message translates to:
  /// **'The AI will keep the days it updates within {egp} in total.'**
  String budgetSetNote(String egp);

  /// No description provided for @aboutEgp.
  ///
  /// In en, this message translates to:
  /// **'{change} (about {egp})'**
  String aboutEgp(String change, String egp);

  /// No description provided for @interests.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get interests;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @interestsSheetBody.
  ///
  /// In en, this message translates to:
  /// **'The AI uses them for the days it updates.'**
  String get interestsSheetBody;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @tripUpdated.
  ///
  /// In en, this message translates to:
  /// **'Trip updated'**
  String get tripUpdated;

  /// No description provided for @whichDayToReduce.
  ///
  /// In en, this message translates to:
  /// **'Which day should we reduce?'**
  String get whichDayToReduce;

  /// No description provided for @whichDayToReduceBody.
  ///
  /// In en, this message translates to:
  /// **'You lowered the budget by {cut}. Pick an upcoming day and the AI will re-plan it to fit.'**
  String whichDayToReduceBody(String cut);

  /// No description provided for @budgetFloorNote.
  ///
  /// In en, this message translates to:
  /// **'You’ve spent {spent} so far, so the budget can’t go below that.'**
  String budgetFloorNote(String spent);

  /// No description provided for @reduceDay.
  ///
  /// In en, this message translates to:
  /// **'Reduce Day {day}'**
  String reduceDay(int day);

  /// No description provided for @myDiscoveries.
  ///
  /// In en, this message translates to:
  /// **'My Discoveries'**
  String get myDiscoveries;

  /// No description provided for @noPhotosYet.
  ///
  /// In en, this message translates to:
  /// **'No photos yet'**
  String get noPhotosYet;

  /// No description provided for @noPhotosYetStatus.
  ///
  /// In en, this message translates to:
  /// **'No photos yet · {status}'**
  String noPhotosYetStatus(String status);

  /// No description provided for @tripMemories.
  ///
  /// In en, this message translates to:
  /// **'Trip memories'**
  String get tripMemories;

  /// No description provided for @activeBadge.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeBadge;

  /// No description provided for @memoriesNote.
  ///
  /// In en, this message translates to:
  /// **'After you mark a place as visited, you can add photos or a souvenir picture to that trip’s memories.'**
  String get memoriesNote;

  /// No description provided for @allDays.
  ///
  /// In en, this message translates to:
  /// **'All days'**
  String get allDays;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @addPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get addPhotos;

  /// No description provided for @scanTag.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanTag;

  /// No description provided for @addPhotosTo.
  ///
  /// In en, this message translates to:
  /// **'Add photos to…'**
  String get addPhotosTo;

  /// No description provided for @addPhotosToBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the place these photos are from.'**
  String get addPhotosToBody;

  /// No description provided for @choosePhotos.
  ///
  /// In en, this message translates to:
  /// **'Choose photos'**
  String get choosePhotos;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @addPhotosError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t add your photos. Check your connection and try again.'**
  String get addPhotosError;

  /// No description provided for @photoXofY.
  ///
  /// In en, this message translates to:
  /// **'Photo {index} of {total}'**
  String photoXofY(int index, int total);

  /// No description provided for @memoryPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'{place}, photo {index}'**
  String memoryPhotoLabel(String place, int index);

  /// No description provided for @fromLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromLabel;

  /// No description provided for @toLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get toLabel;

  /// No description provided for @myLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get myLocation;

  /// No description provided for @pointDay.
  ///
  /// In en, this message translates to:
  /// **'{area} · Day {day}'**
  String pointDay(String area, int day);

  /// No description provided for @pointInCity.
  ///
  /// In en, this message translates to:
  /// **'{name} · {city}'**
  String pointInCity(String name, String city);

  /// No description provided for @swapPoints.
  ///
  /// In en, this message translates to:
  /// **'Swap start and destination'**
  String get swapPoints;

  /// No description provided for @withinCity.
  ///
  /// In en, this message translates to:
  /// **'Within {city} · times change with traffic'**
  String withinCity(String city);

  /// No description provided for @betweenCities.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to} · about {km} km'**
  String betweenCities(String from, String to, int km);

  /// No description provided for @recommendedBadge.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommendedBadge;

  /// No description provided for @modeMetro.
  ///
  /// In en, this message translates to:
  /// **'Metro'**
  String get modeMetro;

  /// No description provided for @modeRide.
  ///
  /// In en, this message translates to:
  /// **'Uber / Careem'**
  String get modeRide;

  /// No description provided for @modeTaxi.
  ///
  /// In en, this message translates to:
  /// **'Taxi'**
  String get modeTaxi;

  /// No description provided for @modeFlight.
  ///
  /// In en, this message translates to:
  /// **'Flight'**
  String get modeFlight;

  /// No description provided for @modeTrain.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get modeTrain;

  /// No description provided for @modeSleeper.
  ///
  /// In en, this message translates to:
  /// **'Sleeper train'**
  String get modeSleeper;

  /// No description provided for @lineLabel.
  ///
  /// In en, this message translates to:
  /// **'Line {line}'**
  String lineLabel(int line);

  /// No description provided for @rideOptionLine.
  ///
  /// In en, this message translates to:
  /// **'Opens the Uber or Careem app'**
  String get rideOptionLine;

  /// No description provided for @taxiOptionLine.
  ///
  /// In en, this message translates to:
  /// **'White taxi · ask for the meter'**
  String get taxiOptionLine;

  /// No description provided for @flightOptionLine.
  ///
  /// In en, this message translates to:
  /// **'{airline} · {from} → {to}'**
  String flightOptionLine(String airline, String from, String to);

  /// No description provided for @trainOptionLine.
  ///
  /// In en, this message translates to:
  /// **'{hub} → {city}'**
  String trainOptionLine(String hub, String city);

  /// No description provided for @sleeperOptionLine.
  ///
  /// In en, this message translates to:
  /// **'Overnight from {city} · beds included'**
  String sleeperOptionLine(String city);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String durationMinutes(int n);

  /// No description provided for @aboutHours.
  ///
  /// In en, this message translates to:
  /// **'About {h} h'**
  String aboutHours(int h);

  /// No description provided for @metroRecommendedSlower.
  ///
  /// In en, this message translates to:
  /// **'Metro is recommended: it is the cheapest way and only {n} min slower than a car.'**
  String metroRecommendedSlower(int n);

  /// No description provided for @metroRecommendedFaster.
  ///
  /// In en, this message translates to:
  /// **'Metro is recommended: it is the cheapest way, and as fast as a car.'**
  String get metroRecommendedFaster;

  /// No description provided for @rideRecommendedNoMetro.
  ///
  /// In en, this message translates to:
  /// **'Uber / Careem is recommended: there is no metro station close by, and you see the fare before you ride.'**
  String get rideRecommendedNoMetro;

  /// No description provided for @rideRecommendedFaster.
  ///
  /// In en, this message translates to:
  /// **'Uber / Careem is recommended: it is about {n} min faster than the metro.'**
  String rideRecommendedFaster(int n);

  /// No description provided for @taxiRecommended.
  ///
  /// In en, this message translates to:
  /// **'A white taxi is the easiest way to get around {city}. Ask for the meter before you go.'**
  String taxiRecommended(String city);

  /// No description provided for @flightRecommended.
  ///
  /// In en, this message translates to:
  /// **'Flight is recommended: the train is cheaper, but it takes much longer.'**
  String get flightRecommended;

  /// No description provided for @trainRecommended.
  ///
  /// In en, this message translates to:
  /// **'Train is recommended: there are no direct flights between these cities.'**
  String get trainRecommended;

  /// No description provided for @flightTimeOnly.
  ///
  /// In en, this message translates to:
  /// **'Flight time only. Plan about 2 hours at the airport before you fly.'**
  String get flightTimeOnly;

  /// No description provided for @openInGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Google Maps'**
  String get openInGoogleMaps;

  /// No description provided for @locationOff.
  ///
  /// In en, this message translates to:
  /// **'Location is off'**
  String get locationOff;

  /// No description provided for @locationOffHint.
  ///
  /// In en, this message translates to:
  /// **'Turn it on or choose a start point'**
  String get locationOffHint;

  /// No description provided for @turnOnLocation.
  ///
  /// In en, this message translates to:
  /// **'Turn on location'**
  String get turnOnLocation;

  /// No description provided for @turnOnLocationBody.
  ///
  /// In en, this message translates to:
  /// **'We need your location to find ways to get there. You can also choose a start point yourself.'**
  String get turnOnLocationBody;

  /// No description provided for @chooseAStartPoint.
  ///
  /// In en, this message translates to:
  /// **'Choose a start point'**
  String get chooseAStartPoint;

  /// No description provided for @noWaysTitle.
  ///
  /// In en, this message translates to:
  /// **'No ways found'**
  String get noWaysTitle;

  /// No description provided for @noWaysBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find a metro, ride, taxi, train or flight for this trip. Try another start point, or check the route in Google Maps.'**
  String get noWaysBody;

  /// No description provided for @changeStartPoint.
  ///
  /// In en, this message translates to:
  /// **'Change start point'**
  String get changeStartPoint;

  /// No description provided for @offlineBody.
  ///
  /// In en, this message translates to:
  /// **'Connect to Wi-Fi or mobile data to see ways to get there.'**
  String get offlineBody;

  /// No description provided for @routesErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load routes'**
  String get routesErrorTitle;

  /// No description provided for @routesErrorBody.
  ///
  /// In en, this message translates to:
  /// **'The maps service isn’t responding right now. Please try again in a moment.'**
  String get routesErrorBody;

  /// No description provided for @samePlaceNote.
  ///
  /// In en, this message translates to:
  /// **'Start and destination are the same place. Change one of them to see ways to get there.'**
  String get samePlaceNote;

  /// No description provided for @chooseStartPoint.
  ///
  /// In en, this message translates to:
  /// **'Choose start point'**
  String get chooseStartPoint;

  /// No description provided for @whereTo.
  ///
  /// In en, this message translates to:
  /// **'Where to?'**
  String get whereTo;

  /// No description provided for @searchStartPoint.
  ///
  /// In en, this message translates to:
  /// **'Search start point'**
  String get searchStartPoint;

  /// No description provided for @searchAnyCity.
  ///
  /// In en, this message translates to:
  /// **'Search any city'**
  String get searchAnyCity;

  /// No description provided for @myHotel.
  ///
  /// In en, this message translates to:
  /// **'My hotel'**
  String get myHotel;

  /// No description provided for @airportShortcut.
  ///
  /// In en, this message translates to:
  /// **'Airport'**
  String get airportShortcut;

  /// No description provided for @savedShortcut.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedShortcut;

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get useMyLocation;

  /// No description provided for @searchDifferentCity.
  ///
  /// In en, this message translates to:
  /// **'Search in a different city'**
  String get searchDifferentCity;

  /// No description provided for @noPointsFound.
  ///
  /// In en, this message translates to:
  /// **'No places found'**
  String get noPointsFound;

  /// No description provided for @noPointsFoundBody.
  ///
  /// In en, this message translates to:
  /// **'Try another name, or search in a different city.'**
  String get noPointsFoundBody;

  /// No description provided for @noHotelYet.
  ///
  /// In en, this message translates to:
  /// **'No hotel saved for this city yet.'**
  String get noHotelYet;

  /// No description provided for @yourRoute.
  ///
  /// In en, this message translates to:
  /// **'Your route'**
  String get yourRoute;

  /// No description provided for @walkToStation.
  ///
  /// In en, this message translates to:
  /// **'Walk to {station} station'**
  String walkToStation(String station);

  /// No description provided for @getOffAndWalk.
  ///
  /// In en, this message translates to:
  /// **'Get off at {station} and walk'**
  String getOffAndWalk(String station);

  /// No description provided for @walkDetail.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · {distance}'**
  String walkDetail(int minutes, String distance);

  /// No description provided for @takeLine.
  ///
  /// In en, this message translates to:
  /// **'Take Line {line} towards {towards}'**
  String takeLine(int line, String towards);

  /// No description provided for @changeAt.
  ///
  /// In en, this message translates to:
  /// **'Change at {station} to Line {line}'**
  String changeAt(String station, int line);

  /// No description provided for @changeDetail.
  ///
  /// In en, this message translates to:
  /// **'Follow the {color} Line {line} signs · {minutes} min'**
  String changeDetail(String color, int line, int minutes);

  /// No description provided for @youHaveArrived.
  ///
  /// In en, this message translates to:
  /// **'You have arrived'**
  String get youHaveArrived;

  /// No description provided for @metroTicketNote.
  ///
  /// In en, this message translates to:
  /// **'Buy a ticket at the station window and keep it. You need it to exit.'**
  String get metroTicketNote;

  /// No description provided for @metroWomenNote.
  ///
  /// In en, this message translates to:
  /// **'The middle cars of each train are for women only.'**
  String get metroWomenNote;

  /// No description provided for @byCar.
  ///
  /// In en, this message translates to:
  /// **'By car · depends on traffic'**
  String get byCar;

  /// No description provided for @bookYourRide.
  ///
  /// In en, this message translates to:
  /// **'Book your ride'**
  String get bookYourRide;

  /// No description provided for @openUber.
  ///
  /// In en, this message translates to:
  /// **'Open Uber'**
  String get openUber;

  /// No description provided for @openCareem.
  ///
  /// In en, this message translates to:
  /// **'Open Careem'**
  String get openCareem;

  /// No description provided for @openUberBody.
  ///
  /// In en, this message translates to:
  /// **'Opens the Uber app with your destination'**
  String get openUberBody;

  /// No description provided for @openCareemBody.
  ///
  /// In en, this message translates to:
  /// **'Opens the Careem app with your destination'**
  String get openCareemBody;

  /// No description provided for @rideFareNote.
  ///
  /// In en, this message translates to:
  /// **'You see the fare inside Uber or Careem before you confirm the ride.'**
  String get rideFareNote;

  /// No description provided for @showDriver.
  ///
  /// In en, this message translates to:
  /// **'Show this to the driver'**
  String get showDriver;

  /// No description provided for @howToTakeTaxi.
  ///
  /// In en, this message translates to:
  /// **'How to take a taxi'**
  String get howToTakeTaxi;

  /// No description provided for @taxiStep1.
  ///
  /// In en, this message translates to:
  /// **'Stop a white taxi on the street.'**
  String get taxiStep1;

  /// No description provided for @taxiStep2.
  ///
  /// In en, this message translates to:
  /// **'Show the driver the address above.'**
  String get taxiStep2;

  /// No description provided for @taxiStep3.
  ///
  /// In en, this message translates to:
  /// **'Ask the driver to turn on the meter before you go.'**
  String get taxiStep3;

  /// No description provided for @tripDetails.
  ///
  /// In en, this message translates to:
  /// **'Trip details'**
  String get tripDetails;

  /// No description provided for @flightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Flight time · several flights a day'**
  String get flightSubtitle;

  /// No description provided for @trainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Daytime trains · several a day'**
  String get trainSubtitle;

  /// No description provided for @sleeperSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Overnight · leaves in the evening'**
  String get sleeperSubtitle;

  /// No description provided for @airlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Airline'**
  String get airlineLabel;

  /// No description provided for @ticketsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get ticketsLabel;

  /// No description provided for @cabinLabel.
  ///
  /// In en, this message translates to:
  /// **'Cabin'**
  String get cabinLabel;

  /// No description provided for @thenLabel.
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get thenLabel;

  /// No description provided for @trainTickets.
  ///
  /// In en, this message translates to:
  /// **'At the station window or the Egyptian National Railways app'**
  String get trainTickets;

  /// No description provided for @sleeperCabin.
  ///
  /// In en, this message translates to:
  /// **'Private cabin with beds, dinner and breakfast'**
  String get sleeperCabin;

  /// No description provided for @onwardTaxi.
  ///
  /// In en, this message translates to:
  /// **'Taxi to {place}, about {minutes} min'**
  String onwardTaxi(String place, int minutes);

  /// No description provided for @onwardRide.
  ///
  /// In en, this message translates to:
  /// **'Taxi or Uber/Careem to {place}, about {minutes} min'**
  String onwardRide(String place, int minutes);

  /// No description provided for @flightNote.
  ///
  /// In en, this message translates to:
  /// **'Be at the airport about 2 hours before your flight.'**
  String get flightNote;

  /// No description provided for @trainNote.
  ///
  /// In en, this message translates to:
  /// **'Bring your passport. You need it to buy a ticket.'**
  String get trainNote;

  /// No description provided for @sleeperNote.
  ///
  /// In en, this message translates to:
  /// **'Book a few days early. Cabins sell out in the high season.'**
  String get sleeperNote;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a landmark'**
  String get scanTitle;

  /// No description provided for @scanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning…'**
  String get scanning;

  /// No description provided for @scanHint.
  ///
  /// In en, this message translates to:
  /// **'Point at a landmark, statue or artifact'**
  String get scanHint;

  /// No description provided for @galleryLabel.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get galleryLabel;

  /// No description provided for @recentLabel.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recentLabel;

  /// No description provided for @tapToScan.
  ///
  /// In en, this message translates to:
  /// **'Tap to scan'**
  String get tapToScan;

  /// No description provided for @closeScan.
  ///
  /// In en, this message translates to:
  /// **'Close scan'**
  String get closeScan;

  /// No description provided for @flashOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on the flash'**
  String get flashOn;

  /// No description provided for @flashOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off the flash'**
  String get flashOff;

  /// No description provided for @identifyingTitle.
  ///
  /// In en, this message translates to:
  /// **'Identifying landmark…'**
  String get identifyingTitle;

  /// No description provided for @identifyingBody.
  ///
  /// In en, this message translates to:
  /// **'Matching your photo with thousands of Egyptian landmarks and artifacts'**
  String get identifyingBody;

  /// No description provided for @notRecognizedTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t recognize this'**
  String get notRecognizedTitle;

  /// No description provided for @notRecognizedBody.
  ///
  /// In en, this message translates to:
  /// **'No landmark matched this photo. Try again with these tips:'**
  String get notRecognizedBody;

  /// No description provided for @scanTip1.
  ///
  /// In en, this message translates to:
  /// **'Fit the whole landmark or statue inside the frame'**
  String get scanTip1;

  /// No description provided for @scanTip2.
  ///
  /// In en, this message translates to:
  /// **'Move closer and avoid glare from glass cases'**
  String get scanTip2;

  /// No description provided for @scanTip3.
  ///
  /// In en, this message translates to:
  /// **'Use daylight, or turn on the flash indoors'**
  String get scanTip3;

  /// No description provided for @searchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get searchByName;

  /// No description provided for @cameraUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera not available'**
  String get cameraUnavailableTitle;

  /// No description provided for @cameraUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'You can still pick a photo of a landmark from your gallery.'**
  String get cameraUnavailableBody;

  /// No description provided for @cameraDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access'**
  String get cameraDeniedTitle;

  /// No description provided for @cameraDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on camera access for ComeToEgy in your phone settings, or pick a photo from your gallery.'**
  String get cameraDeniedBody;

  /// No description provided for @identifyOffline.
  ///
  /// In en, this message translates to:
  /// **'You’re offline. Connect to the internet and try again.'**
  String get identifyOffline;

  /// No description provided for @identifyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t identify this photo. Please try again.'**
  String get identifyFailed;

  /// No description provided for @recognizedMatch.
  ///
  /// In en, this message translates to:
  /// **'Recognized · {percent}% match'**
  String recognizedMatch(int percent);

  /// No description provided for @inActiveTrip.
  ///
  /// In en, this message translates to:
  /// **'In your active trip'**
  String get inActiveTrip;

  /// No description provided for @inUpcomingTrip.
  ///
  /// In en, this message translates to:
  /// **'In your upcoming trip'**
  String get inUpcomingTrip;

  /// No description provided for @inPastTrip.
  ///
  /// In en, this message translates to:
  /// **'In a trip you went on'**
  String get inPastTrip;

  /// No description provided for @tripStopLine.
  ///
  /// In en, this message translates to:
  /// **'Day {day} · {date} · {stop}'**
  String tripStopLine(int day, String date, String stop);

  /// No description provided for @keepWithTrip.
  ///
  /// In en, this message translates to:
  /// **'Keep the photo you just scanned with this trip’s memories.'**
  String get keepWithTrip;

  /// No description provided for @addToTripMemories.
  ///
  /// In en, this message translates to:
  /// **'Add to trip memories'**
  String get addToTripMemories;

  /// No description provided for @saveToDiscoveriesInstead.
  ///
  /// In en, this message translates to:
  /// **'Save to My Discoveries instead'**
  String get saveToDiscoveriesInstead;

  /// No description provided for @notInTrips.
  ///
  /// In en, this message translates to:
  /// **'Not in any of your trips'**
  String get notInTrips;

  /// No description provided for @saveItToDiscoveries.
  ///
  /// In en, this message translates to:
  /// **'Save it to My Discoveries'**
  String get saveItToDiscoveries;

  /// No description provided for @personalCollection.
  ///
  /// In en, this message translates to:
  /// **'Your personal collection in Profile'**
  String get personalCollection;

  /// No description provided for @notInTripBody.
  ///
  /// In en, this message translates to:
  /// **'This place isn’t in a trip you’re on, went on or planned, so the photo can go to My Discoveries.'**
  String get notInTripBody;

  /// No description provided for @saveToDiscoveries.
  ///
  /// In en, this message translates to:
  /// **'Save to My Discoveries'**
  String get saveToDiscoveries;

  /// No description provided for @planTripWithPlace.
  ///
  /// In en, this message translates to:
  /// **'Plan a trip with this place'**
  String get planTripWithPlace;

  /// No description provided for @savedToDayMemories.
  ///
  /// In en, this message translates to:
  /// **'Saved to Day {day} memories'**
  String savedToDayMemories(int day);

  /// No description provided for @savedToDiscoveries.
  ///
  /// In en, this message translates to:
  /// **'Saved to My Discoveries'**
  String get savedToDiscoveries;

  /// No description provided for @photoAddedToTrip.
  ///
  /// In en, this message translates to:
  /// **'Photo added to {trip}'**
  String photoAddedToTrip(String trip);

  /// No description provided for @photoSavedToDiscoveries.
  ///
  /// In en, this message translates to:
  /// **'Photo saved to My Discoveries'**
  String get photoSavedToDiscoveries;

  /// No description provided for @addToTripSheetBody.
  ///
  /// In en, this message translates to:
  /// **'This landmark is part of a trip you’re on, went on or planned. Where should we save the photo?'**
  String get addToTripSheetBody;

  /// No description provided for @recognizedName.
  ///
  /// In en, this message translates to:
  /// **'Recognized · {name}'**
  String recognizedName(String name);

  /// No description provided for @tripOptionLine.
  ///
  /// In en, this message translates to:
  /// **'{status} · {stop}, Day {day}'**
  String tripOptionLine(String status, String stop, int day);

  /// No description provided for @activeTripLabel.
  ///
  /// In en, this message translates to:
  /// **'Active trip'**
  String get activeTripLabel;

  /// No description provided for @upcomingTripLabel.
  ///
  /// In en, this message translates to:
  /// **'Upcoming trip'**
  String get upcomingTripLabel;

  /// No description provided for @pastTripLabel.
  ///
  /// In en, this message translates to:
  /// **'Past trip'**
  String get pastTripLabel;

  /// No description provided for @discoveriesOptionLine.
  ///
  /// In en, this message translates to:
  /// **'For photos that aren’t part of a trip'**
  String get discoveriesOptionLine;

  /// No description provided for @saveToTripMemories.
  ///
  /// In en, this message translates to:
  /// **'Save to trip memories'**
  String get saveToTripMemories;

  /// No description provided for @discoveriesSheetBody.
  ///
  /// In en, this message translates to:
  /// **'{name} isn’t part of any of your trips. We’ll keep this photo in My Discoveries in your Profile.'**
  String discoveriesSheetBody(String name);

  /// No description provided for @planTripOption.
  ///
  /// In en, this message translates to:
  /// **'Plan a new trip with this place'**
  String get planTripOption;

  /// No description provided for @planNewTripLine.
  ///
  /// In en, this message translates to:
  /// **'Start a Smart Trip and save the photo there'**
  String get planNewTripLine;

  /// No description provided for @saveScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your photo. Please try again.'**
  String get saveScanFailed;

  /// No description provided for @scanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get scanAgain;

  /// No description provided for @recentScans.
  ///
  /// In en, this message translates to:
  /// **'Recent scans'**
  String get recentScans;

  /// No description provided for @filterSavedToTrips.
  ///
  /// In en, this message translates to:
  /// **'Saved to trips'**
  String get filterSavedToTrips;

  /// No description provided for @filterDiscoveries.
  ///
  /// In en, this message translates to:
  /// **'Discoveries'**
  String get filterDiscoveries;

  /// No description provided for @filterNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Not saved'**
  String get filterNotSaved;

  /// No description provided for @badgeSavedToTrip.
  ///
  /// In en, this message translates to:
  /// **'Saved to trip'**
  String get badgeSavedToTrip;

  /// No description provided for @badgeInDiscoveries.
  ///
  /// In en, this message translates to:
  /// **'In Discoveries'**
  String get badgeInDiscoveries;

  /// No description provided for @badgeNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Not saved'**
  String get badgeNotSaved;

  /// No description provided for @recentScansNote.
  ///
  /// In en, this message translates to:
  /// **'Scans stay here for 30 days. Photos you saved stay in your trip Memories or My Discoveries.'**
  String get recentScansNote;

  /// No description provided for @clearRecentScans.
  ///
  /// In en, this message translates to:
  /// **'Clear recent scans'**
  String get clearRecentScans;

  /// No description provided for @clearRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear recent scans?'**
  String get clearRecentTitle;

  /// No description provided for @clearRecentBody.
  ///
  /// In en, this message translates to:
  /// **'Your scans will be removed from this list. Photos you saved stay in your trip Memories or My Discoveries.'**
  String get clearRecentBody;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @clearRecentFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t clear your scans. Please try again.'**
  String get clearRecentFailed;

  /// No description provided for @noScansTitle.
  ///
  /// In en, this message translates to:
  /// **'No scans yet'**
  String get noScansTitle;

  /// No description provided for @noScansBody.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at a landmark, statue or artifact to learn about it.'**
  String get noScansBody;

  /// No description provided for @noScansInFilter.
  ///
  /// In en, this message translates to:
  /// **'No scans here'**
  String get noScansInFilter;

  /// No description provided for @noScansInFilterBody.
  ///
  /// In en, this message translates to:
  /// **'Try another filter.'**
  String get noScansInFilterBody;

  /// No description provided for @scanRowLine.
  ///
  /// In en, this message translates to:
  /// **'{location} · {when}'**
  String scanRowLine(String location, String when);

  /// No description provided for @findYourStay.
  ///
  /// In en, this message translates to:
  /// **'Find your stay'**
  String get findYourStay;

  /// No description provided for @hotelsInEgypt.
  ///
  /// In en, this message translates to:
  /// **'Hotels in Egypt'**
  String get hotelsInEgypt;

  /// No description provided for @hotelSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search hotels, cities or areas'**
  String get hotelSearchHint;

  /// No description provided for @sortNearestCentre.
  ///
  /// In en, this message translates to:
  /// **'Nearest to centre'**
  String get sortNearestCentre;

  /// No description provided for @sortMostReviewed.
  ///
  /// In en, this message translates to:
  /// **'Most reviewed'**
  String get sortMostReviewed;

  /// No description provided for @hotelClass.
  ///
  /// In en, this message translates to:
  /// **'Hotel class'**
  String get hotelClass;

  /// No description provided for @starsLabel.
  ///
  /// In en, this message translates to:
  /// **'{stars} stars'**
  String starsLabel(int stars);

  /// No description provided for @guestRating.
  ///
  /// In en, this message translates to:
  /// **'Guest rating'**
  String get guestRating;

  /// No description provided for @ratingPlus.
  ///
  /// In en, this message translates to:
  /// **'{rating}+'**
  String ratingPlus(String rating);

  /// No description provided for @amenities.
  ///
  /// In en, this message translates to:
  /// **'Amenities'**
  String get amenities;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @amenityWifi.
  ///
  /// In en, this message translates to:
  /// **'Free Wi-Fi'**
  String get amenityWifi;

  /// No description provided for @amenityPool.
  ///
  /// In en, this message translates to:
  /// **'Pool'**
  String get amenityPool;

  /// No description provided for @amenityRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get amenityRestaurant;

  /// No description provided for @amenityAirportShuttle.
  ///
  /// In en, this message translates to:
  /// **'Airport shuttle'**
  String get amenityAirportShuttle;

  /// No description provided for @amenityParking.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get amenityParking;

  /// No description provided for @locationNileView.
  ///
  /// In en, this message translates to:
  /// **'Nile view'**
  String get locationNileView;

  /// No description provided for @locationNearLandmarks.
  ///
  /// In en, this message translates to:
  /// **'Near landmarks'**
  String get locationNearLandmarks;

  /// No description provided for @locationBeachfront.
  ///
  /// In en, this message translates to:
  /// **'Beachfront'**
  String get locationBeachfront;

  /// No description provided for @locationCityCentre.
  ///
  /// In en, this message translates to:
  /// **'City centre'**
  String get locationCityCentre;

  /// No description provided for @noHotelsTitle.
  ///
  /// In en, this message translates to:
  /// **'No hotels found'**
  String get noHotelsTitle;

  /// No description provided for @noHotelsBody.
  ///
  /// In en, this message translates to:
  /// **'Try another city, another search or fewer filters.'**
  String get noHotelsBody;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @recentSearches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get recentSearches;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @popularCities.
  ///
  /// In en, this message translates to:
  /// **'Popular cities'**
  String get popularCities;

  /// No description provided for @recentlyViewed.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get recentlyViewed;

  /// No description provided for @removeRecentSearch.
  ///
  /// In en, this message translates to:
  /// **'Remove {query}'**
  String removeRecentSearch(String query);

  /// No description provided for @noRecentSearches.
  ///
  /// In en, this message translates to:
  /// **'Hotels and places you search for show here.'**
  String get noRecentSearches;

  /// No description provided for @hotelClassBadge.
  ///
  /// In en, this message translates to:
  /// **'{stars}-star hotel'**
  String hotelClassBadge(int stars);

  /// No description provided for @photosCounter.
  ///
  /// In en, this message translates to:
  /// **'{index} / {total} photos'**
  String photosCounter(int index, int total);

  /// No description provided for @aboutThisHotel.
  ///
  /// In en, this message translates to:
  /// **'About this hotel'**
  String get aboutThisHotel;

  /// No description provided for @seeAllCount.
  ///
  /// In en, this message translates to:
  /// **'See all {count}'**
  String seeAllCount(int count);

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @nearbyLandmarks.
  ///
  /// In en, this message translates to:
  /// **'Nearby landmarks'**
  String get nearbyLandmarks;

  /// No description provided for @ratingsAndReviews.
  ///
  /// In en, this message translates to:
  /// **'Ratings & reviews'**
  String get ratingsAndReviews;

  /// No description provided for @percent.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String percent(int value);

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get writeReview;

  /// No description provided for @filterWithPhotos.
  ///
  /// In en, this message translates to:
  /// **'With photos'**
  String get filterWithPhotos;

  /// No description provided for @filterCouples.
  ///
  /// In en, this message translates to:
  /// **'Couples'**
  String get filterCouples;

  /// No description provided for @filterFamilies.
  ///
  /// In en, this message translates to:
  /// **'Families'**
  String get filterFamilies;

  /// No description provided for @helpfulCount.
  ///
  /// In en, this message translates to:
  /// **'Helpful ({count})'**
  String helpfulCount(int count);

  /// No description provided for @markHelpful.
  ///
  /// In en, this message translates to:
  /// **'Mark as helpful'**
  String get markHelpful;

  /// No description provided for @reviewMeta.
  ///
  /// In en, this message translates to:
  /// **'{country} · {travelType} · {date}'**
  String reviewMeta(String country, String travelType, String date);

  /// No description provided for @yourReviewTag.
  ///
  /// In en, this message translates to:
  /// **'Your review'**
  String get yourReviewTag;

  /// No description provided for @noReviewsTitle.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get noReviewsTitle;

  /// No description provided for @noReviewsInFilter.
  ///
  /// In en, this message translates to:
  /// **'No reviews match this filter.'**
  String get noReviewsInFilter;

  /// No description provided for @bookOnBooking.
  ///
  /// In en, this message translates to:
  /// **'Book on Booking.com'**
  String get bookOnBooking;

  /// No description provided for @ratingExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get ratingExcellent;

  /// No description provided for @ratingVeryGood.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get ratingVeryGood;

  /// No description provided for @ratingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get ratingGood;

  /// No description provided for @ratingFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get ratingFair;

  /// No description provided for @ratingPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get ratingPoor;

  /// No description provided for @starsOutOfFive.
  ///
  /// In en, this message translates to:
  /// **'{stars} out of 5 stars'**
  String starsOutOfFive(int stars);

  /// No description provided for @travelSolo.
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get travelSolo;

  /// No description provided for @travelCouple.
  ///
  /// In en, this message translates to:
  /// **'Couple'**
  String get travelCouple;

  /// No description provided for @travelFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get travelFamily;

  /// No description provided for @travelFriends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get travelFriends;

  /// No description provided for @travelBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get travelBusiness;

  /// No description provided for @howWasYourStay.
  ///
  /// In en, this message translates to:
  /// **'How was your stay?'**
  String get howWasYourStay;

  /// No description provided for @tapToRate.
  ///
  /// In en, this message translates to:
  /// **'Tap a star to rate'**
  String get tapToRate;

  /// No description provided for @rateTheDetails.
  ///
  /// In en, this message translates to:
  /// **'Rate the details'**
  String get rateTheDetails;

  /// No description provided for @detailCleanliness.
  ///
  /// In en, this message translates to:
  /// **'Cleanliness'**
  String get detailCleanliness;

  /// No description provided for @detailLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get detailLocation;

  /// No description provided for @detailStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get detailStaff;

  /// No description provided for @detailValue.
  ///
  /// In en, this message translates to:
  /// **'Value for money'**
  String get detailValue;

  /// No description provided for @youTravelledAs.
  ///
  /// In en, this message translates to:
  /// **'You travelled as'**
  String get youTravelledAs;

  /// No description provided for @reviewTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get reviewTitleLabel;

  /// No description provided for @reviewTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Sum up your stay'**
  String get reviewTitleHint;

  /// No description provided for @yourReview.
  ///
  /// In en, this message translates to:
  /// **'Your review'**
  String get yourReview;

  /// No description provided for @reviewTextHint.
  ///
  /// In en, this message translates to:
  /// **'What did you like? What could be better?'**
  String get reviewTextHint;

  /// No description provided for @reviewTextHelper.
  ///
  /// In en, this message translates to:
  /// **'Tell other travellers what you liked and what could be better.'**
  String get reviewTextHelper;

  /// No description provided for @charCount.
  ///
  /// In en, this message translates to:
  /// **'{used} / {max}'**
  String charCount(int used, int max);

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @photosLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {max} photos.'**
  String photosLimitReached(int max);

  /// No description provided for @postReview.
  ///
  /// In en, this message translates to:
  /// **'Post review'**
  String get postReview;

  /// No description provided for @postReviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t post your review. Please try again.'**
  String get postReviewFailed;

  /// No description provided for @thanksForReview.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your review!'**
  String get thanksForReview;

  /// No description provided for @reviewIsLive.
  ///
  /// In en, this message translates to:
  /// **'Your {stars}-star review of {name} is now live. Other travellers can read it and see your photos.'**
  String reviewIsLive(int stars, String name);

  /// No description provided for @backToHotel.
  ///
  /// In en, this message translates to:
  /// **'Back to hotel'**
  String get backToHotel;

  /// No description provided for @seeMyReviews.
  ///
  /// In en, this message translates to:
  /// **'See my reviews'**
  String get seeMyReviews;

  /// No description provided for @howWasYourVisit.
  ///
  /// In en, this message translates to:
  /// **'How was your visit?'**
  String get howWasYourVisit;

  /// No description provided for @youVisitedAs.
  ///
  /// In en, this message translates to:
  /// **'You visited as'**
  String get youVisitedAs;

  /// No description provided for @reviewTitleHintVisit.
  ///
  /// In en, this message translates to:
  /// **'Sum up your visit'**
  String get reviewTitleHintVisit;

  /// No description provided for @backToPlace.
  ///
  /// In en, this message translates to:
  /// **'Back to place'**
  String get backToPlace;

  /// No description provided for @whatVisitorsSay.
  ///
  /// In en, this message translates to:
  /// **'{place} · what visitors say'**
  String whatVisitorsSay(String place);

  /// No description provided for @whatGuestsSay.
  ///
  /// In en, this message translates to:
  /// **'{hotel} · what guests say'**
  String whatGuestsSay(String hotel);

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @reportReview.
  ///
  /// In en, this message translates to:
  /// **'Report this review'**
  String get reportReview;

  /// No description provided for @reportReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Tell us what’s wrong. Our team checks every report, and the reviewer won’t see who sent it.'**
  String get reportReviewBody;

  /// No description provided for @reportPhoto.
  ///
  /// In en, this message translates to:
  /// **'Report this photo'**
  String get reportPhoto;

  /// No description provided for @reportPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'Why should we check this photo? The person who posted it won’t see who reported it.'**
  String get reportPhotoBody;

  /// No description provided for @reasonOffensive.
  ///
  /// In en, this message translates to:
  /// **'Offensive or abusive'**
  String get reasonOffensive;

  /// No description provided for @reasonOffensiveBody.
  ///
  /// In en, this message translates to:
  /// **'Insults, hate speech or harassment'**
  String get reasonOffensiveBody;

  /// No description provided for @reasonSpamReview.
  ///
  /// In en, this message translates to:
  /// **'Spam or fake review'**
  String get reasonSpamReview;

  /// No description provided for @reasonSpamReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Ads, links or a review that isn’t real'**
  String get reasonSpamReviewBody;

  /// No description provided for @reasonWrongPhoto.
  ///
  /// In en, this message translates to:
  /// **'Wrong or inappropriate photo'**
  String get reasonWrongPhoto;

  /// No description provided for @reasonWrongPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'Not of this place, or not suitable to show'**
  String get reasonWrongPhotoBody;

  /// No description provided for @reasonNotThisPlace.
  ///
  /// In en, this message translates to:
  /// **'Not of this place'**
  String get reasonNotThisPlace;

  /// No description provided for @reasonNotThisPlaceBody.
  ///
  /// In en, this message translates to:
  /// **'The photo shows somewhere else'**
  String get reasonNotThisPlaceBody;

  /// No description provided for @reasonInappropriate.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate or offensive'**
  String get reasonInappropriate;

  /// No description provided for @reasonInappropriateBody.
  ///
  /// In en, this message translates to:
  /// **'Nudity, violence or hateful content'**
  String get reasonInappropriateBody;

  /// No description provided for @reasonSpamPhoto.
  ///
  /// In en, this message translates to:
  /// **'Spam or advertising'**
  String get reasonSpamPhoto;

  /// No description provided for @reasonSpamPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'Watermarks, ads or contact details'**
  String get reasonSpamPhotoBody;

  /// No description provided for @reasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reasonOther;

  /// No description provided for @reasonOtherBody.
  ///
  /// In en, this message translates to:
  /// **'Tell us in a few words'**
  String get reasonOtherBody;

  /// No description provided for @submitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get submitReport;

  /// No description provided for @reportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t send your report. Please try again.'**
  String get reportFailed;

  /// No description provided for @thanksForReporting.
  ///
  /// In en, this message translates to:
  /// **'Thanks for reporting'**
  String get thanksForReporting;

  /// No description provided for @reportSentBody.
  ///
  /// In en, this message translates to:
  /// **'Our team will check it within 24 hours and remove it if it breaks the community rules. You’ll get a notification when it’s done.'**
  String get reportSentBody;

  /// No description provided for @photoCounter.
  ///
  /// In en, this message translates to:
  /// **'{index} / {total}'**
  String photoCounter(int index, int total);

  /// No description provided for @visitorPhotoMeta.
  ///
  /// In en, this message translates to:
  /// **'{country} · {date} · from the review “{title}”'**
  String visitorPhotoMeta(String country, String date, String title);

  /// No description provided for @visitorPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Photo looks wrong? Tap the flag to report it.'**
  String get visitorPhotoHint;

  /// No description provided for @relatedPlacesIntro.
  ///
  /// In en, this message translates to:
  /// **'Places near {place} and similar spots you may like.'**
  String relatedPlacesIntro(String place);

  /// No description provided for @mostSearchedIntro.
  ///
  /// In en, this message translates to:
  /// **'The places travelers search for most in ComeToEgy.'**
  String get mostSearchedIntro;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get periodMonth;

  /// No description provided for @periodAllTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get periodAllTime;

  /// No description provided for @rankLabel.
  ///
  /// In en, this message translates to:
  /// **'Number {rank}'**
  String rankLabel(int rank);

  /// No description provided for @noPlacesListBody.
  ///
  /// In en, this message translates to:
  /// **'Check back soon for new places.'**
  String get noPlacesListBody;

  /// No description provided for @profileEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profileEditButton;

  /// No description provided for @menuSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get menuSaved;

  /// No description provided for @menuMyReviews.
  ///
  /// In en, this message translates to:
  /// **'My Reviews'**
  String get menuMyReviews;

  /// No description provided for @menuMyInterests.
  ///
  /// In en, this message translates to:
  /// **'My Interests'**
  String get menuMyInterests;

  /// No description provided for @menuLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get menuLanguage;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'EN'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'عربي'**
  String get languageArabic;

  /// No description provided for @languageEnglishLabel.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglishLabel;

  /// No description provided for @languageArabicLabel.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabicLabel;

  /// No description provided for @menuChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get menuChangePassword;

  /// No description provided for @menuPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get menuPrivacy;

  /// No description provided for @menuHelpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get menuHelpCenter;

  /// No description provided for @menuAbout.
  ///
  /// In en, this message translates to:
  /// **'About ComeToEgy'**
  String get menuAbout;

  /// No description provided for @menuTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms & Policies'**
  String get menuTerms;

  /// No description provided for @menuDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get menuDeleteAccount;

  /// No description provided for @menuLogout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get menuLogout;

  /// No description provided for @profileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load your profile'**
  String get profileLoadFailed;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfileTitle;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// No description provided for @profilePhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Add a phone number'**
  String get profilePhoneHint;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @countryHint.
  ///
  /// In en, this message translates to:
  /// **'Choose your country'**
  String get countryHint;

  /// No description provided for @dateOfBirthLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirthLabel;

  /// No description provided for @dateOfBirthHint.
  ///
  /// In en, this message translates to:
  /// **'DD / MM / YYYY'**
  String get dateOfBirthHint;

  /// No description provided for @profilePrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Your name and country show on the reviews you write. Your email and phone stay private.'**
  String get profilePrivacyNote;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileSaved;

  /// No description provided for @profileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your profile. Please try again.'**
  String get profileSaveFailed;

  /// No description provided for @savedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedTitle;

  /// No description provided for @savedPlacesTab.
  ///
  /// In en, this message translates to:
  /// **'Places ({n})'**
  String savedPlacesTab(int n);

  /// No description provided for @savedHotelsTab.
  ///
  /// In en, this message translates to:
  /// **'Hotels ({n})'**
  String savedHotelsTab(int n);

  /// No description provided for @removeFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get removeFromSaved;

  /// No description provided for @removedFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Removed from Saved'**
  String get removedFromSaved;

  /// No description provided for @savedPlacesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved places yet'**
  String get savedPlacesEmptyTitle;

  /// No description provided for @savedPlacesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a landmark to keep it here.'**
  String get savedPlacesEmptyBody;

  /// No description provided for @savedHotelsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved hotels yet'**
  String get savedHotelsEmptyTitle;

  /// No description provided for @savedHotelsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a hotel to keep it here.'**
  String get savedHotelsEmptyBody;

  /// No description provided for @myReviewsTitle.
  ///
  /// In en, this message translates to:
  /// **'My reviews'**
  String get myReviewsTitle;

  /// No description provided for @statReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get statReviews;

  /// No description provided for @statPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get statPhotos;

  /// No description provided for @statHelpfulVotes.
  ///
  /// In en, this message translates to:
  /// **'Helpful votes'**
  String get statHelpfulVotes;

  /// No description provided for @filterLandmarks.
  ///
  /// In en, this message translates to:
  /// **'Landmarks'**
  String get filterLandmarks;

  /// No description provided for @filterHotels.
  ///
  /// In en, this message translates to:
  /// **'Hotels'**
  String get filterHotels;

  /// No description provided for @tagHotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get tagHotel;

  /// No description provided for @tagLandmark.
  ///
  /// In en, this message translates to:
  /// **'Landmark'**
  String get tagLandmark;

  /// No description provided for @foundHelpful.
  ///
  /// In en, this message translates to:
  /// **'{n} found it helpful'**
  String foundHelpful(int n);

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @reviewOptions.
  ///
  /// In en, this message translates to:
  /// **'Review options'**
  String get reviewOptions;

  /// No description provided for @openTarget.
  ///
  /// In en, this message translates to:
  /// **'Open {name}'**
  String openTarget(String name);

  /// No description provided for @reviewDeleted.
  ///
  /// In en, this message translates to:
  /// **'Review deleted'**
  String get reviewDeleted;

  /// No description provided for @reviewDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete your review. Please try again.'**
  String get reviewDeleteFailed;

  /// No description provided for @myReviewsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get myReviewsEmptyTitle;

  /// No description provided for @myReviewsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Reviews you write for landmarks and hotels show here.'**
  String get myReviewsEmptyBody;

  /// No description provided for @myReviewsFilterEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reviews in this filter.'**
  String get myReviewsFilterEmpty;

  /// No description provided for @myInterestsTitle.
  ///
  /// In en, this message translates to:
  /// **'My interests'**
  String get myInterestsTitle;

  /// No description provided for @myInterestsIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick what you love. We use it to suggest places on Home and to plan your Smart Trips.'**
  String get myInterestsIntro;

  /// No description provided for @interestsSelectedNote.
  ///
  /// In en, this message translates to:
  /// **'{n} selected · your Home suggestions update when you save'**
  String interestsSelectedNote(int n);

  /// No description provided for @interestsMinNote.
  ///
  /// In en, this message translates to:
  /// **'Pick at least 3 interests'**
  String get interestsMinNote;

  /// No description provided for @saveInterests.
  ///
  /// In en, this message translates to:
  /// **'Save interests'**
  String get saveInterests;

  /// No description provided for @interestsSaved.
  ///
  /// In en, this message translates to:
  /// **'Interests saved'**
  String get interestsSaved;

  /// No description provided for @interestsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your interests. Please try again.'**
  String get interestsSaveFailed;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortNewest;

  /// No description provided for @sortByPlace.
  ///
  /// In en, this message translates to:
  /// **'By place'**
  String get sortByPlace;

  /// No description provided for @sortByCity.
  ///
  /// In en, this message translates to:
  /// **'By city'**
  String get sortByCity;

  /// No description provided for @discoveryMeta.
  ///
  /// In en, this message translates to:
  /// **'{date} · {city}'**
  String discoveryMeta(String date, String city);

  /// No description provided for @scanNewPlace.
  ///
  /// In en, this message translates to:
  /// **'Scan a new place'**
  String get scanNewPlace;

  /// No description provided for @discoveriesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No discoveries yet'**
  String get discoveriesEmptyTitle;

  /// No description provided for @discoveriesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Scan a landmark outside your trips and save it here.'**
  String get discoveriesEmptyBody;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @groupSmartTrip.
  ///
  /// In en, this message translates to:
  /// **'SMART TRIP'**
  String get groupSmartTrip;

  /// No description provided for @groupCommunity.
  ///
  /// In en, this message translates to:
  /// **'COMMUNITY'**
  String get groupCommunity;

  /// No description provided for @groupOther.
  ///
  /// In en, this message translates to:
  /// **'OTHER'**
  String get groupOther;

  /// No description provided for @setTripReminders.
  ///
  /// In en, this message translates to:
  /// **'Trip reminders'**
  String get setTripReminders;

  /// No description provided for @setTripRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'Next place and start time for each day'**
  String get setTripRemindersBody;

  /// No description provided for @setBudgetAlerts.
  ///
  /// In en, this message translates to:
  /// **'Budget alerts'**
  String get setBudgetAlerts;

  /// No description provided for @setBudgetAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'When you spend more than the day’s budget'**
  String get setBudgetAlertsBody;

  /// No description provided for @setMidnightSummary.
  ///
  /// In en, this message translates to:
  /// **'Midnight day summary'**
  String get setMidnightSummary;

  /// No description provided for @setMidnightSummaryBody.
  ///
  /// In en, this message translates to:
  /// **'Asks about unvisited places at 12:00 AM'**
  String get setMidnightSummaryBody;

  /// No description provided for @setReviewReplies.
  ///
  /// In en, this message translates to:
  /// **'Replies to my reviews'**
  String get setReviewReplies;

  /// No description provided for @setReviewRepliesBody.
  ///
  /// In en, this message translates to:
  /// **'Helpful votes and comments'**
  String get setReviewRepliesBody;

  /// No description provided for @setSavedPlaces.
  ///
  /// In en, this message translates to:
  /// **'Saved places'**
  String get setSavedPlaces;

  /// No description provided for @setSavedPlacesBody.
  ///
  /// In en, this message translates to:
  /// **'New photos and reviews on places I saved'**
  String get setSavedPlacesBody;

  /// No description provided for @setHotelDeals.
  ///
  /// In en, this message translates to:
  /// **'Hotel deals'**
  String get setHotelDeals;

  /// No description provided for @setHotelDealsBody.
  ///
  /// In en, this message translates to:
  /// **'Price drops on hotels I saved'**
  String get setHotelDealsBody;

  /// No description provided for @setEmailUpdates.
  ///
  /// In en, this message translates to:
  /// **'Email updates'**
  String get setEmailUpdates;

  /// No description provided for @setEmailUpdatesBody.
  ///
  /// In en, this message translates to:
  /// **'News and tips about travelling in Egypt'**
  String get setEmailUpdatesBody;

  /// No description provided for @settingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save this setting. Please try again.'**
  String get settingSaveFailed;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePasswordTitle;

  /// No description provided for @changePasswordIntro.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters with a number and a symbol.'**
  String get changePasswordIntro;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @currentPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password'**
  String get currentPasswordHint;

  /// No description provided for @newPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a new password'**
  String get newPasswordHint;

  /// No description provided for @retypeNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-type new password'**
  String get retypeNewPassword;

  /// No description provided for @ruleMinLength.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get ruleMinLength;

  /// No description provided for @ruleNumber.
  ///
  /// In en, this message translates to:
  /// **'Contains a number'**
  String get ruleNumber;

  /// No description provided for @ruleSymbol.
  ///
  /// In en, this message translates to:
  /// **'Contains a symbol (! @ # …)'**
  String get ruleSymbol;

  /// No description provided for @wrongCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Your current password is incorrect'**
  String get wrongCurrentPassword;

  /// No description provided for @forgotCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your current password?'**
  String get forgotCurrentPassword;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get updatePassword;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get passwordChanged;

  /// No description provided for @passwordChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t update your password. Please try again.'**
  String get passwordChangeFailed;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyTitle;

  /// No description provided for @groupMyProfile.
  ///
  /// In en, this message translates to:
  /// **'MY PROFILE'**
  String get groupMyProfile;

  /// No description provided for @groupDataPermissions.
  ///
  /// In en, this message translates to:
  /// **'DATA & PERMISSIONS'**
  String get groupDataPermissions;

  /// No description provided for @groupYourData.
  ///
  /// In en, this message translates to:
  /// **'YOUR DATA'**
  String get groupYourData;

  /// No description provided for @setShowName.
  ///
  /// In en, this message translates to:
  /// **'Show my name on reviews'**
  String get setShowName;

  /// No description provided for @setShowNameBody.
  ///
  /// In en, this message translates to:
  /// **'Off shows you as “ComeToEgy traveller”'**
  String get setShowNameBody;

  /// No description provided for @setShowCountry.
  ///
  /// In en, this message translates to:
  /// **'Show my country'**
  String get setShowCountry;

  /// No description provided for @setPublicPhotos.
  ///
  /// In en, this message translates to:
  /// **'Public review photos'**
  String get setPublicPhotos;

  /// No description provided for @setPublicPhotosBody.
  ///
  /// In en, this message translates to:
  /// **'Others can see photos you add to reviews'**
  String get setPublicPhotosBody;

  /// No description provided for @setLocation.
  ///
  /// In en, this message translates to:
  /// **'Location access'**
  String get setLocation;

  /// No description provided for @setLocationBody.
  ///
  /// In en, this message translates to:
  /// **'Used for navigation and nearby places'**
  String get setLocationBody;

  /// No description provided for @setCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera access'**
  String get setCamera;

  /// No description provided for @setCameraBody.
  ///
  /// In en, this message translates to:
  /// **'Needed for landmark recognition'**
  String get setCameraBody;

  /// No description provided for @setScanHistory.
  ///
  /// In en, this message translates to:
  /// **'Keep scan history'**
  String get setScanHistory;

  /// No description provided for @setScanHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Shows in Recent scans'**
  String get setScanHistoryBody;

  /// No description provided for @downloadMyData.
  ///
  /// In en, this message translates to:
  /// **'Download my data'**
  String get downloadMyData;

  /// No description provided for @downloadMyDataBody.
  ///
  /// In en, this message translates to:
  /// **'Trips, reviews and photos as a file'**
  String get downloadMyDataBody;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @helpCenterTitle.
  ///
  /// In en, this message translates to:
  /// **'Help center'**
  String get helpCenterTitle;

  /// No description provided for @helpSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search help articles'**
  String get helpSearchHint;

  /// No description provided for @groupFaq.
  ///
  /// In en, this message translates to:
  /// **'FREQUENT QUESTIONS'**
  String get groupFaq;

  /// No description provided for @groupContact.
  ///
  /// In en, this message translates to:
  /// **'CONTACT US'**
  String get groupContact;

  /// No description provided for @groupAbout.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get groupAbout;

  /// No description provided for @emailSupport.
  ///
  /// In en, this message translates to:
  /// **'Email support'**
  String get emailSupport;

  /// No description provided for @emailSupportBody.
  ///
  /// In en, this message translates to:
  /// **'{email} · reply within 24 h'**
  String emailSupportBody(String email);

  /// No description provided for @touristHotline.
  ///
  /// In en, this message translates to:
  /// **'Tourist police hotline'**
  String get touristHotline;

  /// No description provided for @touristHotlineBody.
  ///
  /// In en, this message translates to:
  /// **'{number} · free, 24 hours'**
  String touristHotlineBody(String number);

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsOfUse;

  /// No description provided for @noHelpResults.
  ///
  /// In en, this message translates to:
  /// **'No answers match your search.'**
  String get noHelpResults;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This removes your trips, memories, saved places and reviews for good. You can’t undo this.'**
  String get deleteAccountBody;

  /// No description provided for @typeDeleteToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm'**
  String get typeDeleteToConfirm;

  /// No description provided for @deleteAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountButton;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete your account. Please try again.'**
  String get deleteAccountFailed;

  /// No description provided for @logoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out of ComeToEgy?'**
  String get logoutTitle;

  /// No description provided for @logoutBody.
  ///
  /// In en, this message translates to:
  /// **'Your trips, memories and reviews stay saved. Log in again any time to pick up where you left off.'**
  String get logoutBody;

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logoutButton;

  /// No description provided for @logoutFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t log out. Please try again.'**
  String get logoutFailed;

  /// No description provided for @resultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result} other{{count} results}}'**
  String resultsCount(int count);

  /// No description provided for @matchesInCategory.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 match in this category} other{{count} matches in this category}}'**
  String matchesInCategory(int count);

  /// No description provided for @showPlaces.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show 1 place} other{Show {count} places}}'**
  String showPlaces(int count);

  /// No description provided for @placesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place} other{{count} places}}'**
  String placesCount(int count);

  /// No description provided for @memoriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 memory} other{{count} memories}}'**
  String memoriesCount(int count);

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String daysCount(int days);

  /// No description provided for @placesSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place selected} other{{count} places selected}}'**
  String placesSelected(int count);

  /// No description provided for @splitAcrossDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{For 1 day} other{Split across {days} days}}'**
  String splitAcrossDays(int days);

  /// No description provided for @checkingYourPlaces.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Checking your place} other{Checking your {count} places}}'**
  String checkingYourPlaces(int count);

  /// No description provided for @checkedYourPlaces.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Checked your place} other{Checked your {count} places}}'**
  String checkedYourPlaces(int count);

  /// No description provided for @arrangingDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Arranging places across 1 day} other{Arranging places across {days} days}}'**
  String arrangingDays(int days);

  /// No description provided for @arrangedDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Arranged places across 1 day} other{Arranged places across {days} days}}'**
  String arrangedDays(int days);

  /// No description provided for @placesYouPicked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place you picked} other{{count} places you picked}}'**
  String placesYouPicked(int count);

  /// No description provided for @unpricedNote.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place has no price, so it isn’t counted in {where}. Review it before you save the plan.} other{{count} places have no price, so they aren’t counted in {where}. Review them before you save the plan.}}'**
  String unpricedNote(int count, String where);

  /// No description provided for @unpricedWhereBudget.
  ///
  /// In en, this message translates to:
  /// **'your budget'**
  String get unpricedWhereBudget;

  /// No description provided for @unpricedWhereTotal.
  ///
  /// In en, this message translates to:
  /// **'your total'**
  String get unpricedWhereTotal;

  /// No description provided for @dayCityLine.
  ///
  /// In en, this message translates to:
  /// **'{city} · {detail}'**
  String dayCityLine(String city, String detail);

  /// No description provided for @resultsFor.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result for “{query}”} other{{count} results for “{query}”}}'**
  String resultsFor(int count, String query);

  /// No description provided for @editNoteDay.
  ///
  /// In en, this message translates to:
  /// **'Changes only affect days that haven’t happened yet. The AI will update Day {day} and keep what you already visited.'**
  String editNoteDay(int day);

  /// No description provided for @editNoteDays.
  ///
  /// In en, this message translates to:
  /// **'Changes only affect days that haven’t happened yet. The AI will update Days {from}–{to} and keep what you already visited.'**
  String editNoteDays(int from, int to);

  /// No description provided for @myDiscoveriesBody.
  ///
  /// In en, this message translates to:
  /// **'Photos you took with Scan that aren’t part of a trip · {photos}'**
  String myDiscoveriesBody(String photos);

  /// No description provided for @photosCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}'**
  String photosCount(int count);

  /// No description provided for @photosAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Photo added to Day {day} memories} other{{count} photos added to Day {day} memories}}'**
  String photosAdded(int count, int day);

  /// No description provided for @waysCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 way to get there} other{{n} ways to get there}}'**
  String waysCount(int n);

  /// No description provided for @stopsCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 stop} other{{n} stops}}'**
  String stopsCount(int n);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{h} h'**
  String durationHours(int h);

  /// No description provided for @durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String durationHoursMinutes(int h, int m);

  /// No description provided for @kilometers.
  ///
  /// In en, this message translates to:
  /// **'{value} km'**
  String kilometers(String value);

  /// No description provided for @metersValue.
  ///
  /// In en, this message translates to:
  /// **'{m} m'**
  String metersValue(int m);

  /// No description provided for @stopsList.
  ///
  /// In en, this message translates to:
  /// **'Stops: {stops}'**
  String stopsList(String stops);

  /// No description provided for @colorRed.
  ///
  /// In en, this message translates to:
  /// **'red'**
  String get colorRed;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'yellow'**
  String get colorYellow;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'green'**
  String get colorGreen;

  /// No description provided for @changesCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{no changes} =1{1 change} other{{n} changes}}'**
  String changesCount(int n);

  /// No description provided for @hotelsFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hotel found} other{{count} hotels found}}'**
  String hotelsFound(int count);

  /// No description provided for @sharmShort.
  ///
  /// In en, this message translates to:
  /// **'Sharm'**
  String get sharmShort;

  /// No description provided for @showHotels.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show 1 hotel} other{Show {count} hotels}}'**
  String showHotels(int count);

  /// No description provided for @reviewsTotal.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{total} reviews}}'**
  String reviewsTotal(int count, String total);

  /// No description provided for @noReviewsBodyHotel.
  ///
  /// In en, this message translates to:
  /// **'Be the first to review this hotel.'**
  String get noReviewsBodyHotel;

  /// No description provided for @noReviewsBodyPlace.
  ///
  /// In en, this message translates to:
  /// **'Be the first to review this place.'**
  String get noReviewsBodyPlace;

  /// No description provided for @rateStars.
  ///
  /// In en, this message translates to:
  /// **'{stars, plural, =1{Rate 1 star} other{Rate {stars} stars}}'**
  String rateStars(int stars);

  /// No description provided for @reviewVisibilityNoteHotel.
  ///
  /// In en, this message translates to:
  /// **'Your review shows with your name and country on this hotel and in Profile › My Reviews.'**
  String get reviewVisibilityNoteHotel;

  /// No description provided for @reviewVisibilityNotePlace.
  ///
  /// In en, this message translates to:
  /// **'Your review shows with your name and country on this place and in Profile › My Reviews.'**
  String get reviewVisibilityNotePlace;

  /// No description provided for @reviewDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day ago} other{{days} days ago}}'**
  String reviewDaysAgo(int days);

  /// No description provided for @discoveriesSummary.
  ///
  /// In en, this message translates to:
  /// **'Photos you scanned at places that aren’t in any of your trips. {photos} · {places}'**
  String discoveriesSummary(String photos, String places);

  /// No description provided for @weekdayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdaySat;

  /// No description provided for @weekdaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdaySun;

  /// No description provided for @monthJan.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get monthJan;

  /// No description provided for @monthFeb.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get monthFeb;

  /// No description provided for @monthMar.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get monthMar;

  /// No description provided for @monthApr.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get monthApr;

  /// No description provided for @monthMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get monthMay;

  /// No description provided for @monthJun.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get monthJun;

  /// No description provided for @monthJul.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get monthJul;

  /// No description provided for @monthAug.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get monthAug;

  /// No description provided for @monthSep.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get monthSep;

  /// No description provided for @monthOct.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get monthOct;

  /// No description provided for @monthNov.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get monthNov;

  /// No description provided for @monthDec.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get monthDec;

  /// No description provided for @dateFull.
  ///
  /// In en, this message translates to:
  /// **'{weekday}, {day} {month} {year}'**
  String dateFull(String weekday, int day, String month, int year);

  /// No description provided for @dateWeekdayDayMonth.
  ///
  /// In en, this message translates to:
  /// **'{weekday} {day} {month}'**
  String dateWeekdayDayMonth(String weekday, int day, String month);

  /// No description provided for @timeAm.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get timeAm;

  /// No description provided for @timePm.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get timePm;

  /// No description provided for @compactThousands.
  ///
  /// In en, this message translates to:
  /// **'{value}k'**
  String compactThousands(String value);

  /// No description provided for @egpAmount.
  ///
  /// In en, this message translates to:
  /// **'EGP {amount}'**
  String egpAmount(String amount);

  /// No description provided for @shortHours.
  ///
  /// In en, this message translates to:
  /// **'{h}h'**
  String shortHours(int h);

  /// No description provided for @shortMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String shortMinutes(int m);

  /// No description provided for @shortHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String shortHoursMinutes(int h, int m);

  /// No description provided for @routeArrow.
  ///
  /// In en, this message translates to:
  /// **'→'**
  String get routeArrow;

  /// No description provided for @deleteConfirmWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteConfirmWord;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
