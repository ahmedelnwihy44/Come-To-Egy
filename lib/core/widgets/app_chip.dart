import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';

/// Chip (Figma 4:219): 36 dp pill. Selected = bg/brand with white label,
/// default = surface with a border/strong outline.
class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? AppColors.lightBgBrand : AppColors.lightBgSurface,
        shape: StadiumBorder(
          side: selected
              ? BorderSide.none
              : const BorderSide(color: AppColors.lightBorderStrong),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: AppSizes.chip,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
            // widthFactor 1 hugs the label; plain `alignment` would stretch
            // the chip to the full width inside a Wrap.
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: selected
                      ? AppColors.lightTextOnBrand
                      : AppColors.lightTextPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
