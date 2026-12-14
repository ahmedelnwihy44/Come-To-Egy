import 'package:flutter/material.dart';

/// Typography from CLAUDE.md §3.3 (Cairo for UI, Cinzel for brand).
/// Fonts are bundled in assets/fonts (see pubspec.yaml).
/// Colors are applied at the call site with `.copyWith(color: ...)`.
class AppTextStyles {
  AppTextStyles._();

  static const String cairo = 'Cairo';
  static const String cinzel = 'Cinzel';

  static TextStyle _cairo(double size, double lineHeight, FontWeight weight) =>
      TextStyle(
        fontFamily: cairo,
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        letterSpacing: 0,
        leadingDistribution: TextLeadingDistribution.even,
      );

  static final TextStyle display32Bold = _cairo(32, 48, FontWeight.w700);
  static final TextStyle heading24Bold = _cairo(24, 36, FontWeight.w700);
  static final TextStyle heading20SemiBold = _cairo(20, 32, FontWeight.w600);
  static final TextStyle body16Regular = _cairo(16, 26, FontWeight.w400);
  static final TextStyle body16SemiBold = _cairo(16, 26, FontWeight.w600);
  static final TextStyle body14Regular = _cairo(14, 22, FontWeight.w400);
  static final TextStyle body14SemiBold = _cairo(14, 22, FontWeight.w600);

  /// Image tile labels (Interest Tile 18:431): Cairo SemiBold 14 / 20.
  static final TextStyle tileLabel = _cairo(14, 20, FontWeight.w600);
  static final TextStyle caption12Regular = _cairo(12, 18, FontWeight.w400);
  static final TextStyle caption12SemiBold = _cairo(12, 18, FontWeight.w600);

  /// Top rated banner title (35:813): Cinzel Bold 24 / 30, tracking 0.72.
  static const TextStyle bannerTitle = TextStyle(
    fontFamily: cinzel,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.72,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const TextStyle displayBrand24 = TextStyle(
    fontFamily: cinzel,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w700,
    letterSpacing: 3,
    leadingDistribution: TextLeadingDistribution.even,
  );
}
