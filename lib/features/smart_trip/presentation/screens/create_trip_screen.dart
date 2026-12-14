import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/create_trip_provider.dart';
import '../smart_trip_navigation.dart';
import '../widgets/budget_step.dart';
import '../widgets/details_step.dart';
import '../widgets/interests_step.dart';
import '../widgets/wizard_widgets.dart';

/// Create trip wizard (Figma section 7): Trip details → Interests → Budget,
/// or Trip details → Pick places when "Specific places" is chosen. One
/// route; back (button or system) goes to the previous step first.
class CreateTripScreen extends StatefulWidget {
  const CreateTripScreen({super.key});

  @override
  State<CreateTripScreen> createState() => _CreateTripScreenState();
}

class _CreateTripScreenState extends State<CreateTripScreen> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _back() {
    FocusScope.of(context).unfocus();
    if (context.read<CreateTripProvider>().back()) {
      _scrollToTop();
    } else {
      Navigator.of(context).pop();
    }
  }

  void _continue() {
    FocusScope.of(context).unfocus();
    final provider = context.read<CreateTripProvider>();
    if (provider.isLastStep) {
      if (!provider.canContinue) return;
      Navigator.of(context).pushNamed(
        RoutesManager.generatingPlan,
        arguments: GeneratePlanArgs(
          request: provider.buildRequest(),
          categoryNames: provider.selectedCategoryNames,
        ),
      );
      return;
    }
    if (provider.next()) _scrollToTop();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();

    final (stepName, Widget stepBody) = switch (provider.step) {
      CreateTripStep.details => (
        AppStrings.stepTripDetails,
        const DetailsStep(),
      ),
      CreateTripStep.interests => (
        provider.skipsBudget
            ? AppStrings.stepPickPlaces
            : AppStrings.stepInterests,
        const InterestsStep(),
      ),
      CreateTripStep.budget => (AppStrings.stepBudget, const BudgetStep()),
    };

    return PopScope(
      canPop: provider.step == CreateTripStep.details,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: AppColors.lightBgSurface,
        body: Column(
          children: [
            // Status bar on surface, top bar on canvas (46:3150).
            SafeArea(
              bottom: false,
              child: ColoredBox(
                color: AppColors.lightBgCanvas,
                child: AppTopBar(title: AppStrings.newTrip, onBack: _back),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: SingleChildScrollView(
                  controller: _scroll,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.s16,
                    AppSpacing.s8,
                    AppSpacing.s16,
                    AppSpacing.s24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.s20,
                    children: [
                      WizardProgress(
                        step: provider.stepNumber,
                        total: provider.totalSteps,
                        name: stepName,
                      ),
                      AnimatedSwitcher(
                        duration: AppDurations.normal,
                        // Fade the new step in at the top; drop the old one
                        // at once so two steps never overlap.
                        layoutBuilder: (current, _) =>
                            current ?? const SizedBox.shrink(),
                        child: KeyedSubtree(
                          key: ValueKey(provider.step),
                          child: stepBody,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            WizardBottomBar(
              child: provider.isLastStep
                  ? AppButton(
                      label: AppStrings.generateMyPlan,
                      leadingIcon: AppIcons.sparkles,
                      onPressed: provider.canContinue ? _continue : null,
                    )
                  : AppButton(
                      label: AppStrings.continueLabel,
                      onPressed: provider.canContinue ? _continue : null,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
