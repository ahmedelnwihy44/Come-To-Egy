import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../providers/create_trip_provider.dart';
import '../../data/models/exchange_rates.dart';
import 'trip_cards.dart';
import 'wizard_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Create trip step 3, Budget (Figma 46:3490): "Set a budget" with the
/// amount in the user's currency and its live EGP conversion, or
/// "Open budget".
class BudgetStep extends StatefulWidget {
  const BudgetStep({super.key});

  @override
  State<BudgetStep> createState() => _BudgetStepState();
}

class _BudgetStepState extends State<BudgetStep> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<CreateTripProvider>().ensureRatesLoaded();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s20,
      children: [
        WizardHeading(
          title: AppStrings.setYourBudget,
          body: AppStrings.setYourBudgetBody,
        ),
        OptionCard(
          icon: AppIcons.wallet,
          title: AppStrings.setABudget,
          description: AppStrings.setABudgetBody,
          selected: provider.setBudget,
          onTap: () => provider.setBudgetMode(setBudget: true),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s16,
            children: [_AmountRow(), _Conversion()],
          ),
        ),
        OptionCard(
          icon: AppIcons.sparkles,
          title: AppStrings.openBudget,
          description: AppStrings.openBudgetBody,
          selected: !provider.setBudget,
          onTap: () => provider.setBudgetMode(setBudget: false),
        ),
        TripNote(text: AppStrings.budgetTrackerNote),
      ],
    );
  }
}

/// Currency picker (104 dp) + amount field (46:3535).
class _AmountRow extends StatefulWidget {
  const _AmountRow();

  @override
  State<_AmountRow> createState() => _AmountRowState();
}

