import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../providers/profile_provider.dart';
import '../../../interests/presentation/widgets/interests_grid.dart';
import '../widgets/profile_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// My interests (Figma 88:7485): the onboarding Interest Tiles, at least 3.
class MyInterestsScreen extends StatelessWidget {
  const MyInterestsScreen({super.key});

  Future<void> _save(BuildContext context) async {
    final ok = await context.read<MyInterestsProvider>().save();
    if (!context.mounted) return;
    if (ok) {
      showAppSnackBar(context, AppStrings.interestsSaved);
      Navigator.of(context).pop();
    } else {
      showAppSnackBar(context, AppStrings.interestsSaveFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MyInterestsProvider>();
    final loaded = provider.state == LoadState.loaded;

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.myInterestsTitle),
      body: provider.state == LoadState.error
          ? ErrorStateView(
              isNetworkError: provider.isNetworkError,
              onRetry: provider.load,
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s16,
                AppSpacing.s8,
                AppSpacing.s16,
                AppSpacing.s24,
              ),
              children: [
                Text(
                  AppStrings.myInterestsIntro,
                  style: AppTextStyles.body14Regular.copyWith(
                    color: AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.s16),
                if (loaded)
                  InterestsGrid(
                    interests: provider.interests,
                    isSelected: provider.isSelected,
                    onToggle: provider.toggle,
                  )
                else
                  const InterestsGridSkeleton(),
                if (loaded) ...[
                  const SizedBox(height: AppSpacing.s20),
                  _SelectionNote(
                    count: provider.selectedCount,
                    enough: provider.canSave,
                  ),
                ],
              ],
            ),
      bottomNavigationBar: ProfileBottomBar(
        child: AppButton(
          label: AppStrings.saveInterests,
          isLoading: provider.isSaving,
          onPressed: loaded && provider.canSave ? () => _save(context) : null,
        ),
      ),
    );
  }
}

/// "5 selected · your Home suggestions update when you save".
class _SelectionNote extends StatelessWidget {
  const _SelectionNote({required this.count, required this.enough});

  final int count;
  final bool enough;

  @override
  Widget build(BuildContext context) {
    final color = enough ? AppColors.lightTextBrand : AppColors.lightTextAccent;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s12),
        decoration: BoxDecoration(
          color: enough
              ? AppColors.lightBgBrandSubtle
              : AppColors.lightBgAccentSubtle,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          spacing: AppSpacing.s10,
          children: [
            AppIcon(
              enough ? AppIcons.sparkles : AppIcons.info,
              size: AppSizes.iconSettings,
              color: color,
            ),
            Expanded(
              child: Text(
                tr(
                  enough
                      ? AppStrings.interestsSelectedNote(count)
                      : AppStrings.interestsMinNote,
                ),
                style: AppTextStyles.caption12SemiBold.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
