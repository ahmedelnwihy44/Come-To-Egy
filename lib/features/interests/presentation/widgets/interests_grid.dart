import 'package:flutter/material.dart';

import '../../../../core/resources/dimens.dart';
import '../../../../core/widgets/interest_tile.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../data/models/interest_model.dart';

/// Centred 3-per-row wrap of Interest Tiles (Figma "Interests grid":
/// 103 × 92 tiles, 9 dp gaps). Tiles scale with the available width.
class InterestsGrid extends StatelessWidget {
  const InterestsGrid({
    super.key,
    required this.interests,
    required this.isSelected,
    required this.onToggle,
  });

  final List<InterestModel> interests;
  final bool Function(String id) isSelected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return _TileWrap(
      count: interests.length,
      builder: (i) {
        final interest = interests[i];
        return InterestTile(
          label: interest.name,
          image: interest.imageUrl,
          selected: isSelected(interest.id),
          onTap: () => onToggle(interest.id),
        );
      },
    );
  }
}

/// Loading state: the same grid made of pulsing placeholders.
class InterestsGridSkeleton extends StatelessWidget {
  const InterestsGridSkeleton({super.key, this.count = 8});

  final int count;

  @override
  Widget build(BuildContext context) {
    return _TileWrap(count: count, builder: (_) => const SkeletonBox());
  }
}

class _TileWrap extends StatelessWidget {
  const _TileWrap({required this.count, required this.builder});

  static const int _perRow = 3;

  final int count;
  final Widget Function(int index) builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width =
            (constraints.maxWidth - AppSpacing.s9 * (_perRow - 1)) / _perRow;
        final height =
            width * AppSizes.interestTileHeight / AppSizes.interestTileWidth;
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: AppSpacing.s9,
          runSpacing: AppSpacing.s9,
          children: [
            for (var i = 0; i < count; i++)
              SizedBox(width: width, height: height, child: builder(i)),
          ],
        );
      },
    );
  }
}
