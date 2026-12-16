import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/utils/data_text.dart';

/// Frosted circle over the camera (Close, Flash, Recent): black 38%,
/// white 18% border, 6 dp blur.
class GlassButton extends StatelessWidget {
  const GlassButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.size = AppSizes.iconButton,
    this.iconSize = AppSizes.iconMd,
  });

  final String icon;
  final String label;
  final VoidCallback? onTap;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: AppSizes.scanBlur,
            sigmaY: AppSizes.scanBlur,
          ),
          child: Material(
            color: AppColors.scanGlass,
            shape: const CircleBorder(
              side: BorderSide(color: AppColors.scanGlassBorder),
            ),
            child: InkWell(
              onTap: onTap,
              child: SizedBox.square(
                dimension: size,
                child: Center(
                  child: AppIcon(icon, size: iconSize, color: AppColors.white),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Top and bottom shades so the white controls read over any photo.
class CameraShades extends StatelessWidget {
  const CameraShades({super.key});

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(
      child: Column(
        children: [
          SizedBox(
            height: 170,
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.scanShadeTop, AppColors.transparent],
                ),
              ),
            ),
          ),
          Spacer(),
          SizedBox(
            height: 300,
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.transparent, AppColors.scanShadeBottom],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Close, title and an optional Flash button (66:5511).
class CameraTopBar extends StatelessWidget {
  const CameraTopBar({
    super.key,
    required this.title,
    required this.onClose,
    this.flashOn,
    this.onFlash,
  });

  final String title;
  final VoidCallback onClose;

  /// Null hides the Flash button.
  final bool? flashOn;
  final VoidCallback? onFlash;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s12,
        AppSpacing.s16,
        0,
      ),
      child: SizedBox(
        height: AppSizes.iconButton,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              tr(title),
              style: AppTextStyles.body16SemiBold.copyWith(
                color: AppColors.white,
              ),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: GlassButton(
                icon: AppIcons.x,
                label: AppStrings.closeScan,
                onTap: onClose,
              ),
            ),
            if (flashOn != null)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: GlassButton(
                  icon: flashOn! ? AppIcons.zapOff : AppIcons.zap,
                  label: flashOn! ? AppStrings.flashOff : AppStrings.flashOn,
                  onTap: onFlash,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Scan frame (66:5519): four rounded corners and, while identifying, a
/// beam sweeping down and up.
class Viewfinder extends StatefulWidget {
  const Viewfinder({
    super.key,
    this.color = AppColors.lightBgAccent,
    this.scanning = false,
  });

  final Color color;
  final bool scanning;

  @override
  State<Viewfinder> createState() => _ViewfinderState();
}

class _ViewfinderState extends State<Viewfinder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _beam = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(Viewfinder oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    final reduce = WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .disableAnimations;
    if (widget.scanning && !reduce) {
      if (!_beam.isAnimating) _beam.repeat(reverse: true);
    } else {
      _beam.stop();
    }
  }

  @override
  void dispose() {
    _beam.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        width: AppSizes.viewfinderWidth,
        height: AppSizes.viewfinderHeight,
        child: AnimatedBuilder(
          animation: _beam,
          builder: (context, _) => CustomPaint(
            painter: _ViewfinderPainter(
              color: widget.color,
              beam: widget.scanning
                  ? Curves.easeInOut.transform(_beam.value)
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

class _ViewfinderPainter extends CustomPainter {
  _ViewfinderPainter({required this.color, required this.beam});

  final Color color;

  /// 0 (top) to 1 (bottom); null hides the beam.
  final double? beam;

  @override
  void paint(Canvas canvas, Size size) {
    const c = AppSizes.viewfinderCorner;
    const r = AppRadius.lg;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSizes.viewfinderStroke
      ..strokeCap = StrokeCap.round;
    final w = size.width;
    final h = size.height;
    final path = Path()
      // Top left
      ..moveTo(0, c + r)
      ..lineTo(0, r)
      ..arcToPoint(const Offset(r, 0), radius: const Radius.circular(r))
      ..lineTo(c + r, 0)
      // Top right
      ..moveTo(w - c - r, 0)
      ..lineTo(w - r, 0)
      ..arcToPoint(Offset(w, r), radius: const Radius.circular(r))
      ..lineTo(w, c + r)
      // Bottom right
      ..moveTo(w, h - c - r)
      ..lineTo(w, h - r)
      ..arcToPoint(Offset(w - r, h), radius: const Radius.circular(r))
      ..lineTo(w - c - r, h)
      // Bottom left
      ..moveTo(c + r, h)
      ..lineTo(r, h)
      ..arcToPoint(Offset(0, h - r), radius: const Radius.circular(r))
      ..lineTo(0, h - c - r);
    canvas.drawPath(path, paint);

    final beam = this.beam;
    if (beam == null) return;
    const inset = AppSpacing.s16;
    final y = inset + (h - inset * 2) * beam;
    const trail = 90.0;
    final rect = Rect.fromLTRB(inset, y - trail, w - inset, y);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.transparent, AppColors.scanBeamTrail],
        ).createShader(rect),
    );
    canvas.drawLine(
      Offset(inset, y),
      Offset(w - inset, y),
      Paint()
        ..color = AppColors.scanBeam
        ..strokeWidth = AppSizes.borderThick,
    );
  }

  @override
  bool shouldRepaint(_ViewfinderPainter old) =>
      old.color != color || old.beam != beam;
}

/// "Point at a landmark, statue or artifact" pill (66:5526).
class ScanHint extends StatelessWidget {
  const ScanHint({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppSizes.scanBlur,
          sigmaY: AppSizes.scanBlur,
        ),
        child: Container(
          color: AppColors.scanHint,
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.s12,
            AppSpacing.s8,
            AppSpacing.s14,
            AppSpacing.s8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s6,
            children: [
              const AppIcon(
                AppIcons.scanLine,
                size: AppSizes.iconSm,
                color: AppColors.white,
              ),
              Flexible(
                child: Text(
                  AppStrings.scanHint,
                  style: AppTextStyles.caption12SemiBold.copyWith(
                    color: AppColors.white,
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

/// Gallery, shutter and Recent (66:5534 to 66:5551).
class CameraControls extends StatelessWidget {
  const CameraControls({
    super.key,
    required this.galleryPhoto,
    required this.onGallery,
    required this.onShutter,
    required this.onRecent,
  });

  final String? galleryPhoto;
  final VoidCallback? onGallery;
  final VoidCallback? onShutter;
  final VoidCallback onRecent;

  @override
  Widget build(BuildContext context) {
    final label = AppTextStyles.caption12SemiBold.copyWith(
      color: AppColors.white,
    );
    Widget side(Widget button, String text) => SizedBox(
      width: 72,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.s8,
        children: [
          button,
          Text(tr(text), style: label),
        ],
      ),
    );

    final photo = galleryPhoto;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        side(
          Semantics(
            button: true,
            label: AppStrings.galleryLabel,
            excludeSemantics: true,
            child: GestureDetector(
              onTap: onGallery,
              child: Container(
                width: AppSizes.scanSideButton,
                height: AppSizes.scanSideButton,
                decoration: BoxDecoration(
                  color: AppColors.scanGlass,
                  borderRadius: BorderRadius.circular(AppRadius.lg - 2),
                  border: Border.all(
                    color: AppColors.white,
                    width: AppSizes.borderThick,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: photo == null
                    ? const Center(
                        child: AppIcon(
                          AppIcons.image,
                          size: AppSizes.iconLg,
                          color: AppColors.white,
                        ),
                      )
                    : AppImage(photo),
              ),
            ),
          ),
          AppStrings.galleryLabel,
        ),
        const SizedBox(width: AppSpacing.s24 + AppSpacing.s4),
        Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s8,
          children: [
            Shutter(onTap: onShutter),
            Text(AppStrings.tapToScan, style: label),
          ],
        ),
        const SizedBox(width: AppSpacing.s24 + AppSpacing.s4),
        side(
          GlassButton(
            icon: AppIcons.history,
            label: AppStrings.recentScans,
            size: AppSizes.scanSideButton,
            iconSize: AppSizes.iconRecent,
            onTap: onRecent,
          ),
          AppStrings.recentLabel,
        ),
      ],
    );
  }
}

/// 80 dp white ring around a 62 dp brand core with the scan icon.
class Shutter extends StatelessWidget {
  const Shutter({super.key, required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: AppStrings.tapToScan,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: AppSizes.shutter,
          height: AppSizes.shutter,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.white,
              width: AppSizes.shutterRing,
            ),
          ),
          child: AnimatedOpacity(
            duration: AppDurations.fast,
            opacity: onTap == null ? 0.5 : 1,
            child: Container(
              width: AppSizes.shutterCore,
              height: AppSizes.shutterCore,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.lightBgBrand,
                shape: BoxShape.circle,
              ),
              child: const AppIcon(
                AppIcons.scanLine,
                size: AppSizes.iconShutter,
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Camera can't open: message inside the frame (no Figma frame).
class CameraMessage extends StatelessWidget {
  const CameraMessage({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.s8,
        children: [
          const AppIcon(
            AppIcons.scan,
            size: AppSizes.iconStateGlyph,
            color: AppColors.white,
          ),
          Text(
            tr(title),
            textAlign: TextAlign.center,
            style: AppTextStyles.body16SemiBold.copyWith(
              color: AppColors.white,
            ),
          ),
          Text(
            tr(body),
            textAlign: TextAlign.center,
            style: AppTextStyles.caption12Regular.copyWith(
              color: AppColors.overlayWhite85,
            ),
          ),
        ],
      ),
    );
  }
}

/// White sheet over the camera: 24 top corners, 24/16/34 padding.
class CameraSheet extends StatelessWidget {
  const CameraSheet({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s24,
        AppSpacing.s16,
        MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
      ),
      decoration: const BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
        boxShadow: [
          BoxShadow(
            color: AppColors.scanSheetShadow,
            offset: Offset(0, -4),
            blurRadius: AppSizes.sheetShadowBlur,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s16,
        children: children,
      ),
    );
  }
}

/// Identifying sheet (66:5583): spinner, text, progress, Cancel.
class IdentifyingSheet extends StatefulWidget {
  const IdentifyingSheet({super.key, required this.onCancel});

  final VoidCallback onCancel;

  @override
  State<IdentifyingSheet> createState() => _IdentifyingSheetState();
}

class _IdentifyingSheetState extends State<IdentifyingSheet>
    with SingleTickerProviderStateMixin {
  // Recognition has no real progress: ease towards 90% over a few seconds.
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..animateTo(0.9, curve: Curves.easeOutCubic);

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CameraSheet(
      children: [
        Semantics(
          liveRegion: true,
          child: Row(
            spacing: AppSpacing.s14,
            children: [
              const SizedBox.square(
                dimension: AppSizes.identifySpinner,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  color: AppColors.lightBgBrand,
                  backgroundColor: AppColors.lightBgBrandSubtle,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s2,
                  children: [
                    Text(
                      AppStrings.identifyingTitle,
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      AppStrings.identifyingBody,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        AnimatedBuilder(
          animation: _progress,
          builder: (context, _) => ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.identifyProgress / 2),
            child: LinearProgressIndicator(
              value: _progress.value,
              minHeight: AppSizes.identifyProgress,
              color: AppColors.lightBgBrand,
              backgroundColor: AppColors.lightBgSubtle,
            ),
          ),
        ),
        AppButton(
          label: AppStrings.cancel,
          type: AppButtonType.ghost,
          onPressed: widget.onCancel,
        ),
      ],
    );
  }
}

/// We couldn't recognize this (66:5633).
class NotRecognizedSheet extends StatelessWidget {
  const NotRecognizedSheet({
    super.key,
    required this.onTryAgain,
    required this.onSearch,
  });

  final VoidCallback onTryAgain;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    Widget tip(String text) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s10,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: AppSpacing.s2),
          child: AppIcon(
            AppIcons.lightbulb,
            size: AppSizes.iconSearchAction,
            color: AppColors.lightIconBrand,
          ),
        ),
        Expanded(
          child: Text(
            tr(text),
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
        ),
      ],
    );

    return CameraSheet(
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Container(
            width: AppSizes.noMatchIcon,
            height: AppSizes.noMatchIcon,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.lightBgWarningSubtle,
              shape: BoxShape.circle,
            ),
            child: const AppIcon(
              AppIcons.searchX,
              size: AppSizes.iconNoMatch,
              color: AppColors.lightIconWarning,
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.s4,
          children: [
            Semantics(
              header: true,
              liveRegion: true,
              child: Text(
                AppStrings.notRecognizedTitle,
                style: AppTextStyles.heading20SemiBold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
            ),
            Text(
              AppStrings.notRecognizedBody,
              style: AppTextStyles.body14Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(AppSpacing.s14),
          decoration: BoxDecoration(
            color: AppColors.lightBgSubtle,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s10,
            children: [
              tip(AppStrings.scanTip1),
              tip(AppStrings.scanTip2),
              tip(AppStrings.scanTip3),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s12,
          children: [
            AppButton(
              label: AppStrings.tryAgain,
              leadingIcon: AppIcons.refresh,
              onPressed: onTryAgain,
            ),
            AppButton(
              label: AppStrings.searchByName,
              leadingIcon: AppIcons.search,
              type: AppButtonType.secondary,
              onPressed: onSearch,
            ),
          ],
        ),
      ],
    );
  }
}
