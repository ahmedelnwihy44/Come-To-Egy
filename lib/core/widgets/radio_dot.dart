import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';

/// 20 dp radio: brand ring with a dot when selected, border/strong ring
/// otherwise.
class RadioDot extends StatelessWidget {
  const RadioDot({super.key, required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppDurations.fast,
      width: AppSizes.radio,
      height: AppSizes.radio,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.lightBgSurface,
        border: Border.all(
          color: selected
              ? AppColors.lightBgBrand
              : AppColors.lightBorderStrong,
          width: selected ? AppSizes.borderThick : AppSizes.borderMedium,
        ),
      ),
      child: selected
          ? Container(
              width: AppSizes.radioDot,
              height: AppSizes.radioDot,
              decoration: const BoxDecoration(
                color: AppColors.lightBgBrand,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }
}
