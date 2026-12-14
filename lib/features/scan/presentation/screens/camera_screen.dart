import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../providers/scan_provider.dart';
import '../../../home/presentation/home_navigation.dart';
import '../scan_navigation.dart';
import '../widgets/camera_widgets.dart';

/// Scan camera (66:5496) with its Identifying (66:5552) and Not recognized
/// (66:5604) states. Opens from the bottom nav's Scan FAB; no bottom nav.
class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with WidgetsBindingObserver {
  /// The camera is released while another page covers this one.
  bool _covered = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final scan = context.read<ScanProvider>();
    // Not on inactive: the permission dialog and the notification shade
    // make the app inactive without leaving it.
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      scan.closeCamera();
    } else if (state == AppLifecycleState.resumed && !_covered) {
      scan.openCamera();
    }
  }

  /// Runs [push] with the camera released, then opens it again.
  Future<void> _cover(Future<void> Function() push) async {
    final scan = context.read<ScanProvider>();
    _covered = true;
    await scan.closeCamera();
    if (!mounted) return;
    await push();
    _covered = false;
    if (!mounted) return;
    scan.reset();
    scan.openCamera();
  }

  Future<void> _handle(Future<ScanOutcome> run) async {
    final outcome = await run;
    if (!mounted) return;
    final failure = outcome.failure;
    if (failure != null) {
      showAppSnackBar(
        context,
        failure == ScanFailure.network
            ? AppStrings.identifyOffline
            : AppStrings.identifyFailed,
      );
      return;
    }
    final scan = outcome.scan;
    if (scan == null) return;
    await _cover(() => openScanResult(context, scan, photo: outcome.photo));
  }

  @override
  Widget build(BuildContext context) {
    final scan = context.watch<ScanProvider>();
    final phase = scan.phase;
    final live = phase == ScanPhase.live;
    final photo = scan.photo;
    final camera = scan.camera;

    final Widget feed;
    if (!live && photo != null) {
      feed = Image.memory(photo, fit: BoxFit.cover, gaplessPlayback: true);
    } else if (camera != null) {
      feed = camera.buildPreview();
    } else {
      feed = const ColoredBox(color: AppColors.scanBackground);
    }

    final Widget? message = switch (scan.cameraState) {
      _ when !live => null,
      CameraState.denied => const CameraMessage(
        title: AppStrings.cameraDeniedTitle,
        body: AppStrings.cameraDeniedBody,
      ),
      CameraState.unavailable => const CameraMessage(
        title: AppStrings.cameraUnavailableTitle,
        body: AppStrings.cameraUnavailableBody,
      ),
      _ => null,
    };

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: PopScope(
        canPop: live,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) scan.reset();
        },
        child: Scaffold(
          backgroundColor: AppColors.scanBackground,
          body: Stack(
            fit: StackFit.expand,
            children: [
              feed,
              if (phase == ScanPhase.identifying)
                const ColoredBox(color: AppColors.scanFreeze),
              const CameraShades(),
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    CameraTopBar(
                      title: phase == ScanPhase.identifying
                          ? AppStrings.scanning
                          : AppStrings.scanTitle,
                      onClose: () => Navigator.of(context).maybePop(),
                      flashOn: live && (camera?.hasFlash ?? false)
                          ? scan.flashOn
                          : null,
                      onFlash: scan.toggleFlash,
                    ),
                  ],
                ),
              ),
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, box) {
                    // Figma puts the frame 196 dp from the top of an 812
                    // screen; shorter screens move it up.
                    final top = (box.maxHeight * 0.19).clamp(
                      AppSizes.iconButton + AppSpacing.s24,
                      AppSizes.viewfinderTop,
                    );
                    return Padding(
                      padding: EdgeInsets.only(top: top),
                      child: Column(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Viewfinder(
                                color: phase == ScanPhase.identifying
                                    ? AppColors.scanBeam
                                    : AppColors.lightBgAccent,
                                scanning: phase == ScanPhase.identifying,
                              ),
                              ?message,
                            ],
                          ),
                          const SizedBox(height: AppSpacing.s16),
                          if (live) const ScanHint(),
                          const Spacer(),
                          if (live)
                            Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.s16,
                              ),
                              child: CameraControls(
                                galleryPhoto: scan.lastPhotoUrl,
                                onGallery: () =>
                                    _handle(scan.pickFromGallery()),
                                onShutter: scan.canShoot
                                    ? () => _handle(scan.capture())
                                    : null,
                                onRecent: () =>
                                    _cover(() => openRecentScans(context)),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              if (phase == ScanPhase.notRecognized)
                const ColoredBox(color: AppColors.scanDim),
              if (!live)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: AnimatedSwitcher(
                    duration: AppDurations.normal,
                    child: phase == ScanPhase.identifying
                        ? IdentifyingSheet(
                            key: const ValueKey('identifying'),
                            onCancel: scan.reset,
                          )
                        : NotRecognizedSheet(
                            key: const ValueKey('notRecognized'),
                            onTryAgain: scan.reset,
                            onSearch: () => _cover(() => openSearch(context)),
                          ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
