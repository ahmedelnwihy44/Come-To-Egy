import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/large_top_bar.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/my_trips_provider.dart';
import '../smart_trip_navigation.dart';
import '../widgets/trip_cards.dart';

/// Smart Trip tab, My trips (Figma 46:2941): active trip card, "Plan a new
/// trip", other trips, the one-active-trip note and the Memories entry.
class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<MyTripsProvider>().ensureLoaded();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MyTripsProvider>();
    final bottomPadding = MediaQuery.paddingOf(context).bottom + AppSpacing.s24;

    final Widget body = switch (provider.state) {
      LoadState.initial || LoadState.loading => SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s8,
          AppSpacing.s16,
          AppSpacing.s24,
        ),
        child: const MyTripsSkeleton(),
      ),
      LoadState.error => Padding(
        padding: EdgeInsets.only(bottom: bottomPadding),
        child: ErrorStateView(
          isNetworkError: provider.isNetworkError,
          onRetry: provider.load,
        ),
      ),
      LoadState.empty => Padding(
        padding: EdgeInsets.only(bottom: bottomPadding),
        child: CenteredState(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s24,
            children: [
              const StateMessage(
                icon: AppIcons.sparkles,
                title: AppStrings.tripsEmptyTitle,
                message: AppStrings.tripsEmptyBody,
              ),
              AppButton(
                label: AppStrings.planNewTrip,
                leadingIcon: AppIcons.sparkles,
                onPressed: () => openCreateTrip(context),
              ),
            ],
          ),
        ),
      ),
      LoadState.loaded => RefreshIndicator(
        color: AppColors.lightBgBrand,
        onRefresh: provider.load,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s8,
            AppSpacing.s16,
            bottomPadding,
          ),
          child: _TripsContent(provider: provider),
        ),
      ),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const LargeTopBar(
              subtitle: AppStrings.smartTrip,
              title: AppStrings.myTrips,
              backgroundColor: AppColors.lightBgCanvas,
            ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

class _TripsContent extends StatelessWidget {
  const _TripsContent({required this.provider});

  final MyTripsProvider provider;

  /// Opens a trip, then refreshes the list with what was paid there.
  Future<void> _open(BuildContext context, String tripId) async {
    await openTrip(context, tripId);
    await provider.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final active = provider.activeTrip;
    final others = provider.otherTrips;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s20,
      children: [
        if (active != null)
          ActiveTripCard(trip: active, onOpen: () => _open(context, active.id)),
        AppButton(
          label: AppStrings.planNewTrip,
          type: AppButtonType.secondary,
          leadingIcon: AppIcons.sparkles,
          onPressed: () => openCreateTrip(context),
        ),
        if (others.isNotEmpty) ...[
          const SectionHeader(title: AppStrings.otherTrips),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s12,
            children: [
              for (final trip in others)
                TripRow(trip: trip, onTap: () => _open(context, trip.id)),
            ],
          ),
        ],
        const TripNote(text: AppStrings.oneActiveTripNote),
        MemoriesRow(onTap: () => openMemories(context)),
      ],
    );
  }
}
