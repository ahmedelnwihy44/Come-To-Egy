import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../data/models/country_model.dart';
import '../../../../core/utils/data_text.dart';

/// Round 20 dp flag (Figma "Flag / DE" in the phone field).
class CountryFlag extends StatelessWidget {
  const CountryFlag({super.key, required this.country});

  final CountryModel country;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox.square(
        dimension: AppSizes.flag,
        child: FittedBox(fit: BoxFit.cover, child: Text(tr(country.flag))),
      ),
    );
  }
}

/// Phone field prefix (Figma "Country code"): flag, dial code, 16 dp chevron
/// and a 24 dp divider. Tapping opens the country picker.
class CountryCodePrefix extends StatelessWidget {
  const CountryCodePrefix({
    super.key,
    required this.country,
    required this.onTap,
  });

  final CountryModel country;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${AppStrings.selectCountry}, ${country.name} ${country.dialCode}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: AppSizes.field,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s6,
            children: [
              CountryFlag(country: country),
              Text(
                tr(country.dialCode),
                style: AppTextStyles.body16Regular.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              const AppIcon(
                AppIcons.chevronDown,
                size: AppSizes.iconSm,
                color: AppColors.lightIconSecondary,
              ),
              const SizedBox(
                height: AppSizes.countryDivider,
                child: VerticalDivider(
                  width: AppSizes.borderThin,
                  thickness: AppSizes.borderThin,
                  color: AppColors.lightBorderDefault,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bottom sheet list of countries (CLAUDE.md §7 sheet style: surface,
/// radius xl top, drag handle, scrim). Returns the picked country.
Future<CountryModel?> showCountryPicker(
  BuildContext context, {
  required List<CountryModel> countries,
  CountryModel? selected,
  bool showDialCode = false,
}) {
  return showModalBottomSheet<CountryModel>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.lightBgSurface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    showDragHandle: true,
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (context, scrollController) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s16,
              0,
              AppSpacing.s16,
              AppSpacing.s8,
            ),
            child: Text(
              AppStrings.selectCountry,
              style: AppTextStyles.heading20SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: countries.length,
              itemBuilder: (context, i) {
                final country = countries[i];
                final isSelected = country == selected;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s16,
                  ),
                  leading: CountryFlag(country: country),
                  title: Text(
                    tr(country.name),
                    style: AppTextStyles.body16Regular.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                  subtitle: showDialCode
                      ? Text(
                          tr(country.dialCode),
                          style: AppTextStyles.body14Regular.copyWith(
                            color: AppColors.lightTextSecondary,
                          ),
                        )
                      : null,
                  trailing: isSelected
                      ? const AppIcon(
                          AppIcons.check,
                          color: AppColors.lightIconBrand,
                        )
                      : null,
                  selected: isSelected,
                  selectedTileColor: AppColors.lightBgBrandSubtle,
                  onTap: () => Navigator.of(context).pop(country),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
