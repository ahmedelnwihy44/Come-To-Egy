import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/profile_provider.dart';
import '../../../auth/data/models/countries.dart';
import '../../../auth/presentation/widgets/country_picker.dart';
import '../widgets/profile_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Edit profile (Figma 88:7041): photo, full name, email, phone, country
/// and date of birth.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final EditProfileProvider _form = context.read<EditProfileProvider>();
  late final _name = TextEditingController(text: tr(_form.initial.fullName));
  late final _email = TextEditingController(text: _form.initial.email);
  late final _phone = TextEditingController(text: _form.initial.phone ?? '');

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  String? _countryName(String? code) {
    if (code == null) return null;
    for (final c in kCountries) {
      if (c.code == code) return tr(c.name);
    }
    return code;
  }

  Future<void> _pickCountry() async {
    final code = _form.countryCode;
    final selected = await showCountryPicker(
      context,
      countries: kCountries,
      selected: kCountries.where((c) => c.code == code).firstOrNull,
    );
    if (selected != null) _form.setCountry(selected.code);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _form.dateOfBirth ?? DateTime(now.year - 25),
      firstDate: DateTime(now.year - 110),
      lastDate: now,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );
    if (picked != null) _form.setDateOfBirth(picked);
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final saved = await _form.save(
      name: _name.text,
      email: _email.text,
      phone: _phone.text,
    );
    if (!mounted) return;
    if (saved != null) {
      context.read<ProfileProvider>().replaceProfile(saved);
      showAppSnackBar(context, AppStrings.profileSaved);
      Navigator.of(context).pop();
    } else if (_form.failed) {
      showAppSnackBar(context, AppStrings.profileSaveFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final form = context.watch<EditProfileProvider>();
    final dob = form.dateOfBirth;

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.editProfileTitle),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s16,
          AppSpacing.s16,
          AppSpacing.s24,
        ),
        children: [
          Center(
            child: ProfileInitialsAvatar(
              profile: form.initial,
              photoUrl: form.photoUrl,
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          Center(
            child: TextButton.icon(
              onPressed: form.isSaving ? null : form.pickPhoto,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.lightTextBrand,
                minimumSize: const Size(0, AppSizes.minTouchTarget),
              ),
              icon: const AppIcon(
                AppIcons.camera,
                size: AppSizes.iconSm,
                color: AppColors.lightIconBrand,
              ),
              label: Text(
                AppStrings.changePhoto,
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: AppColors.lightTextBrand,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s12),
          AppTextField(
            label: AppStrings.fullNameLabel,
            controller: _name,
            leadingIcon: AppIcons.userRound,
            errorText: form.nameMissing ? AppStrings.errorNameRequired : null,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.name],
          ),
          const SizedBox(height: AppSpacing.s20),
          AppTextField(
            label: AppStrings.email,
            controller: _email,
            leadingIcon: AppIcons.mail,
            keyboardType: TextInputType.emailAddress,
            errorText: form.emailInvalid ? AppStrings.errorEmailInvalid : null,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
          ),
          const SizedBox(height: AppSpacing.s20),
          AppTextField(
            label: AppStrings.phoneLabel,
            hint: AppStrings.profilePhoneHint,
            controller: _phone,
            leadingIcon: AppIcons.phone,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.telephoneNumber],
          ),
          const SizedBox(height: AppSpacing.s20),
          _PickerField(
            label: AppStrings.countryLabel,
            hint: AppStrings.countryHint,
            icon: AppIcons.globe,
            value: _countryName(form.countryCode),
            onTap: _pickCountry,
          ),
          const SizedBox(height: AppSpacing.s20),
          _PickerField(
            label: AppStrings.dateOfBirthLabel,
            hint: AppStrings.dateOfBirthHint,
            icon: AppIcons.calendar,
            value: dob == null
                ? null
                : AppStrings.dateOfBirthValue(dob.day, dob.month, dob.year),
            onTap: _pickDate,
          ),
          const SizedBox(height: AppSpacing.s20),
          ProfileNote(text: AppStrings.profilePrivacyNote),
        ],
      ),
      bottomNavigationBar: ProfileBottomBar(
        child: AppButton(
          label: AppStrings.saveChanges,
          isLoading: form.isSaving,
          onPressed: _save,
        ),
      ),
    );
  }
}

/// Read-only field that opens a picker (country, date of birth).
class _PickerField extends StatefulWidget {
  const _PickerField({
    required this.label,
    required this.hint,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String hint;
  final String icon;
  final String? value;
  final VoidCallback onTap;

  @override
  State<_PickerField> createState() => _PickerFieldState();
}

class _PickerFieldState extends State<_PickerField> {
  late final _controller = TextEditingController(text: widget.value ?? '');

  @override
  void didUpdateWidget(_PickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _controller.text = widget.value ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: widget.label,
      hint: widget.hint,
      controller: _controller,
      leadingIcon: widget.icon,
      readOnly: true,
      onTap: widget.onTap,
    );
  }
}
