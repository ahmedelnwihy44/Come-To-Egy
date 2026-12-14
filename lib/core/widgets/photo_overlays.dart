import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';

/// Dark gradient behind the status bar and Skip on photo headers (140 dp).
class TopScrim extends StatelessWidget {
  const TopScrim({super.key});

  @override
  Widget build(BuildContext context) {
    return const Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: AppSizes.topScrimHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.overlayTopScrimStart,
              AppColors.overlayTopScrimEnd,
            ],
          ),
        ),
      ),
    );
  }
}

/// Skip pill (onboarding + interests): black 30%, 1 dp white border,
/// Body/14 SemiBold.
class SkipButton extends StatelessWidget {
  const SkipButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.overlaySkip,
      shape: const StadiumBorder(
        side: BorderSide(color: AppColors.lightIconOnBrand),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s4,
          ),
          child: Text(
            AppStrings.skip,
            style: AppTextStyles.body14SemiBold.copyWith(
              color: AppColors.lightTextOnBrand,
            ),
          ),
        ),
      ),
    );
  }
}
