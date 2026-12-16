import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';
import '../utils/data_text.dart';

/// Chip (Figma 4:219): 36 dp pill. Selected = bg/brand with white label,
/// default = surface with a border/strong outline. [icon] is an optional
/// 18 dp leading icon (e.g. the lock on a future day tab, 49:4499).
class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    final foreground = selected
        ? AppColors.lightTextOnBrand
        : AppColors.lightTextPrimary;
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
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.s4,
                children: [
                  if (icon case final icon?)
                    AppIcon(icon, size: AppSizes.chipIcon, color: foreground),
                  Text(
                    tr(label),
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
