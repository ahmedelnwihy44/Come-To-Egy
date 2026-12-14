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
  static const String authSubtitle = 'Create an account or log in to explore Egypt';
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
  static String otpSentTo(int length) => 'Enter the $length-digit code we sent to ';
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
  static const String passwordUpdated = 'Password updated. Log in with your new password.';

  // Validation
  static const String errorRequired = 'This field is required';
  static const String errorEmailRequired = 'Email is required';
  static const String errorEmailInvalid = 'Enter a valid email, like name@example.com';
  static const String errorEmailOrPhoneInvalid = 'Enter a valid email or phone number';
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
  static const String errorWrongPassword = 'Incorrect password. Please try again.';
  static const String errorUserNotFound = 'No account found with this email.';
  static const String errorEmailTaken = 'An account with this email already exists.';
  static const String errorInvalidOtp = 'That code isn’t right. Check it and try again.';
  static const String errorOtpExpired = 'This code has expired. Request a new one.';
  static const String errorAccountNotFound =
      'We couldn’t find an account with this email or phone.';
  static const String errorNetwork = 'You’re offline';
  static const String errorNetworkBody =
      'Connect to Wi-Fi or mobile data and try again.';
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String tryAgain = 'Try again';

  // Main (placeholder until Home is built)
  static const String mainPlaceholder = 'Main';
}