class _AmountRowState extends State<_AmountRow> {
  late final TextEditingController _amount = TextEditingController(
    text: switch (context.read<CreateTripProvider>().amount) {
      null => '',
      final value => Formatters.thousands(value),
    },
  );
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _amount.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _pickCurrency() async {
    final provider = context.read<CreateTripProvider>();
    final code = await showCurrencySheet(
      context,
      currencies: provider.currencies,
      selected: provider.currency,
    );
    if (code != null) provider.setCurrency(code);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();
    final focused = _focus.hasFocus;

    return Row(
      spacing: AppSpacing.s8,
      children: [
        CurrencyButton(currency: provider.currency, onTap: _pickCurrency),
        Expanded(
          child: AnimatedContainer(
            duration: AppDurations.fast,
            height: AppSizes.field,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
            alignment: AlignmentDirectional.centerStart,
            decoration: BoxDecoration(
              color: AppColors.lightBgSurface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: focused
                    ? AppColors.lightBorderFocus
                    : AppColors.lightBorderStrong,
                width: focused ? AppSizes.borderMedium : AppSizes.borderThin,
              ),
            ),
            child: TextField(
              controller: _amount,
              focusNode: _focus,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              inputFormatters: [ThousandsFormatter()],
              cursorColor: AppColors.lightBorderFocus,
              style: AppTextStyles.heading20SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
              decoration: InputDecoration.collapsed(
                hintText: '0',
                hintStyle: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
              onChanged: (text) {
                final digits = text.replaceAll(',', '');
                provider.setAmount(int.tryParse(digits));
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Live EGP conversion card (46:3542).
class _Conversion extends StatelessWidget {
  const _Conversion();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();
    final rates = provider.rates;

    final Widget content;
    if (provider.ratesState == LoadState.error) {
      content = Row(
        spacing: AppSpacing.s8,
        children: [
          Expanded(
            child: Text(
              AppStrings.ratesError,
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextError,
              ),
            ),
          ),
          TextButton(
            onPressed: provider.loadRates,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.lightTextBrand,
              textStyle: AppTextStyles.body14SemiBold,
            ),
            child: Text(AppStrings.tryAgain),
          ),
        ],
      );
    } else if (rates == null) {
      content = const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s10,
        children: [
          SizedBox(height: 18, child: SkeletonBox(radius: AppRadius.xs)),
          SizedBox(height: 36, child: SkeletonBox(radius: AppRadius.sm)),
          SizedBox(height: 22, child: SkeletonBox(radius: AppRadius.xs)),
        ],
      );
    } else {
      final isEgp = provider.currency == ExchangeRates.egp;
      final total = provider.budgetEgp ?? 0;
      final perDay = provider.budgetPerDayEgp ?? 0;
      final caption = AppTextStyles.caption12Regular.copyWith(
        color: AppColors.lightTextSecondary,
      );
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s10,
        children: [
          Row(
            spacing: AppSpacing.s8,
            children: [
              Expanded(
                child: Text(AppStrings.inEgyptianPounds, style: caption),
              ),
              if (!isEgp)
                Text(
                  tr(
                    AppStrings.exchangeRate(
                      provider.currency,
                      Formatters.rate(rates.rateFor(provider.currency)),
                    ),
                  ),
                  style: AppTextStyles.caption12SemiBold.copyWith(
                    color: AppColors.lightTextAccent,
                  ),
                ),
            ],
          ),
          Semantics(
            liveRegion: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                Formatters.egp(total),
                style: AppTextStyles.heading24Bold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
            ),
          ),
          const Divider(
            height: AppSizes.borderThin,
            thickness: AppSizes.borderThin,
            color: AppColors.lightBorderDefault,
          ),
          Row(
            spacing: AppSpacing.s8,
            children: [
              Expanded(
                child: Text(
                  tr(AppStrings.splitAcrossDays(provider.days)),
                  style: caption,
                ),
              ),
              Text(
                tr(AppStrings.perDay(Formatters.egp(perDay))),
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
            ],
          ),
          if (!isEgp)
            Text(
              tr(AppStrings.rateUpdated(_updatedLabel(rates.updatedAt))),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextTertiary,
              ),
            ),
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgAccentSubtle,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: content,
    );
  }

  /// "today, 9:00 AM" or "Thu, 12 Mar 2026".
  static String _updatedLabel(DateTime updated) {
    final local = updated.toLocal();
    return Formatters.isSameDay(local, DateTime.now())
        ? AppStrings.todayAt(Formatters.time12h(local))
        : Formatters.fullDate(local);
  }
}

/// Currency picker button (104 dp, 46:3535): code + chevron.
class CurrencyButton extends StatelessWidget {
  const CurrencyButton({
    super.key,
    required this.currency,
    required this.onTap,
  });

  final String currency;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppStrings.currency,
      value: currency,
      child: Material(
        color: AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: const BorderSide(color: AppColors.lightBorderStrong),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            width: AppSizes.currencyField,
            height: AppSizes.field,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
            child: Row(
              spacing: AppSpacing.s6,
              children: [
                Expanded(
                  child: Text(
                    tr(currency),
                    style: AppTextStyles.body16SemiBold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                ),
                const AppIcon(
                  AppIcons.chevronDown,
                  size: AppSizes.iconSave,
                  color: AppColors.lightIconPrimary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bottom sheet listing [currencies]; returns the picked code.
Future<String?> showCurrencySheet(
  BuildContext context, {
  required List<String> currencies,
  required String selected,
}) => showModalBottomSheet<String>(
  context: context,
  useRootNavigator: true,
  backgroundColor: AppColors.lightBgSurface,
  barrierColor: AppColors.overlayScrim,
  showDragHandle: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
  ),
  builder: (context) =>
      _CurrencySheet(currencies: currencies, selected: selected),
);

class _CurrencySheet extends StatelessWidget {
  const _CurrencySheet({required this.currencies, required this.selected});

  final List<String> currencies;
  final String selected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          0,
          AppSpacing.s16,
          AppSpacing.s16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s8),
              child: Text(
                AppStrings.currency,
                style: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
            ),
            for (final code in currencies)
              InkWell(
                borderRadius: BorderRadius.circular(AppRadius.md),
                onTap: () => Navigator.of(context).pop(code),
                child: SizedBox(
                  height: AppSizes.buttonLarge,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          tr(code),
                          style: AppTextStyles.body16SemiBold.copyWith(
                            color: code == selected
                                ? AppColors.lightTextBrand
                                : AppColors.lightTextPrimary,
                          ),
                        ),
                      ),
                      if (code == selected)
                        const AppIcon(
                          AppIcons.check,
                          color: AppColors.lightIconBrand,
                        ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Keeps digits only (max 9) and adds thousands separators: "50,000".
class ThousandsFormatter extends TextInputFormatter {
  static const int _maxDigits = 9;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length > _maxDigits) digits = digits.substring(0, _maxDigits);
    final value = int.tryParse(digits);
    final text = value == null ? '' : Formatters.thousands(value);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
