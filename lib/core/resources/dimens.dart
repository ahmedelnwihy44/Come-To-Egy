import 'package:flutter/material.dart';

import 'colors.dart';

/// Spacing scale (CLAUDE.md §3.4) plus the few off-scale gaps Figma uses.
class AppSpacing {
  AppSpacing._();

  static const double s2 = 2;
  static const double s3 = 3;
  static const double s4 = 4;
  static const double s6 = 6; // page dots, country code row
  static const double s8 = 8;
  static const double s9 = 9; // interest grid gap
  static const double s10 = 10; // logo, OTP cells, password form
  static const double s12 = 12;
  static const double s14 = 14;
  static const double s16 = 16; // default screen horizontal padding
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s28 = 28;
  static const double s32 = 32;
  static const double s42 = 42; // bottom padding over the home indicator
  static const double s48 = 48;
  static const double s96 = 96; // Generating plan top padding (46:3583)
}

/// Corner radii (CLAUDE.md §3.4) plus component-specific ones from Figma.
class AppRadius {
  AppRadius._();

  static const double xs = 4;
  static const double checkbox = 5;
  static const double sm = 8;
  static const double thumb = 10; // search thumbs, fact icon boxes
  static const double viewedCard = 14; // Recently viewed hotel (95:8152)
  static const double md = 12;
  static const double lg = 16;
  static const double iconBadge = 20;
  static const double tripCard = 20; // Active trip card (46:2964), Fund Tracker
  static const double fundBox =
      14; // Fund row inside the Fund Tracker (45:3054)
  static const double optionIcon = 10; // midnight prompt option icons (49:5020)
  static const double xl = 24;
  static const double sheet = 28;
  static const double full = 999;
}

/// Component sizes from Figma.
class AppSizes {
  AppSizes._();

  // Buttons and fields
  static const double buttonLarge = 52;
  static const double buttonSmall = 40;
  static const double field = 52;
  static const double iconButton = 40;
  static const double topBar = 64;

  // Icons
  static const double iconXs = 14;
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconSocial = 22;
  static const double iconLg = 24;
  static const double iconBadgeGlyph = 30;
  static const double iconStateGlyph = 32;

  // Controls
  static const double checkbox = 20;
  static const double tileCheck = 22;
  static const double otpCellHeight = 56;
  static const double spinner = 20;
  static const double flag = 20;
  static const double countryDivider = 24;

  // Brand
  static const double logoMark = 44;
  static const double logoMarkGlyph = 32;

  // Badges / tiles
  static const double iconBadge = 64;
  static const double stateIconTile = 72;
  static const double interestTileWidth = 103;
  static const double interestTileHeight = 92;
  static const double interestHeaderHeight = 300;
  static const double interestCardOverlap = 120; // card top 180 on a 300 photo

  // Strokes
  static const double borderThin = 1;
  static const double borderMedium = 1.5;
  static const double borderThick = 2;
  static const double borderSelected = 3;
  static const double spinnerStroke = 2;

  // Overlays
  static const double topScrimHeight = 140;
  static const double sheetHandleWidth = 40;
  static const double sheetHandleHeight = 4;

  // Home (36:813)
  static const double topBarLarge = 80;
  static const double avatar = 40;
  static const double searchBar = 48;
  static const double searchAction = 36; // filter / clear circle
  static const double iconSearchAction = 18;
  static const double bannerHeight = 196;
  static const double bannerDotsBottom = 29; // dots top 159 on a 196 banner
  static const double miniTile = 62;
  static const double miniTileRing = 4;
  static const double compactCardWidth = 150;
  static const double compactCardImage = 112;
  static const double compactCardHeight = 208;
  static const double saveButton = 32;
  static const double iconSave = 18;

  // Category Tile (35:771) and Search results (37:979)
  static const double categoryTileHeight = 140;
  static const double categoryThumb = 56;
  static const double landmarkThumb = 88;
  static const double searchBack = 48;
  static const double chip = 36;

  // Heroes
  static const double placeHero = 384;
  static const double categoryHero = 300;
  static const double heroSheetOverlap = 24;
  static const double heroTopBarHeight = 64;

  // Place details (126:9827)
  static const double factIconBox = 32;
  static const double iconFact = 18;
  static const double timelineDot = 12;
  static const double timelineLine = 2;
  static const double relatedCardWidth = 280;
  static const double relatedCardImage = 160;
  static const double relatedRail = 274;

  // Notifications (110:12215)
  static const double notificationIcon = 44;
  static const double iconNotification = 22;
  static const double unreadDot = 8;

  // Bottom Nav (6:363)
  static const double bottomNavHeight = 104;
  static const double bottomNavBar = 80;
  static const double bottomNavTabs = 56;
  static const double bottomNavTabsTop = 36;
  static const double navItemWidth = 64;
  static const double cameraFab = 64;
  static const double cameraFabBorder = 4;
  static const double iconFab = 28;

  // Small button (40 dp) leading icon
  static const double iconSmallButton = 18;

  // Smart Trip: My trips (46:2941)
  static const double tripCover = 128;
  static const double tripThumb = 64;
  static const double tripProgress = 6;
  static const double memoriesIcon = 44;
  static const double iconMemories = 22;

  // Smart Trip: Create trip wizard (46:3138 … 46:3583)
  static const double wizardBar = 4;
  static const double optionIconBox = 40;
  static const double radio = 20;
  static const double radioDot = 10;
  static const double dayStepperButton = 44;
  static const double placeThumbSm = 40;
  static const double currencyField = 104;
  static const double generatingHalo = 120;
  static const double generatingCore = 80;
  static const double iconGenerating = 40;

