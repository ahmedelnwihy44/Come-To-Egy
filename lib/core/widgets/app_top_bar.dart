import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';
import '../utils/data_text.dart';

/// Top Bar, Default (Figma 6:134): 64 dp, back Icon Button on the start side,
/// centred Heading/20 SemiBold title. The back arrow flips in Arabic.
/// [action] fills the end slot (e.g. the "more" Icon Button on Plan review).
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({super.key, required this.title, this.onBack, this.action});

  final String title;
  final VoidCallback? onBack;
  final Widget? action;

  @override
  Size get preferredSize => const Size.fromHeight(AppSizes.topBar);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: AppSizes.topBar,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Row(
            children: [
              AppIconButton(
                icon: AppIcons.arrowLeft,
                mirrorInRtl: true,
                semanticLabel: MaterialLocalizations.of(
                  context,
                ).backButtonTooltip,
                onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              ),
              Expanded(
                child: Text(
                  tr(title),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.heading20SemiBold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
              ),
              // Without an action an empty slot keeps the title centred
              // (Figma: opacity 0).
              action ?? const SizedBox(width: AppSizes.iconButton),
            ],
          ),
        ),
      ),
    );
  }
}

/// Icon Button (Figma 4:198), Outline: 40 dp white circle, 1 dp border.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.semanticLabel,
    this.mirrorInRtl = false,
    this.iconColor = AppColors.lightIconPrimary,
  });

  final String icon;
  final VoidCallback? onPressed;
  final String? semanticLabel;
  final bool mirrorInRtl;

  /// Icon tint; e.g. icon/error for a saved heart.
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: AppColors.lightBgSurface,
        shape: const CircleBorder(
          side: BorderSide(color: AppColors.lightBorderDefault),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: AppSizes.iconButton,
            child: Center(
              child: AppIcon(icon, color: iconColor, mirrorInRtl: mirrorInRtl),
            ),
          ),
        ),
      ),
    );
  }
}
