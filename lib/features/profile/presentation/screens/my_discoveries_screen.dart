import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/photo_viewer.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/profile_provider.dart';
import '../../data/models/profile_models.dart';
import '../widgets/profile_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// My Discoveries (Figma 88:7577): Scan photos saved outside any trip.
class MyDiscoveriesScreen extends StatelessWidget {
  const MyDiscoveriesScreen({super.key, this.now});

  /// For tests; "Today" is counted from it.
  final DateTime? now;

  void _scan(BuildContext context) => Navigator.of(
    context,
    rootNavigator: true,
  ).pushNamed(RoutesManager.camera);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DiscoveriesProvider>();
    final today = now ?? DateTime.now();

    final Widget body = switch (provider.state) {
      LoadState.error => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.empty => CenteredState(
        child: StateMessage(
          icon: AppIcons.scanLine,
          title: AppStrings.discoveriesEmptyTitle,
          message: AppStrings.discoveriesEmptyBody,
        ),
      ),
      LoadState.loaded => _Grid(provider: provider, today: today),
      _ => const _Skeleton(),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(
        title: AppStrings.myDiscoveries,
        action: AppIconButton(
          icon: AppIcons.share,
          semanticLabel: AppStrings.share,
          onPressed: () => showAppSnackBar(context, AppStrings.comingSoon),
        ),
      ),
      body: body,
      bottomNavigationBar: ProfileBottomBar(
        child: AppButton(
          label: AppStrings.scanNewPlace,
          leadingIcon: AppIcons.scanLine,
          onPressed: () => _scan(context),
        ),
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  const _Grid({required this.provider, required this.today});

  final DiscoveriesProvider provider;
  final DateTime today;

  String _date(DateTime d) =>
      DateUtils.isSameDay(d, today) ? AppStrings.today : Formatters.dayMonth(d);

  @override
  Widget build(BuildContext context) {
    final items = provider.items;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s8,
        AppSpacing.s16,
        AppSpacing.s24,
      ),
      children: [
        _Summary(photos: provider.photoCount, places: provider.placeCount),
        const SizedBox(height: AppSpacing.s16),
        Wrap(
          spacing: AppSpacing.s8,
          children: [
            for (final s in DiscoverySort.values)
              AppChip(
                label: switch (s) {
                  DiscoverySort.newest => AppStrings.sortNewest,
                  DiscoverySort.byPlace => AppStrings.sortByPlace,
                  DiscoverySort.byCity => AppStrings.sortByCity,
                },
                selected: provider.sort == s,
                onTap: () => provider.setSort(s),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = (constraints.maxWidth - AppSpacing.s12) / 2;
            return Wrap(
              spacing: AppSpacing.s12,
              runSpacing: AppSpacing.s16,
              children: [
                for (var i = 0; i < items.length; i++)
                  SizedBox(
                    width: width,
                    child: _Tile(
                      key: ValueKey(items[i].id),
                      item: items[i],
                      date: _date(items[i].scannedAt),
                      onTap: () => showPhotoViewer(
                        context,
                        sources: [for (final d in items) d.photoUrl],
                        initialIndex: i,
                        title: AppStrings.myDiscoveries,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Gold card: "Photos you scanned at places that aren't in any of your
/// trips. 7 photos · 7 places".
class _Summary extends StatelessWidget {
  const _Summary({required this.photos, required this.places});

  final int photos;
  final int places;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: AppColors.lightBgAccentSubtle,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderAccent),
      ),
      child: Row(
        spacing: AppSpacing.s12,
        children: [
          Container(
            width: AppSizes.minTouchTarget,
            height: AppSizes.minTouchTarget,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.lightBgAccent,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: const AppIcon(
              AppIcons.scanLine,
              size: AppSizes.iconLg,
              color: AppColors.lightIconPrimary,
            ),
          ),
          Expanded(
            child: Text(
              tr(AppStrings.discoveriesSummary(photos, places)),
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

class _Tile extends StatelessWidget {
  const _Tile({
    super.key,
    required this.item,
    required this.date,
    required this.onTap,
  });

  final Discovery item;
  final String date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${item.name}, ${AppStrings.discoveryMeta(date, item.city)}',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: SizedBox(
                height: AppSizes.discoveryImage,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PlaceImage(item.photoUrl),
                    const PositionedDirectional(
                      start: AppSpacing.s8,
                      bottom: AppSpacing.s8,
                      child: _ScanTag(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(
              tr(item.name),
              style: AppTextStyles.body14SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
            Text(
              tr(AppStrings.discoveryMeta(date, item.city)),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// White "Scan" pill on the photo.
class _ScanTag extends StatelessWidget {
  const _ScanTag();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s8,
        vertical: AppSpacing.s2,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.s4,
        children: [
          const AppIcon(
            AppIcons.scanLine,
            size: AppSizes.iconXs,
            color: AppColors.lightIconBrand,
          ),
          Text(
            AppStrings.scanTag,
            style: AppTextStyles.caption12SemiBold.copyWith(
              color: AppColors.lightTextBrand,
            ),
          ),
        ],
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.s16),
      crossAxisCount: 2,
      mainAxisSpacing: AppSpacing.s16,
      crossAxisSpacing: AppSpacing.s12,
      children: [
        for (var i = 0; i < 4; i++) const SkeletonBox(radius: AppRadius.md),
      ],
    );
  }
}
