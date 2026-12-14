import 'package:flutter/material.dart';

import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import 'state_message.dart';

/// Error / offline state with "Try again" (CLAUDE.md §7), centred and
/// scrollable so it also fits short screens and large text.
class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    super.key,
    required this.isNetworkError,
    required this.onRetry,
  });

  final bool isNetworkError;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return CenteredState(
      child: StateMessage(
        icon: isNetworkError ? AppIcons.wifiOff : AppIcons.refresh,
        title: isNetworkError
            ? AppStrings.errorNetwork
            : AppStrings.errorLoadTitle,
        message: isNetworkError
            ? AppStrings.errorNetworkBody
            : AppStrings.errorGeneric,
        onRetry: onRetry,
      ),
    );
  }
}

/// Centres a state message in the available space and scrolls when needed.
class CenteredState extends StatelessWidget {
  const CenteredState({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}
