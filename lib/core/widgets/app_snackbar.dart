import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';
import '../utils/data_text.dart';

/// Floating message (bg/inverse, radius md) for confirmations and errors that
/// don't belong to a single field (e.g. offline). [actionLabel] adds a
/// text action such as Undo.
void showAppSnackBar(
  BuildContext context,
  String message, {
  String? title,
  String? actionLabel,
  VoidCallback? onAction,
}) {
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
      action: actionLabel == null
          ? null
          : SnackBarAction(
              label: actionLabel,
              // bg/inverse is the dark surface, so use the dark text/brand.
              textColor: AppColors.darkTextBrand,
              onPressed: onAction ?? () {},
            ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Text(
              tr(title),
              style: AppTextStyles.body14SemiBold.copyWith(
                color: AppColors.lightTextInverse,
              ),
            ),
          Text(
            tr(message),
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextInverse,
            ),
          ),
        ],
      ),
    ),
  );
}