  // Smart Trip: Plan review (47:3278) and Replace sheet (47:3909)
  static const double planThumb = 56;
  static const double planBar = 8;
  static const double manualPriceWidth = 132;
  static const double manualPriceHeight = 36;
  static const double replaceThumb = 52;

  // Smart Trip: Active trip (49:3879 … 49:5046)
  static const double trackThumb = 48;
  static const double trackField = 40;
  static const double trackEditButton = 32;
  static const double iconLockSm = 12;
  static const double fundIconBox = 40;
  static const double amountField = 56;
  static const double dialogIcon = 56;
  static const double iconDialog = 28;
  static const double optionIcon = 36;
  static const double chipIcon = 18;
  static const double moveArrow = 12;
  static const double fundDiffMaxWidth =
      132; // Arabic "+200 للرصيد الاحتياطي" (233:16557)

  // Memories (50:5396, 50:5510)
  static const double discoveriesIcon = 52;
  static const double iconDiscoveries = 26;
  static const double folderCover = 132;
  static const double iconFolderEmpty = 28;
  static const double iconAddPhoto = 22;
  static const double dashLength = 5;
  static const double dashGap = 4;

  // Get directions (section 14)
  static const double modeIconTile = 44;
  static const double routeIconTile = 48;
  static const double metroStepTile = 28;
  static const double metroLineWidth = 3;
  static const double taxiStepNumber = 24;
  static const double summaryLabelWidth = 36;
  static const double detailLabelWidth = 96;
  static const double pointLeadWidth = 44;
  static const double caretHeight = 20;
  static const double fieldRow = 48;

  // Scan (section 11)
  static const double minTouchTarget = 48;
  static const double viewfinderWidth = 281;
  static const double viewfinderHeight = 330;
  static const double viewfinderTop = 152;
  static const double viewfinderCorner = 28;
  static const double viewfinderStroke = 3;
  static const double shutter = 80;
  static const double shutterCore = 62;
  static const double shutterRing = 4;
  static const double iconShutter = 26;
  static const double scanSideButton = 52;
  static const double iconRecent = 22;
  static const double scanThumb = 56;
  static const double identifySpinner = 44;
  static const double identifyProgress = 6;
  static const double noMatchIcon = 56;
  static const double iconNoMatch = 28;
  static const double scanPreview = 180;
  static const double saveOptionIcon = 40;
  static const double scanBlur = 6;
  static const double sheetShadowBlur = 24;

  // Profile (section 13)
  static const double profileAvatar = 96;
  static const double iconProfileAvatar = 36;
  static const double menuIcon = 48; // menu row icon circle
  static const double iconMenu = 22;
  static const double languageSegmentWidth = 40;
  static const double languageSegmentHeight = 28;
  static const double languageSwitchPadding = 3;
  static const double editAvatar = 104;
  static const double editAvatarRing = 4;
  static const double settingsIconBox = 36;
  static const double iconSettings = 18;
  static const double toggleWidth = 44;
  static const double toggleHeight = 26;
  static const double toggleKnob = 20;
  static const double togglePadding = 3;
  static const double savedThumb = 72;
  static const double reviewTargetThumb = 36;
  static const double discoveryImage = 150;
  static const double sheetIconCircle = 56;
  static const double dialogIconCircle = 64;
  static const double reviewCardSkeleton = 220;
  static const double iconSheet = 26;

  // Hotels (section 12)
  static const double hotelCardImage = 176;
  static const double hotelHero = 340;
  static const double iconTag = 14; // map pin on the card location row
  static const double nearbyThumb = 44;
  static const double reviewPhoto = 72;
  static const double ratingBar = 6;
  static const double ratingShareWidth = 30;
  static const double starInput = 28;
  static const double detailRatingRow = 34; // 22 text + 12 gap (85:6746)
  static const double viewedThumb = 48;
  static const double reviewHotelThumb = 56;
  static const double reviewAddPhoto = 96;
  static const double removePhoto = 24;
  static const double iconRemovePhoto = 14;
  static const double successHalo = 96;
  static const double iconSuccess = 48;

  // Loading skeleton text lines
  static const double skeletonTextShort = 160;
  static const double skeletonTextLong = 200;
}

/// Shadow styles from Figma (Shadow/sm, md, lg and the Camera FAB).
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> sm = [
    BoxShadow(color: AppColors.shadow6, offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: AppColors.shadow8, offset: Offset(0, 1), blurRadius: 3),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(color: AppColors.shadow4, offset: Offset(0, 2), blurRadius: 4),
    BoxShadow(color: AppColors.shadow8, offset: Offset(0, 4), blurRadius: 12),
  ];

  static const List<BoxShadow> fab = [
    BoxShadow(color: AppColors.shadow6, offset: Offset(0, 4), blurRadius: 4),
    BoxShadow(color: AppColors.shadow12, offset: Offset(0, 12), blurRadius: 16),
  ];

  static const List<BoxShadow> lg = [
    BoxShadow(color: AppColors.shadow6, offset: Offset(0, 4), blurRadius: 8),
    BoxShadow(color: AppColors.shadow12, offset: Offset(0, 12), blurRadius: 32),
  ];
}

/// Animation durations.
class AppDurations {
  AppDurations._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);

  /// Top rated banner auto-advance (Figma 35:903: every 3 s).
  static const Duration bannerAutoPlay = Duration(seconds: 3);
}
