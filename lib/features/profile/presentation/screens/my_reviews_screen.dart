import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/photo_viewer.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/rating_stars.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/profile_provider.dart';
import '../../../home/presentation/home_navigation.dart';
import '../../../hotels/presentation/hotels_navigation.dart';
import '../../data/models/profile_models.dart';
import '../../../../core/utils/data_text.dart';

/// My reviews (Figma 88:7304): totals, a filter and the user's reviews
/// with Edit and Delete.
class MyReviewsScreen extends StatelessWidget {
  const MyReviewsScreen({super.key, this.now});

  /// For tests; "2 days ago" is counted from it.
  final DateTime? now;

  Future<void> _delete(BuildContext context, MyReview review) async {
    final provider = context.read<MyReviewsProvider>();
    final ok = await provider.delete(review);
    if (!context.mounted) return;
    if (!ok) {
      showAppSnackBar(context, AppStrings.reviewDeleteFailed);
      return;
    }
    showAppSnackBar(
      context,
      AppStrings.reviewDeleted,
      actionLabel: AppStrings.undo,
      onAction: () => provider.restore(review),
    );
  }

  void _open(BuildContext context, MyReview review) =>
      review.target == ReviewTarget.hotel
      ? openHotelDetails(context, review.targetId)
      : openPlaceDetails(context, review.targetId);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MyReviewsProvider>();
    final today = now ?? DateTime.now();

    final Widget body = switch (provider.state) {
      LoadState.error => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.empty => CenteredState(
        child: StateMessage(
          icon: AppIcons.star,
          title: AppStrings.myReviewsEmptyTitle,
          message: AppStrings.myReviewsEmptyBody,
        ),
      ),
      LoadState.loaded => ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s8,
          AppSpacing.s16,
          MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
        ),
        children: [
          _Stats(
            reviews: provider.reviewCount,
            photos: provider.photoCount,
            helpful: provider.helpfulCount,
          ),
          const SizedBox(height: AppSpacing.s16),
          Wrap(
            spacing: AppSpacing.s8,
            children: [
              for (final f in MyReviewsFilter.values)
                AppChip(
                  label: switch (f) {
                    MyReviewsFilter.all => AppStrings.all,
                    MyReviewsFilter.landmarks => AppStrings.filterLandmarks,
                    MyReviewsFilter.hotels => AppStrings.filterHotels,
                  },
                  selected: provider.filter == f,
                  onTap: () => provider.setFilter(f),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.s16),
          if (provider.visible.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s24),
              child: Text(
                AppStrings.myReviewsFilterEmpty,
                textAlign: TextAlign.center,
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
            ),
          for (final r in provider.visible)
            Padding(
              key: ValueKey(r.id),
              padding: const EdgeInsets.only(bottom: AppSpacing.s12),
              child: _MyReviewCard(
                review: r,
                dateLabel: _dateLabel(r.date, today),
                onOpen: () => _open(context, r),
                onEdit: () => showAppSnackBar(context, AppStrings.comingSoon),
                onDelete: () => _delete(context, r),
              ),
            ),
        ],
      ),
      _ => const _Skeleton(),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.myReviewsTitle),
      body: body,
    );
  }

  /// "2 days ago" within a week, else "Dec 2026".
  static String _dateLabel(DateTime date, DateTime now) {
    final days = DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(date.year, date.month, date.day)).inDays;
    return days >= 0 && days < 7
        ? AppStrings.reviewDaysAgo(days)
        : Formatters.monthYear(date);
  }
}

class _Stats extends StatelessWidget {
  const _Stats({
    required this.reviews,
    required this.photos,
    required this.helpful,
  });

  final int reviews;
  final int photos;
  final int helpful;

  @override
  Widget build(BuildContext context) {
    Widget stat(int value, String label) => Expanded(
      child: Column(
        children: [
          Text(
            Formatters.thousands(value),
            style: AppTextStyles.heading20SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
          Text(
            tr(label),
            style: AppTextStyles.caption12Regular.copyWith(
              color: AppColors.lightTextTertiary,
            ),
          ),
        ],
      ),
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s14),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: Row(
        children: [
          stat(reviews, AppStrings.statReviews),
          stat(photos, AppStrings.statPhotos),
          stat(helpful, AppStrings.statHelpfulVotes),
        ],
      ),
    );
  }
}

enum _MenuAction { open, edit, delete }

class _MyReviewCard extends StatelessWidget {
  const _MyReviewCard({
    required this.review,
    required this.dateLabel,
    required this.onOpen,
    required this.onEdit,
    required this.onDelete,
  });

