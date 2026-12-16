import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/social_square_button.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../providers/interests_provider.dart';
import '../auth_navigation.dart';

/// Log In tab (Figma 21:453): Email, Password (show/hide), Remember me,
/// Forgot password?, Log In, "Or login with" and the social squares.
class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _passwordFocus = FocusNode();
  bool _submitted = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  String? get _emailError => _submitted ? Validators.email(_email.text) : null;
  String? get _passwordError =>
      _submitted ? Validators.loginPassword(_password.text) : null;

  void _onEdited(String _) {
    context.read<AuthProvider>().clearError();
    if (_submitted) setState(() {});
  }

  Future<void> _submit() async {
    setState(() => _submitted = true);
    if (_emailError != null || _passwordError != null) return;
    FocusScope.of(context).unfocus();

    final auth = context.read<AuthProvider>();
    final ok = await auth.login(email: _email.text, password: _password.text);
    if (!mounted) return;
    if (ok) {
      await completeSignIn(context);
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
    final busy = auth.isLoading || context.watch<InterestsProvider>().isSaving;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s16,
      children: [
        AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s12,
            children: [
              AppTextField(
                label: AppStrings.email,
                hint: AppStrings.emailHint,
                leadingIcon: AppIcons.mail,
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                errorText: _emailError ?? auth.errorFor(AuthErrorTarget.email),
                onChanged: _onEdited,
                onSubmitted: (_) => _passwordFocus.requestFocus(),
              ),
              AppTextField(
                label: AppStrings.password,
                hint: AppStrings.passwordHint,
                leadingIcon: AppIcons.lock,
                isPassword: true,
                controller: _password,
                focusNode: _passwordFocus,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                errorText:
                    _passwordError ?? auth.errorFor(AuthErrorTarget.password),
                onChanged: _onEdited,
                onSubmitted: (_) => _submit(),
              ),
              Row(
                children: [
                  AppCheckbox(
                    value: auth.rememberMe,
                    label: AppStrings.rememberMe,
                    onChanged: auth.setRememberMe,
                  ),
                  const Spacer(),
                  Flexible(
                    flex: 0,
                    child: Semantics(
                      link: true,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          auth.clearError();
                          Navigator.of(
                            context,
                          ).pushNamed(RoutesManager.forgotPassword);
                        },
                        child: Text(
                          AppStrings.forgotPasswordLink,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.body14SemiBold.copyWith(
                            color: AppColors.lightTextBrand,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        AppButton(label: AppStrings.logIn, isLoading: busy, onPressed: _submit),
        const _OrDivider(),
        Row(
          spacing: AppSpacing.s12,
          children: [
            for (final (icon, name) in [
              (AppIcons.google, AppStrings.google),
              (AppIcons.facebook, AppStrings.facebook),
              (AppIcons.apple, AppStrings.apple),
            ])
              Expanded(
                child: SocialSquareButton(
                  icon: icon,
                  semanticLabel: name,
                  onPressed: () =>
                      showAppSnackBar(context, AppStrings.socialComingSoon),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// "Or login with" with a 1 dp border/default line on each side.
class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    const line = Expanded(
      child: Divider(
        height: AppSizes.borderThin,
        thickness: AppSizes.borderThin,
        color: AppColors.lightBorderDefault,
      ),
    );
    return Row(
      spacing: AppSpacing.s12,
      children: [
        line,
        Text(
          AppStrings.orLoginWith,
          style: AppTextStyles.body14Regular.copyWith(
            color: AppColors.lightTextTertiary,
          ),
        ),
        line,
      ],
    );
  }
}
