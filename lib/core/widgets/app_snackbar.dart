import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';

/// Floating message (bg/inverse, radius md) for confirmations and errors that
/// don't belong to a single field (e.g. offline).
void showAppSnackBar(BuildContext context, String message, {String? title}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.lightBgInverse,
      margin: const EdgeInsets.all(AppSpacing.s16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Text(
              title,
              style: AppTextStyles.body14SemiBold.copyWith(
                color: AppColors.lightTextInverse,
              ),
            ),
          Text(
            message,
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextInverse,
            ),
          ),
        ],
      ),
    ),
  );
}
