import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../data/models/memories.dart';
import '../../data/models/trip_model.dart';
import '../../../../core/utils/data_text.dart';

/// My Discoveries entry (50:5422): accent card, scan icon tile, chevron.
class DiscoveriesCard extends StatelessWidget {
  const DiscoveriesCard({super.key, required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: AppColors.lightBgAccentSubtle,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.tripCard),
          side: const BorderSide(color: AppColors.lightBgAccent),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s16),
            child: Row(
              spacing: AppSpacing.s14,
              children: [
                Container(
                  width: AppSizes.discoveriesIcon,
                  height: AppSizes.discoveriesIcon,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.lightBgAccent,
                    borderRadius: BorderRadius.circular(AppRadius.fundBox),
                  ),
                  child: const AppIcon(
                    AppIcons.scanLine,
                    size: AppSizes.iconDiscoveries,
                    color: AppColors.lightTextOnAccent,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.s2,
                    children: [
                      Text(
                        AppStrings.myDiscoveries,
                        style: AppTextStyles.body16SemiBold.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                      Text(
                        tr(AppStrings.myDiscoveriesBody(count)),
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const AppIcon(
                  AppIcons.chevronRight,
                  color: AppColors.lightIconSecondary,
                  mirrorInRtl: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Trip folder card (50:5439): cover (or the empty image tile), "Active"
/// badge, name and "9 photos · 5 places".
class FolderCard extends StatelessWidget {
  const FolderCard({super.key, required this.folder, required this.onTap});

  final MemoryFolder folder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final meta = folder.photoCount == 0
        ? folder.status == TripStatus.upcoming
              ? AppStrings.noPhotosYetStatus(AppStrings.tripUpcoming)
              : AppStrings.noPhotosYet
        : AppStrings.folderCount(folder.photoCount, folder.placeCount);
    final radius = BorderRadius.circular(AppRadius.lg);

    return Semantics(
      button: true,
      label: '${folder.name}, $meta',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s8,
          children: [
            SizedBox(
              height: AppSizes.folderCover,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (folder.coverUrl == null)
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.lightBgSubtle,
                        borderRadius: radius,
                      ),
                      child: const Center(
                        child: AppIcon(
                          AppIcons.image,
                          size: AppSizes.iconFolderEmpty,
                          color: AppColors.lightIconSecondary,
                        ),
                      ),
                    )
                  else
                    PlaceImage(folder.coverUrl, borderRadius: radius),
                  if (folder.status == TripStatus.active)
                    PositionedDirectional(
                      top: AppSpacing.s8,
                      start: AppSpacing.s8,
                      child: AppBadge(
                        label: AppStrings.activeBadge,
                        type: AppBadgeType.accent,
                      ),
                    ),
                ],
              ),
            ),
            Text(
              tr(folder.name),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.body14SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
            Text(
              tr(meta),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Two-column grid with 12 / 16 gaps (50:5438).
class TwoColumnGrid extends StatelessWidget {
  const TwoColumnGrid({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - AppSpacing.s12) / 2;
        return Wrap(
          spacing: AppSpacing.s12,
          runSpacing: AppSpacing.s16,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}

/// A visited place in a trip folder (50:5546): name, day, photos in a
/// three-column grid and the dashed "Add" tile.
class MemoryPlaceSection extends StatelessWidget {
  const MemoryPlaceSection({
    super.key,
    required this.place,
    required this.adding,
    required this.onAdd,
    required this.onOpenPhoto,
  });

  final MemoryPlace place;

  /// Photos are uploading to this place.
  final bool adding;
  final VoidCallback? onAdd;
  final ValueChanged<int> onOpenPhoto;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s10,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr(place.name),
              style: AppTextStyles.body16SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
            Text(
              tr(
                AppStrings.dayTitle(
                  place.dayNumber,
                  Formatters.weekdayDayMonth(place.date),
                ),
              ),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final size = (constraints.maxWidth - 2 * AppSpacing.s8) / 3;
            return Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                for (var i = 0; i < place.photos.length; i++)
                  SizedBox.square(
                    dimension: size,
                    child: _PhotoTile(
                      photo: place.photos[i],
                      label: AppStrings.memoryPhotoLabel(place.name, i + 1),
                      onTap: () => onOpenPhoto(i),
                    ),
                  ),
                SizedBox.square(
                  dimension: size,
                  child: _AddTile(adding: adding, onTap: onAdd),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.photo,
    required this.label,
    required this.onTap,
  });

  final MemoryPhoto photo;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.md);
    return Semantics(
      button: true,
      image: true,
      label: photo.fromScan ? '$label, ${AppStrings.scanTag}' : label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: photo.id,
              child: PlaceImage(photo.imageUrl, borderRadius: radius),
            ),
            if (photo.fromScan)
              const PositionedDirectional(
                start: AppSpacing.s6,
                bottom: AppSpacing.s6,
                child: _ScanTag(),
              ),
          ],
        ),
      ),
    );
  }
}

/// "Scan" tag on photos taken with Scan (50:5568).
class _ScanTag extends StatelessWidget {
  const _ScanTag();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s6,
        vertical: AppSpacing.s2,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.s4,
        children: [
          const AppIcon(
            AppIcons.scanLine,
            size: AppSizes.iconLockSm,
            color: AppColors.lightIconBrand,
          ),
          Text(
            AppStrings.scanTag,
            style: AppTextStyles.caption12SemiBold.copyWith(
              color: AppColors.lightTextBrand,
            ),
          ),
        ],
      ),
    );
  }
}

/// Dashed "+ Add" tile (50:5555); a spinner while uploading.
class _AddTile extends StatelessWidget {
  const _AddTile({required this.adding, required this.onTap});

  final bool adding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.md);
    return Semantics(
      button: true,
      label: AppStrings.addPhotos,
      enabled: onTap != null && !adding,
      excludeSemantics: true,
      child: CustomPaint(
        painter: DashedBorderPainter(radius: AppRadius.md),
        child: Material(
          color: AppColors.lightBgCanvas,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: adding ? null : onTap,
            child: Center(
              child: adding
                  ? const SizedBox.square(
                      dimension: AppSizes.iconAddPhoto,
                      child: CircularProgressIndicator(
                        strokeWidth: AppSizes.borderMedium,
                        color: AppColors.lightIconBrand,
                      ),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppSpacing.s4,
                      children: [
                        const AppIcon(
                          AppIcons.plus,
                          size: AppSizes.iconAddPhoto,
                          color: AppColors.lightIconBrand,
                        ),
                        Text(
                          AppStrings.add,
                          style: AppTextStyles.caption12SemiBold.copyWith(
                            color: AppColors.lightTextBrand,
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

/// 1 dp dashed outline drawn over a tile (border/strong by default).
class DashedBorderPainter extends CustomPainter {
  const DashedBorderPainter({
    required this.radius,
    this.color = AppColors.lightBorderStrong,
  });

  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSizes.borderThin;
    final rect = Offset.zero & size;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          rect.deflate(AppSizes.borderThin / 2),
          Radius.circular(radius),
        ),
      );
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = distance + AppSizes.dashLength;
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance = next + AppSizes.dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(DashedBorderPainter oldDelegate) =>
      oldDelegate.radius != radius || oldDelegate.color != color;
}

/// Memories while loading.
class MemoriesSkeleton extends StatelessWidget {
  const MemoriesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s8,
        AppSpacing.s16,
        AppSpacing.s24,
      ),
      children: [
        const SizedBox(
          height: 86,
          child: SkeletonBox(radius: AppRadius.tripCard),
        ),
        const SizedBox(height: AppSpacing.s20),
        const SizedBox(
          height: 32,
          width: 160,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: SizedBox(
              width: 160,
              height: 24,
              child: SkeletonBox(radius: AppRadius.xs),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s20),
        TwoColumnGrid(
          children: [
            for (var i = 0; i < 4; i++)
              const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s8,
                children: [
                  SizedBox(
                    height: AppSizes.folderCover,
                    child: SkeletonBox(radius: AppRadius.lg),
                  ),
                  SizedBox(
                    height: 18,
                    child: SkeletonBox(radius: AppRadius.xs),
                  ),
                  SizedBox(
                    height: 14,
                    child: SkeletonBox(radius: AppRadius.xs),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

/// Trip folder while loading: chips and photo tiles.
class TripFolderSkeleton extends StatelessWidget {
  const TripFolderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s8,
        AppSpacing.s16,
        AppSpacing.s24,
      ),
      children: [
        Row(
          spacing: AppSpacing.s8,
          children: [
            for (final width in const [84.0, 68.0, 68.0])
              SizedBox(
                width: width,
                height: AppSizes.chip,
                child: const SkeletonBox(radius: AppRadius.full),
              ),
          ],
        ),
        for (var group = 0; group < 2; group++) ...[
          const SizedBox(height: AppSpacing.s20),
          const SizedBox(
            width: 180,
            height: 44,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: SizedBox(
                width: 180,
                height: 36,
                child: SkeletonBox(radius: AppRadius.xs),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s10),
          LayoutBuilder(
            builder: (context, constraints) {
              final size = (constraints.maxWidth - 2 * AppSpacing.s8) / 3;
              return Row(
                spacing: AppSpacing.s8,
                children: [
                  for (var i = 0; i < 3; i++)
                    SizedBox.square(
                      dimension: size,
                      child: const SkeletonBox(radius: AppRadius.md),
                    ),
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}
