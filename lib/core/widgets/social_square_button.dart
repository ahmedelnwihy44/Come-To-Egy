import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import 'app_icon.dart';

/// Social Square (Figma 27:804): 52 dp, white, 1 dp border/default, radius md,
/// brand logo (22 dp) in original colours.
class SocialSquareButton extends StatelessWidget {
  const SocialSquareButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  final String icon;
  final String semanticLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: const BorderSide(color: AppColors.lightBorderDefault),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            height: AppSizes.buttonLarge,
            child: Center(child: AppIcon(icon, size: AppSizes.iconSocial)),
          ),
        ),
      ),
    );
  }
}
