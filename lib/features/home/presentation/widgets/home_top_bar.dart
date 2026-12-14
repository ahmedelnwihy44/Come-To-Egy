import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../providers/main_nav_provider.dart';

/// Top Bar, Large (Figma 6:134): greeting + "Explore Egypt", bell
/// (→ Notifications) and avatar (→ Profile tab).
class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final fullName = context.select<AuthProvider, String?>(
      (p) => p.user?.fullName,
    );
    final firstName = fullName?.trim().split(' ').first;
    final greeting = (firstName == null || firstName.isEmpty)
        ? AppStrings.welcomeGuest
        : AppStrings.welcomeBack(firstName);

    return SizedBox(
      height: AppSizes.topBarLarge,
      child: Padding(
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
                    greeting,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body14Regular.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                  Text(
                    AppStrings.exploreEgypt,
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
      ),
    );
  }
}
