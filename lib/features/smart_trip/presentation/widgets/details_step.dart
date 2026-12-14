import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/segmented_tab.dart';
import '../../../../providers/create_trip_provider.dart';
import '../../data/models/ticket_category.dart';
import '../smart_trip_navigation.dart';
import 'wizard_widgets.dart';

/// Create trip step 1, Trip details (Figma 46:3138 Foreign, 115:9525
/// Egyptian): name, start date, number of days, nationality and ticket
/// category.
class DetailsStep extends StatefulWidget {
  const DetailsStep({super.key});

  @override
  State<DetailsStep> createState() => _DetailsStepState();
}

class _DetailsStepState extends State<DetailsStep> {
  late final TextEditingController _name = TextEditingController(
    text: context.read<CreateTripProvider>().name,
  );
  final TextEditingController _date = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _date.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final provider = context.read<CreateTripProvider>();
    final first = provider.firstStartDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: provider.startDate.isBefore(first)
          ? first
          : provider.startDate,
      firstDate: first,
      lastDate: first.add(const Duration(days: 730)),
      helpText: AppStrings.startDate,
    );
    if (picked != null && mounted) provider.setStartDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CreateTripProvider>();
    final dateText = Formatters.fullDate(provider.startDate);
    if (_date.text != dateText) _date.text = dateText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s20,
      children: [
        const WizardHeading(
          title: AppStrings.planYourTrip,
          body: AppStrings.planYourTripBody,
        ),
        AppTextField(
          label: AppStrings.tripName,
          hint: AppStrings.tripNameHint,
          controller: _name,
          textInputAction: TextInputAction.done,
          errorText: provider.showNameError ? AppStrings.tripNameError : null,
          onChanged: provider.setName,
        ),
        AppTextField(
          label: AppStrings.startDate,
          controller: _date,
          leadingIcon: AppIcons.calendar,
          readOnly: true,
          onTap: _pickDate,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s8,
          children: [
            const WizardLabel(AppStrings.numberOfDays),
            DaysStepper(
              days: provider.days,
              rangeLabel: Formatters.dateRange(
                provider.startDate,
                provider.endDate,
              ),
              onMinus: provider.canRemoveDay
                  ? () => provider.changeDays(-1)
                  : null,
              onPlus: provider.canAddDay ? () => provider.changeDays(1) : null,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s8,
          children: [
            const WizardLabel(AppStrings.nationality),
            SegmentedTab(
              labels: const [AppStrings.egyptian, AppStrings.foreign],
              selectedIndex: provider.travellerType.index,
              onChanged: (i) =>
                  provider.setTravellerType(TravellerType.values[i]),
            ),
          ],
        ),
        const WizardLabel(
          AppStrings.ticketCategory,
          hint: AppStrings.ticketCategoryBody,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s10,
          children: [
            for (final category in provider.ticketOptions)
              OptionCard(
                icon: _iconFor(category),
                title: category.label,
                description: category.description,
                selected: category == provider.ticketCategory,
                onTap: () => provider.setTicketCategory(category),
              ),
          ],
        ),
      ],
    );
  }

  static String _iconFor(TicketCategory category) => switch (category) {
    TicketCategory.tourist => AppIcons.globe,
    TicketCategory.foreignStudent => AppIcons.user,
    TicketCategory.egyptianAdult => AppIcons.user,
    TicketCategory.egyptianStudent => AppIcons.ticket,
  };
}
