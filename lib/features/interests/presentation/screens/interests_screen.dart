import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/page_dots.dart';
import '../../../../core/widgets/photo_overlays.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../providers/interests_provider.dart';
import '../widgets/interests_grid.dart';

/// Pick interests (Figma 24:809, onboarding step 5): photo header, Skip, and
/// a bottom card with the tiles. Continue is enabled from
/// [InterestsProvider.minSelection] picks. States: loading (skeleton),
/// error/offline and empty (StateMessage with Try again), loaded.
class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  /// Last of the 5 onboarding dots.
  static const int _dotCount = 5;

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.read<InterestsProvider>().ensureLoaded(),
    );
  }

  void _goToAuth() {
    context.read<AuthProvider>().markOnboardingDone();
    Navigator.of(context).pushNamed(RoutesManager.login);
  }

  /// Skip: browse the app as a guest, straight to the main screen.
  void _skip() {
    context.read<AuthProvider>().markOnboardingDone();
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(RoutesManager.main, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomPadding = math.max(
      AppSpacing.s42,
      MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.lightBgSurface,
        body: Stack(
          children: [
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: AppSizes.interestHeaderHeight,
              child: Image(
                image: AssetImage(AppImages.interestsHeader),
                fit: BoxFit.cover,
              ),
            ),
            const TopScrim(),
            Positioned.fill(
              top: AppSizes.interestHeaderHeight - AppSizes.interestCardOverlap,
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.lightBgSurface,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppRadius.sheet),
                  ),
                  boxShadow: AppShadows.lg,
                ),
                clipBehavior: Clip.antiAlias,
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.s24,
                    AppSpacing.s28,
                    AppSpacing.s24,
                    bottomPadding,
                  ),
                  child: _CardContent(onContinue: _goToAuth),
                ),
              ),
            ),
            PositionedDirectional(
              top: topInset + AppSpacing.s8,
              end: AppSpacing.s16,
              child: SkipButton(onTap: _skip),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent({required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InterestsProvider>();

    final Widget body = switch (provider.state) {
      InterestsLoadState.initial ||
      InterestsLoadState.loading => const InterestsGridSkeleton(),
      InterestsLoadState.loaded => InterestsGrid(
        interests: provider.interests,
        isSelected: provider.isSelected,
        onToggle: provider.toggle,
      ),
      InterestsLoadState.empty => StateMessage(
        icon: AppIcons.wifiOff,
        title: AppStrings.interestsEmptyTitle,
        message: AppStrings.interestsEmptyBody,
        onRetry: provider.loadInterests,
      ),
      InterestsLoadState.error => StateMessage(
        icon: AppIcons.wifiOff,
        title: provider.isNetworkError
            ? AppStrings.errorNetwork
            : AppStrings.errorGeneric,
        message: provider.isNetworkError
            ? AppStrings.errorNetworkBody
            : AppStrings.errorGeneric,
        onRetry: provider.loadInterests,
      ),
    };

    final loaded = provider.state == InterestsLoadState.loaded;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s12,
      children: [
        const Center(
          child: PageDots(
            count: InterestsScreen._dotCount,
            activeIndex: InterestsScreen._dotCount - 1,
          ),
        ),
        Text(
          AppStrings.interestsTitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.heading24Bold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Text(
          AppStrings.interestsSubtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.body16Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        AnimatedSwitcher(duration: AppDurations.normal, child: body),
        // Actions: 8 dp top padding, 12 dp between buttons.
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.s8),
          child: Column(
            spacing: AppSpacing.s12,
            children: [
              if (loaded)
                AppButton(
                  label: provider.selectedCount == 0
                      ? AppStrings.continueLabel
                      : AppStrings.continueSelected(provider.selectedCount),
                  onPressed: provider.canContinue ? onContinue : null,
                ),
              AppButton(
                label: AppStrings.back,
                type: AppButtonType.secondary,
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
