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
import '../../../../providers/profile_provider.dart';
import '../profile_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// Delete account (Figma 98:8379): a centred dialog; the red button
/// unlocks when DELETE is typed.
Future<void> showDeleteAccountDialog(BuildContext context) => showDialog<void>(
  context: context,
  useRootNavigator: true,
  barrierColor: AppColors.overlayScrim,
  builder: (_) => const _DeleteAccountDialog(),
);

/// Log out (98:8519): a bottom sheet with Log out and Cancel.
Future<void> showLogoutSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.lightBgSurface,
      barrierColor: AppColors.overlayScrim,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => const _LogoutSheet(),
    );

/// Red circle with an icon, title and body, centred.
class _Intro extends StatelessWidget {
  const _Intro({
    required this.icon,
    required this.circle,
    required this.iconSize,
    required this.title,
    required this.body,
  });

  final String icon;
  final double circle;
  final double iconSize;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.s12,
      children: [
        Container(
          width: circle,
          height: circle,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.lightBgErrorSubtle,
            shape: BoxShape.circle,
          ),
          child: AppIcon(
            icon,
            size: iconSize,
            color: AppColors.lightIconError,
            mirrorInRtl: icon == AppIcons.logOut,
          ),
        ),
        Semantics(
          header: true,
          child: Text(
            tr(title),
            textAlign: TextAlign.center,
            style: AppTextStyles.heading20SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
        ),
        Text(
          tr(body),
          textAlign: TextAlign.center,
          style: AppTextStyles.body14Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog();

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  final _controller = DeleteAccountController();
  final _text = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    _text.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    setState(() => _busy = true);
    final ok = await context.read<ProfileProvider>().deleteAccount();
    if (!mounted) return;
    if (ok) {
      goToLogin(context);
    } else {
      setState(() => _busy = false);
      showAppSnackBar(context, AppStrings.deleteAccountFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.lightBgSurface,
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Intro(
              icon: AppIcons.triangleAlert,
              circle: AppSizes.dialogIconCircle,
              iconSize: AppSizes.iconDialog,
              title: AppStrings.deleteAccountTitle,
              body: AppStrings.deleteAccountBody,
            ),
            const SizedBox(height: AppSpacing.s16),
            AppTextField(
              label: AppStrings.typeDeleteToConfirm,
              hint: DeleteAccountController.confirmWord,
              controller: _text,
              enabled: !_busy,
              autofillHints: const [],
              textInputAction: TextInputAction.done,
              onChanged: (v) => _controller.value = v,
            ),
            const SizedBox(height: AppSpacing.s16),
            ValueListenableBuilder<String>(
              valueListenable: _controller,
              builder: (context, _, _) => AppButton(
                label: AppStrings.deleteAccountButton,
                type: AppButtonType.danger,
                leadingIcon: AppIcons.trash,
                isLoading: _busy,
                onPressed: _controller.confirmed ? _delete : null,
              ),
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

class _LogoutSheet extends StatefulWidget {
  const _LogoutSheet();

  @override
  State<_LogoutSheet> createState() => _LogoutSheetState();
}

class _LogoutSheetState extends State<_LogoutSheet> {
  bool _busy = false;

  Future<void> _logout() async {
    setState(() => _busy = true);
    final ok = await context.read<ProfileProvider>().logout();
    if (!mounted) return;
    if (ok) {
      goToLogin(context);
    } else {
      setState(() => _busy = false);
      showAppSnackBar(context, AppStrings.logoutFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s24,
          0,
          AppSpacing.s24,
          AppSpacing.s16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Intro(
              icon: AppIcons.logOut,
              circle: AppSizes.sheetIconCircle,
              iconSize: AppSizes.iconSheet,
              title: AppStrings.logoutTitle,
              body: AppStrings.logoutBody,
            ),
            const SizedBox(height: AppSpacing.s16),
            AppButton(
              label: AppStrings.logoutButton,
              type: AppButtonType.danger,
              isLoading: _busy,
              onPressed: _logout,
            ),
            const SizedBox(height: AppSpacing.s12),
            AppButton(
              label: AppStrings.cancel,
              type: AppButtonType.secondary,
              onPressed: _busy ? null : () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
