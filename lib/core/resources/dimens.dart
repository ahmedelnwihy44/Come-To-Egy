import 'package:flutter/material.dart';

import 'colors.dart';

/// Spacing scale (CLAUDE.md §3.4) plus the few off-scale gaps Figma uses.
class AppSpacing {
  AppSpacing._();

  static const double s4 = 4;
  static const double s6 = 6; // page dots, country code row
  static const double s8 = 8;
  static const double s9 = 9; // interest grid gap
  static const double s10 = 10; // logo, OTP cells, password form
  static const double s12 = 12;
  static const double s16 = 16; // default screen horizontal padding
  static const double s24 = 24;
  static const double s28 = 28;
  static const double s32 = 32;
  static const double s42 = 42; // bottom padding over the home indicator
  static const double s48 = 48;
}

/// Corner radii (CLAUDE.md §3.4) plus component-specific ones from Figma.
class AppRadius {
  AppRadius._();

  static const double xs = 4;
  static const double checkbox = 5;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double iconBadge = 20;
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
}

/// Shadow styles from Figma (Shadow/sm, Shadow/lg).
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> sm = [
    BoxShadow(color: AppColors.shadow6, offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: AppColors.shadow8, offset: Offset(0, 1), blurRadius: 3),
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
}
