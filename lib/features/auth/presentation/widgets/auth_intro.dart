import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/utils/data_text.dart';

/// Intro block shared by Forgot password, Verify OTP and New password
/// (Figma 21:776 / 21:720 / 21:839): 64 dp icon badge (bg/brand-subtle,
/// radius 20, 30 dp brand icon), Heading/24 title and Body/16 text.
class AuthIntro extends StatelessWidget {
  const AuthIntro({
    super.key,
    required this.icon,
    required this.title,
    this.body,
    this.bodySpan,
  }) : assert(body != null || bodySpan != null);

  final String icon;
  final String title;
  final String? body;

  /// Rich body, e.g. the OTP text with the bold phone number.
  final InlineSpan? bodySpan;

  @override
  Widget build(BuildContext context) {
    final bodyStyle = AppTextStyles.body16Regular.copyWith(
      color: AppColors.lightTextSecondary,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s12,
      children: [
        Container(
          width: AppSizes.iconBadge,
          height: AppSizes.iconBadge,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.lightBgBrandSubtle,
            borderRadius: BorderRadius.circular(AppRadius.iconBadge),
          ),
          child: AppIcon(
            icon,
            size: AppSizes.iconBadgeGlyph,
            color: AppColors.lightIconBrand,
          ),
        ),
        Text(
          tr(title),
          style: AppTextStyles.heading24Bold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        if (bodySpan != null)
          Text.rich(bodySpan!, style: bodyStyle)
        else
          Text(tr(body!), style: bodyStyle),
      ],
    );
  }
}
