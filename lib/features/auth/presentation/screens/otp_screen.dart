import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/otp_input.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../providers/interests_provider.dart';
import '../../data/models/otp_models.dart';
import '../auth_navigation.dart';
import '../widgets/auth_intro.dart';
import '../../../../core/utils/data_text.dart';

/// Verify OTP (Figma 21:720): 6 OTP cells (auto-advance, backspace, paste,
/// SMS autofill), resend countdown, Verify. Submits automatically when the
/// last digit is entered.
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _code = TextEditingController();
  Timer? _timer;
  late Duration _remaining;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    super.dispose();
  }

  void _startCountdown() {
    _timer?.cancel();
    _remaining = AuthProvider.resendCooldown;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        _remaining -= const Duration(seconds: 1);
        if (_remaining <= Duration.zero) {
          _remaining = Duration.zero;
          timer.cancel();
        }
      });
    });
  }

  String get _countdownLabel {
    final m = _remaining.inMinutes.toString().padLeft(2, '0');
    final s = (_remaining.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String? get _localError =>
      _submitted && _code.text.length < AuthProvider.otpLength
      ? AppStrings.errorOtpIncomplete(AuthProvider.otpLength)
      : null;

  Future<void> _verify() async {
    setState(() => _submitted = true);
    if (_localError != null) return;
    FocusScope.of(context).unfocus();

    final auth = context.read<AuthProvider>();
    final purpose = auth.otpPurpose;
    final ok = await auth.verifyOtp(_code.text);
    if (!mounted) return;
    if (ok) {
      if (purpose == OtpPurpose.resetPassword) {
        Navigator.of(
          context,
        ).pushReplacementNamed(RoutesManager.setNewPassword);
      } else {
        await completeSignIn(context);
      }
    } else if (auth.errorTarget == AuthErrorTarget.general) {
      showAppSnackBar(
        context,
        auth.errorMessage!,
        title: auth.isNetworkError ? AppStrings.errorNetwork : null,
      );
    }
  }

  Future<void> _resend() async {
    final auth = context.read<AuthProvider>();
    final ok = await auth.resendOtp();
    if (!mounted) return;
    if (ok) {
      _code.clear();
      setState(() => _submitted = false);
      _startCountdown();
      showAppSnackBar(context, AppStrings.codeResent);
    } else {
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
    final error = _localError ?? auth.errorFor(AuthErrorTarget.otp);
    final canResend = _remaining == Duration.zero && !busy;

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.verificationTitle),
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
            AuthIntro(
              icon: AppIcons.mailCheck,
              title: AppStrings.verifyHeading,
              bodySpan: TextSpan(
                children: [
                  TextSpan(
                    text: tr(AppStrings.otpSentTo(AuthProvider.otpLength)),
                  ),
                  TextSpan(
                    text: tr(auth.otpDestination ?? ''),
                    style: AppTextStyles.body16SemiBold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s8,
              children: [
                OtpInput(
                  length: AuthProvider.otpLength,
                  controller: _code,
                  enabled: !busy,
                  hasError: error != null,
                  onChanged: (_) {
                    auth.clearError();
                    if (_submitted) setState(() => _submitted = false);
                  },
                  onCompleted: (_) => _verify(),
                ),
                if (error != null)
                  Text(
                    tr(error),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextError,
                    ),
                  ),
              ],
            ),
            Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: AppStrings.didntGetCode),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.baseline,
                      baseline: TextBaseline.alphabetic,
                      child: Semantics(
                        button: canResend,
                        child: GestureDetector(
                          onTap: canResend ? _resend : null,
                          child: Text(
                            tr(
                              canResend
                                  ? AppStrings.resendCode
                                  : AppStrings.resendIn(_countdownLabel),
                            ),
                            style: AppTextStyles.body14SemiBold.copyWith(
                              color: AppColors.lightTextBrand,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ),
            AppButton(
              label: AppStrings.verify,
              isLoading: busy,
              onPressed: _verify,
            ),
          ],
        ),
      ),
    );
  }
}
