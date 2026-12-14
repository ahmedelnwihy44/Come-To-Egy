import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';

/// Page Dots component (Figma 18:398): active dot 24x8 brand, others 8x8.
class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.activeIndex});

  static const double _dot = AppSpacing.s8;
  static const double _activeDot = AppSpacing.s24;

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s6,
      children: List.generate(count, (i) {
        final active = i == activeIndex;
        return AnimatedContainer(
          duration: AppDurations.normal,
          width: active ? _activeDot : _dot,
          height: _dot,
          decoration: BoxDecoration(
            color: active ? AppColors.lightBgBrand : AppColors.lightBorderStrong,
            borderRadius: BorderRadius.circular(AppRadius.xs),
          ),
        );
      }),
    );
  }
}
