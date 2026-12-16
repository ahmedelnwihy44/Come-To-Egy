import 'package:flutter/material.dart';

import '../../models/review.dart';
import '../../resources/dimens.dart';
import '../app_chip.dart';
import 'review_labels.dart';

/// All · With photos · Couples · Families (270:10765).
class ReviewFilterChips extends StatelessWidget {
  const ReviewFilterChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ReviewFilter selected;
  final ValueChanged<ReviewFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          for (final f in ReviewFilter.values)
            AppChip(
              label: ReviewLabels.filter(f),
              selected: selected == f,
              onTap: () => onChanged(f),
            ),
        ],
      ),
    );
  }
}
