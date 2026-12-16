import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/text_styles.dart';
import '../utils/data_text.dart';

/// Section Header (Figma 35:805): Heading/20 title, optional brand text
/// action on the end side ("See all", "Mark all as read").
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final actionText = action == null
        ? null
        : Text(
            tr(action!),
            style: AppTextStyles.body14SemiBold.copyWith(
              color: AppColors.lightTextBrand,
            ),
          );
    return Row(
      spacing: AppSpacing.s8,
      children: [
        Expanded(
          child: Text(
            tr(title),
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.heading20SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
        ),
        if (actionText != null)
          onAction == null
              ? actionText
              : Semantics(
                  button: true,
                  child: InkWell(
                    onTap: onAction,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.s4,
                      ),
                      child: actionText,
                    ),
                  ),
                ),
      ],
    );
  }
}
