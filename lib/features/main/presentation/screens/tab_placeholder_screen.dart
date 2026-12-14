import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/state_message.dart';

/// Temporary content for the Smart Trip, Hotels and Profile tabs.
class TabPlaceholderScreen extends StatelessWidget {
  const TabPlaceholderScreen({
    super.key,
    required this.icon,
    required this.title,
  });

  final String icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
          ),
          child: CenteredState(
            child: StateMessage(
              icon: icon,
              title: title,
              message: AppStrings.tabComingSoonBody,
            ),
          ),
        ),
      ),
    );
  }
}
