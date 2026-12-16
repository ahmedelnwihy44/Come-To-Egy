import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../home/data/models/category_model.dart';
import '../../data/models/ticket_category.dart';
import '../smart_trip_navigation.dart';
import 'budget_step.dart';
import 'wizard_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Budget amount row of Edit trip (50:5196): currency picker + amount in
/// that currency. An empty amount means an open budget.
class EditBudgetRow extends StatefulWidget {
  const EditBudgetRow({
    super.key,
    required this.currency,
    required this.amount,
    required this.enabled,
    required this.onPickCurrency,
    required this.onAmountChanged,
  });

  final String currency;
  final int? amount;
  final bool enabled;
  final VoidCallback onPickCurrency;
  final ValueChanged<int?> onAmountChanged;

  @override
  State<EditBudgetRow> createState() => _EditBudgetRowState();
}

class _EditBudgetRowState extends State<EditBudgetRow> {
  late final _controller = TextEditingController(
    text: widget.amount == null ? '' : Formatters.thousands(widget.amount!),
  );
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.enabled;
    final focused = _focus.hasFocus;
    return Row(
      spacing: AppSpacing.s8,
      children: [
        CurrencyButton(
          currency: widget.currency,
          onTap: enabled ? widget.onPickCurrency : null,
        ),
        Expanded(
          child: AnimatedContainer(
            duration: AppDurations.fast,
            height: AppSizes.field,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
            alignment: AlignmentDirectional.centerStart,
            decoration: BoxDecoration(
              color: enabled
                  ? AppColors.lightBgSurface
                  : AppColors.lightBgDisabled,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: focused
                    ? AppColors.lightBorderFocus
                    : AppColors.lightBorderStrong,
                width: focused ? AppSizes.borderMedium : AppSizes.borderThin,
              ),
            ),
            child: TextField(
              controller: _controller,
              focusNode: _focus,
              enabled: enabled,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              inputFormatters: [ThousandsFormatter()],
              cursorColor: AppColors.lightBorderFocus,
              style: AppTextStyles.heading20SemiBold.copyWith(
                color: enabled
                    ? AppColors.lightTextPrimary
                    : AppColors.lightTextDisabled,
              ),
              decoration: InputDecoration.collapsed(
                hintText: AppStrings.budgetOpenHint,
                hintStyle: AppTextStyles.body16Regular.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
              onChanged: (text) => widget.onAmountChanged(
                int.tryParse(text.replaceAll(',', '')),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "Interests · Change" and the trip's categories as selected chips
/// (50:5209).
class EditInterests extends StatelessWidget {
  const EditInterests({
    super.key,
    required this.names,
    required this.loading,
    required this.onChange,
  });

  final List<String> names;

  /// Category names still loading.
  final bool loading;

  /// Null when the plan can't change any more.
  final VoidCallback? onChange;

  @override
  Widget build(BuildContext context) {
    final Widget chips;
    if (loading) {
      chips = Wrap(
        spacing: AppSpacing.s8,
        runSpacing: AppSpacing.s8,
        children: [
          for (final width in const [96.0, 84.0, 92.0])
            SizedBox(
              width: width,
              height: AppSizes.chip,
              child: const SkeletonBox(radius: AppRadius.full),
            ),
        ],
      );
    } else if (names.isEmpty) {
      chips = Text(
        AppStrings.noPreference,
        style: AppTextStyles.body14Regular.copyWith(
          color: AppColors.lightTextSecondary,
        ),
      );
    } else {
      chips = Wrap(
        spacing: AppSpacing.s8,
        runSpacing: AppSpacing.s8,
        children: [
          for (final name in names)
            AppChip(label: name, selected: true, onTap: null),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s8,
      children: [
        Row(
          children: [
            Expanded(child: WizardLabel(AppStrings.interests)),
            if (onChange != null)
              Semantics(
                button: true,
                label: '${AppStrings.change} ${AppStrings.interests}',
                excludeSemantics: true,
                child: InkWell(
                  onTap: onChange,
                  borderRadius: BorderRadius.circular(AppRadius.xs),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s4,
                      vertical: AppSpacing.s4,
                    ),
                    child: Text(
                      AppStrings.change,
                      style: AppTextStyles.caption12SemiBold.copyWith(
                        color: AppColors.lightTextBrand,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        chips,
      ],
    );
  }
}

/// Ticket category picker field (50:5222): globe, the category, chevron.
class TicketCategoryField extends StatelessWidget {
  const TicketCategoryField({
    super.key,
    required this.category,
    required this.onTap,
  });

  final TicketCategory category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s8,
      children: [
        WizardLabel(AppStrings.ticketCategory),
        Semantics(
          button: true,
          label: AppStrings.ticketCategory,
          value: category.label,
          excludeSemantics: true,
          child: Material(
            color: enabled
                ? AppColors.lightBgSurface
                : AppColors.lightBgDisabled,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              side: const BorderSide(color: AppColors.lightBorderDefault),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.s14),
                child: Row(
                  spacing: AppSpacing.s12,
                  children: [
                    AppIcon(
                      AppIcons.globe,
                      color: enabled
                          ? AppColors.lightIconBrand
                          : AppColors.lightTextDisabled,
                    ),
                    Expanded(
                      child: Text(
                        tr(category.label),
                        style: AppTextStyles.body16Regular.copyWith(
                          color: enabled
                              ? AppColors.lightTextPrimary
                              : AppColors.lightTextDisabled,
                        ),
                      ),
                    ),
                    AppIcon(
                      AppIcons.chevronDown,
                      color: enabled
                          ? AppColors.lightIconPrimary
                          : AppColors.lightTextDisabled,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Future<T?> _showEditSheet<T>(BuildContext context, Widget child) =>
    showModalBottomSheet<T>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.lightBgSurface,
      barrierColor: AppColors.overlayScrim,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => child,
    );

/// Picks one ticket category of the same nationality (Create trip cards).
Future<TicketCategory?> showTicketCategorySheet(
  BuildContext context, {
  required TicketCategory selected,
}) => _showEditSheet(context, _TicketSheet(selected: selected));

/// Picks the trip's interest categories; returns the ids.
Future<List<String>?> showInterestsSheet(
  BuildContext context, {
  required List<CategoryModel> categories,
  required List<String> selected,
}) => _showEditSheet(
  context,
  _InterestsSheet(categories: categories, selected: selected),
);

class _SheetFrame extends StatelessWidget {
  const _SheetFrame({required this.title, required this.children, this.body});

  final String title;
  final String? body;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          0,
          AppSpacing.s16,
          AppSpacing.s16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s16,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s4,
              children: [
                Text(
                  tr(title),
                  style: AppTextStyles.heading20SemiBold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
                if (body != null)
                  Text(
                    tr(body!),
                    style: AppTextStyles.body14Regular.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
              ],
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _TicketSheet extends StatelessWidget {
  const _TicketSheet({required this.selected});

  final TicketCategory selected;

  @override
  Widget build(BuildContext context) {
    return _SheetFrame(
      title: AppStrings.ticketCategory,
      body: AppStrings.ticketCategoryBody,
      children: [
        for (final category in TicketCategory.forType(selected.travellerType))
          OptionCard(
            icon: switch (category) {
              TicketCategory.tourist => AppIcons.globe,
              TicketCategory.foreignStudent => AppIcons.user,
              TicketCategory.egyptianAdult => AppIcons.user,
              TicketCategory.egyptianStudent => AppIcons.ticket,
            },
            title: category.label,
            description: category.description,
            selected: category == selected,
            onTap: () => Navigator.of(context).pop(category),
          ),
      ],
    );
  }
}

class _InterestsSheet extends StatefulWidget {
  const _InterestsSheet({required this.categories, required this.selected});

  final List<CategoryModel> categories;
  final List<String> selected;

  @override
  State<_InterestsSheet> createState() => _InterestsSheetState();
}

class _InterestsSheetState extends State<_InterestsSheet> {
  late final Set<String> _ids = {...widget.selected};

  @override
  Widget build(BuildContext context) {
    return _SheetFrame(
      title: AppStrings.interests,
      body: AppStrings.interestsSheetBody,
      children: [
        Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: [
            for (final c in widget.categories)
              AppChip(
                label: c.shortName,
                selected: _ids.contains(c.id),
                onTap: () => setState(
                  () =>
                      _ids.contains(c.id) ? _ids.remove(c.id) : _ids.add(c.id),
                ),
              ),
          ],
        ),
        Text(
          tr(AppStrings.selectedCount(_ids.length)),
          style: AppTextStyles.caption12SemiBold.copyWith(
            color: AppColors.lightTextBrand,
          ),
        ),
        AppButton(
          label: AppStrings.done,
          leadingIcon: AppIcons.check,
          onPressed: () => Navigator.of(context).pop([
            for (final c in widget.categories)
              if (_ids.contains(c.id)) c.id,
          ]),
        ),
      ],
    );
  }
}

/// Edit trip while loading: field-shaped skeletons.
class EditTripSkeleton extends StatelessWidget {
  const EditTripSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    Widget box(double height) => SizedBox(
      height: height,
      child: const SkeletonBox(radius: AppRadius.md),
    );
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s8,
        AppSpacing.s16,
        AppSpacing.s24,
      ),
      children: [
        box(64),
        const SizedBox(height: AppSpacing.s20),
        for (final h in const [82.0, 82.0, 88.0, 112.0, 70.0]) ...[
          box(h),
          const SizedBox(height: AppSpacing.s20),
        ],
      ],
    );
  }
}
