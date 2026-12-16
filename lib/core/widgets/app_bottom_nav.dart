import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';
import '../utils/data_text.dart';

/// One tab of the bottom nav.
class AppNavItemData {
  const AppNavItemData({required this.icon, required this.label});

  final String icon;
  final String label;
}

/// Bottom Nav (Figma 6:363): 80 dp surface bar with xl top corners and
/// Shadow/lg, 4 tabs around a "Scan" slot, and the Camera FAB (6:162)
/// raised 24 dp above the bar. [items] holds the 4 tabs in order; the first
/// two sit before the Scan slot, the last two after it.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
    required this.onScan,
  }) : assert(items.length == 4);

  final List<AppNavItemData> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    Widget tab(int i) => _NavItem(
      data: items[i],
      selected: i == selectedIndex,
      onTap: () => onSelect(i),
    );

    return SizedBox(
      height: AppSizes.bottomNavHeight + bottomInset,
      child: Stack(
        children: [
          Positioned.fill(
            top: AppSizes.bottomNavHeight - AppSizes.bottomNavBar,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.lightBgSurface,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.xl),
                ),
                boxShadow: AppShadows.lg,
              ),
            ),
          ),
          Positioned(
            top: AppSizes.bottomNavTabsTop,
            left: 0,
            right: 0,
            height: AppSizes.bottomNavTabs,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  tab(0),
                  tab(1),
                  _ScanSlot(onTap: onScan),
                  tab(2),
                  tab(3),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Center(child: CameraFab(onTap: onScan)),
          ),
        ],
      ),
    );
  }
}

/// Nav Item (Figma 6:147): 24 dp icon + Caption/12 SemiBold label.
/// Active = brand, inactive = text/secondary.
class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.data,
    required this.selected,
    required this.onTap,
  });

  final AppNavItemData data;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AppColors.lightIconBrand
        : AppColors.lightIconSecondary;
    return Semantics(
      button: true,
      selected: selected,
      label: data.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: AppSizes.navItemWidth / 2,
        child: SizedBox(
          width: AppSizes.navItemWidth,
          height: AppSizes.bottomNavTabs,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.s4,
            children: [
              AppIcon(data.icon, size: AppSizes.iconLg, color: color),
              Text(
                tr(data.label),
                maxLines: 1,
                overflow: TextOverflow.visible,
                softWrap: false,
                style: AppTextStyles.caption12SemiBold.copyWith(
                  color: selected
                      ? AppColors.lightTextBrand
                      : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Middle slot under the FAB: only the brand "Scan" label at the bottom.
class _ScanSlot extends StatelessWidget {
  const _ScanSlot({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      child: SizedBox(
        width: AppSizes.navItemWidth,
        height: AppSizes.bottomNavTabs,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Text(
            AppStrings.navScan,
            style: AppTextStyles.caption12SemiBold.copyWith(
              color: AppColors.lightTextBrand,
            ),
          ),
        ),
      ),
    );
  }
}

/// Camera FAB (Figma 6:162): 64 dp bg/brand circle, 4 dp white border,
/// scan-line icon, raised shadow.
class CameraFab extends StatelessWidget {
  const CameraFab({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppStrings.navScan,
      excludeSemantics: true,
      child: Container(
        width: AppSizes.cameraFab,
        height: AppSizes.cameraFab,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.lightBgSurface,
            width: AppSizes.cameraFabBorder,
          ),
          boxShadow: AppShadows.fab,
        ),
        child: Material(
          color: AppColors.lightBgBrand,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: const Center(
              child: AppIcon(
                AppIcons.scanLine,
                size: AppSizes.iconFab,
                color: AppColors.lightIconOnBrand,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
