import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../providers/memories_provider.dart';
import '../smart_trip_navigation.dart';
import '../widgets/memories_widgets.dart';
import '../widgets/trip_cards.dart';

/// Memories / All folders (Figma 50:5396): My Discoveries and a folder per
/// trip. Keeps the bottom nav (Smart Trip tab navigator).
class MemoriesScreen extends StatelessWidget {
  const MemoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MemoriesProvider>();
    final overview = provider.overview;

    final Widget body = switch (provider.state) {
      LoadState.initial || LoadState.loading => const MemoriesSkeleton(),
      LoadState.error || LoadState.empty => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.loaded => RefreshIndicator(
        color: AppColors.lightBgBrand,
        onRefresh: provider.refresh,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s8,
            AppSpacing.s16,
            AppSpacing.s24,
          ),
          children: [
            DiscoveriesCard(
              count: overview!.discoveriesCount,
              onTap: () => Navigator.of(
                context,
                rootNavigator: true,
              ).pushNamed(RoutesManager.myDiscoveries),
            ),
            const SizedBox(height: AppSpacing.s20),
            const SectionHeader(title: AppStrings.tripMemories),
            const SizedBox(height: AppSpacing.s20),
            TwoColumnGrid(
              children: [
                for (final folder in overview.folders)
                  FolderCard(
                    folder: folder,
                    onTap: () async {
                      await openTripFolder(context, folder.tripId);
                      if (context.mounted) {
                        context.read<MemoriesProvider>().refresh();
                      }
                    },
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.s20),
            const TripNote(text: AppStrings.memoriesNote),
          ],
        ),
      ),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: Column(
        children: [
          const SafeArea(
            bottom: false,
            child: ColoredBox(
              color: AppColors.lightBgCanvas,
              child: AppTopBar(title: AppStrings.memories),
            ),
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}
