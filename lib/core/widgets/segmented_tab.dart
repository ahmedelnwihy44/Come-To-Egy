import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';
import '../utils/data_text.dart';

/// Segmented Tab (Figma 18:377): pill track (bg/subtle, 1 dp border/default,
/// 4 dp padding) with a white selected pill (Shadow/sm) that slides.
class SegmentedTab extends StatelessWidget {
  const SegmentedTab({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final count = labels.length;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    // -1 = start, 1 = end, mirrored in RTL.
    final x = count == 1 ? 0.0 : (selectedIndex / (count - 1)) * 2 - 1;

    return Container(
      height: AppSizes.buttonLarge,
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: AppColors.lightBgSubtle,
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: AppDurations.normal,
            curve: Curves.easeOutCubic,
            alignment: Alignment(isRtl ? -x : x, 0),
            child: FractionallySizedBox(
              widthFactor: 1 / count,
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.lightBgSurface,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  boxShadow: AppShadows.sm,
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (var i = 0; i < count; i++)
                Expanded(
                  child: Semantics(
                    button: true,
                    selected: i == selectedIndex,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onChanged(i),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: AppDurations.fast,
                          style: AppTextStyles.body16SemiBold.copyWith(
                            color: i == selectedIndex
                                ? AppColors.lightTextBrand
                                : AppColors.lightTextSecondary,
                          ),
                          child: Text(tr(labels[i])),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
