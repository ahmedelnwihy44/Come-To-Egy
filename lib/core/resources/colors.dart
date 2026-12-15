import 'package:flutter/material.dart';

/// All colors from CLAUDE.md §3.
///
/// Primitive palette: raw scales (turquoise, sand, neutral, green, red, yellow).
/// Semantic tokens: what screens should use, in `light*` and `dark*` pairs.
/// Never use primitives directly in screens: use the semantic tokens.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Primitive palette
  // ---------------------------------------------------------------------------

  // Base
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Turquoise (brand)
  static const Color turquoise50 = Color(0xFFEEF8F8);
  static const Color turquoise100 = Color(0xFFD3EEEF);
  static const Color turquoise200 = Color(0xFFA8DCDF);
  static const Color turquoise300 = Color(0xFF74C4C9);
  static const Color turquoise400 = Color(0xFF3FA6AE);
  static const Color turquoise500 = Color(0xFF1A8F99);
  static const Color turquoise600 = Color(0xFF0E7C86);
  static const Color turquoise700 = Color(0xFF0B646C);
  static const Color turquoise800 = Color(0xFF094C52);
  static const Color turquoise900 = Color(0xFF063337);

  // Sand (accent / gold)
  static const Color sand50 = Color(0xFFFBF6EC);
  static const Color sand100 = Color(0xFFF5E9D0);
  static const Color sand200 = Color(0xFFEDD6A8);
  static const Color sand300 = Color(0xFFE4C07E);
  static const Color sand400 = Color(0xFFDBAE60);
  static const Color sand500 = Color(0xFFD4A24C);
  static const Color sand600 = Color(0xFFB5863A);
  static const Color sand700 = Color(0xFF8D6522);
  static const Color sand800 = Color(0xFF5F4517);
  static const Color sand900 = Color(0xFF31240C);

  // Neutral (warm grey)
  static const Color neutral50 = Color(0xFFFAF8F5);
  static const Color neutral100 = Color(0xFFF2EFEA);
  static const Color neutral200 = Color(0xFFE4E0D9);
  static const Color neutral300 = Color(0xFFCEC8BF);
  static const Color neutral400 = Color(0xFFA8A196);
  static const Color neutral500 = Color(0xFF736C63);
  static const Color neutral600 = Color(0xFF5F5950);
  static const Color neutral700 = Color(0xFF47423B);
  static const Color neutral800 = Color(0xFF2E2A25);
  static const Color neutral900 = Color(0xFF1C1916);

  // Green (success)
  static const Color green50 = Color(0xFFEDF7F1);
  static const Color green100 = Color(0xFFD2EDDC);
  static const Color green200 = Color(0xFFA6DAB9);
  static const Color green300 = Color(0xFF73C293);
  static const Color green400 = Color(0xFF43A56F);
  static const Color green500 = Color(0xFF24995A);
  static const Color green600 = Color(0xFF1B7F46);
  static const Color green700 = Color(0xFF166638);
  static const Color green800 = Color(0xFF11512D);
  static const Color green900 = Color(0xFF0B331C);

  // Red (error)
  static const Color red50 = Color(0xFFFCEFEE);
  static const Color red100 = Color(0xFFF8D8D5);
  static const Color red200 = Color(0xFFF0B0AB);
  static const Color red300 = Color(0xFFE5837C);
  static const Color red400 = Color(0xFFDB5B52);
  static const Color red500 = Color(0xFFD13B32);
  static const Color red600 = Color(0xFFB3302A);
  static const Color red700 = Color(0xFF8E2520);
  static const Color red800 = Color(0xFF681C17);
  static const Color red900 = Color(0xFF3B0F0C);

  // Yellow (warning)
  static const Color yellow50 = Color(0xFFFEF8E7);
  static const Color yellow100 = Color(0xFFFCEDC2);
  static const Color yellow200 = Color(0xFFF8DB8A);
  static const Color yellow300 = Color(0xFFF2C552);
  static const Color yellow400 = Color(0xFFEBB02A);
  static const Color yellow500 = Color(0xFFE3A008);
  static const Color yellow600 = Color(0xFFB98207);
  static const Color yellow700 = Color(0xFF8F6505);
  static const Color yellow800 = Color(0xFF654704);
  static const Color yellow900 = Color(0xFF3B2A02);

  // ---------------------------------------------------------------------------
  // Semantic tokens: LIGHT
  // ---------------------------------------------------------------------------

  // Backgrounds
  static const Color lightBgCanvas = neutral50;
  static const Color lightBgSurface = white;
  static const Color lightBgSubtle = neutral100;
  static const Color lightBgBrand = turquoise600;
  static const Color lightBgBrandPressed = turquoise700;
  static const Color lightBgBrandSubtle = turquoise50;
  static const Color lightBgAccent = sand500;
  static const Color lightBgAccentPressed = sand600;
  static const Color lightBgAccentSubtle = sand50;
  static const Color lightBgSuccessSubtle = green50;
  static const Color lightBgErrorSubtle = red50;
  static const Color lightBgWarningSubtle = yellow50;
  static const Color lightBgDisabled = neutral200;
  static const Color lightBgInverse = neutral900;

  // Text
  static const Color lightTextPrimary = neutral900;
  static const Color lightTextSecondary = neutral600;
  static const Color lightTextTertiary = neutral500;
  static const Color lightTextDisabled = neutral400;
  static const Color lightTextBrand = turquoise600;
  static const Color lightTextAccent = sand700;
  static const Color lightTextOnBrand = white;
  static const Color lightTextOnAccent = neutral900;
  static const Color lightTextInverse = white;
  static const Color lightTextSuccess = green600;
  static const Color lightTextError = red600;
  static const Color lightTextWarning = yellow700;

  // Borders
  static const Color lightBorderDefault = neutral200;
  static const Color lightBorderStrong = neutral300;
  static const Color lightBorderFocus = turquoise600;
  static const Color lightBorderError = red600;
  static const Color lightBorderAccent =
      sand200; // My Discoveries summary card (88:7577)

  // Icons
  static const Color lightIconPrimary = neutral900;
  static const Color lightIconSecondary = neutral600;
  static const Color lightIconBrand = turquoise600;
  static const Color lightIconOnBrand = white;
  static const Color lightIconRating = sand500;
  static const Color lightIconSuccess = green600;
  static const Color lightIconError = red600;
  static const Color lightIconWarning = yellow500;

  // ---------------------------------------------------------------------------
  // Semantic tokens: DARK
  // ---------------------------------------------------------------------------

  // Backgrounds
  static const Color darkBgCanvas = neutral900;
  static const Color darkBgSurface = neutral800;
  static const Color darkBgSubtle = neutral700;
  static const Color darkBgBrand = turquoise300;
  static const Color darkBgBrandPressed = turquoise200;
  static const Color darkBgBrandSubtle = turquoise900;
  static const Color darkBgAccent = sand400;
  static const Color darkBgAccentPressed = sand300;
  static const Color darkBgAccentSubtle = sand900;
  static const Color darkBgSuccessSubtle = green900;
  static const Color darkBgErrorSubtle = red900;
  static const Color darkBgWarningSubtle = yellow900;
  static const Color darkBgDisabled = neutral700;
  static const Color darkBgInverse = neutral50;

  // Text
  static const Color darkTextPrimary = neutral50;
  static const Color darkTextSecondary = neutral300;
  static const Color darkTextTertiary = neutral400;
  static const Color darkTextDisabled = neutral500;
  static const Color darkTextBrand = turquoise300;
  static const Color darkTextAccent = sand300;
  static const Color darkTextOnBrand = neutral900;
  static const Color darkTextOnAccent = neutral900;
  static const Color darkTextInverse = neutral900;
  static const Color darkTextSuccess = green300;
  static const Color darkTextError = red300;
  static const Color darkTextWarning = yellow300;

  // Borders
  static const Color darkBorderDefault = neutral700;
  static const Color darkBorderStrong = neutral600;
  static const Color darkBorderFocus = turquoise300;
  static const Color darkBorderError = red300;

  // Icons
  static const Color darkIconPrimary = neutral50;
  static const Color darkIconSecondary = neutral300;
  static const Color darkIconBrand = turquoise300;
  static const Color darkIconOnBrand = neutral900;
  static const Color darkIconRating = sand400;
  static const Color darkIconSuccess = green300;
  static const Color darkIconError = red300;
  static const Color darkIconWarning = yellow400;

  // ---------------------------------------------------------------------------
  // Overlays (used over photos; same in light and dark). Values from Figma.
  // ---------------------------------------------------------------------------

  /// Top scrim behind status bar / Skip on photo headers (#051A1C, 55% → 0%).
  static const Color overlayTopScrimStart = Color(0x8C051A1C);
  static const Color overlayTopScrimEnd = Color(0x00051A1C);

  /// Image tile scrim (transparent → #080D0D 78%) behind tile labels.
  static const Color overlayImageScrimStart = Color(0x00000000);
  static const Color overlayImageScrimEnd = Color(0xC7080D0D);

  /// Skip pill background (black 30%).
  static const Color overlaySkip = Color(0x4D000000);

  /// Unselected check circle on image tiles (black 25%).
  static const Color overlayCheck = Color(0x40000000);

  /// Selected interest tile brand tint (turquoise/600 at 30%).
  static const Color overlayBrandTint = Color(0x4D0E7C86);

  /// Fully transparent stop for gradients.
  static const Color transparent = Color(0x00000000);

  /// Top rated banner (35:809) shade: black 45% at the bottom, and a
  /// #08171A side wash (78% → 5%) behind the text.
  static const Color overlayBannerBottom = Color(0x73000000);
  static const Color overlayBannerSideStart = Color(0xC708171A);
  static const Color overlayBannerSideEnd = Color(0x0D08171A);

  /// Frosted "#1 Top rated" tag: white 18% fill, white 40% border.
  static const Color overlayGlassFill = Color(0x2EFFFFFF);
  static const Color overlayGlassBorder = Color(0x66FFFFFF);

  /// White text / dots at reduced opacity over photos.
  static const Color overlayWhite90 = Color(0xE6FFFFFF);
  static const Color overlayWhite85 = Color(0xD9FFFFFF);
  static const Color overlayWhite70 = Color(0xB3FFFFFF);
  static const Color overlayWhite45 = Color(0x73FFFFFF);

  /// Fund Tracker progress track on bg/brand (45:3042): white 25%.
  static const Color overlayWhite25 = Color(0x40FFFFFF);

  /// Scan camera (66:5496): screen behind the feed, top / bottom shades,
  /// frosted buttons (black 38%, white 18% border), hint pill (black 45%),
  /// frozen photo (black 20%) and not-recognized dim (black 50%).
  static const Color scanBackground = Color(0xFF0A0A0A);
  static const Color scanShadeTop = Color(0x99000000);
  static const Color scanShadeBottom = Color(0xCC000000);
  static const Color scanGlass = Color(0x61000000);
  static const Color scanGlassBorder = Color(0x2EFFFFFF);
  static const Color scanHint = Color(0x73000000);
  static const Color scanFreeze = Color(0x33000000);
  static const Color scanDim = Color(0x80000000);

  /// Identifying beam (turquoise/300) and its trail.
  static const Color scanBeam = turquoise300;
  static const Color scanBeamTrail = Color(0x4074C4C9);

  /// Sheet shadow over the camera (y −4, blur 24, black 18%).
  static const Color scanSheetShadow = Color(0x2E000000);

  /// Toast (68:6444): bg/inverse with a turquoise/300 "View" link.
  static const Color toastBackground = neutral900;
  static const Color toastLink = turquoise300;

  /// Gold star on the banner tag and rating (#FACC73, Figma).
  static const Color overlayStarGold = Color(0xFFFACC73);

  /// Text shadow under the Cinzel banner title (black 25%).
  static const Color overlayTextShadow = Color(0x40000000);

  /// Place details hero shade (126:9827): black 45% top, 55% bottom.
  static const Color overlayHeroTop = Color(0x73000000);
  static const Color overlayHeroBottom = Color(0x8C000000);

  /// Category hero shade (37:1233): black 35% top, #081417 80% bottom.
  static const Color overlayCategoryTop = Color(0x59000000);
  static const Color overlayCategoryBottom = Color(0xCC081417);

  /// Category Tile shade (35:772): #0D0D0D 78% at the bottom.
  static const Color overlayTileShade = Color(0xC70D0D0D);

  /// Bottom sheet scrim (black 45%).
  static const Color overlayScrim = Color(0x73000000);

  /// Hotel hero shade (83:6546): black 45% at the top, 35% at the bottom.
  static const Color overlayHotelHeroBottom = Color(0x59000000);

  /// "1 / 24 photos" pill over the hotel gallery (black 60%).
  static const Color overlayPhotoCount = Color(0x99000000);

  /// Remove (x) button on a picked review photo (black 70%).
  static const Color overlayPhotoRemove = Color(0xB3000000);

  /// Timeline dot rings (126:9827): sand/100 around gold dots, turquoise/100
  /// around the last (brand) dot.
  static const Color timelineRingAccent = sand100;
  static const Color timelineRingBrand = turquoise100;

  /// Card image placeholder when a place has no photo (sand/300 → turquoise/400).
  static const Color placeholderStart = sand300;
  static const Color placeholderEnd = turquoise400;

  /// Shadow colour (#1C1A16) at the opacities used by Shadow/sm, md and lg.
  static const Color shadow4 = Color(0x0A1C1A16);
  static const Color shadow6 = Color(0x0F1C1A16);
  static const Color shadow8 = Color(0x141C1A16);
  static const Color shadow12 = Color(0x1F1C1A16);
}
