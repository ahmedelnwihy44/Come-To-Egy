import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/utils/external_links.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/over_image_top_bar.dart';
import '../../../../providers/saved_places_provider.dart';
import '../../../../providers/scan_provider.dart';
import '../../../details_screen/presentation/screens/place_details_screen.dart';
import '../../../details_screen/presentation/widgets/place_details_sections.dart';
import '../../../home/presentation/widgets/place_cards.dart';
import '../../../smart_trip/presentation/smart_trip_navigation.dart';
import '../widgets/scan_result_widgets.dart';

/// Scan result (67:5495 in a trip, 68:5644 not in a trip, 76:6279 tickets
/// unavailable): Place details with the scanned photo, a "Recognized"
/// pill, the save card and a Scan again button. Pops with the scan as
/// last saved.
class ScanResultScreen extends StatefulWidget {
  const ScanResultScreen({super.key});

  @override
  State<ScanResultScreen> createState() => _ScanResultScreenState();
}

class _ScanResultScreenState extends State<ScanResultScreen> {
  String? _toast;
  Timer? _toastTimer;

  @override
  void dispose() {
    _toastTimer?.cancel();
    super.dispose();
  }

  void _showToast(String message) {
    _toastTimer?.cancel();
    setState(() => _toast = message);
    _toastTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => _toast = null);
    });
  }

  Future<void> _open(Future<bool> Function() launch) async {
    final ok = await launch();
    if (!ok && mounted) showAppSnackBar(context, AppStrings.errorOpenLink);
  }

  void _done() {
    final provider = context.read<ScanResultProvider>();
    Navigator.of(context).pop(provider.scan);
  }

  Future<void> _addToTrip() async {
    final provider = context.read<ScanResultProvider>();
    final trip = provider.trip;
    if (trip == null) return;
    final choice = await showAddToTripSheet(
      context,
      photoUrl: provider.scan.photoUrl,
      placeName: provider.scan.name,
      trip: trip,
    );
    switch (choice) {
      case SaveDestination.trip:
        await _save(
          provider.saveToTrip,
          AppStrings.photoAddedToTrip(trip.tripName),
        );
      case SaveDestination.discoveries:
        await _save(
          provider.saveToDiscoveries,
          AppStrings.photoSavedToDiscoveries,
        );
      case SaveDestination.newTrip || null:
        break;
    }
  }

  Future<void> _saveToDiscoveries({bool ask = true}) async {
    final provider = context.read<ScanResultProvider>();
    if (ask) {
      final choice = await showSaveToDiscoveriesSheet(
        context,
        photoUrl: provider.scan.photoUrl,
        placeName: provider.scan.name,
      );
      if (!mounted) return;
      if (choice == SaveDestination.newTrip) {
        await openCreateTrip(context);
        return;
      }
      if (choice != SaveDestination.discoveries) return;
    }
    await _save(provider.saveToDiscoveries, AppStrings.photoSavedToDiscoveries);
  }

  Future<void> _save(Future<SaveResult> Function() save, String toast) async {
    final result = await save();
    if (!mounted) return;
    switch (result) {
      case SaveResult.saved:
        _showToast(toast);
      case SaveResult.failedNetwork:
        showAppSnackBar(context, AppStrings.identifyOffline);
      case SaveResult.failed:
        showAppSnackBar(context, AppStrings.saveScanFailed);
    }
  }

  void _view() {
    final provider = context.read<ScanResultProvider>();
    final tripId = provider.scan.tripId ?? provider.trip?.tripId;
    if (provider.savedToTrip && tripId != null) {
      openTripFolder(context, tripId);
    } else {
      Navigator.of(
        context,
        rootNavigator: true,
      ).pushNamed(RoutesManager.myDiscoveries);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ScanResultProvider>();
    final details = provider.details;
    final scan = provider.scan;
    final saved = context.select<SavedPlacesProvider, bool>(
      (p) => p.isSaved(scan.placeId),
    );

    final Widget body = switch (provider.state) {
      LoadState.loaded when details != null => PlaceDetailsContent(
        details: details,
        heroImageUrl: scan.photoUrl,
        heroBadge: RecognizedPill(
          label: AppStrings.recognizedMatch(scan.matchPercent),
        ),
        afterFacts: ScanSaveCard(
          photoUrl: scan.photoUrl,
          trip: provider.trip,
          savedToTrip: provider.savedToTrip,
          savedToDiscoveries: provider.savedToDiscoveries,
          saving: provider.saving,
          onAddToTrip: _addToTrip,
          onSaveToDiscoveries: () =>
              _saveToDiscoveries(ask: provider.trip == null),
          onPlanTrip: () => openCreateTrip(context),
          onView: _view,
        ),
        overviewExpanded: provider.overviewExpanded,
        onToggleOverview: provider.toggleOverview,
        onLocationTap: () =>
            _open(() => ExternalLinks.openMaps(details.mapsQuery)),
      ),
      LoadState.error => SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: AppSizes.heroTopBarHeight),
          child: ErrorStateView(
            isNetworkError: provider.isNetworkError,
            onRetry: provider.load,
          ),
        ),
      ),
      _ => const PlaceDetailsSkeleton(),
    };

    final toast = _toast;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: provider.state == LoadState.loaded
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _done();
        },
        child: Scaffold(
          backgroundColor: AppColors.lightBgCanvas,
          body: Stack(
            children: [
              Positioned.fill(child: body),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: OverImageTopBar(
                  isSaved: saved,
                  onShare: () =>
                      showAppSnackBar(context, AppStrings.comingSoon),
                  onSave: () => toggleSaved(context, scan.placeId),
                ),
              ),
              Positioned(
                left: AppSpacing.s16,
                right: AppSpacing.s16,
                top: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: AppSizes.heroTopBarHeight,
                    ),
                    child: AnimatedSwitcher(
                      duration: AppDurations.normal,
                      child: toast == null
                          ? const SizedBox.shrink()
                          : ScanToast(
                              key: ValueKey(toast),
                              message: toast,
                              onView: _view,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: details == null
              ? null
              : TicketsBar(
                  hasTickets: details.hasTickets,
                  leading: ScanAgainButton(onTap: _done),
                  onBook: () => _open(
                    () => ExternalLinks.openWebPage(details.ticketsUrl!),
                  ),
                ),
        ),
      ),
    );
  }
}
