import 'package:flutter/material.dart';

import '../../../../core/widgets/radio_dot.dart';
import 'package:flutter/services.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../data/models/active_trip.dart';
import '../../data/models/memories.dart';
import 'trip_cards.dart';
import '../../../../core/utils/data_text.dart';

/// What the Edit or undo amount sheet returns.
sealed class AmountSheetResult {
  const AmountSheetResult();
}

class AmountSaved extends AmountSheetResult {
  const AmountSaved(this.paidEgp);

  final int paidEgp;
}

class VisitUndone extends AmountSheetResult {
  const VisitUndone();
}

/// The midnight prompt's two answers (49:4918).
enum MidnightChoice { skip, move }

Future<T?> _showSheet<T>(BuildContext context, Widget child) =>
    showModalBottomSheet<T>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.lightBgSurface,
      barrierColor: AppColors.overlayScrim,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => child,
    );

/// Opens Edit or undo amount (49:4368) for a visited [place].
Future<AmountSheetResult?> showAmountSheet(
  BuildContext context, {
  required TrackPlace place,
  required bool visitedToday,
  required DateTime dayDate,
}) => _showSheet(
  context,
  _AmountSheet(place: place, visitedToday: visitedToday, dayDate: dayDate),
);

/// Opens Move place to another day (49:5046). Returns the picked day index.
Future<int?> showMovePlaceSheet(
  BuildContext context, {
  required ActiveTrip trip,
  required TrackPlace place,
}) => _showSheet(context, _MoveSheet(trip: trip, place: place));

/// Lower budget (50:5240): asks which upcoming day (an index in
/// [dayIndexes]) the AI should re-plan to cost [cutEgp] less.
Future<int?> showReduceDaySheet(
  BuildContext context, {
  required ActiveTrip trip,
  required List<int> dayIndexes,
  required int cutEgp,
}) => _showSheet(
  context,
  _ReduceDaySheet(trip: trip, dayIndexes: dayIndexes, cutEgp: cutEgp),
);

/// Trip folder "Add photos" with several places: which visited place the
/// photos are from (layout of the Scan save sheet, 68:5857). Returns the
/// stop id.
Future<String?> showChoosePlaceSheet(
  BuildContext context, {
  required List<MemoryPlace> places,
}) => _showSheet(context, _ChoosePlaceSheet(places: places));

/// Shows the midnight prompt (49:4918) for an overdue [place].
Future<MidnightChoice?> showMidnightPrompt(
  BuildContext context, {
  required ActiveTrip trip,
  required TrackPlace place,
  required int dayNumber,
  required int index,
  required int total,
}) => showDialog<MidnightChoice>(
  context: context,
  useRootNavigator: true,
  barrierDismissible: false,
  barrierColor: AppColors.overlayScrim,
  builder: (_) => _MidnightDialog(
    trip: trip,
    place: place,
    dayNumber: dayNumber,
    index: index,
    total: total,
  ),
);

