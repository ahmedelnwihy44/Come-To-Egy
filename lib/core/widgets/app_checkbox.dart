import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';

/// Checkbox (Figma 18:403): 20 dp, radius 5. Unchecked: white with 1.5 dp
/// border/strong. Checked: bg/brand with a white check. Includes its label,
/// and the whole row is tappable (min 48 dp touch height).
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(!value),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.s48),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s8,
            children: [
              AnimatedContainer(
                duration: AppDurations.fast,
                width: AppSizes.checkbox,
                height: AppSizes.checkbox,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: value ? AppColors.lightBgBrand : AppColors.lightBgSurface,
                  borderRadius: BorderRadius.circular(AppRadius.checkbox),
                  border: value
                      ? null
                      : Border.all(
                          color: AppColors.lightBorderStrong,
                          width: AppSizes.borderMedium,
                        ),
                ),
                child: value
                    ? const AppIcon(
                        AppIcons.check,
                        size: AppSizes.iconXs,
                        color: AppColors.lightIconOnBrand,
                      )
                    : null,
              ),
              ExcludeSemantics(
                child: Text(
                  label,
                  style: AppTextStyles.body14Regular.copyWith(
                    color: AppColors.lightTextSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
