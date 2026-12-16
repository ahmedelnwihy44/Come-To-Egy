import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';
import 'app_image.dart';
import '../utils/data_text.dart';

/// Interest Tile (Figma 18:431): photo, bottom scrim, label and a check
/// circle. Selected adds a 3 dp brand border, a 30% brand tint and a filled
/// check. Used as the selectable "chip" for interests.
class InterestTile extends StatelessWidget {
  const InterestTile({
    super.key,
    required this.label,
    required this.image,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String image;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.lg);

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppDurations.fast,
          foregroundDecoration: BoxDecoration(
            borderRadius: radius,
            border: selected
                ? Border.all(
                    color: AppColors.lightBgBrand,
                    width: AppSizes.borderSelected,
                  )
                : null,
          ),
          decoration: BoxDecoration(
            color: AppColors.lightBgSubtle,
            borderRadius: radius,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(image),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.overlayImageScrimStart,
                      AppColors.overlayImageScrimEnd,
                    ],
                    stops: [0.3, 1],
                  ),
                ),
              ),
              AnimatedOpacity(
                duration: AppDurations.fast,
                opacity: selected ? 1 : 0,
                child: const ColoredBox(color: AppColors.overlayBrandTint),
              ),
              PositionedDirectional(
                start: AppSpacing.s10,
                end: AppSpacing.s10,
                bottom: AppSpacing.s8,
                child: Text(
                  tr(label),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.tileLabel.copyWith(
                    color: AppColors.lightTextOnBrand,
                  ),
                ),
              ),
              PositionedDirectional(
                top: AppSpacing.s8,
                end: AppSpacing.s8,
                child: _CheckCircle(selected: selected),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CheckCircle extends StatelessWidget {
  const _CheckCircle({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppDurations.fast,
      width: AppSizes.tileCheck,
      height: AppSizes.tileCheck,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppColors.lightBgBrand : AppColors.overlayCheck,
        border: Border.all(
          color: AppColors.lightIconOnBrand,
          width: AppSizes.borderThick,
        ),
      ),
      child: selected
          ? const AppIcon(
              AppIcons.check,
              size: AppSizes.iconXs,
              color: AppColors.lightIconOnBrand,
            )
          : null,
    );
  }
}