/// Sheet frame: 12/16/34 padding, grabber, 16 gaps (49:4460).
class _SheetBody extends StatelessWidget {
  const _SheetBody({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final bottom =
        MediaQuery.viewInsetsOf(context).bottom +
        MediaQuery.paddingOf(context).bottom;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s12,
        AppSpacing.s16,
        bottom + AppSpacing.s16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s16,
        children: [
          Center(
            child: Container(
              width: AppSizes.sheetHandleWidth,
              height: AppSizes.sheetHandleHeight,
              decoration: BoxDecoration(
                color: AppColors.lightBorderStrong,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }
}

/// Sheet title (Heading/20) and body (Body/14 secondary).
class _SheetHeader extends StatelessWidget {
  const _SheetHeader({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s4,
      children: [
        Text(
          tr(title),
          style: AppTextStyles.heading20SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Text(
          tr(body),
          style: AppTextStyles.body14Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }
}

class _AmountSheet extends StatefulWidget {
  const _AmountSheet({
    required this.place,
    required this.visitedToday,
    required this.dayDate,
  });

  final TrackPlace place;
  final bool visitedToday;
  final DateTime dayDate;

  @override
  State<_AmountSheet> createState() => _AmountSheetState();
}

class _AmountSheetState extends State<_AmountSheet> {
  late final _controller = TextEditingController(
    text: '${widget.place.paidEgp ?? ''}',
  );

  int? get _amount => int.tryParse(_controller.text);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final amount = _amount;
    if (amount != null) Navigator.of(context).pop(AmountSaved(amount));
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    final amount = _amount;
    final when = widget.visitedToday
        ? AppStrings.todayLower
        : Formatters.weekdayDayMonth(widget.dayDate);

    return _SheetBody(
      children: [
        _SheetHeader(
          title: place.name,
          body: AppStrings.visitedOn(when, Formatters.egp(place.expectedEgp)),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s8,
          children: [
            Text(
              AppStrings.amountYouPaid,
              style: AppTextStyles.body14SemiBold.copyWith(
                color: AppColors.lightTextPrimary,
              ),
            ),
            Container(
              height: AppSizes.amountField,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
              decoration: BoxDecoration(
                color: AppColors.lightBgSurface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: AppColors.lightBorderFocus,
                  width: AppSizes.borderMedium,
                ),
              ),
              child: Row(
                spacing: AppSpacing.s8,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) => setState(() {}),
                      onSubmitted: (_) => _save(),
                      cursorColor: AppColors.lightBgBrand,
                      style: AppTextStyles.heading20SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                      decoration: const InputDecoration.collapsed(hintText: ''),
                    ),
                  ),
                  Text(
                    AppStrings.egpCode,
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (amount != null) _AmountNote(fund: place.expectedEgp - amount),
        AppButton(
          label: AppStrings.saveAmount,
          leadingIcon: AppIcons.check,
          onPressed: amount == null ? null : _save,
        ),
        AppButton(
          label: AppStrings.undoVisit,
          type: AppButtonType.ghost,
          leadingIcon: AppIcons.undo,
          onPressed: () => Navigator.of(context).pop(const VisitUndone()),
        ),
        Text(
          AppStrings.undoVisitNote,
          textAlign: TextAlign.center,
          style: AppTextStyles.caption12Regular.copyWith(
            color: AppColors.lightTextTertiary,
          ),
        ),
      ],
    );
  }
}

/// What the typed amount does to the Fund (49:4471).
class _AmountNote extends StatelessWidget {
  const _AmountNote({required this.fund});

  final int fund;

  @override
  Widget build(BuildContext context) {
    final amount = Formatters.egp(fund.abs());
    return TripNote(
      icon: AppIcons.piggyBank,
      text: fund > 0
          ? AppStrings.paidLessNote(amount)
          : fund < 0
          ? AppStrings.paidMoreNote(amount)
          : AppStrings.paidSameNote,
      tone: fund > 0
          ? TripNoteTone.success
          : fund < 0
          ? TripNoteTone.error
          : TripNoteTone.neutral,
    );
  }
}

class _MidnightDialog extends StatefulWidget {
  const _MidnightDialog({
    required this.trip,
    required this.place,
    required this.dayNumber,
    required this.index,
    required this.total,
  });

  final ActiveTrip trip;
  final TrackPlace place;
  final int dayNumber;
  final int index;
  final int total;

  @override
  State<_MidnightDialog> createState() => _MidnightDialogState();
}

class _MidnightDialogState extends State<_MidnightDialog> {
  MidnightChoice _choice = MidnightChoice.skip;

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    final expected = Formatters.egp(place.expectedEgp);
    final budget = widget.trip.currentBudgetEgp;
    final canMove = widget.trip.moveTargets.isNotEmpty;

    return Dialog(
      backgroundColor: AppColors.lightBgSurface,
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.s20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s16,
          children: [
            Center(
              child: Container(
                width: AppSizes.dialogIcon,
                height: AppSizes.dialogIcon,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.lightBgAccentSubtle,
                  shape: BoxShape.circle,
                ),
                child: const AppIcon(
                  AppIcons.moon,
                  size: AppSizes.iconDialog,
                  color: AppColors.lightTextAccent,
                ),
              ),
            ),
            Column(
              spacing: AppSpacing.s4,
              children: [
                Text(
                  AppStrings.midnightCairo,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.caption12SemiBold.copyWith(
                    color: AppColors.lightTextAccent,
                  ),
                ),
                Text(
                  tr(AppStrings.dayIsOver(widget.dayNumber)),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading20SemiBold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
                Text(
                  tr(AppStrings.didntVisit(place.name, expected)),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body14Regular.copyWith(
                    color: AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
            if (widget.total > 1)
              Text(
                tr(AppStrings.placeXofY(widget.index, widget.total)),
                textAlign: TextAlign.center,
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
            _ChoiceCard(
              icon: AppIcons.skipForward,
              title: AppStrings.skipIt,
              body: budget == null
                  ? AppStrings.skipItBodyOpen(expected)
                  : AppStrings.skipItBody(
                      expected,
                      Formatters.egp(budget - place.expectedEgp),
                    ),
              selected: _choice == MidnightChoice.skip,
              onTap: () => setState(() => _choice = MidnightChoice.skip),
            ),
            if (canMove)
              _ChoiceCard(
                icon: AppIcons.arrowLeftRight,
                title: AppStrings.moveToAnotherDay,
                body: budget == null
                    ? AppStrings.moveBodyOpen
                    : AppStrings.moveBody(Formatters.egp(budget)),
                selected: _choice == MidnightChoice.move,
                onTap: () => setState(() => _choice = MidnightChoice.move),
              ),
            AppButton(
              label: AppStrings.confirm,
              onPressed: () => Navigator.of(context).pop(_choice),
            ),
          ],
        ),
      ),
    );
  }
}

/// Midnight prompt option (49:5019): icon tile, title, body and a radio.
class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.selected,
    required this.onTap,
  });

  final String icon;
  final String title;
  final String body;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _SelectableCard(
      selected: selected,
      onTap: onTap,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppSizes.optionIcon,
          height: AppSizes.optionIcon,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.lightBgBrand : AppColors.lightBgSubtle,
            borderRadius: BorderRadius.circular(AppRadius.optionIcon),
          ),
          child: AppIcon(
            icon,
            size: AppSizes.iconSave,
            color: selected
                ? AppColors.lightIconOnBrand
                : AppColors.lightIconSecondary,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s2,
            children: [
              Text(
                tr(title),
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Text(
                tr(body),
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
        RadioDot(selected: selected),
      ],
    );
  }
}

/// Radio card: brand-subtle with a 1.5 dp brand border when selected,
/// surface with a border/default line otherwise. 14 padding, 16 radius.
class _SelectableCard extends StatelessWidget {
  const _SelectableCard({
    required this.selected,
    required this.onTap,
    required this.children,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  final bool selected;
  final VoidCallback onTap;
  final List<Widget> children;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected
            ? AppColors.lightBgBrandSubtle
            : AppColors.lightBgSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(
            color: selected
                ? AppColors.lightBgBrand
                : AppColors.lightBorderDefault,
            width: selected ? AppSizes.borderMedium : AppSizes.borderThin,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s14),
            child: Row(
              crossAxisAlignment: crossAxisAlignment,
              spacing: AppSpacing.s12,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class _MoveSheet extends StatefulWidget {
  const _MoveSheet({required this.trip, required this.place});

  final ActiveTrip trip;
  final TrackPlace place;

  @override
  State<_MoveSheet> createState() => _MoveSheetState();
}

class _MoveSheetState extends State<_MoveSheet> {
  late int _selected = widget.trip.moveTargets.first;

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final place = widget.place;
    final budget = trip.currentBudgetEgp;
    final selectedDay = trip.days[_selected];

    return _SheetBody(
      children: [
        _SheetHeader(
          title: AppStrings.movePlaceTitle(place.name),
          body: AppStrings.movePlaceBody(Formatters.egp(place.expectedEgp)),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s10,
          children: [
            for (final i in trip.moveTargets)
              _DayOption(
                day: trip.days[i],
                deltaEgp: place.expectedEgp,
                selected: i == _selected,
                onTap: () => setState(() => _selected = i),
              ),
          ],
        ),
        if (budget != null)
          TripNote(
            text: AppStrings.totalStays(Formatters.egp(budget)),
            tone: TripNoteTone.brand,
          ),
        AppButton(
          label: AppStrings.moveToDay(selectedDay.dayNumber),
          leadingIcon: AppIcons.arrowLeftRight,
          onPressed: () => Navigator.of(context).pop(_selected),
        ),
      ],
    );
  }
}

/// A day in the Move sheet (49:5145) and the Lower budget sheet (50:5344):
/// date, city · places, and the day budget before → after. The new budget
/// is brand when it goes up, warning when it goes down.
class _DayOption extends StatelessWidget {
  const _DayOption({
    required this.day,
    required this.deltaEgp,
    required this.selected,
    required this.onTap,
  });

  final TrackDay day;
  final int deltaEgp;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tertiary = AppTextStyles.caption12Regular.copyWith(
      color: AppColors.lightTextTertiary,
    );
    final changeColor = deltaEgp < 0
        ? AppColors.lightTextWarning
        : AppColors.lightTextBrand;
    return _SelectableCard(
      selected: selected,
      onTap: onTap,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr(
                  AppStrings.dayTitle(
                    day.dayNumber,
                    Formatters.weekdayDayMonth(day.date),
                  ),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Text(
                tr(
                  AppStrings.dayCityLine(
                    day.city,
                    AppStrings.placesCount(day.placeCount),
                  ),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(AppStrings.dayBudget, style: tertiary),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s4,
              children: [
                Text(Formatters.egp(day.plannedEgp), style: tertiary),
                AppIcon(
                  AppIcons.arrowRight,
                  size: AppSizes.moveArrow,
                  color: changeColor,
                  mirrorInRtl: true,
                ),
                Text(
                  Formatters.egp(day.plannedEgp + deltaEgp),
                  style: AppTextStyles.caption12SemiBold.copyWith(
                    color: changeColor,
                  ),
                ),
              ],
            ),
          ],
        ),
        RadioDot(selected: selected),
      ],
    );
  }
}

class _ReduceDaySheet extends StatefulWidget {
  const _ReduceDaySheet({
    required this.trip,
    required this.dayIndexes,
    required this.cutEgp,
  });

  final ActiveTrip trip;
  final List<int> dayIndexes;
  final int cutEgp;

  @override
  State<_ReduceDaySheet> createState() => _ReduceDaySheetState();
}

class _ReduceDaySheetState extends State<_ReduceDaySheet> {
  late int _selected = widget.dayIndexes.first;

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    return _SheetBody(
      children: [
        _SheetHeader(
          title: AppStrings.whichDayToReduce,
          body: AppStrings.whichDayToReduceBody(Formatters.egp(widget.cutEgp)),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s10,
          children: [
            for (final i in widget.dayIndexes)
              _DayOption(
                day: trip.days[i],
                deltaEgp: -widget.cutEgp,
                selected: i == _selected,
                onTap: () => setState(() => _selected = i),
              ),
          ],
        ),
        TripNote(
          text: AppStrings.budgetFloorNote(Formatters.egp(trip.spentEgp)),
        ),
        AppButton(
          label: AppStrings.reduceDay(trip.days[_selected].dayNumber),
          onPressed: () => Navigator.of(context).pop(_selected),
        ),
      ],
    );
  }
}

class _ChoosePlaceSheet extends StatefulWidget {
  const _ChoosePlaceSheet({required this.places});

  final List<MemoryPlace> places;

  @override
  State<_ChoosePlaceSheet> createState() => _ChoosePlaceSheetState();
}

class _ChoosePlaceSheetState extends State<_ChoosePlaceSheet> {
  late String _selected = widget.places.first.placeId;

  @override
  Widget build(BuildContext context) {
    return _SheetBody(
      children: [
        _SheetHeader(
          title: AppStrings.addPhotosTo,
          body: AppStrings.addPhotosToBody,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s10,
          children: [
            for (final place in widget.places)
              _ChoiceCard(
                icon: AppIcons.image,
                title: place.name,
                body: AppStrings.dayTitle(
                  place.dayNumber,
                  Formatters.weekdayDayMonth(place.date),
                ),
                selected: place.placeId == _selected,
                onTap: () => setState(() => _selected = place.placeId),
              ),
          ],
        ),
        AppButton(
          label: AppStrings.choosePhotos,
          leadingIcon: AppIcons.upload,
          onPressed: () => Navigator.of(context).pop(_selected),
        ),
      ],
    );
  }
}
