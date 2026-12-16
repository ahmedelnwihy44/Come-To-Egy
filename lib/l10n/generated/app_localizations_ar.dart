// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get brandPart1 => 'ComeTo';

  @override
  String get brandPart2 => 'Egy';

  @override
  String get tagline => 'رفيقك الذكي للسفر في مصر';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get back => 'رجوع';

  @override
  String get exploreNow => 'استكشف الآن';

  @override
  String get onboarding1Title => 'اكتشف مصر كما لم تكتشفها من قبل';

  @override
  String get onboarding1Body =>
      'استكشف 7,000 سنة من التاريخ، من أهرامات الجيزة إلى معابد الأقصر، كله في تطبيق واحد.';

  @override
  String get onboarding2Title => 'خطط رحلتك بالذكاء الاصطناعي';

  @override
  String get onboarding2Body =>
      'قل لنا ميزانيتك وعدد الأيام واهتماماتك، وسنبني لك خطة يومًا بيوم ونتابع كل جنيه تصرفه.';

  @override
  String get onboarding3Title => 'وجّه، صوّر، اكتشف';

  @override
  String get onboarding3Body =>
      'وجّه الكاميرا لأي معلم لتعرف اسمه وتاريخه وتقييمه في ثوانٍ.';

  @override
  String get onboarding4Title => 'أقم، قيّم، وشارك';

  @override
  String get onboarding4Body =>
      'احجز فنادق موثوقة، واقرأ تقييمات حقيقية من المسافرين، وشارك صورك وتقييماتك.';

  @override
  String get interestsTitle => 'إيه اللي بيهمك؟';

  @override
  String get interestsSubtitle =>
      'اختر 3 على الأقل لنقترح عليك أماكن ورحلات ستحبها.';

  @override
  String get continueLabel => 'متابعة';

  @override
  String continueSelected(int count) {
    return 'متابعة · تم اختيار $count';
  }

  @override
  String get interestsEmptyTitle => 'لا توجد اهتمامات بعد';

  @override
  String get interestsEmptyBody => 'لم نجد أي تصنيفات حاليًا. حاول مرة أخرى.';

  @override
  String get authTitle => 'ابدأ الآن';

  @override
  String get authSubtitle => 'أنشئ حسابًا أو سجّل الدخول لتستكشف مصر';

  @override
  String get logIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get passwordNewHint => '8 أحرف على الأقل';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get fullNameHint => 'اسمك الكامل';

  @override
  String get nationality => 'الجنسية';

  @override
  String get nationalityHint => 'اختر جنسيتك';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get phoneHint => '1512 3456789';

  @override
  String get rememberMe => 'تذكرني';

  @override
  String get forgotPasswordLink => 'نسيت كلمة المرور؟';

  @override
  String get orLoginWith => 'أو سجّل الدخول باستخدام';

  @override
  String get socialComingSoon => 'تسجيل الدخول بالحسابات الاجتماعية قريبًا.';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get selectCountry => 'اختر البلد';

  @override
  String get google => 'Google';

  @override
  String get facebook => 'Facebook';

  @override
  String get apple => 'Apple';

  @override
  String get forgotPasswordTitle => 'نسيت كلمة المرور';

  @override
  String get forgotPasswordHeading => 'نسيت كلمة المرور؟';

  @override
  String get forgotPasswordBody =>
      'أدخل البريد الإلكتروني أو رقم الهاتف المرتبط بحسابك وسنرسل لك كود لإعادة التعيين.';

  @override
  String get emailOrPhone => 'البريد الإلكتروني أو الهاتف';

  @override
  String get emailOrPhoneHint => 'name@example.com أو ‎+20…';

  @override
  String get sendCode => 'إرسال الكود';

  @override
  String get backToLogin => 'العودة لتسجيل الدخول';

  @override
  String get verificationTitle => 'التحقق';

  @override
  String get verifyHeading => 'تأكيد هويتك';

  @override
  String otpSentTo(int length) {
    return 'أدخل الكود المكوّن من $length أرقام اللي بعتناه على ';
  }

  @override
  String get didntGetCode => 'لم يصلك الكود؟ ';

  @override
  String resendIn(String time) {
    return 'إعادة الإرسال خلال $time';
  }

  @override
  String get resendCode => 'إعادة إرسال الكود';

  @override
  String get codeResent => 'أرسلنا لك كودًا جديدًا.';

  @override
  String get verify => 'تحقق';

  @override
  String get newPasswordTitle => 'كلمة المرور الجديدة';

  @override
  String get newPasswordHeading => 'عيّن كلمة مرور جديدة';

  @override
  String get newPasswordBody =>
      'استخدم 8 أحرف على الأقل تجمع بين الحروف والأرقام.';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get confirmNewPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get savePassword => 'حفظ كلمة المرور';

  @override
  String get passwordUpdated =>
      'تم تحديث كلمة المرور. سجّل الدخول بكلمة المرور الجديدة.';

  @override
  String get errorRequired => 'هذا الحقل مطلوب';

  @override
  String get errorEmailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get errorEmailInvalid =>
      'أدخل بريدًا إلكترونيًا صحيحًا، مثل name@example.com';

  @override
  String get errorEmailOrPhoneInvalid =>
      'أدخل بريدًا إلكترونيًا أو رقم هاتف صحيحًا';

  @override
  String get errorPasswordRequired => 'كلمة المرور مطلوبة';

  @override
  String get errorPasswordShort => 'استخدم 8 أحرف على الأقل';

  @override
  String get errorPasswordWeak => 'استخدم مزيجًا من الحروف والأرقام';

  @override
  String get errorPasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get errorNameRequired => 'الاسم الكامل مطلوب';

  @override
  String get errorNameShort => 'أدخل حرفين على الأقل';

  @override
  String get errorNationalityRequired => 'اختر جنسيتك';

  @override
  String get errorPhoneRequired => 'رقم الهاتف مطلوب';

  @override
  String get errorPhoneInvalid => 'أدخل رقم هاتف صحيحًا';

  @override
  String errorOtpIncomplete(int length) {
    return 'أدخل الأرقام الـ $length كلها';
  }

  @override
  String get errorWrongPassword => 'كلمة المرور غير صحيحة. حاول مرة أخرى.';

  @override
  String get errorUserNotFound => 'لا يوجد حساب بهذا البريد الإلكتروني.';

  @override
  String get errorEmailTaken => 'يوجد حساب بهذا البريد الإلكتروني بالفعل.';

  @override
  String get errorInvalidOtp => 'الكود غير صحيح. راجعه وحاول مرة أخرى.';

  @override
  String get errorOtpExpired => 'انتهت صلاحية الكود. اطلب كودًا جديدًا.';

  @override
  String get errorAccountNotFound =>
      'لم نجد حسابًا بهذا البريد الإلكتروني أو الهاتف.';

  @override
  String get errorNetwork => 'أنت غير متصل';

  @override
  String get errorNetworkBody =>
      'اتصل بالواي فاي أو بيانات الموبايل وحاول مرة أخرى.';

  @override
  String get errorGeneric => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get errorLoadTitle => 'تعذر تحميل هذه الصفحة';

  @override
  String get errorNotFoundTitle => 'المكان غير موجود';

  @override
  String get errorNotFoundBody =>
      'ربما تمت إزالة هذا المكان. ارجع واختر مكانًا آخر.';

  @override
  String get errorOpenLink => 'تعذر فتح الرابط. حاول مرة أخرى.';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSmartTrip => 'الرحلة الذكية';

  @override
  String get navScan => 'مسح';

  @override
  String get navHotels => 'الفنادق';

  @override
  String get navProfile => 'حسابي';

  @override
  String get tabComingSoonBody =>
      'هذا الجزء من التطبيق قادم في التحديث القادم.';

  @override
  String welcomeBack(String name) {
    return 'أهلًا بعودتك يا $name';
  }

  @override
  String get welcomeGuest => 'أهلًا بك في مصر';

  @override
  String get exploreEgypt => 'استكشف مصر';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get profile => 'حسابي';

  @override
  String get searchHint => 'ابحث عن معالم أو تصنيفات';

  @override
  String get filters => 'الفلاتر';

  @override
  String get topRatedTitle => 'الأعلى تقييمًا في مصر';

  @override
  String topRatedRank(int rank) {
    return 'الأعلى تقييمًا في مصر #$rank';
  }

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get categories => 'التصنيفات';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get mostSearched => 'الأكثر بحثًا';

  @override
  String searchesCount(String count) {
    return '· $count بحث';
  }

  @override
  String reviewsCount(String count) {
    return '($count تقييم)';
  }

  @override
  String countInBrackets(String count) {
    return '($count)';
  }

  @override
  String get dot => '·';

  @override
  String get save => 'حفظ';

  @override
  String get share => 'مشاركة';

  @override
  String get homeEmptyTitle => 'لا يوجد ما تستكشفه بعد';

  @override
  String get homeEmptyBody => 'لم نجد أي أماكن حاليًا. حاول مرة أخرى.';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String showingResultsFor(String query) {
    return 'نتائج البحث عن “$query”';
  }

  @override
  String showingPlaces(int count) {
    return 'عرض $count مكان';
  }

  @override
  String get landmarks => 'المعالم';

  @override
  String get searchPromptTitle => 'ابحث في مصر';

  @override
  String get searchPromptBody => 'اكتب اسم معلم أو مدينة أو تصنيف، مثل “معبد”.';

  @override
  String get searchEmptyTitle => 'لا توجد نتائج';

  @override
  String searchEmptyBody(String query) {
    return 'لم نجد أي شيء عن “$query”. راجع الكتابة أو جرّب كلمة أخرى.';
  }

  @override
  String get filterEmptyBody =>
      'لا توجد أماكن تطابق هذه الفلاتر. جرّب إزالة بعضها.';

  @override
  String get close => 'إغلاق';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get sortRecommended => 'المقترح';

  @override
  String get sortTopRated => 'الأعلى تقييمًا';

  @override
  String get sortNearest => 'الأقرب لي';

  @override
  String get sortMostSearched => 'الأكثر بحثًا';

  @override
  String get category => 'التصنيف';

  @override
  String get all => 'الكل';

  @override
  String get rating => 'التقييم';

  @override
  String get ratingAny => 'أي تقييم';

  @override
  String ratingAtLeast(String value) {
    return '$value+';
  }

  @override
  String get city => 'المدينة';

  @override
  String get goodToKnow => 'معلومات مفيدة';

  @override
  String get featureOpenNow => 'مفتوح الآن';

  @override
  String get featureFreeEntry => 'دخول مجاني';

  @override
  String get featureFamilyFriendly => 'مناسب للعائلات';

  @override
  String get featureWheelchair => 'مناسب للكراسي المتحركة';

  @override
  String get allCategories => 'كل التصنيفات';

  @override
  String allCategoriesIntro(int count) {
    return '$count تصنيفات لتستكشفها في مصر. اختر واحدًا لترى معالمه.';
  }

  @override
  String get categoryEmptyTitle => 'لا توجد أماكن هنا بعد';

  @override
  String get categoryEmptyBody => 'جرّب مدينة أخرى أو ارجع قريبًا.';

  @override
  String get overview => 'نظرة عامة';

  @override
  String get readMore => 'اقرأ المزيد';

  @override
  String get readLess => 'عرض أقل';

  @override
  String get timeline => 'الخط الزمني';

  @override
  String get relatedPlaces => 'أماكن مرتبطة';

  @override
  String get bookTickets => 'احجز التذاكر';

  @override
  String get ticketsUnavailable => 'التذاكر غير متاحة';

  @override
  String get ticketsUnavailableNote =>
      'لا توجد تذاكر لهذا المكان على egymonuments.com حاليًا';

  @override
  String get openInMaps => 'افتح في خرائط جوجل';

  @override
  String get markAllAsRead => 'تحديد الكل كمقروء';

  @override
  String get today => 'اليوم';

  @override
  String get earlier => 'سابقًا';

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int n) {
    return '$n د';
  }

  @override
  String hoursAgo(int n) {
    return '$n س';
  }

  @override
  String get yesterday => 'أمس';

  @override
  String daysAgo(int n) {
    return '$n أيام';
  }

  @override
  String get notificationsEmptyTitle => 'لا توجد إشعارات بعد';

  @override
  String get notificationsEmptyBody =>
      'تحديثات الرحلات والحجوزات والنصائح هتظهر هنا.';

  @override
  String get smartTrip => 'الرحلة الذكية';

  @override
  String get myTrips => 'رحلاتي';

  @override
  String get activeTrip => 'الرحلة النشطة';

  @override
  String dayOfDays(int day, int days) {
    return 'اليوم $day من $days';
  }

  @override
  String placesVisited(int visited, int total) {
    return 'زرت $visited من $total مكان';
  }

  @override
  String get budget => 'الميزانية';

  @override
  String get spent => 'المصروف';

  @override
  String get fund => 'الرصيد الاحتياطي';

  @override
  String get openBudgetValue => 'مفتوحة';

  @override
  String get openTrip => 'فتح الرحلة';

  @override
  String get planNewTrip => 'خطط لرحلة جديدة';

  @override
  String get otherTrips => 'رحلات أخرى';

  @override
  String get tripUpcoming => 'قادمة';

  @override
  String get tripCompleted => 'مكتملة';

  @override
  String get tripNotActive => 'غير نشطة';

  @override
  String get oneActiveTripNote =>
      'يمكن تفعيل رحلة واحدة فقط في نفس الوقت. تفعيل رحلة أخرى يوقف هذه الرحلة مؤقتًا.';

  @override
  String get memories => 'الذكريات';

  @override
  String get memoriesSubtitle => 'صور الرحلات واكتشافاتي';

  @override
  String ticketLabel(String category) {
    return 'تذكرة $category';
  }

  @override
  String get tripsEmptyTitle => 'لا توجد رحلات بعد';

  @override
  String get tripsEmptyBody =>
      'قل لنا عدد الأيام واهتماماتك وميزانيتك، والذكاء الاصطناعي هيخطط رحلتك يومًا بيوم.';

  @override
  String get newTrip => 'رحلة جديدة';

  @override
  String wizardStep(int step, int total, String name) {
    return 'الخطوة $step من $total · $name';
  }

  @override
  String get stepTripDetails => 'تفاصيل الرحلة';

  @override
  String get stepInterests => 'الاهتمامات';

  @override
  String get stepPickPlaces => 'اختر الأماكن';

  @override
  String get stepBudget => 'الميزانية';

  @override
  String get planYourTrip => 'خطط لرحلتك';

  @override
  String get planYourTripBody =>
      'قل لنا الأساسيات وسيبني الذكاء الاصطناعي خطة يومًا بيوم لك.';

  @override
  String get tripName => 'اسم الرحلة';

  @override
  String get tripNameHint => 'مثال: أبرز معالم القاهرة والأقصر';

  @override
  String get tripNameError => 'اكتب اسمًا لرحلتك';

  @override
  String get startDate => 'تاريخ البداية';

  @override
  String get numberOfDays => 'عدد الأيام';

  @override
  String get fewerDays => 'أيام أقل';

  @override
  String get moreDays => 'أيام أكثر';

  @override
  String get egyptian => 'مصري';

  @override
  String get foreign => 'أجنبي';

  @override
  String get ticketCategory => 'فئة التذكرة';

  @override
  String get ticketCategoryBody =>
      'اختر الفئة المناسبة لك لنحسب أسعار التذاكر الصحيحة.';

  @override
  String get ticketTourist => 'سائح';

  @override
  String get ticketTouristBody => 'الأسعار العادية للزوار الأجانب';

  @override
  String get ticketForeignStudent => 'طالب أجنبي';

  @override
  String get ticketForeignStudentBody => 'أسعار مخفضة بكارنيه طالب دولي';

  @override
  String get ticketEgyptianAdult => 'مصري بالغ';

  @override
  String get ticketEgyptianAdultBody => 'أسعار المصريين ببطاقة الرقم القومي';

  @override
  String get ticketEgyptianStudent => 'طالب مصري';

  @override
  String get ticketEgyptianStudentBody => 'أسعار مخفضة بكارنيه طالب مصري';

  @override
  String get whatToSee => 'عايز تشوف إيه؟';

  @override
  String get whatToSeeBody =>
      'اختر الطريقة اللي يختار بيها الذكاء الاصطناعي الأماكن لك.';

  @override
  String get specificPlaces => 'أماكن محددة';

  @override
  String get specificPlacesBody => 'اختر المعالم بالاسم';

  @override
  String get categoriesBody => 'اختر أنواع الأماكن اللي تحبها';

  @override
  String get noPreference => 'بدون تفضيل';

  @override
  String get noPreferenceBody => 'اترك الذكاء الاصطناعي يختار أفضل الأماكن لك';

  @override
  String selectedCount(int count) {
    return 'تم اختيار $count';
  }

  @override
  String get searchPlaces => 'ابحث عن أماكن';

  @override
  String get searchPlacesHint => 'ابحث عن المعالم بالاسم';

  @override
  String get removePlace => 'إزالة المكان';

  @override
  String get addPlace => 'إضافة المكان';

  @override
  String get noPlacesFound => 'لم نجد معالم. جرّب اسمًا آخر.';

  @override
  String get searchFailed => 'تعذر البحث حاليًا.';

  @override
  String get noBudgetStepNote =>
      'مفيش خطوة ميزانية هنا. التكلفة بتتحسب من الأماكن اللي اخترتها، ولو الإجمالي عالي تقدر تستبدل أو تحذف أماكن من الخطة.';

  @override
  String get generateMyPlan => 'أنشئ خطتي';

  @override
  String get setYourBudget => 'حدد ميزانيتك';

  @override
  String get setYourBudgetBody =>
      'اختياري. أدخلها بعملتك وسنحوّلها للجنيه المصري.';

  @override
  String get setABudget => 'حدد ميزانية';

  @override
  String get setABudgetBody => 'الذكاء الاصطناعي يلتزم بها في الخطة';

  @override
  String get openBudget => 'ميزانية مفتوحة';

  @override
  String get openBudgetBody =>
      'بدون حد. الأماكن لا تُفلتر بالسعر، والأسعار المتوقعة في الخطة تصبح أساس المقارنة.';

  @override
  String get currency => 'العملة';

  @override
  String get budgetAmount => 'مبلغ الميزانية';

  @override
  String get inEgyptianPounds => 'بالجنيه المصري';

  @override
  String exchangeRate(String code, String rate) {
    return '1 $code = $rate ج.م';
  }

  @override
  String perDay(String amount) {
    return '$amount / يوم';
  }

  @override
  String rateUpdated(String when) {
    return 'تم تحديث السعر $when';
  }

  @override
  String todayAt(String time) {
    return 'اليوم، $time';
  }

  @override
  String get ratesError => 'تعذر تحميل سعر الصرف اليوم.';

  @override
  String get budgetTrackerNote =>
      'متابعة الميزانية تعمل في الحالتين: تقارن ما دفعته فعلًا بالسعر المتوقع لكل مكان.';

  @override
  String get buildingTrip => 'جاري بناء رحلتك…';

  @override
  String buildingTripBody(String ticket) {
    return 'الذكاء الاصطناعي يختار الأماكن ويراجع أسعار تذاكر $ticket اليوم.';
  }

  @override
  String pickingPlacesFor(String interests) {
    return 'جاري اختيار أماكن لـ $interests';
  }

  @override
  String pickedPlacesFor(int count, String interests) {
    return 'تم اختيار $count مكان لـ $interests';
  }

  @override
  String get pickingBestPlaces => 'جاري اختيار أفضل الأماكن لك';

  @override
  String pickedBestPlaces(int count) {
    return 'تم اختيار $count مكان لك';
  }

  @override
  String get findingPrices => 'جاري البحث عن أسعار التذاكر اليوم';

  @override
  String foundPrices(int priced, int total) {
    return 'تم العثور على أسعار $priced من $total مكان';
  }

  @override
  String get checkingBudget => 'جاري مراجعة الخطة مقابل ميزانيتك';

  @override
  String get checkedBudget => 'تمت مراجعة الخطة مقابل ميزانيتك';

  @override
  String get addingUpCost => 'جاري حساب التكلفة المتوقعة';

  @override
  String get addedUpCost => 'تم حساب التكلفة المتوقعة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get generateErrorTitle => 'تعذر بناء رحلتك';

  @override
  String get yourPlan => 'خطتك';

  @override
  String get moreOptions => 'خيارات أكثر';

  @override
  String get withinBudget => 'ضمن الميزانية';

  @override
  String get overBudget => 'فوق الميزانية';

  @override
  String get noBudget => 'بدون ميزانية';

  @override
  String get openBudgetBadge => 'ميزانية مفتوحة';

  @override
  String get expectedCost => 'التكلفة المتوقعة';

  @override
  String get totalCostOfPlaces => 'إجمالي تكلفة أماكنك';

  @override
  String leftInBudget(String amount) {
    return 'متبقي $amount في ميزانيتك';
  }

  @override
  String overYourBudget(String amount) {
    return 'أكثر من ميزانيتك بـ $amount';
  }

  @override
  String get lowerTheCost => 'قلّل التكلفة';

  @override
  String get lowerTheCostBody =>
      'استبدل مكانًا غاليًا باقتراح أرخص من الذكاء الاصطناعي، أو احذف مكانًا لا تحتاجه.';

  @override
  String get happyWithTotal => 'راضي عن الإجمالي ده؟';

  @override
  String get happyWithTotalBody =>
      'لو كتير، استبدل مكانًا غاليًا أو احذف واحدًا لتقليل الإجمالي.';

  @override
  String get replaceAPlace => 'استبدال مكان';

  @override
  String get removeAPlace => 'حذف مكان';

  @override
  String dayTab(int day) {
    return 'اليوم $day';
  }

  @override
  String dayTitle(int day, String date) {
    return 'اليوم $day · $date';
  }

  @override
  String get dayTotal => 'إجمالي اليوم';

  @override
  String get noPlacesThisDay => 'لا توجد أماكن في هذا اليوم بعد.';

  @override
  String get expected => 'المتوقع';

  @override
  String get unavailable => 'غير متاح';

  @override
  String get notInBudget => 'خارج الميزانية';

  @override
  String get unavailableBody =>
      'لم نجد سعرًا لهذا المكان، لذلك لا يُحسب في ميزانيتك. أضفه بنفسك لو تعرفه.';

  @override
  String get enterPriceManually => 'أدخل السعر يدويًا';

  @override
  String get amount => 'المبلغ';

  @override
  String get egpCode => 'ج.م';

  @override
  String get replace => 'استبدال';

  @override
  String get remove => 'حذف';

  @override
  String mostExpensivePlace(String name) {
    return '$name هو أغلى مكان في خطتك';
  }

  @override
  String get savePlan => 'حفظ الخطة';

  @override
  String get savePlanAnyway => 'حفظ الخطة على أي حال';

  @override
  String get planSaved => 'تم حفظ الخطة';

  @override
  String planSavedBody(String name) {
    return '$name موجودة في رحلاتي.';
  }

  @override
  String placeRemoved(String name) {
    return 'تم حذف $name من خطتك';
  }

  @override
  String get undo => 'تراجع';

  @override
  String get savePlanError => 'تعذر حفظ خطتك. حاول مرة أخرى.';

  @override
  String replacePlaceTitle(String name) {
    return 'استبدال $name';
  }

  @override
  String replaceBodyPriced(String price, String partOfDay) {
    return 'تكلفته $price. اختر مكانًا أرخص يقترحه الذكاء الاصطناعي لنفس $partOfDay.';
  }

  @override
  String replaceBodyUnpriced(String partOfDay) {
    return 'اختر مكانًا آخر يقترحه الذكاء الاصطناعي لنفس $partOfDay.';
  }

  @override
  String get morning => 'الصباح';

  @override
  String get afternoon => 'بعد الظهر';

  @override
  String get evening => 'المساء';

  @override
  String get searchYourself => 'أو ابحث عن مكان بنفسك';

  @override
  String get searchAnyPlaceHint => 'ابحث عن أي مكان، مثل خان الخليلي';

  @override
  String get aiSuggestions => 'اقتراحات الذكاء الاصطناعي';

  @override
  String noResultsFor(String query) {
    return 'لم نجد أماكن عن “$query”';
  }

  @override
  String get noSuggestions => 'لم نجد أماكن أرخص. جرّب البحث عن مكان.';

  @override
  String get suggestionsError => 'تعذر تحميل الاقتراحات.';

  @override
  String saves(String amount) {
    return 'توفير $amount';
  }

  @override
  String costsMore(String amount) {
    return '$amount أكثر';
  }

  @override
  String newCostWithin(String amount) {
    return 'التكلفة المتوقعة الجديدة: $amount · ضمن ميزانيتك';
  }

  @override
  String newCostOver(String amount, String over) {
    return 'التكلفة المتوقعة الجديدة: $amount · لسه أكثر من ميزانيتك بـ $over';
  }

  @override
  String newTotal(String amount) {
    return 'الإجمالي الجديد: $amount';
  }

  @override
  String get editTrip => 'تعديل الرحلة';

  @override
  String get tripBudget => 'ميزانية الرحلة';

  @override
  String get onTrack => 'في المسار الصحيح';

  @override
  String get left => 'المتبقي';

  @override
  String get day => 'اليوم';

  @override
  String dayXofY(int day, int days) {
    return '$day من $days';
  }

  @override
  String get notStarted => '—';

  @override
  String get fundSavedBody => 'يُدّخر لما تدفع أقل، ويُستخدم في الأيام الجاية.';

  @override
  String get fundOverBody =>
      'دفعت أكثر من المخطط. ده المبلغ الإضافي اللي محتاجه.';

  @override
  String todayTab(int day) {
    return 'اليوم $day · النهارده';
  }

  @override
  String todayTitle(int day, String date) {
    return 'اليوم $day · النهارده، $date';
  }

  @override
  String visitedOfPlaces(int visited, int total) {
    return 'زرت $visited من $total أماكن';
  }

  @override
  String get planned => 'المخطط';

  @override
  String get paid => 'المدفوع';

  @override
  String get noAmount => '—';

  @override
  String expectedPrice(String price) {
    return 'المتوقع $price';
  }

  @override
  String get visited => 'تمت الزيارة';

  @override
  String get pending => 'في الانتظار';

  @override
  String get upcoming => 'قادم';

  @override
  String get enterAmount => 'أدخل المبلغ';

  @override
  String lockedUntil(String date) {
    return 'مقفول حتى $date';
  }

  @override
  String toFund(String amount) {
    return '+$amount للرصيد الاحتياطي';
  }

  @override
  String overPlan(String amount) {
    return '−$amount فوق الخطة';
  }

  @override
  String get noChange => 'بدون تغيير';

  @override
  String get editAmount => 'تعديل المبلغ';

  @override
  String get addMemoryPhoto => 'أضف صورة ذكرى';

  @override
  String get getDirections => 'الاتجاهات';

  @override
  String get markRule =>
      'تقدر تحدد أماكن النهارده والأيام اللي فاتت بس. اضغط على القلم لتعديل مبلغ أو التراجع عنه.';

  @override
  String get midnightRule =>
      'الأماكن اللي متحددهاش قبل نص الليل (بتوقيت القاهرة) هتتخطى أو تتنقل ليوم تاني، وهنسألك الأول.';

  @override
  String overPlanNote(String amount) {
    return 'أنت متجاوز خطتك بـ $amount. اصرف أقل شوية في الأيام الجاية، أو زوّد الميزانية من تعديل الرحلة.';
  }

  @override
  String lockedDayNote(String date) {
    return 'اليوم ده لسه مبدأش. تقدر تحدد الأماكن كمُزارة من $date.';
  }

  @override
  String get noPlacesLeft => 'لا توجد أماكن في هذا اليوم.';

  @override
  String get trackSaveError => 'تعذر الحفظ. حاول مرة أخرى.';

  @override
  String visitedOn(String when, String expected) {
    return 'تمت الزيارة $when · المتوقع $expected';
  }

  @override
  String get todayLower => 'النهارده';

  @override
  String get amountYouPaid => 'المبلغ اللي دفعته';

  @override
  String paidLessNote(String amount) {
    return 'دفعت أقل من المتوقع بـ $amount، فهتتحول $amount لرصيدك الاحتياطي.';
  }

  @override
  String paidMoreNote(String amount) {
    return 'دفعت أكثر من المتوقع بـ $amount، فهتتخصم $amount من رصيدك الاحتياطي.';
  }

  @override
  String get paidSameNote => 'دفعت السعر المتوقع، فرصيدك الاحتياطي مش هيتغير.';

  @override
  String get saveAmount => 'حفظ المبلغ';

  @override
  String get undoVisit => 'التراجع عن الزيارة';

  @override
  String get undoVisitNote => 'التراجع يمسح المبلغ ويرجّع المكان لغير مُزار.';

  @override
  String get midnightCairo => '12:00 ص · بتوقيت القاهرة';

  @override
  String dayIsOver(int day) {
    return 'اليوم $day خلص';
  }

  @override
  String didntVisit(String name, String expected) {
    return 'مزرتش $name (المتوقع $expected). نعمل فيه إيه؟';
  }

  @override
  String placeXofY(int index, int total) {
    return 'مكان $index من $total';
  }

  @override
  String get skipIt => 'تخطيه';

  @override
  String skipItBody(String expected, String newBudget) {
    return '$expected هتروح لرصيدك الاحتياطي للأيام الجاية، وإجمالي ميزانيتك هيبقى $newBudget.';
  }

  @override
  String skipItBodyOpen(String expected) {
    return '$expected هتروح لرصيدك الاحتياطي للأيام الجاية.';
  }

  @override
  String get moveToAnotherDay => 'نقله ليوم تاني';

  @override
  String moveBody(String budget) {
    return 'اختار له يوم، ميزانية اليوم ده هتزيد والإجمالي يفضل $budget.';
  }

  @override
  String get moveBodyOpen => 'اختار له يوم، ميزانية اليوم ده هتزيد.';

  @override
  String get confirm => 'تأكيد';

  @override
  String movePlaceTitle(String name) {
    return 'نقل $name';
  }

  @override
  String movePlaceBody(String expected) {
    return 'اختار اليوم اللي عايز تزوره فيه. التكلفة المتوقعة $expected.';
  }

  @override
  String get dayBudget => 'ميزانية اليوم';

  @override
  String totalStays(String budget) {
    return 'إجمالي ميزانيتك يفضل $budget.';
  }

  @override
  String moveToDay(int day) {
    return 'نقل لليوم $day';
  }

  @override
  String get editNoteNotStarted =>
      'رحلتك لسه مبدأتش، فتقدر تغيّر أي حاجة. الذكاء الاصطناعي هيحدّث الخطة على حسبها.';

  @override
  String get editNoteNoDaysLeft =>
      'التعديلات تأثر على الأيام الجاية بس. ضيف يوم والذكاء الاصطناعي هيخططه.';

  @override
  String get editNoteFinished => 'الرحلة دي خلصت، فممكن تغيّر اسمها بس.';

  @override
  String get startDateLocked => 'لا يمكن تغييره بعد بدء الرحلة';

  @override
  String budgetWas(String amount) {
    return 'كانت $amount';
  }

  @override
  String budgetWasConverted(String amount, String egp) {
    return 'كانت $amount ($egp)';
  }

  @override
  String get budgetWasOpen => 'كانت ميزانية مفتوحة';

  @override
  String get budgetOpenHint => 'ميزانية مفتوحة';

  @override
  String budgetRaiseNote(String change) {
    return '$change هتتضاف لرصيدك الاحتياطي وجاهزة لأي يوم.';
  }

  @override
  String budgetLowerNote(String change) {
    return '$change. اختار اليوم اللي هيقل.';
  }

  @override
  String budgetLowerFromFund(String change) {
    return '$change هتتخصم من الميزانية الزيادة في رصيدك الاحتياطي.';
  }

  @override
  String budgetBelowSpent(String spent) {
    return 'الميزانية مينفعش تقل عن اللي صرفته لحد دلوقتي ($spent).';
  }

  @override
  String budgetCutTooBig(String max) {
    return 'ده أكثر من تكلفة يوم جاي. تقدر تقلل الميزانية لحد $max.';
  }

  @override
  String get budgetOpenedNote =>
      'مع الميزانية المفتوحة الذكاء الاصطناعي بيخطط من غير حد، ورصيدك الاحتياطي بيفضل يتابع اللي وفرته.';

  @override
  String budgetSetNote(String egp) {
    return 'الذكاء الاصطناعي هيخلي الأيام اللي بيحدّثها في حدود $egp إجمالًا.';
  }

  @override
  String aboutEgp(String change, String egp) {
    return '$change (حوالي $egp)';
  }

  @override
  String get interests => 'الاهتمامات';

  @override
  String get change => 'تغيير';

  @override
  String get interestsSheetBody =>
      'الذكاء الاصطناعي بيستخدمها في الأيام اللي بيحدّثها.';

  @override
  String get done => 'تمام';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get tripUpdated => 'تم تحديث الرحلة';

  @override
  String get whichDayToReduce => 'نقلل أنهي يوم؟';

  @override
  String whichDayToReduceBody(String cut) {
    return 'قللت الميزانية بـ $cut. اختار يوم جاي والذكاء الاصطناعي هيعيد تخطيطه.';
  }

  @override
  String budgetFloorNote(String spent) {
    return 'صرفت $spent لحد دلوقتي، فالميزانية مينفعش تقل عن كده.';
  }

  @override
  String reduceDay(int day) {
    return 'تقليل اليوم $day';
  }

  @override
  String get myDiscoveries => 'اكتشافاتي';

  @override
  String get noPhotosYet => 'لا توجد صور بعد';

  @override
  String noPhotosYetStatus(String status) {
    return 'لا توجد صور بعد · $status';
  }

  @override
  String get tripMemories => 'ذكريات الرحلات';

  @override
  String get activeBadge => 'نشطة';

  @override
  String get memoriesNote =>
      'بعد ما تحدد مكان كمُزار، تقدر تضيف صور أو صورة تذكارية لذكريات الرحلة دي.';

  @override
  String get allDays => 'كل الأيام';

  @override
  String get add => 'إضافة';

  @override
  String get addPhotos => 'إضافة صور';

  @override
  String get scanTag => 'مسح';

  @override
  String get addPhotosTo => 'إضافة صور إلى…';

  @override
  String get addPhotosToBody => 'اختر المكان اللي الصور دي منه.';

  @override
  String get choosePhotos => 'اختيار صور';

  @override
  String get view => 'عرض';

  @override
  String get addPhotosError =>
      'تعذر إضافة صورك. تأكد من الاتصال وحاول مرة أخرى.';

  @override
  String photoXofY(int index, int total) {
    return 'الصورة $index من $total';
  }

  @override
  String memoryPhotoLabel(String place, int index) {
    return '$place، الصورة $index';
  }

  @override
  String get fromLabel => 'من';

  @override
  String get toLabel => 'إلى';

  @override
  String get myLocation => 'موقعي';

  @override
  String pointDay(String area, int day) {
    return '$area · اليوم $day';
  }

  @override
  String pointInCity(String name, String city) {
    return '$name · $city';
  }

  @override
  String get swapPoints => 'تبديل البداية والوجهة';

  @override
  String withinCity(String city) {
    return 'داخل $city · المواعيد بتتغير حسب الزحمة';
  }

  @override
  String betweenCities(String from, String to, int km) {
    return '$from ← $to · حوالي $km كم';
  }

  @override
  String get recommendedBadge => 'مقترح';

  @override
  String get modeMetro => 'المترو';

  @override
  String get modeRide => 'أوبر / كريم';

  @override
  String get modeTaxi => 'تاكسي';

  @override
  String get modeFlight => 'طيران';

  @override
  String get modeTrain => 'قطار';

  @override
  String get modeSleeper => 'قطار النوم';

  @override
  String lineLabel(int line) {
    return 'الخط $line';
  }

  @override
  String get rideOptionLine => 'يفتح تطبيق أوبر أو كريم';

  @override
  String get taxiOptionLine => 'تاكسي أبيض · اطلب العداد';

  @override
  String flightOptionLine(String airline, String from, String to) {
    return '$airline · $from ← $to';
  }

  @override
  String trainOptionLine(String hub, String city) {
    return '$hub ← $city';
  }

  @override
  String sleeperOptionLine(String city) {
    return 'ليلًا من $city · بسراير';
  }

  @override
  String durationMinutes(int n) {
    return '$n د';
  }

  @override
  String aboutHours(int h) {
    return 'حوالي $h س';
  }

  @override
  String metroRecommendedSlower(int n) {
    return 'ننصح بالمترو: أرخص طريقة وأبطأ من العربية بـ $n دقايق بس.';
  }

  @override
  String get metroRecommendedFaster =>
      'ننصح بالمترو: أرخص طريقة وسريع زي العربية.';

  @override
  String get rideRecommendedNoMetro =>
      'ننصح بأوبر / كريم: مفيش محطة مترو قريبة، وبتشوف السعر قبل ما تركب.';

  @override
  String rideRecommendedFaster(int n) {
    return 'ننصح بأوبر / كريم: أسرع من المترو بحوالي $n دقايق.';
  }

  @override
  String taxiRecommended(String city) {
    return 'التاكسي الأبيض أسهل طريقة للتنقل في $city. اطلب العداد قبل ما تتحرك.';
  }

  @override
  String get flightRecommended =>
      'ننصح بالطيران: القطار أرخص لكنه بياخد وقت أطول بكتير.';

  @override
  String get trainRecommended =>
      'ننصح بالقطار: مفيش رحلات طيران مباشرة بين المدينتين دول.';

  @override
  String get flightTimeOnly =>
      'وقت الطيران فقط. خلي حوالي ساعتين في المطار قبل الرحلة.';

  @override
  String get openInGoogleMaps => 'افتح في خرائط جوجل';

  @override
  String get locationOff => 'الموقع مقفول';

  @override
  String get locationOffHint => 'شغّله أو اختار نقطة بداية';

  @override
  String get turnOnLocation => 'تشغيل الموقع';

  @override
  String get turnOnLocationBody =>
      'محتاجين موقعك عشان نلاقي طرق للوصول. وتقدر كمان تختار نقطة البداية بنفسك.';

  @override
  String get chooseAStartPoint => 'اختر نقطة بداية';

  @override
  String get noWaysTitle => 'مفيش طرق متاحة';

  @override
  String get noWaysBody =>
      'ملقيناش مترو أو مشوار أو تاكسي أو قطر أو طيران للرحلة دي. جرّب نقطة بداية تانية، أو شوف المسار في خرائط جوجل.';

  @override
  String get changeStartPoint => 'تغيير نقطة البداية';

  @override
  String get offlineBody =>
      'اتصل بالواي فاي أو بيانات الموبايل عشان تشوف طرق الوصول.';

  @override
  String get routesErrorTitle => 'تعذر تحميل المسارات';

  @override
  String get routesErrorBody =>
      'خدمة الخرائط مش بترد دلوقتي. حاول تاني بعد شوية.';

  @override
  String get samePlaceNote =>
      'نقطة البداية والوجهة نفس المكان. غيّر واحدة منهم عشان تشوف طرق الوصول.';

  @override
  String get chooseStartPoint => 'اختر نقطة البداية';

  @override
  String get whereTo => 'رايح فين؟';

  @override
  String get searchStartPoint => 'ابحث عن نقطة البداية';

  @override
  String get searchAnyCity => 'ابحث عن أي مدينة';

  @override
  String get myHotel => 'فندقي';

  @override
  String get airportShortcut => 'المطار';

  @override
  String get savedShortcut => 'المحفوظة';

  @override
  String get useMyLocation => 'استخدم موقعي الحالي';

  @override
  String get searchDifferentCity => 'ابحث في مدينة أخرى';

  @override
  String get noPointsFound => 'لم نجد أماكن';

  @override
  String get noPointsFoundBody => 'جرّب اسمًا آخر، أو ابحث في مدينة أخرى.';

  @override
  String get noHotelYet => 'لا يوجد فندق محفوظ لهذه المدينة بعد.';

  @override
  String get yourRoute => 'مسارك';

  @override
  String walkToStation(String station) {
    return 'امشِ لمحطة $station';
  }

  @override
  String getOffAndWalk(String station) {
    return 'انزل في $station وامشِ';
  }

  @override
  String walkDetail(int minutes, String distance) {
    return '$minutes د · $distance';
  }

  @override
  String takeLine(int line, String towards) {
    return 'اركب الخط $line اتجاه $towards';
  }

  @override
  String changeAt(String station, int line) {
    return 'غيّر في $station للخط $line';
  }

  @override
  String changeDetail(String color, int line, int minutes) {
    return 'اتبع علامات الخط $line $color · $minutes د';
  }

  @override
  String get youHaveArrived => 'وصلت';

  @override
  String get metroTicketNote =>
      'اشتري تذكرة من شباك المحطة واحتفظ بيها، هتحتاجها للخروج.';

  @override
  String get metroWomenNote => 'العربيات اللي في نص القطر للسيدات فقط.';

  @override
  String get byCar => 'بالعربية · حسب الزحمة';

  @override
  String get bookYourRide => 'احجز مشوارك';

  @override
  String get openUber => 'افتح أوبر';

  @override
  String get openCareem => 'افتح كريم';

  @override
  String get openUberBody => 'يفتح تطبيق أوبر بوجهتك';

  @override
  String get openCareemBody => 'يفتح تطبيق كريم بوجهتك';

  @override
  String get rideFareNote =>
      'هتشوف السعر جوه أوبر أو كريم قبل ما تأكد المشوار.';

  @override
  String get showDriver => 'ورّي ده للسواق';

  @override
  String get howToTakeTaxi => 'إزاي تاخد تاكسي';

  @override
  String get taxiStep1 => 'وقّف تاكسي أبيض من الشارع.';

  @override
  String get taxiStep2 => 'ورّي السواق العنوان اللي فوق.';

  @override
  String get taxiStep3 => 'اطلب من السواق يشغّل العداد قبل ما تتحرك.';

  @override
  String get tripDetails => 'تفاصيل الرحلة';

  @override
  String get flightSubtitle => 'وقت الطيران · كذا رحلة في اليوم';

  @override
  String get trainSubtitle => 'قطارات نهارية · كذا قطر في اليوم';

  @override
  String get sleeperSubtitle => 'ليلي · بيتحرك بالليل';

  @override
  String get airlineLabel => 'شركة الطيران';

  @override
  String get ticketsLabel => 'التذاكر';

  @override
  String get cabinLabel => 'كابينة';

  @override
  String get thenLabel => 'بعدها';

  @override
  String get trainTickets => 'من شباك المحطة أو تطبيق السكة الحديد';

  @override
  String get sleeperCabin => 'كابينة خاصة بسراير وعشا وفطار';

  @override
  String onwardTaxi(String place, int minutes) {
    return 'تاكسي لـ $place، حوالي $minutes د';
  }

  @override
  String onwardRide(String place, int minutes) {
    return 'تاكسي أو أوبر/كريم لـ $place، حوالي $minutes د';
  }

  @override
  String get flightNote => 'خليك في المطار قبل رحلتك بحوالي ساعتين.';

  @override
  String get trainNote => 'خد الباسبور معاك، هتحتاجه عشان تشتري التذكرة.';

  @override
  String get sleeperNote => 'احجز قبلها بكام يوم، الكبائن بتخلص في الموسم.';

  @override
  String get scanTitle => 'امسح معلمًا';

  @override
  String get scanning => 'جاري المسح…';

  @override
  String get scanHint => 'وجّه الكاميرا لمعلم أو تمثال أو قطعة أثرية';

  @override
  String get galleryLabel => 'المعرض';

  @override
  String get recentLabel => 'الأخيرة';

  @override
  String get tapToScan => 'اضغط للمسح';

  @override
  String get closeScan => 'إغلاق المسح';

  @override
  String get flashOn => 'تشغيل الفلاش';

  @override
  String get flashOff => 'إيقاف الفلاش';

  @override
  String get identifyingTitle => 'جاري التعرف على المعلم…';

  @override
  String get identifyingBody => 'بنطابق صورتك مع آلاف المعالم والآثار المصرية';

  @override
  String get notRecognizedTitle => 'لم نتمكن من التعرف على هذا';

  @override
  String get notRecognizedBody =>
      'مفيش معلم مطابق للصورة دي. جرّب تاني بالنصايح دي:';

  @override
  String get scanTip1 => 'خلي المعلم أو التمثال كله جوه الإطار';

  @override
  String get scanTip2 => 'قرّب وابعد عن انعكاس الإزاز';

  @override
  String get scanTip3 => 'استخدم ضوء النهار، أو شغّل الفلاش في الأماكن المغلقة';

  @override
  String get searchByName => 'البحث بالاسم';

  @override
  String get cameraUnavailableTitle => 'الكاميرا غير متاحة';

  @override
  String get cameraUnavailableBody => 'تقدر تختار صورة لمعلم من المعرض.';

  @override
  String get cameraDeniedTitle => 'اسمح بالوصول للكاميرا';

  @override
  String get cameraDeniedBody =>
      'شغّل إذن الكاميرا لـ ComeToEgy من إعدادات الموبايل، أو اختار صورة من المعرض.';

  @override
  String get identifyOffline => 'أنت غير متصل. اتصل بالإنترنت وحاول مرة أخرى.';

  @override
  String get identifyFailed => 'تعذر التعرف على الصورة. حاول مرة أخرى.';

  @override
  String recognizedMatch(int percent) {
    return 'تم التعرف · تطابق $percent%';
  }

  @override
  String get inActiveTrip => 'ضمن رحلتك النشطة';

  @override
  String get inUpcomingTrip => 'في رحلتك القادمة';

  @override
  String get inPastTrip => 'في رحلة قمت بها';

  @override
  String tripStopLine(int day, String date, String stop) {
    return 'اليوم $day · $date · $stop';
  }

  @override
  String get keepWithTrip =>
      'احتفظ بالصورة اللي لسه ماسحها مع ذكريات الرحلة دي.';

  @override
  String get addToTripMemories => 'إضافة لذكريات الرحلة';

  @override
  String get saveToDiscoveriesInstead => 'الحفظ في اكتشافاتي بدلًا من ذلك';

  @override
  String get notInTrips => 'غير موجود في أي من رحلاتك';

  @override
  String get saveItToDiscoveries => 'احفظه في اكتشافاتي';

  @override
  String get personalCollection => 'مجموعتك الشخصية في حسابي';

  @override
  String get notInTripBody =>
      'المكان ده مش في رحلة حالية أو سابقة أو مخططة، فالصورة ممكن تتحفظ في اكتشافاتي.';

  @override
  String get saveToDiscoveries => 'الحفظ في اكتشافاتي';

  @override
  String get planTripWithPlace => 'خطط لرحلة بهذا المكان';

  @override
  String savedToDayMemories(int day) {
    return 'تم الحفظ في ذكريات اليوم $day';
  }

  @override
  String get savedToDiscoveries => 'تم الحفظ في اكتشافاتي';

  @override
  String photoAddedToTrip(String trip) {
    return 'تمت إضافة الصورة إلى $trip';
  }

  @override
  String get photoSavedToDiscoveries => 'تم حفظ الصورة في اكتشافاتي';

  @override
  String get addToTripSheetBody =>
      'المعلم ده جزء من رحلة حالية أو سابقة أو مخططة. نحفظ الصورة فين؟';

  @override
  String recognizedName(String name) {
    return 'تم التعرف · $name';
  }

  @override
  String tripOptionLine(String status, String stop, int day) {
    return '$status · $stop، اليوم $day';
  }

  @override
  String get activeTripLabel => 'الرحلة النشطة';

  @override
  String get upcomingTripLabel => 'رحلة قادمة';

  @override
  String get pastTripLabel => 'رحلة سابقة';

  @override
  String get discoveriesOptionLine => 'للصور اللي مش ضمن رحلة';

  @override
  String get saveToTripMemories => 'الحفظ في ذكريات الرحلة';

  @override
  String discoveriesSheetBody(String name) {
    return '$name مش ضمن أي من رحلاتك. هنحفظ الصورة في اكتشافاتي في حسابك.';
  }

  @override
  String get planTripOption => 'خطط لرحلة جديدة بهذا المكان';

  @override
  String get planNewTripLine => 'ابدأ رحلة ذكية واحفظ الصورة فيها';

  @override
  String get saveScanFailed => 'تعذر حفظ صورتك. حاول مرة أخرى.';

  @override
  String get scanAgain => 'امسح مرة أخرى';

  @override
  String get recentScans => 'عمليات المسح الأخيرة';

  @override
  String get filterSavedToTrips => 'محفوظة في الرحلات';

  @override
  String get filterDiscoveries => 'الاكتشافات';

  @override
  String get filterNotSaved => 'غير محفوظة';

  @override
  String get badgeSavedToTrip => 'محفوظة في رحلة';

  @override
  String get badgeInDiscoveries => 'في الاكتشافات';

  @override
  String get badgeNotSaved => 'غير محفوظة';

  @override
  String get recentScansNote =>
      'عمليات المسح تفضل هنا 30 يوم. الصور اللي حفظتها تفضل في ذكريات الرحلة أو اكتشافاتي.';

  @override
  String get clearRecentScans => 'مسح عمليات المسح الأخيرة';

  @override
  String get clearRecentTitle => 'مسح عمليات المسح الأخيرة؟';

  @override
  String get clearRecentBody =>
      'عمليات المسح هتتشال من القائمة دي. الصور اللي حفظتها تفضل في ذكريات الرحلة أو اكتشافاتي.';

  @override
  String get clear => 'مسح';

  @override
  String get clearRecentFailed => 'تعذر مسح عمليات المسح. حاول مرة أخرى.';

  @override
  String get noScansTitle => 'لا توجد عمليات مسح بعد';

  @override
  String get noScansBody =>
      'وجّه الكاميرا لمعلم أو تمثال أو قطعة أثرية لتعرف عنه.';

  @override
  String get noScansInFilter => 'لا توجد عمليات مسح هنا';

  @override
  String get noScansInFilterBody => 'جرّب فلترًا آخر.';

  @override
  String scanRowLine(String location, String when) {
    return '$location · $when';
  }

  @override
  String get findYourStay => 'اعثر على إقامتك';

  @override
  String get hotelsInEgypt => 'فنادق في مصر';

  @override
  String get hotelSearchHint => 'ابحث عن فنادق أو مدن أو مناطق';

  @override
  String get sortNearestCentre => 'الأقرب للمركز';

  @override
  String get sortMostReviewed => 'الأكثر تقييمًا';

  @override
  String get hotelClass => 'تصنيف الفندق';

  @override
  String starsLabel(int stars) {
    return '$stars نجوم';
  }

  @override
  String get guestRating => 'تقييم الضيوف';

  @override
  String ratingPlus(String rating) {
    return '$rating+';
  }

  @override
  String get amenities => 'المرافق';

  @override
  String get location => 'الموقع';

  @override
  String get amenityWifi => 'واي فاي مجاني';

  @override
  String get amenityPool => 'حمام سباحة';

  @override
  String get amenityRestaurant => 'مطعم';

  @override
  String get amenityAirportShuttle => 'توصيل من المطار';

  @override
  String get amenityParking => 'موقف سيارات';

  @override
  String get locationNileView => 'إطلالة على النيل';

  @override
  String get locationNearLandmarks => 'قريب من المعالم';

  @override
  String get locationBeachfront => 'على الشاطئ';

  @override
  String get locationCityCentre => 'وسط المدينة';

  @override
  String get noHotelsTitle => 'لم نجد فنادق';

  @override
  String get noHotelsBody => 'جرّب مدينة أخرى أو بحثًا آخر أو فلاتر أقل.';

  @override
  String get clearFilters => 'مسح الفلاتر';

  @override
  String get recentSearches => 'عمليات البحث الأخيرة';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get popularCities => 'مدن شائعة';

  @override
  String get recentlyViewed => 'شوهدت مؤخرًا';

  @override
  String removeRecentSearch(String query) {
    return 'إزالة $query';
  }

  @override
  String get noRecentSearches => 'الفنادق والأماكن اللي بتدور عليها بتظهر هنا.';

  @override
  String hotelClassBadge(int stars) {
    return 'فندق $stars نجوم';
  }

  @override
  String photosCounter(int index, int total) {
    return '$index / $total صورة';
  }

  @override
  String get aboutThisHotel => 'عن الفندق';

  @override
  String seeAllCount(int count) {
    return 'عرض الـ $count';
  }

  @override
  String get showLess => 'عرض أقل';

  @override
  String get nearbyLandmarks => 'معالم قريبة';

  @override
  String get ratingsAndReviews => 'التقييمات والمراجعات';

  @override
  String percent(int value) {
    return '$value%';
  }

  @override
  String get writeReview => 'اكتب تقييمًا';

  @override
  String get filterWithPhotos => 'بالصور';

  @override
  String get filterCouples => 'الأزواج';

  @override
  String get filterFamilies => 'العائلات';

  @override
  String helpfulCount(int count) {
    return 'مفيد ($count)';
  }

  @override
  String get markHelpful => 'تحديد كمفيد';

  @override
  String reviewMeta(String country, String travelType, String date) {
    return '$country · $travelType · $date';
  }

  @override
  String get yourReviewTag => 'تقييمك';

  @override
  String get noReviewsTitle => 'لا توجد تقييمات بعد';

  @override
  String get noReviewsInFilter => 'لا توجد تقييمات تطابق هذا الفلتر.';

  @override
  String get bookOnBooking => 'احجز على Booking.com';

  @override
  String get ratingExcellent => 'ممتاز';

  @override
  String get ratingVeryGood => 'جيد جدًا';

  @override
  String get ratingGood => 'جيد';

  @override
  String get ratingFair => 'مقبول';

  @override
  String get ratingPoor => 'ضعيف';

  @override
  String starsOutOfFive(int stars) {
    return '$stars من 5 نجوم';
  }

  @override
  String get travelSolo => 'بمفردك';

  @override
  String get travelCouple => 'زوجان';

  @override
  String get travelFamily => 'عائلة';

  @override
  String get travelFriends => 'أصدقاء';

  @override
  String get travelBusiness => 'عمل';

  @override
  String get howWasYourStay => 'كانت إقامتك عاملة إزاي؟';

  @override
  String get tapToRate => 'اضغط على نجمة للتقييم';

  @override
  String get rateTheDetails => 'قيّم التفاصيل';

  @override
  String get detailCleanliness => 'النظافة';

  @override
  String get detailLocation => 'الموقع';

  @override
  String get detailStaff => 'الموظفون';

  @override
  String get detailValue => 'القيمة مقابل السعر';

  @override
  String get youTravelledAs => 'سافرت كـ';

  @override
  String get reviewTitleLabel => 'العنوان';

  @override
  String get reviewTitleHint => 'لخّص إقامتك';

  @override
  String get yourReview => 'تقييمك';

  @override
  String get reviewTextHint => 'إيه اللي عجبك؟ وإيه اللي ممكن يتحسن؟';

  @override
  String get reviewTextHelper =>
      'قول للمسافرين التانيين إيه اللي عجبك وإيه اللي ممكن يتحسن.';

  @override
  String charCount(int used, int max) {
    return '$used / $max';
  }

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String photosLimitReached(int max) {
    return 'تقدر تضيف لحد $max صور.';
  }

  @override
  String get postReview => 'نشر التقييم';

  @override
  String get postReviewFailed => 'تعذر نشر تقييمك. حاول مرة أخرى.';

  @override
  String get thanksForReview => 'شكرًا على تقييمك!';

  @override
  String reviewIsLive(int stars, String name) {
    return 'تقييمك بـ $stars نجوم لـ $name منشور دلوقتي. المسافرين يقدروا يقروه ويشوفوا صورك.';
  }

  @override
  String get backToHotel => 'العودة للفندق';

  @override
  String get seeMyReviews => 'عرض تقييماتي';

  @override
  String get howWasYourVisit => 'كانت زيارتك عاملة إزاي؟';

  @override
  String get youVisitedAs => 'زرت المكان كـ';

  @override
  String get reviewTitleHintVisit => 'لخّص زيارتك';

  @override
  String get backToPlace => 'العودة للمكان';

  @override
  String whatVisitorsSay(String place) {
    return '$place · آراء الزوار';
  }

  @override
  String whatGuestsSay(String hotel) {
    return '$hotel · آراء النزلاء';
  }

  @override
  String get report => 'إبلاغ';

  @override
  String get reportReview => 'الإبلاغ عن التقييم';

  @override
  String get reportReviewBody =>
      'قولنا إيه المشكلة. فريقنا بيراجع كل بلاغ، وصاحب التقييم مش هيعرف مين اللي بلّغ.';

  @override
  String get reportPhoto => 'الإبلاغ عن الصورة';

  @override
  String get reportPhotoBody =>
      'ليه محتاجين نراجع الصورة دي؟ اللي نزّلها مش هيعرف مين اللي بلّغ.';

  @override
  String get reasonOffensive => 'مسيء أو فيه إهانة';

  @override
  String get reasonOffensiveBody => 'شتايم أو كراهية أو تحرش';

  @override
  String get reasonSpamReview => 'سبام أو تقييم مزيف';

  @override
  String get reasonSpamReviewBody => 'إعلانات أو لينكات أو تقييم مش حقيقي';

  @override
  String get reasonWrongPhoto => 'صورة غلط أو مش لايقة';

  @override
  String get reasonWrongPhotoBody => 'مش للمكان ده أو مش مناسبة للعرض';

  @override
  String get reasonNotThisPlace => 'مش للمكان ده';

  @override
  String get reasonNotThisPlaceBody => 'الصورة لمكان تاني';

  @override
  String get reasonInappropriate => 'مسيئة أو مش لايقة';

  @override
  String get reasonInappropriateBody => 'عُري أو عنف أو محتوى فيه كراهية';

  @override
  String get reasonSpamPhoto => 'سبام أو إعلان';

  @override
  String get reasonSpamPhotoBody => 'علامات مائية أو إعلانات أو أرقام تليفون';

  @override
  String get reasonOther => 'سبب تاني';

  @override
  String get reasonOtherBody => 'اكتبلنا في كلمتين';

  @override
  String get submitReport => 'إرسال البلاغ';

  @override
  String get reportFailed => 'تعذر إرسال البلاغ. حاول مرة أخرى.';

  @override
  String get thanksForReporting => 'شكرًا على البلاغ';

  @override
  String get reportSentBody =>
      'فريقنا هيراجعه خلال 24 ساعة ويشيله لو مخالف لقواعد المجتمع. هيوصلك إشعار لما نخلص.';

  @override
  String photoCounter(int index, int total) {
    return '$index / $total';
  }

  @override
  String visitorPhotoMeta(String country, String date, String title) {
    return '$country · $date · من تقييم «$title»';
  }

  @override
  String get visitorPhotoHint =>
      'الصورة فيها مشكلة؟ دوس على العلم علشان تبلّغ عنها.';

  @override
  String relatedPlacesIntro(String place) {
    return 'أماكن قريبة من $place وأماكن شبهها ممكن تعجبك.';
  }

  @override
  String get mostSearchedIntro =>
      'الأماكن الأكثر بحثًا من المسافرين على ComeToEgy.';

  @override
  String get periodWeek => 'هذا الأسبوع';

  @override
  String get periodMonth => 'هذا الشهر';

  @override
  String get periodAllTime => 'كل الأوقات';

  @override
  String rankLabel(int rank) {
    return 'رقم $rank';
  }

  @override
  String get noPlacesListBody => 'ارجع قريبًا لأماكن جديدة.';

  @override
  String get profileEditButton => 'تعديل الحساب';

  @override
  String get menuSaved => 'المحفوظات';

  @override
  String get menuMyReviews => 'تقييماتي';

  @override
  String get menuMyInterests => 'اهتماماتي';

  @override
  String get menuLanguage => 'اللغة';

  @override
  String get languageEnglish => 'EN';

  @override
  String get languageArabic => 'عربي';

  @override
  String get languageEnglishLabel => 'الإنجليزية';

  @override
  String get languageArabicLabel => 'العربية';

  @override
  String get menuChangePassword => 'تغيير كلمة المرور';

  @override
  String get menuPrivacy => 'الخصوصية';

  @override
  String get menuHelpCenter => 'مركز المساعدة';

  @override
  String get menuAbout => 'عن ComeToEgy';

  @override
  String get menuTerms => 'الشروط والسياسات';

  @override
  String get menuDeleteAccount => 'حذف الحساب';

  @override
  String get menuLogout => 'تسجيل الخروج';

  @override
  String get profileLoadFailed => 'تعذر تحميل حسابك';

  @override
  String get editProfileTitle => 'تعديل الحساب';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get phoneLabel => 'الهاتف';

  @override
  String get profilePhoneHint => 'أضف رقم هاتف';

  @override
  String get countryLabel => 'البلد';

  @override
  String get countryHint => 'اختر بلدك';

  @override
  String get dateOfBirthLabel => 'تاريخ الميلاد';

  @override
  String get dateOfBirthHint => 'يوم / شهر / سنة';

  @override
  String get profilePrivacyNote =>
      'اسمك وبلدك بيظهروا على التقييمات اللي بتكتبها. بريدك وتليفونك بيفضلوا خاصين.';

  @override
  String get profileSaved => 'تم تحديث الحساب';

  @override
  String get profileSaveFailed => 'تعذر حفظ حسابك. حاول مرة أخرى.';

  @override
  String get savedTitle => 'المحفوظات';

  @override
  String savedPlacesTab(int n) {
    return 'الأماكن ($n)';
  }

  @override
  String savedHotelsTab(int n) {
    return 'الفنادق ($n)';
  }

  @override
  String get removeFromSaved => 'إزالة من المحفوظات';

  @override
  String get removedFromSaved => 'تمت الإزالة من المحفوظات';

  @override
  String get savedPlacesEmptyTitle => 'لا توجد أماكن محفوظة بعد';

  @override
  String get savedPlacesEmptyBody =>
      'اضغط على القلب في أي معلم عشان تحفظه هنا.';

  @override
  String get savedHotelsEmptyTitle => 'لا توجد فنادق محفوظة بعد';

  @override
  String get savedHotelsEmptyBody =>
      'اضغط على القلب في أي فندق عشان تحفظه هنا.';

  @override
  String get myReviewsTitle => 'تقييماتي';

  @override
  String get statReviews => 'التقييمات';

  @override
  String get statPhotos => 'الصور';

  @override
  String get statHelpfulVotes => 'أصوات مفيدة';

  @override
  String get filterLandmarks => 'المعالم';

  @override
  String get filterHotels => 'الفنادق';

  @override
  String get tagHotel => 'فندق';

  @override
  String get tagLandmark => 'معلم';

  @override
  String foundHelpful(int n) {
    return '$n وجدوه مفيدًا';
  }

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get reviewOptions => 'خيارات التقييم';

  @override
  String openTarget(String name) {
    return 'فتح $name';
  }

  @override
  String get reviewDeleted => 'تم حذف التقييم';

  @override
  String get reviewDeleteFailed => 'تعذر حذف تقييمك. حاول مرة أخرى.';

  @override
  String get myReviewsEmptyTitle => 'لا توجد تقييمات بعد';

  @override
  String get myReviewsEmptyBody =>
      'التقييمات اللي بتكتبها للمعالم والفنادق بتظهر هنا.';

  @override
  String get myReviewsFilterEmpty => 'لا توجد تقييمات في هذا الفلتر.';

  @override
  String get myInterestsTitle => 'اهتماماتي';

  @override
  String get myInterestsIntro =>
      'اختار اللي بتحبه. بنستخدمه لاقتراح أماكن في الرئيسية وتخطيط رحلاتك الذكية.';

  @override
  String interestsSelectedNote(int n) {
    return 'تم اختيار $n · اقتراحات الرئيسية بتتحدث لما تحفظ';
  }

  @override
  String get interestsMinNote => 'اختر 3 اهتمامات على الأقل';

  @override
  String get saveInterests => 'حفظ الاهتمامات';

  @override
  String get interestsSaved => 'تم حفظ الاهتمامات';

  @override
  String get interestsSaveFailed => 'تعذر حفظ اهتماماتك. حاول مرة أخرى.';

  @override
  String get sortNewest => 'الأحدث';

  @override
  String get sortByPlace => 'حسب المكان';

  @override
  String get sortByCity => 'حسب المدينة';

  @override
  String discoveryMeta(String date, String city) {
    return '$date · $city';
  }

  @override
  String get scanNewPlace => 'امسح مكانًا جديدًا';

  @override
  String get discoveriesEmptyTitle => 'لا توجد اكتشافات بعد';

  @override
  String get discoveriesEmptyBody => 'امسح معلمًا خارج رحلاتك واحفظه هنا.';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get groupSmartTrip => 'الرحلة الذكية';

  @override
  String get groupCommunity => 'المجتمع';

  @override
  String get groupOther => 'أخرى';

  @override
  String get setTripReminders => 'تذكيرات الرحلة';

  @override
  String get setTripRemindersBody => 'المكان التالي ووقت البداية لكل يوم';

  @override
  String get setBudgetAlerts => 'تنبيهات الميزانية';

  @override
  String get setBudgetAlertsBody => 'لما تصرف أكثر من ميزانية اليوم';

  @override
  String get setMidnightSummary => 'ملخص اليوم عند منتصف الليل';

  @override
  String get setMidnightSummaryBody =>
      'يسأل عن الأماكن اللي متزارتش الساعة 12:00 ص';

  @override
  String get setReviewReplies => 'الردود على تقييماتي';

  @override
  String get setReviewRepliesBody => 'الأصوات المفيدة والتعليقات';

  @override
  String get setSavedPlaces => 'الأماكن المحفوظة';

  @override
  String get setSavedPlacesBody => 'صور وتقييمات جديدة على الأماكن اللي حفظتها';

  @override
  String get setHotelDeals => 'عروض الفنادق';

  @override
  String get setHotelDealsBody => 'انخفاض أسعار الفنادق اللي حفظتها';

  @override
  String get setEmailUpdates => 'تحديثات البريد';

  @override
  String get setEmailUpdatesBody => 'أخبار ونصائح عن السفر في مصر';

  @override
  String get settingSaveFailed => 'تعذر حفظ هذا الإعداد. حاول مرة أخرى.';

  @override
  String get changePasswordTitle => 'تغيير كلمة المرور';

  @override
  String get changePasswordIntro => 'استخدم 8 أحرف على الأقل فيها رقم ورمز.';

  @override
  String get currentPassword => 'كلمة المرور الحالية';

  @override
  String get currentPasswordHint => 'أدخل كلمة المرور الحالية';

  @override
  String get newPasswordHint => 'أدخل كلمة مرور جديدة';

  @override
  String get retypeNewPassword => 'أعد كتابة كلمة المرور الجديدة';

  @override
  String get ruleMinLength => '8 أحرف على الأقل';

  @override
  String get ruleNumber => 'تحتوي على رقم';

  @override
  String get ruleSymbol => 'تحتوي على رمز (! @ # …)';

  @override
  String get wrongCurrentPassword => 'كلمة المرور الحالية غير صحيحة';

  @override
  String get forgotCurrentPassword => 'نسيت كلمة المرور الحالية؟';

  @override
  String get updatePassword => 'تحديث كلمة المرور';

  @override
  String get passwordChanged => 'تم تحديث كلمة المرور';

  @override
  String get passwordChangeFailed => 'تعذر تحديث كلمة المرور. حاول مرة أخرى.';

  @override
  String get privacyTitle => 'الخصوصية';

  @override
  String get groupMyProfile => 'حسابي';

  @override
  String get groupDataPermissions => 'البيانات والأذونات';

  @override
  String get groupYourData => 'بياناتك';

  @override
  String get setShowName => 'إظهار اسمي في التقييمات';

  @override
  String get setShowNameBody => 'عند الإيقاف تظهر كـ “مسافر ComeToEgy”';

  @override
  String get setShowCountry => 'إظهار بلدي';

  @override
  String get setPublicPhotos => 'صور التقييمات عامة';

  @override
  String get setPublicPhotosBody =>
      'الآخرون يقدروا يشوفوا الصور اللي بتضيفها للتقييمات';

  @override
  String get setLocation => 'الوصول للموقع';

  @override
  String get setLocationBody => 'يُستخدم للتنقل والأماكن القريبة';

  @override
  String get setCamera => 'الوصول للكاميرا';

  @override
  String get setCameraBody => 'مطلوب للتعرف على المعالم';

  @override
  String get setScanHistory => 'الاحتفاظ بسجل المسح';

  @override
  String get setScanHistoryBody => 'يظهر في عمليات المسح الأخيرة';

  @override
  String get downloadMyData => 'تنزيل بياناتي';

  @override
  String get downloadMyDataBody => 'الرحلات والتقييمات والصور في ملف';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get helpCenterTitle => 'مركز المساعدة';

  @override
  String get helpSearchHint => 'ابحث في مقالات المساعدة';

  @override
  String get groupFaq => 'الأسئلة الشائعة';

  @override
  String get groupContact => 'تواصل معنا';

  @override
  String get groupAbout => 'عن التطبيق';

  @override
  String get emailSupport => 'الدعم بالبريد';

  @override
  String emailSupportBody(String email) {
    return '$email · الرد خلال 24 س';
  }

  @override
  String get touristHotline => 'الخط الساخن لشرطة السياحة';

  @override
  String touristHotlineBody(String number) {
    return '$number · مجاني، 24 ساعة';
  }

  @override
  String appVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get termsOfUse => 'شروط الاستخدام';

  @override
  String get noHelpResults => 'لا توجد إجابات تطابق بحثك.';

  @override
  String get deleteAccountTitle => 'حذف حسابك؟';

  @override
  String get deleteAccountBody =>
      'ده هيمسح رحلاتك وذكرياتك وأماكنك المحفوظة وتقييماتك نهائيًا، ومينفعش تتراجع.';

  @override
  String get typeDeleteToConfirm => 'اكتب حذف للتأكيد';

  @override
  String get deleteAccountButton => 'حذف الحساب';

  @override
  String get deleteAccountFailed => 'تعذر حذف حسابك. حاول مرة أخرى.';

  @override
  String get logoutTitle => 'تسجيل الخروج من ComeToEgy؟';

  @override
  String get logoutBody =>
      'رحلاتك وذكرياتك وتقييماتك هتفضل محفوظة. سجّل دخول في أي وقت وكمّل من مكان ما وقفت.';

  @override
  String get logoutButton => 'تسجيل الخروج';

  @override
  String get logoutFailed => 'تعذر تسجيل الخروج. حاول مرة أخرى.';

  @override
  String resultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا توجد نتائج',
    );
    return '$_temp0';
  }

  @override
  String matchesInCategory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة في هذا التصنيف',
      few: '$count نتائج في هذا التصنيف',
      two: 'نتيجتان في هذا التصنيف',
      one: 'نتيجة واحدة في هذا التصنيف',
    );
    return '$_temp0';
  }

  @override
  String showPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count مكان',
      few: 'عرض $count أماكن',
      two: 'عرض مكانين',
      one: 'عرض مكان واحد',
    );
    return '$_temp0';
  }

  @override
  String placesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكان',
      few: '$count أماكن',
      two: 'مكانان',
      one: 'مكان واحد',
    );
    return '$_temp0';
  }

  @override
  String memoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ذكرى',
      few: '$count ذكريات',
      two: 'ذكريان',
      one: 'ذكرى واحدة',
    );
    return '$_temp0';
  }

  @override
  String daysCount(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String placesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اختيار $count مكان',
      few: 'تم اختيار $count أماكن',
      two: 'تم اختيار مكانين',
      one: 'تم اختيار مكان واحد',
    );
    return '$_temp0';
  }

  @override
  String splitAcrossDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'مقسمة على $days يومًا',
      few: 'مقسمة على $days أيام',
      two: 'مقسمة على يومين',
      one: 'ليوم واحد',
    );
    return '$_temp0';
  }

  @override
  String checkingYourPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'جاري مراجعة أماكنك الـ $count',
      few: 'جاري مراجعة أماكنك الـ $count',
      two: 'جاري مراجعة مكانيك',
      one: 'جاري مراجعة مكانك',
    );
    return '$_temp0';
  }

  @override
  String checkedYourPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت مراجعة أماكنك الـ $count',
      few: 'تمت مراجعة أماكنك الـ $count',
      two: 'تمت مراجعة مكانيك',
      one: 'تمت مراجعة مكانك',
    );
    return '$_temp0';
  }

  @override
  String arrangingDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'جاري ترتيب الأماكن على $days يومًا',
      few: 'جاري ترتيب الأماكن على $days أيام',
      two: 'جاري ترتيب الأماكن على يومين',
      one: 'جاري ترتيب الأماكن على يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String arrangedDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'تم ترتيب الأماكن على $days يومًا',
      few: 'تم ترتيب الأماكن على $days أيام',
      two: 'تم ترتيب الأماكن على يومين',
      one: 'تم ترتيب الأماكن على يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String placesYouPicked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكان اخترته',
      few: '$count أماكن اخترتها',
      two: 'مكانان اخترتهما',
      one: 'مكان واحد اخترته',
    );
    return '$_temp0';
  }

  @override
  String unpricedNote(int count, String where) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count مكان بدون سعر، لذلك لا تُحسب في $where. راجعها قبل حفظ الخطة.',
      few:
          '$count أماكن بدون سعر، لذلك لا تُحسب في $where. راجعها قبل حفظ الخطة.',
      two: 'مكانان بدون سعر، لذلك لا يُحسبان في $where. راجعهما قبل حفظ الخطة.',
      one: 'مكان واحد بدون سعر، لذلك لا يُحسب في $where. راجعه قبل حفظ الخطة.',
    );
    return '$_temp0';
  }

  @override
  String get unpricedWhereBudget => 'ميزانيتك';

  @override
  String get unpricedWhereTotal => 'الإجمالي';

  @override
  String dayCityLine(String city, String detail) {
    return '$city · $detail';
  }

  @override
  String resultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة للبحث عن “$query”',
      few: '$count نتائج للبحث عن “$query”',
      two: 'نتيجتان للبحث عن “$query”',
      one: 'نتيجة واحدة للبحث عن “$query”',
    );
    return '$_temp0';
  }

  @override
  String editNoteDay(int day) {
    return 'التعديلات تأثر على الأيام الجاية بس. الذكاء الاصطناعي هيحدّث اليوم $day ويحتفظ باللي زرته.';
  }

  @override
  String editNoteDays(int from, int to) {
    return 'التعديلات تأثر على الأيام الجاية بس. الذكاء الاصطناعي هيحدّث الأيام $from–$to ويحتفظ باللي زرته.';
  }

  @override
  String myDiscoveriesBody(String photos) {
    return 'صور التقطتها بالمسح وليست ضمن رحلة · $photos';
  }

  @override
  String photosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة',
      few: '$count صور',
      two: 'صورتان',
      one: 'صورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String photosAdded(int count, int day) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $count صورة لذكريات اليوم $day',
      few: 'تمت إضافة $count صور لذكريات اليوم $day',
      two: 'تمت إضافة صورتين لذكريات اليوم $day',
      one: 'تمت إضافة الصورة لذكريات اليوم $day',
    );
    return '$_temp0';
  }

  @override
  String waysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n طريقة للوصول',
      few: '$n طرق للوصول',
      two: 'طريقتان للوصول',
      one: 'طريقة واحدة للوصول',
    );
    return '$_temp0';
  }

  @override
  String stopsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n محطة',
      few: '$n محطات',
      two: 'محطتان',
      one: 'محطة واحدة',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int h) {
    return '$h س';
  }

  @override
  String durationHoursMinutes(int h, int m) {
    return '$h س $m د';
  }

  @override
  String kilometers(String value) {
    return '$value كم';
  }

  @override
  String metersValue(int m) {
    return '$m م';
  }

  @override
  String stopsList(String stops) {
    return 'المحطات: $stops';
  }

  @override
  String get colorRed => 'الحمراء';

  @override
  String get colorYellow => 'الصفراء';

  @override
  String get colorGreen => 'الخضراء';

  @override
  String changesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تغيير',
      few: '$n تغييرات',
      two: 'تغييران',
      one: 'تغيير واحد',
      zero: 'بدون تغيير',
    );
    return '$_temp0';
  }

  @override
  String hotelsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم العثور على $count فندق',
      few: 'تم العثور على $count فنادق',
      two: 'تم العثور على فندقين',
      one: 'تم العثور على فندق واحد',
    );
    return '$_temp0';
  }

  @override
  String get sharmShort => 'شرم';

  @override
  String showHotels(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count فندق',
      few: 'عرض $count فنادق',
      two: 'عرض فندقين',
      one: 'عرض فندق واحد',
    );
    return '$_temp0';
  }

  @override
  String reviewsTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$total تقييم',
      few: '$total تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
    );
    return '$_temp0';
  }

  @override
  String get noReviewsBodyHotel => 'كن أول من يقيّم هذا الفندق.';

  @override
  String get noReviewsBodyPlace => 'كن أول من يقيّم هذا المكان.';

  @override
  String rateStars(int stars) {
    String _temp0 = intl.Intl.pluralLogic(
      stars,
      locale: localeName,
      other: 'تقييم بـ $stars نجمة',
      few: 'تقييم بـ $stars نجوم',
      two: 'تقييم بنجمتين',
      one: 'تقييم بنجمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get reviewVisibilityNoteHotel =>
      'تقييمك هيظهر باسمك وبلدك على الفندق ده وفي حسابي ‹ تقييماتي.';

  @override
  String get reviewVisibilityNotePlace =>
      'تقييمك هيظهر باسمك وبلدك على المكان ده وفي حسابي ‹ تقييماتي.';

  @override
  String reviewDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'منذ $days يومًا',
      few: 'منذ $days أيام',
      two: 'منذ يومين',
      one: 'منذ يوم',
    );
    return '$_temp0';
  }

  @override
  String discoveriesSummary(String photos, String places) {
    return 'صور مسحتها في أماكن مش ضمن أي من رحلاتك. $photos · $places';
  }

  @override
  String get weekdayMon => 'الاثنين';

  @override
  String get weekdayTue => 'الثلاثاء';

  @override
  String get weekdayWed => 'الأربعاء';

  @override
  String get weekdayThu => 'الخميس';

  @override
  String get weekdayFri => 'الجمعة';

  @override
  String get weekdaySat => 'السبت';

  @override
  String get weekdaySun => 'الأحد';

  @override
  String get monthJan => 'يناير';

  @override
  String get monthFeb => 'فبراير';

  @override
  String get monthMar => 'مارس';

  @override
  String get monthApr => 'أبريل';

  @override
  String get monthMay => 'مايو';

  @override
  String get monthJun => 'يونيو';

  @override
  String get monthJul => 'يوليو';

  @override
  String get monthAug => 'أغسطس';

  @override
  String get monthSep => 'سبتمبر';

  @override
  String get monthOct => 'أكتوبر';

  @override
  String get monthNov => 'نوفمبر';

  @override
  String get monthDec => 'ديسمبر';

  @override
  String dateFull(String weekday, int day, String month, int year) {
    return '$weekday، $day $month $year';
  }

  @override
  String dateWeekdayDayMonth(String weekday, int day, String month) {
    return '$weekday $day $month';
  }

  @override
  String get timeAm => 'ص';

  @override
  String get timePm => 'م';

  @override
  String compactThousands(String value) {
    return '$value ألف';
  }

  @override
  String egpAmount(String amount) {
    return '$amount ج.م';
  }

  @override
  String shortHours(int h) {
    return '$h س';
  }

  @override
  String shortMinutes(int m) {
    return '$m د';
  }

  @override
  String shortHoursMinutes(int h, int m) {
    return '$h س $m د';
  }

  @override
  String get routeArrow => '←';

  @override
  String get deleteConfirmWord => 'حذف';
}
