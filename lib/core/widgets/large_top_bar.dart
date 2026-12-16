import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/main_nav_provider.dart';
import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import '../routes/routes_manager.dart';
import 'app_top_bar.dart';
import '../utils/data_text.dart';

/// Top Bar, Large (Figma 6:134): small [subtitle] over a Heading/24 [title],
/// bell (→ Notifications) and avatar (→ Profile tab). Used by Home
/// ("Welcome back, Sara / Explore Egypt") and My trips ("Smart Trip / My Trips").
class LargeTopBar extends StatelessWidget {
  const LargeTopBar({
    super.key,
    required this.subtitle,
    required this.title,
    this.backgroundColor,
  });

  final String subtitle;
  final String title;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.topBarLarge,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr(subtitle),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body14Regular.copyWith(
                    color: AppColors.lightTextSecondary,
                  ),
                ),
                Text(
                  tr(title),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.heading24Bold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
              ],
            ),
          ),
          AppIconButton(
            icon: AppIcons.bell,
            semanticLabel: AppStrings.notifications,
            onPressed: () =>
                Navigator.of(context).pushNamed(RoutesManager.notifications),
          ),
          Semantics(
            button: true,
            label: AppStrings.profile,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () =>
                  context.read<MainNavProvider>().select(MainTab.profile),
              child: const SizedBox.square(
                dimension: AppSizes.avatar,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.lightBgAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
