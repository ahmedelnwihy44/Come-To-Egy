import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/text_styles.dart';

enum AppButtonType { primary, secondary }

/// Button component (Figma 4:171), Large size: 52 dp tall, radius 12, full width.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;

  @override
  Widget build(BuildContext context) {
    final isPrimary = type == AppButtonType.primary;

    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 24),
      ),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      textStyle: WidgetStatePropertyAll(AppTextStyles.body16SemiBold),
      elevation: const WidgetStatePropertyAll(0),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return AppColors.lightBgDisabled;
        if (isPrimary) {
          return states.contains(WidgetState.pressed)
              ? AppColors.lightBgBrandPressed
              : AppColors.lightBgBrand;
        }
        return states.contains(WidgetState.pressed)
            ? AppColors.lightBgBrandSubtle
            : AppColors.lightBgSurface;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return AppColors.lightTextDisabled;
        return isPrimary ? AppColors.lightTextOnBrand : AppColors.lightTextBrand;
      }),
      side: isPrimary
          ? null
          : const WidgetStatePropertyAll(
              BorderSide(color: AppColors.lightBorderFocus, width: 1.5),
            ),
    );

    return isPrimary
        ? FilledButton(onPressed: onPressed, style: style, child: Text(label))
        : OutlinedButton(onPressed: onPressed, style: style, child: Text(label));
  }
}
