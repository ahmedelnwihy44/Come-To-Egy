import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';
import '../utils/data_text.dart';

enum AppBadgeType { accent, neutral, success, error, warning, brand }

/// Badge: small status pill, Caption/12 SemiBold, px 8 py 2
/// ("Pharaonic · Landmark", "4th Dynasty", "Open now", "Next door").
class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    required this.label,
    this.type = AppBadgeType.neutral,
  });

  final String label;
  final AppBadgeType type;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (type) {
      AppBadgeType.accent => (
        AppColors.lightBgAccentSubtle,
        AppColors.lightTextAccent,
      ),
      AppBadgeType.neutral => (
        AppColors.lightBgSubtle,
        AppColors.lightTextSecondary,
      ),
      AppBadgeType.success => (
        AppColors.lightBgSuccessSubtle,
        AppColors.lightTextSuccess,
      ),
      AppBadgeType.error => (
        AppColors.lightBgErrorSubtle,
        AppColors.lightTextError,
      ),
      AppBadgeType.warning => (
        AppColors.lightBgWarningSubtle,
        AppColors.lightTextWarning,
      ),
      AppBadgeType.brand => (
        AppColors.lightBgBrand,
        AppColors.lightTextOnBrand,
      ),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s8,
          vertical: AppSpacing.s2,
        ),
        child: Text(
          tr(label),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.caption12SemiBold.copyWith(color: foreground),
        ),
      ),
    );
  }
}
