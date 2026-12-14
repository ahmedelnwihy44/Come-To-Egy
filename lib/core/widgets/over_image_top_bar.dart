import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import 'app_top_bar.dart';

/// Top Bar, Over image (Figma 6:134): white circular back button on the
/// start side; share + heart on the end side. Sits under the status bar.
class OverImageTopBar extends StatelessWidget {
  const OverImageTopBar({
    super.key,
    required this.isSaved,
    required this.onShare,
    required this.onSave,
  });

  final bool isSaved;
  final VoidCallback onShare;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: AppSizes.heroTopBarHeight,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Row(
            spacing: AppSpacing.s8,
            children: [
              AppIconButton(
                icon: AppIcons.arrowLeft,
                mirrorInRtl: true,
                semanticLabel: MaterialLocalizations.of(
                  context,
                ).backButtonTooltip,
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              const Spacer(),
              AppIconButton(
                icon: AppIcons.share,
                semanticLabel: AppStrings.share,
                onPressed: onShare,
              ),
              AppIconButton(
                icon: isSaved ? AppIcons.heartFilled : AppIcons.heart,
                semanticLabel: AppStrings.save,
                iconColor: isSaved
                    ? AppColors.lightIconError
                    : AppColors.lightIconPrimary,
                onPressed: onSave,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
