import 'package:flutter/material.dart';

/// All colors from the Figma page "Foundations / Colors": Cairo Blue brand,
/// cool Cairo Dust neutrals and Sand Gold accent.
///
/// Primitive palette: raw scales (blue, sand, neutral, green, red, yellow).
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

  // Cairo Blue (brand; Figma base is 400)
  static const Color blue50 = Color(0xFFE7EBF6);
  static const Color blue100 = Color(0xFFB5C0E3);
  static const Color blue200 = Color(0xFF91A2D6);
  static const Color blue300 = Color(0xFF5F77C3);
  static const Color blue400 = Color(0xFF405DB8);
  static const Color blue500 = Color(0xFF1034A6);
  static const Color blue600 = Color(0xFF0F2F97);
  static const Color blue700 = Color(0xFF0B2576);
  static const Color blue800 = Color(0xFF091D5B);
  static const Color blue900 = Color(0xFF071646);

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

  // Cairo Dust (cool neutral). Figma defines no 700 / 800; these two finish
  // the same cool-grey scale and are used by the dark tokens only.
  static const Color neutral50 = Color(0xFFF8FAFC);
  static const Color neutral100 = Color(0xFFEEF2F6);
  static const Color neutral200 = Color(0xFFE3E8EF);
  static const Color neutral300 = Color(0xFFCDD5DF);
  static const Color neutral400 = Color(0xFF9AA4B2);
  static const Color neutral500 = Color(0xFF697586);
  static const Color neutral600 = Color(0xFF4B5565);
  static const Color neutral700 = Color(0xFF364152);
  static const Color neutral800 = Color(0xFF202939);
  static const Color neutral900 = Color(0xFF121926);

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
  static const Color lightBgBrand = blue400;
  static const Color lightBgBrandPressed = blue500;
  static const Color lightBgBrandSubtle = blue50;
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
  static const Color lightTextBrand = blue400;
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
  static const Color lightBorderFocus = blue400;
  static const Color lightBorderError = red600;
  static const Color lightBorderAccent =
      sand200; // My Discoveries summary card (88:7577)

  // Icons
  static const Color lightIconPrimary = neutral900;
  static const Color lightIconSecondary = neutral600;
  static const Color lightIconBrand = blue400;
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
  static const Color darkBgBrand = blue300;
  static const Color darkBgBrandPressed = blue200;
  static const Color darkBgBrandSubtle = blue900;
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
  static const Color darkTextBrand = blue200;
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
  static const Color darkBorderFocus = blue200;
  static const Color darkBorderError = red300;

  // Icons
  static const Color darkIconPrimary = neutral50;
  static const Color darkIconSecondary = neutral300;
  static const Color darkIconBrand = blue200;
  static const Color darkIconOnBrand = neutral900;
  static const Color darkIconRating = sand400;
  static const Color darkIconSuccess = green300;
  static const Color darkIconError = red300;
  static const Color darkIconWarning = yellow400;

  // ---------------------------------------------------------------------------
  // Overlays (used over photos; same in light and dark). Values from Figma.
  // ---------------------------------------------------------------------------

  /// Top scrim behind status bar / Skip on photo headers (#06133D, 55% → 0%).
  static const Color overlayTopScrimStart = Color(0x8C06133D);
  static const Color overlayTopScrimEnd = Color(0x0006133D);

  /// Image tile scrim (transparent → #06133D 78%) behind tile labels.
  static const Color overlayImageScrimStart = Color(0x00000000);
  static const Color overlayImageScrimEnd = Color(0xC706133D);

  /// Skip pill background (black 30%).
  static const Color overlaySkip = Color(0x4D000000);

  /// Unselected check circle on image tiles (black 25%).
  static const Color overlayCheck = Color(0x40000000);

  /// Selected interest tile brand tint (bg/brand at 30%).
  static const Color overlayBrandTint = Color(0x4D405DB8);

  /// Fully transparent stop for gradients.
  static const Color transparent = Color(0x00000000);

  /// Top rated banner (35:809) shade: black 45% at the bottom, and a
  /// #06133D side wash (78% → 5%) behind the text.
  static const Color overlayBannerBottom = Color(0x73000000);
  static const Color overlayBannerSideStart = Color(0xC706133D);
  static const Color overlayBannerSideEnd = Color(0x0D06133D);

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

  /// Identifying beam (blue/300) and its trail.
  static const Color scanBeam = blue300;
  static const Color scanBeamTrail = Color(0x405F77C3);

  /// Sheet shadow over the camera (y −4, blur 24, black 18%).
  static const Color scanSheetShadow = Color(0x2E000000);

  /// Toast (68:6444): bg/inverse with a blue/200 "View" link.
  static const Color toastBackground = neutral900;
  static const Color toastLink = blue200;

  /// Gold star on the banner tag and rating (#FACC73, Figma).
  static const Color overlayStarGold = Color(0xFFFACC73);

  /// Text shadow under the Cinzel banner title (black 25%).
  static const Color overlayTextShadow = Color(0x40000000);

  /// Place details hero shade (126:9827): black 45% top, 55% bottom.
  static const Color overlayHeroTop = Color(0x73000000);
  static const Color overlayHeroBottom = Color(0x8C000000);

  /// Category hero shade (37:1233): black 35% top, #06133D 80% bottom.
  static const Color overlayCategoryTop = Color(0x59000000);
  static const Color overlayCategoryBottom = Color(0xCC06133D);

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

  /// Timeline dot rings (126:9827): sand/100 around gold dots, blue/50
  /// around the last (brand) dot.
  static const Color timelineRingAccent = sand100;
  static const Color timelineRingBrand = blue50;

  /// Card image placeholder when a place has no photo (sand/300 → blue/300).
  static const Color placeholderStart = sand300;
  static const Color placeholderEnd = blue300;

  /// Metro route tip card border (105:10962): blue/100.
  static const Color routeTipBorder = blue100;

  /// Shadow colour (#1C1A16) at the opacities used by Shadow/sm, md and lg.
  static const Color shadow4 = Color(0x0A1C1A16);
  static const Color shadow6 = Color(0x0F1C1A16);
  static const Color shadow8 = Color(0x141C1A16);
  static const Color shadow12 = Color(0x1F1C1A16);
}
