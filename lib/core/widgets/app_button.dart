import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';

enum AppButtonType { primary, secondary, ghost }

/// Button component (Figma 4:171), Large: 52 dp tall, radius md, full width.
/// Primary (filled brand), Secondary (outline brand), Ghost (text only).
/// [isLoading] shows a spinner and blocks taps; [onPressed] null = Disabled.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.isLoading = false,
    this.leadingIcon,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final bool isLoading;

  /// Optional SVG from AppIcons, tinted with the label colour.
  final String? leadingIcon;

  @override
  Widget build(BuildContext context) {
    final isPrimary = type == AppButtonType.primary;
    final isSecondary = type == AppButtonType.secondary;

    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size.fromHeight(AppSizes.buttonLarge),
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: AppSpacing.s24),
      ),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.md)),
        ),
      ),
      textStyle: WidgetStatePropertyAll(AppTextStyles.body16SemiBold),
      elevation: const WidgetStatePropertyAll(0),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        final pressed = states.contains(WidgetState.pressed);
        if (isPrimary) {
          if (states.contains(WidgetState.disabled) && !isLoading) {
            return AppColors.lightBgDisabled;
          }
          return pressed
              ? AppColors.lightBgBrandPressed
              : AppColors.lightBgBrand;
        }
        if (isSecondary) {
          return pressed
              ? AppColors.lightBgBrandSubtle
              : AppColors.lightBgSurface;
        }
        return pressed ? AppColors.lightBgBrandSubtle : Colors.transparent;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled) && !isLoading) {
          return AppColors.lightTextDisabled;
        }
        return isPrimary
            ? AppColors.lightTextOnBrand
            : AppColors.lightTextBrand;
      }),
      side: isSecondary
          ? WidgetStateProperty.resolveWith(
              (states) => BorderSide(
                color: states.contains(WidgetState.disabled)
                    ? AppColors.lightBorderDefault
                    : AppColors.lightBorderFocus,
                width: AppSizes.borderMedium,
              ),
            )
          : null,
    );

    final foreground = isPrimary
        ? AppColors.lightTextOnBrand
        : AppColors.lightTextBrand;
    final child = isLoading
        ? SizedBox.square(
            dimension: AppSizes.spinner,
            child: CircularProgressIndicator(
              strokeWidth: AppSizes.spinnerStroke,
              color: foreground,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s8,
            children: [
              if (leadingIcon != null)
                AppIcon(
                  leadingIcon!,
                  color: onPressed == null
                      ? AppColors.lightTextDisabled
                      : foreground,
                ),
              Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
            ],
          );

    // While loading the button is disabled but keeps its normal colours
    // (see the `!isLoading` checks above).
    final callback = isLoading ? null : onPressed;
    return Semantics(
      label: isLoading ? label : null,
      child: switch (type) {
        AppButtonType.primary => FilledButton(
          onPressed: callback,
          style: style,
          child: child,
        ),
        AppButtonType.secondary => OutlinedButton(
          onPressed: callback,
          style: style,
          child: child,
        ),
        AppButtonType.ghost => TextButton(
          onPressed: callback,
          style: style,
          child: child,
        ),
      },
    );
  }
}
