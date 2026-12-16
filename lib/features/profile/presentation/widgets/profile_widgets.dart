import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/app_toggle.dart';
import '../../data/models/profile_models.dart';
import '../../../../core/utils/data_text.dart';

/// Profile menu row (Figma 98:8253): icon in a 48 dp circle, label and a
/// chevron; [destructive] is the red Logout row.
class ProfileMenuRow extends StatelessWidget {
  const ProfileMenuRow({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
    this.destructive = false,
    this.showDivider = true,
  });

  final String icon;
  final String label;
  final VoidCallback? onTap;

  /// Replaces the chevron (the language switch).
  final Widget? trailing;
  final bool destructive;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final row = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s16,
        vertical: AppSpacing.s12,
      ),
      decoration: showDivider
          ? const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.lightBorderDefault),
              ),
            )
          : null,
      child: Row(
        spacing: AppSpacing.s16,
        children: [
          Container(
            width: AppSizes.menuIcon,
            height: AppSizes.menuIcon,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: destructive
                  ? AppColors.lightBgErrorSubtle
                  : AppColors.lightBgSubtle,
              shape: BoxShape.circle,
            ),
            child: AppIcon(
              icon,
              size: AppSizes.iconMenu,
              color: destructive
                  ? AppColors.lightIconError
                  : AppColors.lightIconPrimary,
              mirrorInRtl: icon == AppIcons.logOut,
            ),
          ),
          Expanded(
            child: Text(
              tr(label),
              style: AppTextStyles.body16SemiBold.copyWith(
                color: destructive
                    ? AppColors.lightTextError
                    : AppColors.lightTextPrimary,
              ),
            ),
          ),
          if (trailing != null)
            trailing!
          else if (!destructive)
            const AppIcon(
              AppIcons.chevronRight,
              size: AppSizes.iconMenu,
              color: AppColors.lightIconPrimary,
              mirrorInRtl: true,
            ),
        ],
      ),
    );
    if (onTap == null) return row;
    return Semantics(
      button: true,
      child: InkWell(onTap: onTap, child: row),
    );
  }
}

/// EN | عربي pill switch on the Language row (98:8300).
class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final AppLanguage value;
  final ValueChanged<AppLanguage> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget segment(AppLanguage language, String label, String semantic) {
      final selected = value == language;
      return Semantics(
        selected: selected,
        button: true,
        label: semantic,
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onChanged(language),
          child: AnimatedContainer(
            duration: AppDurations.fast,
            width: AppSizes.languageSegmentWidth,
            height: AppSizes.languageSegmentHeight,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? AppColors.lightBgBrand : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Text(
              tr(label),
              style: AppTextStyles.caption12SemiBold.copyWith(
                color: selected
                    ? AppColors.lightTextOnBrand
                    : AppColors.lightTextSecondary,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(AppSizes.languageSwitchPadding),
      decoration: BoxDecoration(
        color: AppColors.lightBgSubtle,
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      // The switch keeps EN on the left in both directions (Figma).
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            segment(
              AppLanguage.english,
              AppStrings.languageEnglish,
              AppStrings.languageEnglishLabel,
            ),
            segment(
              AppLanguage.arabic,
              AppStrings.languageArabic,
              AppStrings.languageArabicLabel,
            ),
          ],
        ),
      ),
    );
  }
}

