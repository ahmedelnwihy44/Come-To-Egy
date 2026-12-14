import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_icon.dart';

/// Wizard progress (46:3164): one 4 dp bar per step (done = bg/brand,
/// to do = bg/disabled) and "Step x of y · Name".
class WizardProgress extends StatelessWidget {
  const WizardProgress({
    super.key,
    required this.step,
    required this.total,
    required this.name,
  });

  final int step;
  final int total;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s8,
      children: [
        Row(
          spacing: AppSpacing.s6,
          children: [
            for (var i = 1; i <= total; i++)
              Expanded(
                child: AnimatedContainer(
                  duration: AppDurations.normal,
                  height: AppSizes.wizardBar,
                  decoration: BoxDecoration(
                    color: i <= step
                        ? AppColors.lightBgBrand
                        : AppColors.lightBgDisabled,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
              ),
          ],
        ),
        Text(
          AppStrings.wizardStep(step, total, name),
          style: AppTextStyles.caption12SemiBold.copyWith(
            color: AppColors.lightTextBrand,
          ),
        ),
      ],
    );
  }
}

/// Step heading (46:3170): Heading/24 title + Body/14 secondary text.
class WizardHeading extends StatelessWidget {
  const WizardHeading({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s4,
      children: [
        Text(
          title,
          style: AppTextStyles.heading24Bold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Text(
          body,
          style: AppTextStyles.body14Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }
}

/// Field label (Body/14 SemiBold) with an optional Caption/12 hint below.
class WizardLabel extends StatelessWidget {
  const WizardLabel(this.label, {super.key, this.hint});

  final String label;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.body14SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        if (hint != null)
          Text(
            hint!,
            style: AppTextStyles.caption12Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
      ],
    );
  }
}

/// Radio option card (46:3212 Tourist, 46:3300 Categories, 46:3525 Set a
/// budget): 40 dp icon box, title + description, radio. Selected = 1.5 dp
/// brand border on brand-subtle with a brand icon box, and shows [child]
/// (chips, search, amount…) below the header.
class OptionCard extends StatelessWidget {
  const OptionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
    this.child,
  });

  final String icon;
  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  /// Extra content shown only while selected.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final header = Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Row(
          spacing: AppSpacing.s12,
          children: [
            AnimatedContainer(
              duration: AppDurations.fast,
              width: AppSizes.optionIconBox,
              height: AppSizes.optionIconBox,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.lightBgBrand
                    : AppColors.lightBgSubtle,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: AppIcon(
                icon,
                color: selected
                    ? AppColors.lightIconOnBrand
                    : AppColors.lightIconSecondary,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.body16SemiBold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                  Text(
                    description,
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
            RadioDot(selected: selected),
          ],
        ),
      ),
    );

    return AnimatedContainer(
      duration: AppDurations.fast,
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.lightBgBrandSubtle
            : AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: selected
              ? AppColors.lightBgBrand
              : AppColors.lightBorderDefault,
          width: selected ? AppSizes.borderMedium : AppSizes.borderThin,
        ),
      ),
      child: AnimatedSize(
        duration: AppDurations.normal,
        curve: Curves.easeOutCubic,
        alignment: AlignmentDirectional.topStart,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            if (selected && child != null) ...[
              const SizedBox(height: AppSpacing.s16),
              child!,
            ],
          ],
        ),
      ),
    );
  }
}

/// 20 dp radio: brand ring with a dot when selected, border/strong ring
/// otherwise.
class RadioDot extends StatelessWidget {
  const RadioDot({super.key, required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppDurations.fast,
      width: AppSizes.radio,
      height: AppSizes.radio,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.lightBgSurface,
        border: Border.all(
          color: selected
              ? AppColors.lightBgBrand
              : AppColors.lightBorderStrong,
          width: selected ? AppSizes.borderThick : AppSizes.borderMedium,
        ),
      ),
      child: selected
          ? Container(
              width: AppSizes.radioDot,
              height: AppSizes.radioDot,
              decoration: const BoxDecoration(
                color: AppColors.lightBgBrand,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }
}

/// Number of days stepper (46:3197): − button (bg/subtle), "5 days" over
/// the date range, + button (bg/brand). A button greys out at its limit.
class DaysStepper extends StatelessWidget {
  const DaysStepper({
    super.key,
    required this.days,
    required this.rangeLabel,
    required this.onMinus,
    required this.onPlus,
  });

  final int days;
  final String rangeLabel;

  /// Null = at the limit (disabled).
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          _StepperButton(
            icon: AppIcons.minus,
            label: AppStrings.fewerDays,
            filled: false,
            onTap: onMinus,
          ),
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Column(
                children: [
                  Text(
                    AppStrings.daysCount(days),
                    style: AppTextStyles.heading20SemiBold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                  Text(
                    rangeLabel,
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          _StepperButton(
            icon: AppIcons.plus,
            label: AppStrings.moreDays,
            filled: true,
            onTap: onPlus,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final String icon;
  final String label;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final Color background;
    final Color iconColor;
    if (!enabled) {
      background = AppColors.lightBgDisabled;
      iconColor = AppColors.lightTextDisabled;
    } else if (filled) {
      background = AppColors.lightBgBrand;
      iconColor = AppColors.lightIconOnBrand;
    } else {
      background = AppColors.lightBgSubtle;
      iconColor = AppColors.lightIconPrimary;
    }
    return Semantics(
      button: true,
      label: label,
      enabled: enabled,
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.thumb),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: AppSizes.dayStepperButton,
            child: Center(child: AppIcon(icon, color: iconColor)),
          ),
        ),
      ),
    );
  }
}

/// Sticky bottom bar (46:3252): surface with a top border, one full-width
/// button, padded above the home indicator.
class WizardBottomBar extends StatelessWidget {
  const WizardBottomBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.lightBgSurface,
        border: Border(top: BorderSide(color: AppColors.lightBorderDefault)),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s16,
          AppSpacing.s16,
          MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
        ),
        child: child,
      ),
    );
  }
}
