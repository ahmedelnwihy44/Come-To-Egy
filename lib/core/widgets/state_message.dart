import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import 'app_button.dart';
import 'app_icon.dart';
import '../utils/data_text.dart';

/// Empty / error / offline state (styled like Figma 106:11426): 72 dp icon
/// tile on bg/subtle, Heading/20 title, Body/14 message, optional
/// "Try again" primary button with the refresh icon.
class StateMessage extends StatelessWidget {
  const StateMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.onRetry,
  });

  final String icon;
  final String title;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s8,
            AppSpacing.s32,
            AppSpacing.s8,
            AppSpacing.s8,
          ),
          child: Column(
            spacing: AppSpacing.s12,
            children: [
              Container(
                width: AppSizes.stateIconTile,
                height: AppSizes.stateIconTile,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.lightBgSubtle,
                  shape: BoxShape.circle,
                ),
                child: AppIcon(
                  icon,
                  size: AppSizes.iconStateGlyph,
                  color: AppColors.lightIconSecondary,
                ),
              ),
              Text(
                tr(title),
                textAlign: TextAlign.center,
                style: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Text(
                tr(message),
                textAlign: TextAlign.center,
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
        if (onRetry != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s16 + AppSpacing.s8),
            child: AppButton(
              label: AppStrings.tryAgain,
              leadingIcon: AppIcons.refresh,
              onPressed: onRetry,
            ),
          ),
      ],
    );
  }
}
