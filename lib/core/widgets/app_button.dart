import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';
import '../utils/data_text.dart';

enum AppButtonType { primary, secondary, ghost, accent, danger }

/// Large: 52 dp, Body/16 (main CTAs). Small: 40 dp, Body/14 (inline, e.g. "Open trip").
enum AppButtonSize { large, small }

/// Button component (Figma 4:171), Large: 52 dp tall, radius md, full width.
/// Primary (filled brand), Secondary (outline brand), Ghost (text only),
/// Accent (sand gold, dark text: "Save to My Discoveries", 68:5644),
/// Danger (red, white text: "Delete account" 98:8379, "Log out" 98:8519).
/// [isLoading] shows a spinner and blocks taps; [onPressed] null = Disabled.
class AppButton extends StatelessWidget {
  static const Set<String> _directionalIcons = {
    AppIcons.arrowRight,
    AppIcons.arrowLeft,
    AppIcons.chevronRight,
  };

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.isLoading = false,
    this.leadingIcon,
    this.size = AppButtonSize.large,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final bool isLoading;

  /// Optional SVG from AppIcons, tinted with the label colour.
  final String? leadingIcon;

  final AppButtonSize size;

  @override
  Widget build(BuildContext context) {
    final isPrimary = type == AppButtonType.primary;
    final isSecondary = type == AppButtonType.secondary;
    final isAccent = type == AppButtonType.accent;
    final isDanger = type == AppButtonType.danger;
    final isSmall = size == AppButtonSize.small;

    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(
        Size.fromHeight(isSmall ? AppSizes.buttonSmall : AppSizes.buttonLarge),
      ),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(
          horizontal: isSmall ? AppSpacing.s16 : AppSpacing.s24,
        ),
      ),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.md)),
        ),
      ),
      textStyle: WidgetStatePropertyAll(
        isSmall ? AppTextStyles.body14SemiBold : AppTextStyles.body16SemiBold,
      ),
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
        if (isAccent) {
          if (states.contains(WidgetState.disabled) && !isLoading) {
            return AppColors.lightBgDisabled;
          }
          return pressed
              ? AppColors.lightBgAccentPressed
              : AppColors.lightBgAccent;
        }
        if (isDanger) {
          if (states.contains(WidgetState.disabled) && !isLoading) {
            return AppColors.lightBgDisabled;
          }
          return pressed ? AppColors.red700 : AppColors.lightIconError;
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
        return isPrimary || isDanger
            ? AppColors.lightTextOnBrand
            : isAccent
            ? AppColors.lightTextOnAccent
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

    final foreground = isPrimary || isDanger
        ? AppColors.lightTextOnBrand
        : isAccent
        ? AppColors.lightTextOnAccent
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
                  size: isSmall ? AppSizes.iconSmallButton : AppSizes.iconMd,
                  // Arrows point the other way in Arabic (RTL).
                  mirrorInRtl: _directionalIcons.contains(leadingIcon),
                  color: onPressed == null
                      ? AppColors.lightTextDisabled
                      : foreground,
                ),
              Flexible(child: Text(tr(label), overflow: TextOverflow.ellipsis)),
            ],
          );

    // While loading the button is disabled but keeps its normal colours
    // (see the `!isLoading` checks above).
    final callback = isLoading ? null : onPressed;
    return Semantics(
      label: isLoading ? label : null,
      child: switch (type) {
        AppButtonType.primary || AppButtonType.accent || AppButtonType.danger =>
          FilledButton(onPressed: callback, style: style, child: child),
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
