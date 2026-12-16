import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../data/models/notification_model.dart';
import '../../../../core/utils/data_text.dart';

/// Notification Item (Figma 109:11874): unread rows are tinted
/// (bg/brand-subtle) and show a gold dot.
class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
    required this.notification,
    required this.now,
    required this.onTap,
  });

  final NotificationModel notification;
  final DateTime now;
  final VoidCallback onTap;

  static String iconFor(NotificationKind kind) => switch (kind) {
    NotificationKind.tripPlan => AppIcons.sparkles,
    NotificationKind.booking => AppIcons.ticket,
    NotificationKind.budget => AppIcons.wallet,
    NotificationKind.review => AppIcons.star,
    NotificationKind.newPlace => AppIcons.landmark,
    NotificationKind.weather => AppIcons.sun,
    NotificationKind.translation => AppIcons.globe,
  };

  @override
  Widget build(BuildContext context) {
    final unread = !notification.isRead;
    return Material(
      color: unread ? AppColors.lightBgBrandSubtle : AppColors.lightBgSurface,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s14,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s12,
            children: [
              Container(
                width: AppSizes.notificationIcon,
                height: AppSizes.notificationIcon,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: unread
                      ? AppColors.lightBgSurface
                      : AppColors.lightBgSubtle,
                ),
                child: AppIcon(
                  iconFor(notification.kind),
                  size: AppSizes.iconNotification,
                  color: AppColors.lightIconBrand,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s2,
                  children: [
                    Row(
                      spacing: AppSpacing.s8,
                      children: [
                        Expanded(
                          child: Text(
                            tr(notification.title),
                            style: AppTextStyles.body14SemiBold.copyWith(
                              color: AppColors.lightTextPrimary,
                            ),
                          ),
                        ),
                        Text(
                          Formatters.relativeTime(notification.createdAt, now),
                          style: AppTextStyles.caption12Regular.copyWith(
                            color: AppColors.lightTextTertiary,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      tr(notification.body),
                      style: AppTextStyles.body14Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (unread)
                Container(
                  width: AppSizes.unreadDot,
                  height: AppSizes.unreadDot,
                  decoration: const BoxDecoration(
                    color: AppColors.lightBgAccent,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
