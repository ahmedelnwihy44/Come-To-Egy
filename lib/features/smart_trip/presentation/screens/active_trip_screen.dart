import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../directions/presentation/directions_navigation.dart';
import '../../../../providers/active_trip_provider.dart';
import '../../../../providers/memories_provider.dart';
import '../../data/models/active_trip.dart';
import '../smart_trip_navigation.dart';
import '../widgets/active_trip_widgets.dart';
import '../widgets/track_sheets.dart';
import '../widgets/trip_cards.dart';

/// Active trip and budget tracker (Figma section 9): Fund Tracker, day tabs,
/// Planned vs Paid and Track Place rows. Paid less (49:3879), paid more
/// (49:4123), edit or undo (49:4368), a future day (49:4499), places still
/// pending (49:4706), the midnight prompt (49:4918) and Move (49:5046).
/// Opened on the Smart Trip tab, so the bottom nav stays.
class ActiveTripScreen extends StatefulWidget {
  const ActiveTripScreen({super.key});

  @override
  State<ActiveTripScreen> createState() => _ActiveTripScreenState();
}

class _ActiveTripScreenState extends State<ActiveTripScreen> {
  /// The midnight prompt runs once, after the first load.
  bool _askedOverdue = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ActiveTripProvider>();
    final trip = provider.trip;

    if (provider.state == LoadState.loaded && !_askedOverdue) {
      _askedOverdue = true;
      if (trip!.overduePlaces.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _askAboutOverdue();
        });
      }
    }

    final Widget body = switch (provider.state) {
      LoadState.initial || LoadState.loading => const SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: ActiveTripSkeleton(),
      ),
      LoadState.error || LoadState.empty => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
        ),
        child: ErrorStateView(
          isNetworkError: provider.isNetworkError,
          onRetry: provider.load,
        ),
      ),
      LoadState.loaded => _TripContent(
        trip: trip!,
        selected: provider.selectedDay,
        onSelectDay: provider.selectDay,
        onPaid: _markVisited,
        onEdit: _editAmount,
        onMemory: _addMemory,
      ),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: Column(
        children: [
          // Status bar on surface, top bar on canvas (49:3891).
          SafeArea(
            bottom: false,
            child: ColoredBox(
              color: AppColors.lightBgCanvas,
              child: AppTopBar(
                title: trip?.name ?? '',
                action: AppIconButton(
                  icon: AppIcons.pencil,
                  semanticLabel: AppStrings.editTrip,
                  onPressed: trip == null ? null : _editTrip,
                ),
              ),
            ),
          ),
          Expanded(child: body),
        ],
      ),
    );
  }

  /// Edit trip (50:5124); reloads the plan once saved.
  Future<void> _editTrip() async {
    final provider = context.read<ActiveTripProvider>();
    final saved = await openEditTrip(context, provider.tripId);
    if (!saved || !mounted) return;
    await provider.reloadAfterEdit();
    if (mounted) showAppSnackBar(context, AppStrings.tripUpdated);
  }

  /// "Add a memory photo": pick photos for a visited place, then offer to
  /// view the trip folder.
  Future<void> _addMemory(TrackPlace place) async {
    final provider = context.read<ActiveTripProvider>();
    final result = await provider.addMemoryPhotosTo(place.id);
    if (!mounted) return;
    switch (result.outcome) {
      case AddPhotosOutcome.added:
        final trip = provider.trip!;
        final day = trip.days[trip.dayIndexOf(place.id)].dayNumber;
        showAppSnackBar(
          context,
          AppStrings.photosAdded(result.count, day),
          actionLabel: AppStrings.view,
          onAction: () => openTripFolder(context, provider.tripId),
        );
      case AddPhotosOutcome.failed:
        showAppSnackBar(context, AppStrings.addPhotosError);
      case AddPhotosOutcome.cancelled:
        break;
    }
  }

  Future<void> _markVisited(TrackPlace place, int paidEgp) async {
    final ok = await context.read<ActiveTripProvider>().markVisited(
      place.id,
      paidEgp,
    );
    if (!ok && mounted) showAppSnackBar(context, AppStrings.trackSaveError);
  }

  /// Edit or undo amount (49:4368).
  Future<void> _editAmount(TrackPlace place) async {
    final provider = context.read<ActiveTripProvider>();
    final trip = provider.trip!;
    final dayIndex = trip.dayIndexOf(place.id);
    if (dayIndex < 0) return;
    final result = await showAmountSheet(
      context,
      place: place,
      visitedToday: trip.timingOf(dayIndex) == DayTiming.today,
      dayDate: trip.days[dayIndex].date,
    );
    if (result == null || !mounted) return;
    final ok = switch (result) {
      AmountSaved(:final paidEgp) => await provider.markVisited(
        place.id,
        paidEgp,
      ),
      VisitUndone() => await provider.undoVisit(place.id),
    };
    if (!ok && mounted) showAppSnackBar(context, AppStrings.trackSaveError);
  }

  /// Midnight prompt (49:4918): one question per place left unmarked on a
  /// day that is over. "Move" opens the day picker (49:5046); closing it
  /// goes back to the question.
  Future<void> _askAboutOverdue() async {
    final provider = context.read<ActiveTripProvider>();
    final overdue = provider.trip!.overduePlaces;
    for (var i = 0; i < overdue.length; i++) {
      final place = overdue[i];
      while (true) {
        if (!mounted) return;
        final trip = provider.trip!;
        final dayIndex = trip.dayIndexOf(place.id);
        if (dayIndex < 0) break;
        final choice = await showMidnightPrompt(
          context,
          trip: trip,
          place: place,
          dayNumber: trip.days[dayIndex].dayNumber,
          index: i + 1,
          total: overdue.length,
        );
        if (!mounted || choice == null) return;
        bool ok;
        if (choice == MidnightChoice.skip) {
          ok = await provider.skip(place.id);
        } else {
          final target = await showMovePlaceSheet(
            context,
            trip: trip,
            place: place,
          );
          if (!mounted) return;
          if (target == null) continue;
          ok = await provider.move(place.id, target);
        }
        if (!ok && mounted) {
          showAppSnackBar(context, AppStrings.trackSaveError);
        }
        break;
      }
    }
  }
}