/// Group title ("SMART TRIP") above a white card of settings rows
/// (89:7626).
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({super.key, required this.title, required this.rows});

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s8,
      children: [
        Semantics(
          header: true,
          child: Text(
            tr(title),
            style: AppTextStyles.caption12SemiBold.copyWith(
              color: AppColors.lightTextTertiary,
            ),
          ),
        ),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.lightBgSurface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.lightBorderDefault),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              children: [
                for (var i = 0; i < rows.length; i++) ...[
                  if (i > 0)
                    const Divider(
                      height: AppSizes.borderThin,
                      thickness: AppSizes.borderThin,
                      indent: AppSpacing.s16,
                      endIndent: AppSpacing.s16,
                      color: AppColors.lightBorderDefault,
                    ),
                  rows[i],
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// One settings row: icon box, title + optional body, and a toggle or a
/// chevron (89:7629).
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    this.body,
    this.value,
    this.onChanged,
    this.onTap,
  }) : assert(value == null || onTap == null);

  final String icon;
  final String title;
  final String? body;

  /// Set for a toggle row.
  final bool? value;
  final ValueChanged<bool>? onChanged;

  /// Set for a link row (chevron).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isToggle = value != null;
    final content = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s16,
        vertical: AppSpacing.s14,
      ),
      child: Row(
        spacing: AppSpacing.s12,
        children: [
          Container(
            width: AppSizes.settingsIconBox,
            height: AppSizes.settingsIconBox,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.lightBgBrandSubtle,
              borderRadius: BorderRadius.circular(AppRadius.thumb),
            ),
            child: AppIcon(
              icon,
              size: AppSizes.iconSettings,
              color: AppColors.lightIconBrand,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr(title),
                  style: AppTextStyles.body14SemiBold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
                if (body != null)
                  Text(
                    tr(body!),
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextTertiary,
                    ),
                  ),
              ],
            ),
          ),
          if (isToggle)
            ExcludeSemantics(
              child: AppToggle(value: value!, onChanged: onChanged),
            )
          else
            const AppIcon(
              AppIcons.chevronRight,
              size: AppSizes.iconMd,
              color: AppColors.lightIconPrimary,
              mirrorInRtl: true,
            ),
        ],
      ),
    );

    if (isToggle) {
      // The whole row flips the toggle; one semantics node for both.
      return MergeSemantics(
        child: Semantics(
          toggled: value,
          child: InkWell(
            onTap: onChanged == null ? null : () => onChanged!(!value!),
            child: content,
          ),
        ),
      );
    }
    return Semantics(
      button: true,
      child: InkWell(onTap: onTap, child: content),
    );
  }
}

/// The user's photo, or their initials on gold (Edit profile 88:7068).
class ProfileInitialsAvatar extends StatelessWidget {
  const ProfileInitialsAvatar({
    super.key,
    required this.profile,
    this.photoUrl,
  });

  final UserProfile profile;

  /// Overrides the profile photo (a newly picked one).
  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    final photo = photoUrl ?? profile.photoUrl;
    return Container(
      width: AppSizes.editAvatar,
      height: AppSizes.editAvatar,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.lightBgAccent,
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.lightBgAccentSubtle,
          width: AppSizes.editAvatarRing,
        ),
      ),
      child: photo != null
          ? ClipOval(
              child: SizedBox.expand(child: AppImage(photo, fit: BoxFit.cover)),
            )
          : Text(
              tr(profile.initials),
              style: AppTextStyles.display32Bold.copyWith(
                color: AppColors.lightTextOnBrand,
              ),
            ),
    );
  }
}

/// Profile header avatar (98:8242): photo, or a user icon on brand-subtle.
class ProfileHeaderAvatar extends StatelessWidget {
  const ProfileHeaderAvatar({super.key, this.photoUrl});

  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.profileAvatar,
      height: AppSizes.profileAvatar,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        color: AppColors.lightBgBrandSubtle,
        shape: BoxShape.circle,
      ),
      child: photoUrl != null
          ? SizedBox.expand(child: AppImage(photoUrl!, fit: BoxFit.cover))
          : const AppIcon(
              AppIcons.user,
              size: AppSizes.iconProfileAvatar,
              color: AppColors.lightIconBrand,
            ),
    );
  }
}

/// Grey info note with an icon (Edit profile 88:7128).
class ProfileNote extends StatelessWidget {
  const ProfileNote({super.key, required this.text, this.icon = AppIcons.info});

  final String text;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: AppColors.lightBgSubtle,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s10,
        children: [
          AppIcon(
            icon,
            size: AppSizes.iconSettings,
            color: AppColors.lightIconSecondary,
          ),
          Expanded(
            child: Text(
              tr(text),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bottom bar holding the main button (Edit profile 88:7134).
class ProfileBottomBar extends StatelessWidget {
  const ProfileBottomBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s14,
        AppSpacing.s16,
        MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
      ),
      decoration: const BoxDecoration(
        color: AppColors.lightBgSurface,
        border: Border(top: BorderSide(color: AppColors.lightBorderDefault)),
      ),
      child: child,
    );
  }
}
