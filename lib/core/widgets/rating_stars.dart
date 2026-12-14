import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import 'app_icon.dart';

/// Rating Stars (Figma 5:205). Small (16 dp, gap 2) shows a rating; Large
/// (28 dp, gap 4) with [onChanged] is the input on review screens. Filled
/// stars use icon/rating (sand gold).
class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.value,
    this.size = AppSizes.iconSm,
    this.onChanged,
  });

  /// Large input stars.
  const RatingStars.input({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = AppSizes.starInput,
  });

  /// 0 to 5; rounded to whole stars.
  final num value;
  final double size;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    final filled = value.round().clamp(0, 5);
    final gap = size >= AppSizes.starInput ? AppSpacing.s4 : AppSpacing.s2;

    Widget star(int i) => AppIcon(
      i <= filled ? AppIcons.starFilled : AppIcons.star,
      size: size,
      color: i <= filled
          ? AppColors.lightIconRating
          : AppColors.lightBorderStrong,
    );

    if (onChanged == null) {
      return Semantics(
        label: AppStrings.starsOutOfFive(filled),
        excludeSemantics: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: gap,
          children: [for (var i = 1; i <= 5; i++) star(i)],
        ),
      );
    }

    // Input: large stars get a 48 dp tall target; small detail stars fill
    // the 34 dp row pitch of the Rate the details card (85:6746).
    final pad = size >= AppSizes.starInput
        ? (AppSizes.minTouchTarget - size) / 2
        : (AppSizes.detailRatingRow - size) / 2;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 1; i <= 5; i++)
          Semantics(
            button: true,
            selected: i == filled,
            label: AppStrings.rateStars(i),
            excludeSemantics: true,
            child: InkResponse(
              onTap: () => onChanged!(i),
              radius: size,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: gap / 2,
                  vertical: pad,
                ),
                child: star(i),
              ),
            ),
          ),
      ],
    );
  }
}
