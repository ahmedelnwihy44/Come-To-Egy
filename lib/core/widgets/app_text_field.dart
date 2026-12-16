import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import 'app_icon.dart';
import '../utils/data_text.dart';

/// Input component (Figma 5:58): label above a 52 dp field, optional leading
/// icon and helper/error text. States: Default, Focused (2 dp border/focus),
/// Filled, Error (2 dp border/error + message), Disabled.
///
/// Variants:
/// * [isPassword] adds the eye / eye-off toggle.
/// * [prefix] puts a widget before the text (phone country code).
/// * [onTap] + [readOnly] turn it into a picker field (nationality).
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.focusNode,
    this.leadingIcon,
    this.trailing,
    this.prefix,
    this.errorText,
    this.helperText,
    this.isPassword = false,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
  });

  final String label;
  final String? hint;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? leadingIcon;
  final Widget? trailing;
  final Widget? prefix;
  final String? errorText;
  final String? helperText;
  final bool isPassword;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  FocusNode? _ownFocusNode;
  FocusNode get _focusNode =>
      widget.focusNode ?? (_ownFocusNode ??= FocusNode());
  bool _obscured = true;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _ownFocusNode)?.removeListener(_onFocusChange);
      _focusNode.addListener(_onFocusChange);
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _ownFocusNode?.dispose();
    super.dispose();
  }

  void _onFocusChange() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;
    final focused = _focusNode.hasFocus;
    final enabled = widget.enabled;

    final Color borderColor;
    final double borderWidth;
    if (!enabled) {
      borderColor = AppColors.lightBorderDefault;
      borderWidth = AppSizes.borderThin;
    } else if (hasError) {
      borderColor = AppColors.lightBorderError;
      borderWidth = AppSizes.borderThick;
    } else if (focused) {
      borderColor = AppColors.lightBorderFocus;
      borderWidth = AppSizes.borderThick;
    } else {
      borderColor = AppColors.lightBorderStrong;
      borderWidth = AppSizes.borderThin;
    }

    final iconColor = !enabled
        ? AppColors.lightTextDisabled
        : focused
        ? AppColors.lightIconBrand
        : AppColors.lightIconSecondary;

    final field = AnimatedContainer(
      duration: AppDurations.fast,
      height: AppSizes.field,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      decoration: BoxDecoration(
        color: enabled ? AppColors.lightBgSurface : AppColors.lightBgDisabled,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: Row(
        spacing: AppSpacing.s8,
        children: [
          if (widget.leadingIcon != null)
            AppIcon(widget.leadingIcon!, color: iconColor),
          ?widget.prefix,
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              enabled: enabled,
              readOnly: widget.readOnly,
              onTap: widget.onTap,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              obscureText: widget.isPassword && _obscured,
              keyboardType: widget.keyboardType,
              textInputAction: widget.textInputAction,
              autofillHints: widget.autofillHints,
              inputFormatters: widget.inputFormatters,
              showCursor: !widget.readOnly,
              enableInteractiveSelection: !widget.readOnly,
              mouseCursor: widget.readOnly ? SystemMouseCursors.click : null,
              cursorColor: AppColors.lightBorderFocus,
              style: AppTextStyles.body16Regular.copyWith(
                color: enabled
                    ? AppColors.lightTextPrimary
                    : AppColors.lightTextDisabled,
              ),
              decoration: InputDecoration.collapsed(
                hintText: widget.hint,
                hintStyle: AppTextStyles.body16Regular.copyWith(
                  color: enabled
                      ? AppColors.lightTextTertiary
                      : AppColors.lightTextDisabled,
                ),
              ),
            ),
          ),
          if (widget.isPassword) _passwordToggle(iconColor),
          ?widget.trailing,
        ],
      ),
    );

    final message = widget.errorText ?? widget.helperText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s8,
      children: [
        Text(
          tr(widget.label),
          style: AppTextStyles.body14SemiBold.copyWith(
            color: enabled
                ? AppColors.lightTextPrimary
                : AppColors.lightTextDisabled,
          ),
        ),
        field,
        if (message != null)
          Text(
            tr(message),
            style: AppTextStyles.caption12Regular.copyWith(
              color: hasError
                  ? AppColors.lightTextError
                  : enabled
                  ? AppColors.lightTextSecondary
                  : AppColors.lightTextDisabled,
            ),
          ),
      ],
    );
  }

  Widget _passwordToggle(Color color) {
    return Semantics(
      button: true,
      label: _obscured ? AppStrings.showPassword : AppStrings.hidePassword,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.enabled
            ? () => setState(() => _obscured = !_obscured)
            : null,
        child: SizedBox(
          width: AppSizes.iconButton,
          height: AppSizes.field,
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            // Figma shows eye-off while the password is hidden.
            child: AppIcon(
              _obscured ? AppIcons.eyeOff : AppIcons.eye,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
