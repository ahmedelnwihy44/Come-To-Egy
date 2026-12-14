import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/notifications_provider.dart';
import '../../data/models/notification_model.dart';
import '../widgets/notification_item.dart';

/// Notifications (Figma 110:12215): Today / Earlier groups, unread items
/// tinted with a gold dot, "Mark all as read".
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<NotificationsProvider>().load();
    });
  }

  Future<void> _run(Future<bool> Function() action) async {
    final ok = await action();
    if (!ok && mounted) showAppSnackBar(context, AppStrings.errorGeneric);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationsProvider>();
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.s16;

    final Widget body;
    switch (provider.state) {
      case LoadState.initial:
      case LoadState.loading:
        body = ListView.separated(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s16,
            AppSpacing.s16,
            bottom,
          ),
          itemCount: 5,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s12),
          itemBuilder: (_, _) => const SizedBox(
            height: AppSizes.notificationIcon + AppSpacing.s24,
            child: SkeletonBox(radius: AppRadius.md),
          ),
        );
      case LoadState.error:
        body = Padding(
          padding: EdgeInsets.only(bottom: bottom),
          child: ErrorStateView(
            isNetworkError: provider.isNetworkError,
            onRetry: provider.load,
          ),
        );
      case LoadState.empty:
        body = Padding(
          padding: EdgeInsets.only(bottom: bottom),
          child: const CenteredState(
            child: StateMessage(
              icon: AppIcons.bell,
              title: AppStrings.notificationsEmptyTitle,
              message: AppStrings.notificationsEmptyBody,
            ),
          ),
        );
      case LoadState.loaded:
        final today = provider.today;
        final earlier = provider.earlier;
        final canMarkAll = provider.unreadCount > 0;
        // "Mark all as read" sits on the first group's header.
        Widget header(String title, {required bool first}) => Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s16,
            AppSpacing.s16,
            AppSpacing.s8,
          ),
          child: SectionHeader(
            title: title,
            action: first && canMarkAll ? AppStrings.markAllAsRead : null,
            onAction: first && canMarkAll
                ? () => _run(provider.markAllRead)
                : null,
          ),
        );
        Widget item(NotificationModel n) => NotificationItem(
          notification: n,
          now: provider.now,
          onTap: () => _run(() => provider.markRead(n.id)),
        );
        body = ListView(
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            if (today.isNotEmpty) ...[
              header(AppStrings.today, first: true),
              ...today.map(item),
            ],
            if (earlier.isNotEmpty) ...[
              header(AppStrings.earlier, first: today.isEmpty),
              ...earlier.map(item),
            ],
          ],
        );
    }

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: Column(
        children: [
          const AppTopBar(title: AppStrings.notifications),
          Expanded(child: body),
        ],
      ),
    );
  }
}