  final MyReview review;
  final String dateLabel;
  final VoidCallback onOpen;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isHotel = review.target == ReviewTarget.hotel;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.s16,
        AppSpacing.s12,
        AppSpacing.s4,
        AppSpacing.s12,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: AppSpacing.s10,
            children: [
              GestureDetector(
                onTap: onOpen,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: SizedBox.square(
                    dimension: AppSizes.reviewTargetThumb,
                    child: PlaceImage(review.targetImageUrl),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(review.targetName),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body14SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Row(
                      spacing: AppSpacing.s6,
                      children: [
                        AppBadge(
                          label: isHotel
                              ? AppStrings.tagHotel
                              : AppStrings.tagLandmark,
                          type: isHotel
                              ? AppBadgeType.brand
                              : AppBadgeType.accent,
                        ),
                        Text(
                          tr(dateLabel),
                          style: AppTextStyles.caption12Regular.copyWith(
                            color: AppColors.lightTextTertiary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<_MenuAction>(
                tooltip: AppStrings.reviewOptions,
                color: AppColors.lightBgSurface,
                icon: const AppIcon(
                  AppIcons.moreVertical,
                  size: AppSizes.iconMd,
                  color: AppColors.lightIconSecondary,
                ),
                onSelected: (a) => switch (a) {
                  _MenuAction.open => onOpen(),
                  _MenuAction.edit => onEdit(),
                  _MenuAction.delete => onDelete(),
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: _MenuAction.open,
                    child: Text(tr(AppStrings.openTarget(review.targetName))),
                  ),
                  PopupMenuItem(
                    value: _MenuAction.edit,
                    child: Text(AppStrings.edit),
                  ),
                  PopupMenuItem(
                    value: _MenuAction.delete,
                    child: Text(AppStrings.delete),
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppSpacing.s12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.s8),
                RatingStars(value: review.rating),
                const SizedBox(height: AppSpacing.s8),
                Text(
                  tr(review.title),
                  style: AppTextStyles.body16SemiBold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.s4),
                Text(
                  tr(review.text),
                  style: AppTextStyles.body14Regular.copyWith(
                    color: AppColors.lightTextSecondary,
                  ),
                ),
                if (review.photos.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.s12),
                  SizedBox(
                    height: AppSizes.reviewPhoto,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: review.photos.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: AppSpacing.s8),
                      itemBuilder: (context, i) => Semantics(
                        button: true,
                        label: AppStrings.photoXofY(
                          i + 1,
                          review.photos.length,
                        ),
                        excludeSemantics: true,
                        child: GestureDetector(
                          onTap: () => showPhotoViewer(
                            context,
                            sources: review.photos,
                            initialIndex: i,
                            title: review.targetName,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                              AppRadius.thumb,
                            ),
                            child: SizedBox.square(
                              dimension: AppSizes.reviewPhoto,
                              child: PlaceImage(review.photos[i]),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.s12),
                const Divider(
                  height: AppSizes.borderThin,
                  color: AppColors.lightBorderDefault,
                ),
                Row(
                  children: [
                    const AppIcon(
                      AppIcons.heart,
                      size: AppSizes.iconXs,
                      color: AppColors.lightIconSecondary,
                    ),
                    const SizedBox(width: AppSpacing.s6),
                    Expanded(
                      child: Text(
                        tr(AppStrings.foundHelpful(review.helpfulCount)),
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                    ),
                    _FooterAction(
                      icon: AppIcons.pencil,
                      label: AppStrings.edit,
                      color: AppColors.lightTextBrand,
                      onTap: onEdit,
                    ),
                    _FooterAction(
                      icon: AppIcons.trash,
                      label: AppStrings.delete,
                      color: AppColors.lightTextError,
                      onTap: onDelete,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterAction extends StatelessWidget {
  const _FooterAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.minTouchTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s4,
              children: [
                AppIcon(icon, size: AppSizes.iconXs, color: color),
                Text(
                  tr(label),
                  style: AppTextStyles.caption12SemiBold.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.s16),
      children: const [
        SizedBox(
          height: AppSizes.reviewPhoto,
          child: SkeletonBox(radius: AppRadius.lg),
        ),
        SizedBox(height: AppSpacing.s16),
        SizedBox(
          height: AppSizes.reviewCardSkeleton,
          child: SkeletonBox(radius: AppRadius.lg),
        ),
        SizedBox(height: AppSpacing.s12),
        SizedBox(
          height: AppSizes.reviewCardSkeleton,
          child: SkeletonBox(radius: AppRadius.lg),
        ),
      ],
    );
  }
}