class _TripContent extends StatelessWidget {
  const _TripContent({
    required this.trip,
    required this.selected,
    required this.onSelectDay,
    required this.onPaid,
    required this.onEdit,
    required this.onMemory,
  });

  final ActiveTrip trip;
  final int selected;
  final ValueChanged<int> onSelectDay;
  final void Function(TrackPlace place, int paidEgp) onPaid;
  final ValueChanged<TrackPlace> onEdit;
  final ValueChanged<TrackPlace> onMemory;

  @override
  Widget build(BuildContext context) {
    final day = trip.days[selected];
    final timing = trip.timingOf(selected);
    final places = day.shownPlaces;
    final dateText = Formatters.weekdayDayMonth(day.date);
    final hasPending = places.any((p) => p.isPending);

    final notes = <Widget>[
      if (trip.isOverBudget)
        TripNote(
          icon: AppIcons.triangleAlert,
          tone: TripNoteTone.error,
          text: AppStrings.overPlanNote(Formatters.egp(-trip.fundEgp)),
        ),
      if (timing == DayTiming.today && hasPending)
        const TripNote(
          icon: AppIcons.moon,
          tone: TripNoteTone.warning,
          text: AppStrings.midnightRule,
        )
      else if (timing != DayTiming.future && !trip.isOverBudget)
        const TripNote(text: AppStrings.markRule),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        top: AppSpacing.s8,
        bottom: MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s16,
        children: [
          _Padded(FundTracker(trip: trip)),
          TrackDayTabs(trip: trip, selected: selected, onSelect: onSelectDay),
          _Padded(TrackDayHeader(trip: trip, index: selected)),
          if (timing == DayTiming.future)
            _Padded(
              TripNote(
                icon: AppIcons.lock,
                text: AppStrings.lockedDayNote(dateText),
              ),
            ),
          if (places.isEmpty)
            _Padded(
              Text(
                AppStrings.noPlacesLeft,
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            )
          else
            _Padded(
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s12,
                children: [
                  for (final place in places)
                    TrackPlaceCard(
                      key: ValueKey(place.id),
                      place: place,
                      dayDate: day.date,
                      mode: timing == DayTiming.future
                          ? TrackPlaceMode.locked
                          : place.isVisited
                          ? TrackPlaceMode.visited
                          : TrackPlaceMode.pending,
                      onPaid: (amount) => onPaid(place, amount),
                      onEdit: () => onEdit(place),
                      onDirections: () => openDirections(
                        context,
                        tripId: trip.id,
                        stopId: place.id,
                      ),
                      onMemory: () => onMemory(place),
                    ),
                ],
              ),
            ),
          for (final note in notes) _Padded(note),
        ],
      ),
    );
  }
}

/// 16 dp side padding (the day tabs scroll edge to edge).
class _Padded extends StatelessWidget {
  const _Padded(this.child);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
      child: child,
    );
  }
}
