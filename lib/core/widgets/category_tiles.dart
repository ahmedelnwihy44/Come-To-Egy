import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';
import 'app_image.dart';
import '../utils/data_text.dart';

/// Category Mini Tile (Figma 109:11828): 62 dp circular photo with a 2 dp
/// gold ring and a 4 dp white inner ring, Caption/12 SemiBold label.
class CategoryMiniTile extends StatelessWidget {
  const CategoryMiniTile({
    super.key,
    required this.label,
    required this.imageUrl,
    required this.onTap,
  });

  final String label;
  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Column(
          spacing: AppSpacing.s8,
          children: [
            Container(
              width: AppSizes.miniTile,
              height: AppSizes.miniTile,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.lightBgSurface,
                border: Border.all(
                  color: AppColors.lightBgAccent,
                  width: AppSizes.borderThick,
                ),
              ),
              // The white inner ring sits between the gold border and the photo.
              padding: const EdgeInsets.all(
                AppSizes.miniTileRing - AppSizes.borderThick,
              ),
              child: ClipOval(child: AppImage(imageUrl)),
            ),
            Text(
              tr(label),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption12SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Category Tile (Figma 35:771): 140 dp photo card with a dark shade, name
/// (Body/16 SemiBold white) and pin + count.
class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.name,
    required this.countLabel,
    required this.imageUrl,
    required this.onTap,
  });

  final String name;
  final String countLabel;
  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(AppRadius.lg));
    return SizedBox(
      height: AppSizes.categoryTileHeight,
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(imageUrl),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.35, 1],
                  colors: [AppColors.transparent, AppColors.overlayTileShade],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(name),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body16SemiBold.copyWith(
                      color: AppColors.lightTextOnBrand,
                    ),
                  ),
                  Row(
                    spacing: AppSpacing.s4,
                    children: [
                      const AppIcon(
                        AppIcons.mapPin,
                        size: AppSizes.iconXs,
                        color: AppColors.overlayWhite90,
                      ),
                      Text(
                        tr(countLabel),
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.overlayWhite90,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap),
            ),
          ],
        ),
      ),
    );
  }
}
