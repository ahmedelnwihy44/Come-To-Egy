import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';

/// Search Bar (Figma 35:804), Default: bg/subtle pill with the placeholder
/// and a brand filter button. Tapping the bar opens search.
class AppSearchBar extends StatelessWidget {
  const AppSearchBar({
    super.key,
    required this.onTap,
    required this.onFilterTap,
  });

  final VoidCallback onTap;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lightBgSubtle,
      shape: const StadiumBorder(
        side: BorderSide(color: AppColors.lightBorderDefault),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: AppSizes.searchBar,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: AppSpacing.s16,
              end: AppSpacing.s6,
            ),
            child: Row(
              spacing: AppSpacing.s8,
              children: [
                const AppIcon(
                  AppIcons.search,
                  color: AppColors.lightIconSecondary,
                ),
                Expanded(
                  child: Text(
                    AppStrings.searchHint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body14Regular.copyWith(
                      color: AppColors.lightTextTertiary,
                    ),
                  ),
                ),
                _CircleAction(
                  icon: AppIcons.sliders,
                  label: AppStrings.filters,
                  background: AppColors.lightBgBrand,
                  iconColor: AppColors.lightIconOnBrand,
                  onTap: onFilterTap,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Search Bar, Active: surface pill with a 1.5 dp focus border, brand search
/// icon, the typed query and a clear button.
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
    this.focusNode,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;
  final FocusNode? focusNode;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.searchBar,
      padding: const EdgeInsetsDirectional.only(
        start: AppSpacing.s16,
        end: AppSpacing.s6,
      ),
      decoration: const ShapeDecoration(
        color: AppColors.lightBgSurface,
        shape: StadiumBorder(
          side: BorderSide(
            color: AppColors.lightBorderFocus,
            width: AppSizes.borderMedium,
          ),
        ),
      ),
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          const AppIcon(AppIcons.search, color: AppColors.lightIconBrand),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              autofocus: autofocus,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              textInputAction: TextInputAction.search,
              cursorColor: AppColors.lightBorderFocus,
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextPrimary,
              ),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: AppStrings.searchHint,
                hintStyle: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
            ),
          ),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, _) => value.text.isEmpty
                ? const SizedBox.shrink()
                : _CircleAction(
                    icon: AppIcons.x,
                    label: AppStrings.clearSearch,
                    background: AppColors.lightBgSubtle,
                    iconColor: AppColors.lightIconSecondary,
                    onTap: onClear,
                  ),
          ),
        ],
      ),
    );
  }
}

/// 36 dp circle button inside the search bar (filter / clear).
class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.icon,
    required this.label,
    required this.background,
    required this.iconColor,
    required this.onTap,
  });

  final String icon;
  final String label;
  final Color background;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: background,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: AppSizes.searchAction,
            child: Center(
              child: AppIcon(
                icon,
                size: AppSizes.iconSearchAction,
                color: iconColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
