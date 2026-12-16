import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../providers/edit_trip_provider.dart';
import '../../data/models/active_trip.dart';
import '../../data/models/exchange_rates.dart';
import '../widgets/budget_step.dart';
import '../widgets/edit_trip_widgets.dart';
import '../widgets/track_sheets.dart';
import '../widgets/trip_cards.dart';
import '../widgets/wizard_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Edit trip (Figma 50:5124 raise budget, 50:5240 lower budget). Opens on
/// the root navigator (no bottom nav) and pops `true` once saved.
class EditTripScreen extends StatelessWidget {
  const EditTripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EditTripProvider>();

    final Widget body = switch (provider.state) {
      LoadState.initial || LoadState.loading => const EditTripSkeleton(),
      LoadState.error || LoadState.empty => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.loaded => const _EditForm(),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: ColoredBox(
              color: AppColors.lightBgCanvas,
              child: AppTopBar(title: AppStrings.editTrip),
            ),
          ),
          Expanded(child: body),
          if (provider.state == LoadState.loaded)
            WizardBottomBar(
              child: AppButton(
                label: AppStrings.saveChanges,
                leadingIcon: AppIcons.check,
                isLoading: provider.saving,
                onPressed: provider.canSave ? () => _save(context) : null,
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _save(BuildContext context) async {
    final provider = context.read<EditTripProvider>();
    FocusScope.of(context).unfocus();
    int? day;
    if (provider.needsDayChoice) {
      day = await showReduceDaySheet(
        context,
        trip: provider.trip!,
        dayIndexes: provider.reduceOptions,
        cutEgp: provider.dayCutEgp,
      );
      if (day == null) return;
    }
    final ok = await provider.save(reduceDayIndex: day);
    if (!context.mounted) return;
    if (ok) {
      Navigator.of(context).pop(true);
    } else {
      showAppSnackBar(context, AppStrings.trackSaveError);
    }
  }
}

class _EditForm extends StatefulWidget {
  const _EditForm();

  @override
  State<_EditForm> createState() => _EditFormState();
}

class _EditFormState extends State<_EditForm> {
  late final _name = TextEditingController(
    text: tr(context.read<EditTripProvider>().name),
  );
  final _date = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _date.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final provider = context.read<EditTripProvider>();
    final first = Formatters.dateOnly(provider.trip!.today);
    final picked = await showDatePicker(
      context: context,
      initialDate: provider.startDate.isBefore(first)
          ? first
          : provider.startDate,
      firstDate: first,
      lastDate: first.add(const Duration(days: 730)),
      helpText: AppStrings.startDate,
    );
    if (picked != null && mounted) provider.setStartDate(picked);
  }

  Future<void> _pickCurrency() async {
    final provider = context.read<EditTripProvider>();
    final code = await showCurrencySheet(
      context,
      currencies: provider.currencies,
      selected: provider.currency,
    );
    if (code != null) provider.setCurrency(code);
  }

  Future<void> _pickInterests() async {
    final provider = context.read<EditTripProvider>();
    final ids = await showInterestsSheet(
      context,
      categories: provider.categories,
      selected: provider.categoryIds,
    );
    if (ids != null) provider.setCategoryIds(ids);
  }

  Future<void> _pickTicket() async {
    final provider = context.read<EditTripProvider>();
    final category = await showTicketCategorySheet(
      context,
      selected: provider.ticketCategory,
    );
    if (category != null) provider.setTicketCategory(category);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EditTripProvider>();
    final trip = provider.trip!;
    final canEdit = provider.canEditPlan;
    final dateText = Formatters.fullDate(provider.startDate);
    if (_date.text != dateText) _date.text = dateText;

    return SingleChildScrollView(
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
          TripNote(
            icon: AppIcons.sparkles,
            tone: TripNoteTone.brand,
            text: _noteText(trip, provider.days),
          ),
          AppTextField(
            label: AppStrings.tripName,
            hint: AppStrings.tripNameHint,
            controller: _name,
            textInputAction: TextInputAction.done,
            errorText: provider.nameValid ? null : AppStrings.tripNameError,
            onChanged: provider.setName,
          ),
          AppTextField(
            label: AppStrings.startDate,
            controller: _date,
            leadingIcon: AppIcons.calendar,
            readOnly: true,
            enabled: trip.canChangeStartDate,
            helperText: trip.canChangeStartDate
                ? null
                : AppStrings.startDateLocked,
            onTap: trip.canChangeStartDate ? _pickDate : null,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s8,
            children: [
              WizardLabel(AppStrings.numberOfDays),
              DaysStepper(
                days: provider.days,
                rangeLabel: Formatters.dateRange(
                  provider.startDate,
                  provider.endDate,
                ),
                onMinus: provider.canRemoveDay
                    ? () => provider.changeDays(-1)
                    : null,
                onPlus: provider.canAddDay
                    ? () => provider.changeDays(1)
                    : null,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s8,
            children: [
              WizardLabel(AppStrings.budget, hint: _wasText(trip)),
              EditBudgetRow(
                currency: provider.currency,
                amount: provider.amount,
                enabled: canEdit,
                onPickCurrency: _pickCurrency,
                onAmountChanged: provider.setAmount,
              ),
              ?_BudgetNote.of(provider),
            ],
          ),
          EditInterests(
            names: provider.interestNames,
            loading:
                provider.categories.isEmpty && provider.categoryIds.isNotEmpty,
            onChange: canEdit && provider.categories.isNotEmpty
                ? _pickInterests
                : null,
          ),
          TicketCategoryField(
            category: provider.ticketCategory,
            onTap: canEdit ? _pickTicket : null,
          ),
        ],
      ),
    );
  }

  /// "The AI will update Days 3–5…" for the days that are kept.
  static String _noteText(ActiveTrip trip, int days) {
    if (trip.isFinished) return AppStrings.editNoteFinished;
    if (!trip.hasStarted) return AppStrings.editNoteNotStarted;
    final from = trip.firstEditableIndex + 1;
    if (from > days) return AppStrings.editNoteNoDaysLeft;
    return AppStrings.editNoteDays(from, days);
  }

  /// "Was 1,000 USD (EGP 50,000)".
  static String _wasText(ActiveTrip trip) {
    final egp = trip.budgetEgp;
    if (egp == null) return AppStrings.budgetWasOpen;
    final amount = trip.budgetAmount;
    if (amount == null || trip.budgetCurrency == ExchangeRates.egp) {
      return AppStrings.budgetWas(Formatters.egp(egp));
    }
    return AppStrings.budgetWasConverted(
      '${Formatters.thousands(amount)} ${tr(trip.budgetCurrency)}',
      Formatters.egp(egp),
    );
  }
}

/// What the new budget does (50:5203 raise, 50:5269 lower).
class _BudgetNote {
  static Widget? of(EditTripProvider provider) {
    final change = provider.budgetChange;
    final deltaEgp = provider.budgetDeltaEgp.abs();
    final sign = provider.budgetDeltaEgp < 0 ? '−' : '+';
    final egp = Formatters.egp(deltaEgp);
    final changeText = provider.currency == ExchangeRates.egp
        ? '$sign$egp'
        : AppStrings.aboutEgp(
            '$sign${Formatters.thousands(provider.budgetDeltaAmount.abs())} '
            '${tr(provider.currency)}',
            egp,
          );

    TripNote note(String text, TripNoteTone tone, {String? icon}) =>
        TripNote(icon: icon ?? AppIcons.piggyBank, text: text, tone: tone);

    return switch (change) {
      BudgetChange.none => null,
      BudgetChange.raise => note(
        AppStrings.budgetRaiseNote(changeText),
        TripNoteTone.success,
      ),
      BudgetChange.lowerFromFund => note(
        AppStrings.budgetLowerFromFund(changeText),
        TripNoteTone.warning,
      ),
      BudgetChange.lowerDay => note(
        AppStrings.budgetLowerNote(changeText),
        TripNoteTone.warning,
      ),
      BudgetChange.set => note(
        AppStrings.budgetSetNote(Formatters.egp(provider.newBudgetEgp ?? 0)),
        TripNoteTone.brand,
      ),
      BudgetChange.open => note(
        AppStrings.budgetOpenedNote,
        TripNoteTone.neutral,
        icon: AppIcons.info,
      ),
      BudgetChange.belowSpent => note(
        AppStrings.budgetBelowSpent(Formatters.egp(provider.trip!.spentEgp)),
        TripNoteTone.error,
        icon: AppIcons.triangleAlert,
      ),
      BudgetChange.tooBig => note(
        AppStrings.budgetCutTooBig(Formatters.egp(provider.maxCutEgp)),
        TripNoteTone.error,
        icon: AppIcons.triangleAlert,
      ),
    };
  }
}
