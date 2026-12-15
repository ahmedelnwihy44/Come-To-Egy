import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../providers/profile_provider.dart';
import '../../data/models/profile_models.dart';
import '../widgets/profile_widgets.dart';

/// One toggle row's content.
typedef _Toggle = ({SettingKey key, String icon, String title, String? body});

/// Notification settings (Figma 89:7600).
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  static const List<(String, List<_Toggle>)> _groups = [
    (
      AppStrings.groupSmartTrip,
      [
        (
          key: SettingKey.tripReminders,
          icon: AppIcons.calendar,
          title: AppStrings.setTripReminders,
          body: AppStrings.setTripRemindersBody,
        ),
        (
          key: SettingKey.budgetAlerts,
          icon: AppIcons.wallet,
          title: AppStrings.setBudgetAlerts,
          body: AppStrings.setBudgetAlertsBody,
        ),
        (
          key: SettingKey.midnightSummary,
          icon: AppIcons.clock,
          title: AppStrings.setMidnightSummary,
          body: AppStrings.setMidnightSummaryBody,
        ),
      ],
    ),
    (
      AppStrings.groupCommunity,
      [
        (
          key: SettingKey.reviewReplies,
          icon: AppIcons.star,
          title: AppStrings.setReviewReplies,
          body: AppStrings.setReviewRepliesBody,
        ),
        (
          key: SettingKey.savedPlaces,
          icon: AppIcons.bookmark,
          title: AppStrings.setSavedPlaces,
          body: AppStrings.setSavedPlacesBody,
        ),
      ],
    ),
    (
      AppStrings.groupOther,
      [
        (
          key: SettingKey.hotelDeals,
          icon: AppIcons.hotel,
          title: AppStrings.setHotelDeals,
          body: AppStrings.setHotelDealsBody,
        ),
        (
          key: SettingKey.emailUpdates,
          icon: AppIcons.mail,
          title: AppStrings.setEmailUpdates,
          body: AppStrings.setEmailUpdatesBody,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _SettingsPage(
      title: AppStrings.notificationsTitle,
      groups: [
        for (final (title, toggles) in _groups)
          (title, [for (final t in toggles) _toggleRow(context, t)]),
      ],
    );
  }
}

/// Privacy (Figma 89:7798).
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  static const List<(String, List<_Toggle>)> _groups = [
    (
      AppStrings.groupMyProfile,
      [
        (
          key: SettingKey.showNameOnReviews,
          icon: AppIcons.user,
          title: AppStrings.setShowName,
          body: AppStrings.setShowNameBody,
        ),
        (
          key: SettingKey.showCountry,
          icon: AppIcons.globe,
          title: AppStrings.setShowCountry,
          body: null,
        ),
        (
          key: SettingKey.publicReviewPhotos,
          icon: AppIcons.images,
          title: AppStrings.setPublicPhotos,
          body: AppStrings.setPublicPhotosBody,
        ),
      ],
    ),
    (
      AppStrings.groupDataPermissions,
      [
        (
          key: SettingKey.locationAccess,
          icon: AppIcons.mapPin,
          title: AppStrings.setLocation,
          body: AppStrings.setLocationBody,
        ),
        (
          key: SettingKey.cameraAccess,
          icon: AppIcons.camera,
          title: AppStrings.setCamera,
          body: AppStrings.setCameraBody,
        ),
        (
          key: SettingKey.keepScanHistory,
          icon: AppIcons.history,
          title: AppStrings.setScanHistory,
          body: AppStrings.setScanHistoryBody,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _SettingsPage(
      title: AppStrings.privacyTitle,
      groups: [
        for (final (title, toggles) in _groups)
          (title, [for (final t in toggles) _toggleRow(context, t)]),
        (
          AppStrings.groupYourData,
          [
            SettingsRow(
              icon: AppIcons.upload,
              title: AppStrings.downloadMyData,
              body: AppStrings.downloadMyDataBody,
              onTap: () => showAppSnackBar(context, AppStrings.comingSoon),
            ),
            SettingsRow(
              icon: AppIcons.scrollText,
              title: AppStrings.privacyPolicy,
              onTap: () => Navigator.of(
                context,
              ).pushNamed(RoutesManager.termsAndPolicies),
            ),
          ],
        ),
      ],
    );
  }
}

Widget _toggleRow(BuildContext context, _Toggle t) {
  final provider = context.watch<SettingsProvider>();
  return SettingsRow(
    key: ValueKey(t.key),
    icon: t.icon,
    title: t.title,
    body: t.body,
    value: provider.value(t.key),
    onChanged: (_) async {
      final ok = await provider.toggle(t.key);
      if (!ok && context.mounted) {
        showAppSnackBar(context, AppStrings.settingSaveFailed);
      }
    },
  );
}

class _SettingsPage extends StatelessWidget {
  const _SettingsPage({required this.title, required this.groups});

  final String title;
  final List<(String, List<Widget>)> groups;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: title),
      body: switch (provider.state) {
        LoadState.error => ErrorStateView(
          isNetworkError: provider.isNetworkError,
          onRetry: provider.load,
        ),
        LoadState.loaded => ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s8,
            AppSpacing.s16,
            MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
          ),
          children: [
            for (var i = 0; i < groups.length; i++) ...[
              if (i > 0) const SizedBox(height: AppSpacing.s20),
              SettingsGroup(title: groups[i].$1, rows: groups[i].$2),
            ],
          ],
        ),
        _ => ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.s16),
          children: const [
            SizedBox(
              height: AppSizes.reviewCardSkeleton,
              child: SkeletonBox(radius: AppRadius.lg),
            ),
            SizedBox(height: AppSpacing.s20),
            SizedBox(
              height: AppSizes.reviewCardSkeleton,
              child: SkeletonBox(radius: AppRadius.lg),
            ),
          ],
        ),
      },
    );
  }
}
