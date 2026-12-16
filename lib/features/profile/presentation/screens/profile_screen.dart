import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/main_nav_provider.dart';
import '../../../../providers/profile_provider.dart';
import '../profile_navigation.dart';
import '../widgets/account_sheets.dart';
import '../widgets/profile_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Profile tab (Figma 87:6854): avatar, name, email, Edit Profile and the
/// menu. Bottom nav visible.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ProfileProvider>().ensureLoaded();
    });
  }

  void _open(String route) => openProfilePage<void>(context, route);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();
    final profile = provider.profile;

    final menu = <Widget>[
      ProfileMenuRow(
        icon: AppIcons.route,
        label: AppStrings.myTrips,
        onTap: () => context.read<MainNavProvider>().select(MainTab.smartTrip),
      ),
      ProfileMenuRow(
        icon: AppIcons.images,
        label: AppStrings.memories,
        onTap: () => Navigator.of(context).pushNamed(RoutesManager.memories),
      ),
      ProfileMenuRow(
        icon: AppIcons.bookmark,
        label: AppStrings.menuSaved,
        onTap: () => Navigator.of(context).pushNamed(RoutesManager.saved),
      ),
      ProfileMenuRow(
        icon: AppIcons.star,
        label: AppStrings.menuMyReviews,
        onTap: () => _open(RoutesManager.myReviews),
      ),
      ProfileMenuRow(
        icon: AppIcons.heart,
        label: AppStrings.menuMyInterests,
        onTap: () => _open(RoutesManager.myInterests),
      ),
      ProfileMenuRow(
        icon: AppIcons.globe,
        label: AppStrings.menuLanguage,
        trailing: LanguageSwitch(
          value: provider.language,
          onChanged: provider.setLanguage,
        ),
      ),
      ProfileMenuRow(
        icon: AppIcons.bell,
        label: AppStrings.notifications,
        onTap: () => _open(RoutesManager.notificationSettings),
      ),
      ProfileMenuRow(
        icon: AppIcons.lock,
        label: AppStrings.menuChangePassword,
        onTap: () => _open(RoutesManager.changePassword),
      ),
      ProfileMenuRow(
        icon: AppIcons.eye,
        label: AppStrings.menuPrivacy,
        onTap: () => _open(RoutesManager.privacy),
      ),
      ProfileMenuRow(
        icon: AppIcons.info,
        label: AppStrings.menuHelpCenter,
        onTap: () => _open(RoutesManager.helpCenter),
      ),
      ProfileMenuRow(
        icon: AppIcons.landmark,
        label: AppStrings.menuAbout,
        onTap: () => _open(RoutesManager.aboutApp),
      ),
      ProfileMenuRow(
        icon: AppIcons.scrollText,
        label: AppStrings.menuTerms,
        onTap: () => _open(RoutesManager.termsAndPolicies),
      ),
      ProfileMenuRow(
        icon: AppIcons.trash,
        label: AppStrings.menuDeleteAccount,
        onTap: () => showDeleteAccountDialog(context),
      ),
      ProfileMenuRow(
        icon: AppIcons.logOut,
        label: AppStrings.menuLogout,
        destructive: true,
        showDivider: false,
        onTap: () => showLogoutSheet(context),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.lightBgBrand,
          onRefresh: provider.load,
          child: ListView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: AppSpacing.s10,
                ),
                child: Semantics(
                  header: true,
                  child: Text(
                    AppStrings.profile,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.heading20SemiBold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s16,
                  AppSpacing.s12,
                  AppSpacing.s16,
                  AppSpacing.s20,
                ),
                child: switch (provider.state) {
                  LoadState.loaded when profile != null => _Header(
                    name: profile.fullName,
                    email: profile.email,
                    photoUrl: profile.photoUrl,
                    onEdit: () => _open(RoutesManager.editProfile),
                  ),
                  LoadState.error => StateMessage(
                    icon: AppIcons.user,
                    title: AppStrings.profileLoadFailed,
                    message: provider.isNetworkError
                        ? AppStrings.errorNetworkBody
                        : AppStrings.errorGeneric,
                    onRetry: provider.load,
                  ),
                  _ => const _HeaderSkeleton(),
                },
              ),
              ...menu,
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.name,
    required this.email,
    required this.photoUrl,
    required this.onEdit,
  });

  final String name;
  final String email;
  final String? photoUrl;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.s6,
      children: [
        ProfileHeaderAvatar(photoUrl: photoUrl),
        const SizedBox(height: AppSpacing.s4),
        Text(
          tr(name),
          textAlign: TextAlign.center,
          style: AppTextStyles.heading20SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Text(
          tr(email),
          textAlign: TextAlign.center,
          style: AppTextStyles.body14Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.s4),
        Material(
          color: AppColors.lightBgBrandSubtle,
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onEdit,
            child: ConstrainedBox(
              // 40 dp tall pill; the row around it keeps a 48 dp target.
              constraints: const BoxConstraints(
                minHeight: AppSizes.buttonSmall,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    AppStrings.profileEditButton,
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: AppColors.lightTextBrand,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderSkeleton extends StatelessWidget {
  const _HeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      spacing: AppSpacing.s10,
      children: [
        SizedBox.square(
          dimension: AppSizes.profileAvatar,
          child: SkeletonBox(radius: AppRadius.full),
        ),
        SizedBox(
          width: AppSizes.skeletonTextShort,
          height: AppSpacing.s20,
          child: SkeletonBox(radius: AppRadius.sm),
        ),
        SizedBox(
          width: AppSizes.skeletonTextLong,
          height: AppSpacing.s16,
          child: SkeletonBox(radius: AppRadius.sm),
        ),
      ],
    );
  }
}
