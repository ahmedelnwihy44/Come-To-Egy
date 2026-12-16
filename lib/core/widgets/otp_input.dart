import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';
import '../utils/data_text.dart';

enum OtpCellState { empty, focused, filled, error }

/// OTP Cell (Figma 18:410): 56 dp tall, radius md.
/// Empty: bg/subtle + 1 dp border/default. Focused: 2 dp border/focus with a
/// brand caret. Filled: bg/brand-subtle + 2 dp brand border. Error: 2 dp
/// border/error on bg/error-subtle (not drawn in Figma; uses the error tokens).
class OtpCell extends StatelessWidget {
  const OtpCell({super.key, required this.digit, required this.state});

  final String digit;
  final OtpCellState state;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color border, double width) = switch (state) {
      OtpCellState.empty => (
        AppColors.lightBgSubtle,
        AppColors.lightBorderDefault,
        AppSizes.borderThin,
      ),
      OtpCellState.focused => (
        AppColors.lightBgSubtle,
        AppColors.lightBorderFocus,
        AppSizes.borderThick,
      ),
      OtpCellState.filled => (
        AppColors.lightBgBrandSubtle,
        AppColors.lightBgBrand,
        AppSizes.borderThick,
      ),
      OtpCellState.error => (
        AppColors.lightBgErrorSubtle,
        AppColors.lightBorderError,
        AppSizes.borderThick,
      ),
    };

    return AnimatedContainer(
      duration: AppDurations.fast,
      height: AppSizes.otpCellHeight,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: border, width: width),
      ),
      child: state == OtpCellState.focused
          ? const _BlinkingCaret()
          : Text(
              tr(digit),
              style: AppTextStyles.heading24Bold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
    );
  }
}

class _BlinkingCaret extends StatefulWidget {
  const _BlinkingCaret();

  @override
  State<_BlinkingCaret> createState() => _BlinkingCaretState();
}

class _BlinkingCaretState extends State<_BlinkingCaret>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller.drive(
        TweenSequence([
          TweenSequenceItem(tween: ConstantTween(1.0), weight: 1),
          TweenSequenceItem(tween: ConstantTween(0.0), weight: 1),
        ]),
      ),
      child: Text(
        '|',
        style: AppTextStyles.heading24Bold.copyWith(
          color: AppColors.lightTextBrand,
        ),
      ),
    );
  }
}

/// Row of [OtpCell]s backed by one invisible TextField, so typing moves to the
/// next box automatically, backspace moves back, and pasting a whole code
/// (or SMS autofill) fills every box at once.
class OtpInput extends StatefulWidget {
  const OtpInput({
    super.key,
    required this.length,
    this.controller,
    this.hasError = false,
    this.enabled = true,
    this.autofocus = true,
    this.onChanged,
    this.onCompleted,
  });

  final int length;
  final TextEditingController? controller;
  final bool hasError;
  final bool enabled;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  TextEditingController? _ownController;
  TextEditingController get _controller =>
      widget.controller ?? (_ownController ??= TextEditingController());
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_refresh);
    _controller.addListener(_refresh);
  }

  @override
  void dispose() {
    _controller.removeListener(_refresh);
    _focusNode.dispose();
    _ownController?.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _onChanged(String value) {
    widget.onChanged?.call(value);
    if (value.length == widget.length) widget.onCompleted?.call(value);
  }

  OtpCellState _stateFor(int index, String code) {
    if (widget.hasError) {
      return OtpCellState.error;
    }
    if (index < code.length) return OtpCellState.filled;
    final isNext =
        index == code.length ||
        (code.length == widget.length && index == widget.length - 1);
    if (_focusNode.hasFocus && isNext && code.length < widget.length) {
      return OtpCellState.focused;
    }
    return OtpCellState.empty;
  }

  @override
  Widget build(BuildContext context) {
    final code = _controller.text;

    return Stack(
      children: [
        // The real input: invisible, covers the row so taps and long-press
        // (paste menu) reach it.
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              enabled: widget.enabled,
              autofocus: widget.autofocus,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(widget.length),
              ],
              showCursor: false,
              onChanged: _onChanged,
              decoration: const InputDecoration.collapsed(hintText: null),
            ),
          ),
        ),
        IgnorePointer(
          child: Row(
            spacing: AppSpacing.s10,
            children: [
              for (var i = 0; i < widget.length; i++)
                Expanded(
                  child: OtpCell(
                    digit: i < code.length ? code[i] : '',
                    state: _stateFor(i, code),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
