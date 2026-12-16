import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/plan_generation_provider.dart';
import '../../data/models/create_trip_request.dart';
import '../../data/models/plan_generation.dart';
import '../smart_trip_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// "Building your trip…" (Figma 46:3583): the AI steps tick off one by one,
/// then Plan review opens in place of this screen. Cancel stops the planner
/// and goes back to the wizard.
class GeneratingPlanScreen extends StatefulWidget {
  const GeneratingPlanScreen({super.key, required this.categoryNames});

  final List<String> categoryNames;

  @override
  State<GeneratingPlanScreen> createState() => _GeneratingPlanScreenState();
}

class _GeneratingPlanScreenState extends State<GeneratingPlanScreen> {
  late final PlanGenerationProvider _provider = context
      .read<PlanGenerationProvider>();

  @override
  void initState() {
    super.initState();
    _provider.addListener(_onUpdate);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _provider.start();
    });
  }

  @override
  void dispose() {
    _provider.removeListener(_onUpdate);
    super.dispose();
  }

  void _onUpdate() {
    final planId = _provider.planId;
    if (_provider.state == PlanGenerationState.done && planId != null) {
      _provider.removeListener(_onUpdate);
      Navigator.of(context).pushReplacementNamed(
        RoutesManager.planReview,
        arguments: PlanReviewArgs(planId),
      );
    }
  }

  void _cancel() {
    _provider.cancel();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PlanGenerationProvider>();
    final request = provider.request;

    final Widget content = provider.state == PlanGenerationState.error
        ? StateMessage(
            icon: provider.isNetworkError ? AppIcons.wifiOff : AppIcons.refresh,
            title: AppStrings.generateErrorTitle,
            message: provider.isNetworkError
                ? AppStrings.errorNetworkBody
                : AppStrings.errorGeneric,
            onRetry: provider.start,
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s24,
            children: [
              const Center(child: _Illustration()),
              Column(
                spacing: AppSpacing.s6,
                children: [
                  Text(
                    AppStrings.buildingTrip,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.heading24Bold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                  Text(
                    tr(
                      AppStrings.buildingTripBody(request.ticketCategory.label),
                    ),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body14Regular.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
              _StepsCard(
                request: request,
                update: provider.update,
                categoryNames: widget.categoryNames,
              ),
            ],
          );

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _provider.cancel();
      },
      child: Scaffold(
        backgroundColor: AppColors.lightBgSurface,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s16,
              AppSpacing.s96,
              AppSpacing.s16,
              AppSpacing.s24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s24,
              children: [
                content,
                AppButton(
                  label: AppStrings.cancel,
                  type: AppButtonType.ghost,
                  onPressed: _cancel,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 120 dp brand-subtle halo, 80 dp brand circle, 40 dp sparkles; the core
/// breathes while the AI works.
class _Illustration extends StatefulWidget {
  const _Illustration();

  @override
  State<_Illustration> createState() => _IllustrationState();
}

class _IllustrationState extends State<_Illustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.generatingHalo,
      height: AppSizes.generatingHalo,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.lightBgBrandSubtle,
        shape: BoxShape.circle,
      ),
      child: ScaleTransition(
        scale: Tween<double>(
          begin: 0.92,
          end: 1.04,
        ).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut)),
        child: Container(
          width: AppSizes.generatingCore,
          height: AppSizes.generatingCore,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.lightBgBrand,
            shape: BoxShape.circle,
          ),
          child: const AppIcon(
            AppIcons.sparkles,
            size: AppSizes.iconGenerating,
            color: AppColors.lightIconOnBrand,
          ),
        ),
      ),
    );
  }
}

enum _StepStatus { done, active, pending }

/// Checklist of AI steps (46:3606): done = green check, active = brand
/// spinning refresh, pending = grey clock.
class _StepsCard extends StatelessWidget {
  const _StepsCard({
    required this.request,
    required this.update,
    required this.categoryNames,
  });

  final CreateTripRequest request;
  final PlanGenerationUpdate update;
  final List<String> categoryNames;

  String _label(GenerationStep step, bool done) {
    final places = update.placeCount ?? 0;
    switch (step) {
      case GenerationStep.pickPlaces:
        switch (request.interestMode) {
          case InterestMode.specificPlaces:
            final count = request.placeIds.length;
            return done
                ? AppStrings.checkedYourPlaces(count)
                : AppStrings.checkingYourPlaces(count);
          case InterestMode.categories:
            final interests = _joinNames(categoryNames);
            return done
                ? AppStrings.pickedPlacesFor(places, interests)
                : AppStrings.pickingPlacesFor(interests);
          case InterestMode.noPreference:
            return done
                ? AppStrings.pickedBestPlaces(places)
                : AppStrings.pickingBestPlaces;
        }
      case GenerationStep.findPrices:
        return done
            ? AppStrings.foundPrices(update.pricedCount ?? 0, places)
            : AppStrings.findingPrices;
      case GenerationStep.arrangeDays:
        return done
            ? AppStrings.arrangedDays(request.days)
            : AppStrings.arrangingDays(request.days);
      case GenerationStep.checkBudget:
        if (request.hasBudget) {
          return done ? AppStrings.checkedBudget : AppStrings.checkingBudget;
        }
        return done ? AppStrings.addedUpCost : AppStrings.addingUpCost;
    }
  }

  /// "Pharaonic, Temples & Museums".
  static String _joinNames(List<String> names) {
    if (names.length <= 1) return names.join();
    return '${names.sublist(0, names.length - 1).join(', ')} & ${names.last}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s14,
        children: [
          for (final step in GenerationStep.values)
            _StepRow(
              status: step.index < update.completedSteps
                  ? _StepStatus.done
                  : step.index == update.completedSteps
                  ? _StepStatus.active
                  : _StepStatus.pending,
              label: _label(step, step.index < update.completedSteps),
            ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.status, required this.label});

  final _StepStatus status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final (Widget icon, Color textColor) = switch (status) {
      _StepStatus.done => (
        const AppIcon(AppIcons.circleCheck, color: AppColors.lightIconSuccess),
        AppColors.lightTextPrimary,
      ),
      _StepStatus.active => (const _SpinningIcon(), AppColors.lightTextBrand),
      _StepStatus.pending => (
        const AppIcon(AppIcons.clock, color: AppColors.lightIconSecondary),
        AppColors.lightTextTertiary,
      ),
    };
    return Semantics(
      liveRegion: status == _StepStatus.active,
      child: Row(
        spacing: AppSpacing.s10,
        children: [
          icon,
          Expanded(
            child: AnimatedDefaultTextStyle(
              duration: AppDurations.fast,
              style: AppTextStyles.body14Regular.copyWith(color: textColor),
              child: Text(tr(label)),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpinningIcon extends StatefulWidget {
  const _SpinningIcon();

  @override
  State<_SpinningIcon> createState() => _SpinningIconState();
}

class _SpinningIconState extends State<_SpinningIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _spin,
      child: const AppIcon(AppIcons.refresh, color: AppColors.lightIconBrand),
    );
  }
}
