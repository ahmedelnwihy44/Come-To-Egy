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
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/profile_provider.dart';
import '../widgets/profile_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Change password (Figma 89:7713): current, new with live rule checks,
/// confirm.
class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  Future<void> _submit(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final result = await context.read<ChangePasswordProvider>().submit();
    if (!context.mounted) return;
    switch (result) {
      case ChangePasswordResult.success:
        showAppSnackBar(context, AppStrings.passwordChanged);
        Navigator.of(context).pop();
      case ChangePasswordResult.wrongPassword:
        break; // shown under the field
      case ChangePasswordResult.failed:
        showAppSnackBar(context, AppStrings.passwordChangeFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final form = context.watch<ChangePasswordProvider>();
    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.changePasswordTitle),
      body: AutofillGroup(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s8,
            AppSpacing.s16,
            AppSpacing.s24,
          ),
          children: [
            Text(
              AppStrings.changePasswordIntro,
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.s20),
            AppTextField(
              label: AppStrings.currentPassword,
              hint: AppStrings.currentPasswordHint,
              leadingIcon: AppIcons.lock,
              isPassword: true,
              errorText: form.wrongCurrent
                  ? AppStrings.wrongCurrentPassword
                  : null,
              onChanged: form.setCurrent,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.password],
            ),
            const SizedBox(height: AppSpacing.s20),
            AppTextField(
              label: AppStrings.newPassword,
              hint: AppStrings.newPasswordHint,
              leadingIcon: AppIcons.lock,
              isPassword: true,
              onChanged: form.setNew,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.newPassword],
            ),
            const SizedBox(height: AppSpacing.s12),
            Semantics(
              liveRegion: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.s4,
                children: [
                  _Rule(
                    label: AppStrings.ruleMinLength,
                    met: form.hasMinLength,
                  ),
                  _Rule(label: AppStrings.ruleNumber, met: form.hasNumber),
                  _Rule(label: AppStrings.ruleSymbol, met: form.hasSymbol),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.s20),
            AppTextField(
              label: AppStrings.confirmNewPassword,
              hint: AppStrings.retypeNewPassword,
              leadingIcon: AppIcons.lock,
              isPassword: true,
              errorText: form.confirmMismatch
                  ? AppStrings.errorPasswordMismatch
                  : null,
              onChanged: form.setConfirm,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) {
                if (form.canSubmit) _submit(context);
              },
              autofillHints: const [AutofillHints.newPassword],
            ),
            const SizedBox(height: AppSpacing.s12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: () => Navigator.of(
                  context,
                ).pushNamed(RoutesManager.forgotPassword),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, AppSizes.minTouchTarget),
                  foregroundColor: AppColors.lightTextBrand,
                ),
                child: Text(
                  AppStrings.forgotCurrentPassword,
                  style: AppTextStyles.body14SemiBold.copyWith(
                    color: AppColors.lightTextBrand,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: ProfileBottomBar(
        child: AppButton(
          label: AppStrings.updatePassword,
          isLoading: form.isSaving,
          onPressed: form.canSubmit ? () => _submit(context) : null,
        ),
      ),
    );
  }
}

/// Green check when met, grey info when not.
class _Rule extends StatelessWidget {
  const _Rule({required this.label, required this.met});

  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    final color = met
        ? AppColors.lightTextSuccess
        : AppColors.lightTextSecondary;
    return Row(
      spacing: AppSpacing.s6,
      children: [
        AppIcon(
          met ? AppIcons.circleCheck : AppIcons.info,
          size: AppSizes.iconSm,
          color: met
              ? AppColors.lightIconSuccess
              : AppColors.lightIconSecondary,
        ),
        Expanded(
          child: Text(
            tr(label),
            style: AppTextStyles.caption12Regular.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
