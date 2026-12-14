import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../providers/auth_provider.dart';
import '../../data/models/country_model.dart';
import '../../data/models/register_request.dart';
import 'country_picker.dart';

/// Sign Up tab (Figma 21:551): Full Name, Email, Password, Confirm password
/// (added, see auth-flow decisions), Nationality picker and Phone Number with
/// country code. Validates on submit, then live as the user edits.
class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _phone = TextEditingController();
  final _nationalityText = TextEditingController();

  CountryModel? _nationality;
  late CountryModel _phoneCountry = context
      .read<AuthProvider>()
      .defaultPhoneCountry;
  bool _phoneCountryChosen = false;
  bool _submitted = false;

  @override
  void dispose() {
    for (final c in [
      _name,
      _email,
      _password,
      _confirm,
      _phone,
      _nationalityText,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _check(String? Function() validate) => _submitted ? validate() : null;

  String? get _nameError => _check(() => Validators.fullName(_name.text));
  String? get _emailError => _check(() => Validators.email(_email.text));
  String? get _passwordError =>
      _check(() => Validators.newPassword(_password.text));
  String? get _confirmError =>
      _check(() => Validators.confirmPassword(_confirm.text, _password.text));
  String? get _nationalityError => _check(
    () =>
        Validators.required(_nationality, AppStrings.errorNationalityRequired),
  );
  String? get _phoneError => _check(() => Validators.phone(_phone.text));

  bool get _isValid => [
    _nameError,
    _emailError,
    _passwordError,
    _confirmError,
    _nationalityError,
    _phoneError,
  ].every((e) => e == null);

  void _onEdited([String? _]) {
    context.read<AuthProvider>().clearError();
    if (_submitted) setState(() {});
  }

  Future<void> _pickNationality() async {
    final auth = context.read<AuthProvider>();
    final picked = await showCountryPicker(
      context,
      countries: auth.countries,
      selected: _nationality,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _nationality = picked;
      _nationalityText.text = picked.name;
      // Follow the nationality until the user picks a phone code themselves.
      if (!_phoneCountryChosen) _phoneCountry = picked;
    });
    _onEdited();
  }

  Future<void> _pickPhoneCountry() async {
    final auth = context.read<AuthProvider>();
    final picked = await showCountryPicker(
      context,
      countries: auth.countries,
      selected: _phoneCountry,
      showDialCode: true,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _phoneCountry = picked;
      _phoneCountryChosen = true;
    });
  }

  Future<void> _submit() async {
    setState(() => _submitted = true);
    if (!_isValid) return;
    FocusScope.of(context).unfocus();

    final auth = context.read<AuthProvider>();
    final digits = _phone.text.replaceAll(RegExp(r'\D'), '');
    final ok = await auth.register(
      RegisterRequest(
        fullName: _name.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
        nationality: _nationality!.code,
        phone: '${_phoneCountry.dialCode}$digits',
      ),
    );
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s16,
      children: [
        AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s8,
            children: [
              AppTextField(
                label: AppStrings.fullName,
                hint: AppStrings.fullNameHint,
                leadingIcon: AppIcons.userRound,
                controller: _name,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                errorText: _nameError,
                onChanged: _onEdited,
              ),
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
              ),
              AppTextField(
                label: AppStrings.password,
                hint: AppStrings.passwordNewHint,
                leadingIcon: AppIcons.lock,
                isPassword: true,
                controller: _password,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                errorText: _passwordError,
                onChanged: _onEdited,
              ),
              AppTextField(
                label: AppStrings.confirmPassword,
                hint: AppStrings.confirmPasswordHint,
                leadingIcon: AppIcons.lock,
                isPassword: true,
                controller: _confirm,
                textInputAction: TextInputAction.next,
                errorText: _confirmError,
                onChanged: _onEdited,
              ),
              AppTextField(
                label: AppStrings.nationality,
                hint: AppStrings.nationalityHint,
                controller: _nationalityText,
                readOnly: true,
                onTap: _pickNationality,
                errorText: _nationalityError,
                trailing: const AppIcon(
                  AppIcons.chevronDown,
                  color: AppColors.lightIconSecondary,
                ),
              ),
              AppTextField(
                label: AppStrings.phoneNumber,
                hint: AppStrings.phoneHint,
                controller: _phone,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.telephoneNumberNational],
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[\d ]')),
                  LengthLimitingTextInputFormatter(
                    Validators.maxPhoneDigits + 4,
                  ),
                ],
                errorText: _phoneError,
                onChanged: _onEdited,
                onSubmitted: (_) => _submit(),
                prefix: CountryCodePrefix(
                  country: _phoneCountry,
                  onTap: _pickPhoneCountry,
                ),
              ),
            ],
          ),
        ),
        AppButton(
          label: AppStrings.signUp,
          isLoading: auth.isLoading,
          onPressed: _submit,
        ),
      ],
    );
  }
}
