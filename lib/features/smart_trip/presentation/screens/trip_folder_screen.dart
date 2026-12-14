import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/photo_viewer.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/memories_provider.dart';
import '../../data/models/memories.dart';
import '../widgets/memories_widgets.dart';
import '../widgets/track_sheets.dart';
import '../widgets/wizard_widgets.dart';

/// Memories / Trip folder (Figma 50:5510): visited places with their
/// photos, filtered by day, and "Add photos". Opens on the root navigator.
class TripFolderScreen extends StatelessWidget {
  const TripFolderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TripFolderProvider>();
    final memories = provider.memories;

    final Widget body = switch (provider.state) {
      LoadState.initial || LoadState.loading => const TripFolderSkeleton(),
      LoadState.error => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.empty => const CenteredState(
        child: StateMessage(
          icon: AppIcons.image,
          title: AppStrings.noPhotosYet,
          message: AppStrings.memoriesNote,
        ),
      ),
      LoadState.loaded => const _FolderContent(),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: ColoredBox(
              color: AppColors.lightBgCanvas,
              child: AppTopBar(
                title: memories?.tripName ?? AppStrings.memories,
                action: memories == null || memories.photoCount == 0
                    ? null
                    : AppIconButton(
                        icon: AppIcons.upload,
                        semanticLabel: AppStrings.share,
                        onPressed: () =>
                            showAppSnackBar(context, AppStrings.comingSoon),
                      ),
              ),
            ),
          ),
          Expanded(child: body),
          if (provider.state == LoadState.loaded)
            WizardBottomBar(
              child: AppButton(
                label: AppStrings.addPhotos,
                leadingIcon: AppIcons.upload,
                isLoading: provider.isAdding,
                onPressed: () => _addFromBar(context),
              ),
            ),
        ],
      ),
    );
  }

  /// "Add photos": straight to the picker for one place, else ask which.
  Future<void> _addFromBar(BuildContext context) async {
    final provider = context.read<TripFolderProvider>();
    final places = provider.places;
    if (places.isEmpty) return;
    final placeId = places.length == 1
        ? places.first.placeId
        : await showChoosePlaceSheet(context, places: places);
    if (placeId == null || !context.mounted) return;
    await addPhotosAndReport(context, placeId);
  }
}

/// Adds photos to [placeId] and says how it went.
Future<void> addPhotosAndReport(BuildContext context, String placeId) async {
  final provider = context.read<TripFolderProvider>();
  final result = await provider.addPhotos(placeId);
  if (!context.mounted) return;
  switch (result.outcome) {
    case AddPhotosOutcome.added:
      final place = result.memories?.places.firstWhere(
        (p) => p.placeId == placeId,
      );
      showAppSnackBar(
        context,
        AppStrings.photosAdded(result.count, place?.dayNumber ?? 1),
      );
    case AddPhotosOutcome.failed:
      showAppSnackBar(context, AppStrings.addPhotosError);
    case AddPhotosOutcome.cancelled:
      break;
  }
}

class _FolderContent extends StatelessWidget {
  const _FolderContent();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TripFolderProvider>();
    final memories = provider.memories!;
    final days = memories.dayNumbers;

    return ListView(
      padding: const EdgeInsets.only(
        top: AppSpacing.s8,
        bottom: AppSpacing.s24,
      ),
      children: [
        if (days.length > 1)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
            child: Row(
              spacing: AppSpacing.s8,
              children: [
                AppChip(
                  label: AppStrings.allDays,
                  selected: provider.selectedDay == null,
                  onTap: () => provider.selectDay(null),
                ),
                for (final day in days)
                  AppChip(
                    label: AppStrings.dayTab(day),
                    selected: provider.selectedDay == day,
                    onTap: () => provider.selectDay(day),
                  ),
              ],
            ),
          ),
        for (final place in provider.places)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.s16,
              AppSpacing.s20,
              AppSpacing.s16,
              0,
            ),
            child: MemoryPlaceSection(
              key: ValueKey(place.placeId),
              place: place,
              adding: provider.addingTo == place.placeId,
              onAdd: provider.isAdding
                  ? null
                  : () => addPhotosAndReport(context, place.placeId),
              onOpenPhoto: (i) => _open(context, place, i),
            ),
          ),
      ],
    );
  }

  static void _open(BuildContext context, MemoryPlace place, int index) =>
      showPhotoViewer(
        context,
        sources: [for (final p in place.photos) p.imageUrl],
        heroTags: [for (final p in place.photos) p.id],
        initialIndex: index,
        title: place.name,
      );
}
