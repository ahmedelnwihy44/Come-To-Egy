import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';

/// On/off switch from the settings screens (Figma 89:7639): 44 × 26 pill,
/// brand when on, border/strong when off, white 20 dp knob.
class AppToggle extends StatelessWidget {
  const AppToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    return Semantics(
      toggled: value,
      enabled: enabled,
      label: semanticLabel,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? () => onChanged!(!value) : null,
        // 48 dp target around the 26 dp pill.
        child: SizedBox(
          height: AppSizes.minTouchTarget,
          child: Center(
            child: AnimatedContainer(
              duration: AppDurations.fast,
              width: AppSizes.toggleWidth,
              height: AppSizes.toggleHeight,
              padding: const EdgeInsets.all(AppSizes.togglePadding),
              decoration: BoxDecoration(
                color: value
                    ? AppColors.lightBgBrand
                    : AppColors.lightBorderStrong,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: AnimatedAlign(
                duration: AppDurations.fast,
                curve: Curves.easeOut,
                alignment: value
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.lightBgSurface,
                    shape: BoxShape.circle,
                    boxShadow: AppShadows.sm,
                  ),
                  child: SizedBox.square(dimension: AppSizes.toggleKnob),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
