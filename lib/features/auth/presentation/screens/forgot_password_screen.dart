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

/// Forgot password (Figma 21:776): email or phone, Send code → Verify OTP.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _destination = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _destination.dispose();
    super.dispose();
  }

  String? get _error =>
      _submitted ? Validators.emailOrPhone(_destination.text) : null;

  Future<void> _submit() async {
    setState(() => _submitted = true);
    if (_error != null) return;
    FocusScope.of(context).unfocus();

    final auth = context.read<AuthProvider>();
    final ok = await auth.sendResetCode(_destination.text);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pushNamed(RoutesManager.verifyOtp);
    } else if (auth.errorTarget == AuthErrorTarget.general) {
      showAppSnackBar(
        context,
        auth.errorMessage!,
        title: auth.isNetworkError ? AppStrings.errorNetwork : null,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: const AppTopBar(title: AppStrings.forgotPasswordTitle),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s24,
          AppSpacing.s16,
          AppSpacing.s24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s24,
          children: [
            const AuthIntro(
              icon: AppIcons.lock,
              title: AppStrings.forgotPasswordHeading,
              body: AppStrings.forgotPasswordBody,
            ),
            AppTextField(
              label: AppStrings.emailOrPhone,
              hint: AppStrings.emailOrPhoneHint,
              leadingIcon: AppIcons.mail,
              controller: _destination,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.send,
              autofillHints: const [AutofillHints.email],
              errorText: _error ?? auth.errorFor(AuthErrorTarget.emailOrPhone),
              onChanged: (_) {
                auth.clearError();
                if (_submitted) setState(() {});
              },
              onSubmitted: (_) => _submit(),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s8,
              children: [
                AppButton(
                  label: AppStrings.sendCode,
                  isLoading: auth.isLoading,
                  onPressed: _submit,
                ),
                AppButton(
                  label: AppStrings.backToLogin,
                  type: AppButtonType.ghost,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
