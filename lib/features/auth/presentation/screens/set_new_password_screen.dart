import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/auth_provider.dart';
import '../widgets/auth_intro.dart';

/// Set new password (Figma 21:839): new + confirm, Save password, then back
/// to Log In with a confirmation.
class SetNewPasswordScreen extends StatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _confirmFocus = FocusNode();
  bool _submitted = false;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  String? get _passwordError =>
      _submitted ? Validators.newPassword(_password.text) : null;
  String? get _confirmError => _submitted
      ? Validators.confirmPassword(_confirm.text, _password.text)
      : null;

  Future<void> _submit() async {
    setState(() => _submitted = true);
    if (_passwordError != null || _confirmError != null) return;
    FocusScope.of(context).unfocus();

    final auth = context.read<AuthProvider>();
    final ok = await auth.resetPassword(_password.text);
    if (!mounted) return;
    if (ok) {
      showAppSnackBar(context, AppStrings.passwordUpdated);
      Navigator.of(context).popUntil(
        (route) =>
            route.settings.name == RoutesManager.login ||
            route.settings.name == RoutesManager.signUp ||
            route.isFirst,
      );
    } else {
      showAppSnackBar(
        context,
        auth.errorMessage!,
        title: auth.isNetworkError ? AppStrings.errorNetwork : null,
      );
    }
  }

  void _onEdited(String _) {
    if (_submitted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: const AppTopBar(title: AppStrings.newPasswordTitle),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s24,
          AppSpacing.s16,
          AppSpacing.s24,
        ),
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s24,
            children: [
              const AuthIntro(
                icon: AppIcons.lock,
                title: AppStrings.newPasswordHeading,
                body: AppStrings.newPasswordBody,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s10,
                children: [
                  AppTextField(
                    label: AppStrings.newPassword,
                    hint: AppStrings.passwordNewHint,
                    leadingIcon: AppIcons.lock,
                    isPassword: true,
                    controller: _password,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.newPassword],
                    errorText: _passwordError,
                    onChanged: _onEdited,
                    onSubmitted: (_) => _confirmFocus.requestFocus(),
                  ),
                  AppTextField(
                    label: AppStrings.confirmNewPassword,
                    hint: AppStrings.confirmPasswordHint,
                    leadingIcon: AppIcons.lock,
                    isPassword: true,
                    controller: _confirm,
                    focusNode: _confirmFocus,
                    textInputAction: TextInputAction.done,
                    errorText: _confirmError,
                    onChanged: _onEdited,
                    onSubmitted: (_) => _submit(),
                  ),
                ],
              ),
              AppButton(
                label: AppStrings.savePassword,
                isLoading: auth.isLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
