import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/segmented_tab.dart';
import '../../../../providers/auth_provider.dart';
import '../widgets/login_form.dart';
import '../widgets/sign_up_form.dart';

enum AuthTab { login, signUp }

/// Log In / Sign Up (Figma 21:453 and 21:551): one screen, logo + titles,
/// Segmented Tab, then the selected form. Both forms keep their input when
/// switching tabs.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.initialTab = AuthTab.login});

  final AuthTab initialTab;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late AuthTab _tab = widget.initialTab;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.read<AuthProvider>().clearError(),
    );
  }

  void _select(int index) {
    final tab = AuthTab.values[index];
    if (tab == _tab) return;
    FocusScope.of(context).unfocus();
    context.read<AuthProvider>().clearError();
    setState(() => _tab = tab);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.lightBgSurface,
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s16,
              AppSpacing.s16,
              AppSpacing.s16,
              AppSpacing.s24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s16,
              children: [
                const _Header(),
                SegmentedTab(
                  labels: const [AppStrings.logIn, AppStrings.signUp],
                  selectedIndex: _tab.index,
                  onChanged: _select,
                ),
                // Keep both forms alive so typed values survive tab switches.
                Visibility(
                  visible: _tab == AuthTab.login,
                  maintainState: true,
                  child: const LoginForm(),
                ),
                Visibility(
                  visible: _tab == AuthTab.signUp,
                  maintainState: true,
                  child: const SignUpForm(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.s12,
      children: [
        const AppLogo(),
        Column(
          children: [
            Text(
              AppStrings.authTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.heading24Bold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
            Text(
              AppStrings.authSubtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
