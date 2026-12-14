import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import 'brand_mark.dart';

/// Logo, Color=Brand (Figma 18:350): teal 44 dp tile with the Brand Mark,
/// then "ComeTo" (brand) + "Egy" (sand) in Heading/24 Bold.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s10,
      children: [
        Container(
          width: AppSizes.logoMark,
          height: AppSizes.logoMark,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.lightBgBrand,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: const BrandMark(size: AppSizes.logoMarkGlyph),
        ),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: AppStrings.brandPart1,
                style: TextStyle(color: AppColors.lightTextBrand),
              ),
              TextSpan(
                text: AppStrings.brandPart2,
                style: TextStyle(color: AppColors.lightBgAccent),
              ),
            ],
          ),
          style: AppTextStyles.heading24Bold,
        ),
      ],
    );
  }
}
