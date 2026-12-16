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
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/scan_provider.dart';
import '../../data/models/scan_record.dart';
import '../scan_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// Recent scans (76:6167): filter chips, Today / Yesterday / Earlier
/// groups, a 30-day note. Tapping a scan opens its result page.
class RecentScansScreen extends StatelessWidget {
  const RecentScansScreen({super.key});

  Future<void> _clear(BuildContext context) async {
    final provider = context.read<RecentScansProvider>();
    final ok = await showDialog<bool>(
      context: context,
      useRootNavigator: true,
      barrierColor: AppColors.overlayScrim,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        title: Text(
          AppStrings.clearRecentTitle,
          style: AppTextStyles.heading20SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        content: Text(
          AppStrings.clearRecentBody,
          style: AppTextStyles.body14Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.lightTextSecondary,
              textStyle: AppTextStyles.body14SemiBold,
            ),
            child: Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.lightTextError,
              textStyle: AppTextStyles.body14SemiBold,
            ),
            child: Text(AppStrings.clear),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    if (!await provider.clearAll() && context.mounted) {
      showAppSnackBar(context, AppStrings.clearRecentFailed);
    }
  }

  Future<void> _open(BuildContext context, ScanRecord scan) async {
    final provider = context.read<RecentScansProvider>();
    final updated = await openScanResult(context, scan);
    if (updated != null) provider.replace(updated);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecentScansProvider>();
    final hasScans = provider.all.isNotEmpty;

    final Widget body = switch (provider.state) {
      LoadState.error => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.empty => CenteredState(
        child: StateMessage(
          icon: AppIcons.scanLine,
          title: AppStrings.noScansTitle,
          message: AppStrings.noScansBody,
        ),
      ),
      LoadState.loaded => _List(
        provider: provider,
        onOpen: (scan) => _open(context, scan),
      ),
      _ => const _Skeleton(),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      body: Column(
        children: [
          AppTopBar(
            title: AppStrings.recentScans,
            action: AppIconButton(
              icon: AppIcons.trash,
              semanticLabel: AppStrings.clearRecentScans,
              onPressed: hasScans ? () => _clear(context) : null,
            ),
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}

class _List extends StatelessWidget {
  const _List({required this.provider, required this.onOpen});

  final RecentScansProvider provider;
  final ValueChanged<ScanRecord> onOpen;

  static String _filterLabel(ScanFilter f) => switch (f) {
    ScanFilter.all => AppStrings.all,
    ScanFilter.savedToTrips => AppStrings.filterSavedToTrips,
    ScanFilter.discoveries => AppStrings.filterDiscoveries,
    ScanFilter.notSaved => AppStrings.filterNotSaved,
  };

  static String _groupLabel(ScanGroup g) => switch (g) {
    ScanGroup.today => AppStrings.today,
    ScanGroup.yesterday => AppStrings.yesterday,
    ScanGroup.earlier => AppStrings.earlier,
  };

  @override
  Widget build(BuildContext context) {
    final groups = provider.groups;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return ListView(
      padding: EdgeInsets.only(top: AppSpacing.s8, bottom: bottom + 32),
      children: [
        SizedBox(
          height: AppSizes.chip,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
            itemCount: ScanFilter.values.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s8),
            itemBuilder: (context, i) {
              final f = ScanFilter.values[i];
              return AppChip(
                label: _filterLabel(f),
                selected: provider.filter == f,
                onTap: () => provider.setFilter(f),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.s20),
        if (groups.isEmpty)
          Padding(
            padding: EdgeInsets.all(AppSpacing.s24),
            child: StateMessage(
              icon: AppIcons.search,
              title: AppStrings.noScansInFilter,
              message: AppStrings.noScansInFilterBody,
            ),
          ),
        for (final (group, scans) in groups) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s8,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    tr(_groupLabel(group)),
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
                  decoration: BoxDecoration(
                    color: AppColors.lightBgSurface,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(color: AppColors.lightBorderDefault),
                  ),
                  child: Column(
                    children: [
                      for (final (i, scan) in scans.indexed) ...[
                        if (i > 0)
                          const Divider(
                            height: 1,
                            thickness: 1,
                            indent: AppSpacing.s12,
                            endIndent: AppSpacing.s12,
                            color: AppColors.lightBorderDefault,
                          ),
                        _ScanRow(
                          scan: scan,
                          when: group == ScanGroup.earlier
                              ? Formatters.dayMonth(scan.scannedAt)
                              : Formatters.time12h(scan.scannedAt),
                          onTap: () => onOpen(scan),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s20),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.s12),
            decoration: BoxDecoration(
              color: AppColors.lightBgSubtle,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s8,
              children: [
                const AppIcon(
                  AppIcons.info,
                  size: AppSizes.iconSearchAction,
                  color: AppColors.lightIconSecondary,
                ),
                Expanded(
                  child: Text(
                    AppStrings.recentScansNote,
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ScanRow extends StatelessWidget {
  const _ScanRow({required this.scan, required this.when, required this.onTap});

  final ScanRecord scan;
  final String when;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (badge, type) = switch (scan.status) {
      ScanSaveStatus.savedToTrip => (
        AppStrings.badgeSavedToTrip,
        AppBadgeType.success,
      ),
      ScanSaveStatus.discoveries => (
        AppStrings.badgeInDiscoveries,
        AppBadgeType.accent,
      ),
      ScanSaveStatus.notSaved => (
        AppStrings.badgeNotSaved,
        AppBadgeType.neutral,
      ),
    };
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s10,
        ),
        child: Row(
          spacing: AppSpacing.s12,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: SizedBox.square(
                dimension: AppSizes.scanThumb,
                child: AppImage(scan.photoUrl),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.s2,
                children: [
                  Text(
                    tr(scan.name),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                  Text(
                    tr(AppStrings.scanRowLine(scan.locationLabel, when)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                  AppBadge(label: badge, type: type),
                ],
              ),
            ),
            const AppIcon(
              AppIcons.chevronRight,
              size: AppSizes.iconMd,
              color: AppColors.lightIconSecondary,
              mirrorInRtl: true,
            ),
          ],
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
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s8,
        AppSpacing.s16,
        AppSpacing.s16,
      ),
      children: [
        const SizedBox(
          height: AppSizes.chip,
          child: SkeletonBox(radius: AppRadius.full),
        ),
        const SizedBox(height: AppSpacing.s20),
        for (var i = 0; i < 4; i++) ...[
          const SizedBox(height: 76, child: SkeletonBox()),
          const SizedBox(height: AppSpacing.s8),
        ],
      ],
    );
  }
}
