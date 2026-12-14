import 'package:flutter/material.dart';

import '../core/resources/colors.dart';
import '../core/resources/text_styles.dart';

/// App themes. Light only for now; dark theme comes with the semantic token
/// wiring (ThemeExtension) once more screens exist.
class ThemeManager {
  ThemeManager._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.lightBgCanvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.lightBgBrand,
          primary: AppColors.lightBgBrand,
          secondary: AppColors.lightBgAccent,
          surface: AppColors.lightBgSurface,
          error: AppColors.lightTextError,
        ),
        fontFamily: AppTextStyles.cairo,
      );
}
