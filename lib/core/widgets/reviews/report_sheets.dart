import 'package:flutter/material.dart';

import '../../resources/colors.dart';
import '../../resources/dimens.dart';
import '../../resources/images.dart';
import '../../resources/strings.dart';
import '../../resources/text_styles.dart';
import '../app_button.dart';
import '../app_icon.dart';
import '../app_snackbar.dart';
import '../radio_dot.dart';
import 'review_labels.dart';
import '../../utils/data_text.dart';

Future<T?> _showSheet<T>(BuildContext context, Widget sheet) =>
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
      builder: (_) => sheet,
    );

/// Report this review (272:10861) or Report this photo (272:11152): pick a
/// reason, Submit report. When [onSubmit] succeeds the sheet closes and
/// Thanks for reporting (272:11256) opens.
Future<void> showReportSheet<T>(
  BuildContext context, {
  required String title,
  required String body,
  required List<ReportOption<T>> options,
  required Future<bool> Function(T reason) onSubmit,
}) async {
  final sent = await _showSheet<bool>(
    context,
    _ReportSheet<T>(
      title: title,
      body: body,
      options: options,
      onSubmit: onSubmit,
    ),
  );
  if (sent == true && context.mounted) {
    await _showSheet<void>(context, const _ReportSentSheet());
  }
}

class _ReportSheet<T> extends StatefulWidget {
  const _ReportSheet({
    required this.title,
    required this.body,
    required this.options,
    required this.onSubmit,
  });

  final String title;
  final String body;
  final List<ReportOption<T>> options;
  final Future<bool> Function(T reason) onSubmit;

  @override
  State<_ReportSheet<T>> createState() => _ReportSheetState<T>();
}

class _ReportSheetState<T> extends State<_ReportSheet<T>> {
  T? _reason;
  bool _busy = false;

  Future<void> _submit() async {
    final reason = _reason;
    if (reason == null) return;
    setState(() => _busy = true);
    final ok = await widget.onSubmit(reason);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop(true);
    } else {
      setState(() => _busy = false);
      showAppSnackBar(context, AppStrings.reportFailed);
    }
  }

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
          children: [
            Semantics(
              header: true,
              child: Text(
                tr(widget.title),
                style: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s4),
            Text(
              tr(widget.body),
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            for (final option in widget.options) ...[
              _ReasonTile(
                option: option,
                selected: _reason == option.value,
                onTap: _busy
                    ? null
                    : () => setState(() => _reason = option.value),
              ),
              const SizedBox(height: AppSpacing.s10),
            ],
            const SizedBox(height: AppSpacing.s6),
            AppButton(
              label: AppStrings.submitReport,
              leadingIcon: AppIcons.flag,
              isLoading: _busy,
              onPressed: _reason == null ? null : _submit,
            ),
            const SizedBox(height: AppSpacing.s8),
            AppButton(
              label: AppStrings.cancel,
              type: AppButtonType.ghost,
              onPressed: _busy ? null : () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reason card: icon tile, title over a line, radio. Selected = brand.
class _ReasonTile<T> extends StatelessWidget {
  const _ReasonTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final ReportOption<T> option;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      label: '${option.title}. ${option.body}',
      excludeSemantics: true,
      child: Material(
        color: selected
            ? AppColors.lightBgBrandSubtle
            : AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(
            color: selected
                ? AppColors.lightBgBrand
                : AppColors.lightBorderDefault,
            width: selected ? AppSizes.borderMedium : AppSizes.borderThin,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s14),
            child: Row(
              spacing: AppSpacing.s12,
              children: [
                Container(
                  width: AppSizes.optionIconBox,
                  height: AppSizes.optionIconBox,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.lightBgBrand
                        : AppColors.lightBgAccentSubtle,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: AppIcon(
                    option.icon,
                    size: AppSizes.iconMd,
                    color: selected
                        ? AppColors.lightIconOnBrand
                        : AppColors.lightTextAccent,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(option.title),
                        style: AppTextStyles.body14SemiBold.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                      Text(
                        tr(option.body),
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
        ),
      ),
    );
  }
}

/// Thanks for reporting (272:11256): green check, text and Done.
class _ReportSentSheet extends StatelessWidget {
  const _ReportSentSheet();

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
            Center(
              child: Container(
                width: AppSizes.dialogIconCircle,
                height: AppSizes.dialogIconCircle,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.lightBgSuccessSubtle,
                  shape: BoxShape.circle,
                ),
                child: const AppIcon(
                  AppIcons.circleCheck,
                  size: AppSizes.iconStateGlyph,
                  color: AppColors.lightIconSuccess,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            Semantics(
              header: true,
              child: Text(
                AppStrings.thanksForReporting,
                textAlign: TextAlign.center,
                style: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(
              AppStrings.reportSentBody,
              textAlign: TextAlign.center,
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.s24),
            AppButton(
              label: AppStrings.done,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
