import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../core/resources/colors.dart';
import '../../core/resources/images.dart';
import '../../core/resources/strings.dart';
import '../../core/resources/text_styles.dart';
import '../../core/routes/routes_manager.dart';
import '../../providers/auth_provider.dart';
import '../../core/widgets/brand_mark.dart';

/// Animated splash (Figma section 1: 20:341 Start → 20:368 Reveal → 20:395 Brand).
///
/// 0.0 s  teal screen, small glow + ring, mark hidden          (Start)
/// 0.5 s  mark pops in, glow and ring expand                   (Reveal)
/// 0.9 s  everything settles upward, wordmark/tagline/loader in (Brand)
/// then holds and opens onboarding.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const _total = 1600.0; // ms of animation
  static const _hold = Duration(milliseconds: 1000);

  late final AnimationController _controller;
  late final Animation<double> _reveal; // Start → Reveal
  late final Animation<double> _revealFade;
  late final Animation<double> _settle; // Reveal → Brand
  late final Animation<double> _textIn;
  Timer? _navTimer;

  Interval _interval(double fromMs, double toMs, Curve curve) =>
      Interval(fromMs / _total, toMs / _total, curve: curve);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: _total.toInt()),
    );
    _reveal = CurvedAnimation(
      parent: _controller,
      curve: _interval(500, 900, Curves.easeOutBack),
    );
    _revealFade = CurvedAnimation(
      parent: _controller,
      curve: _interval(500, 750, Curves.easeOut),
    );
    _settle = CurvedAnimation(
      parent: _controller,
      curve: _interval(900, 1300, Curves.easeInOutCubic),
    );
    _textIn = CurvedAnimation(
      parent: _controller,
      curve: _interval(1050, 1600, Curves.easeOutCubic),
    );

    _controller.forward().whenComplete(() {
      _navTimer = Timer(_hold, _goNext);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Warm up only the first onboarding photo; the onboarding screen loads
    // the rest, so the splash animation isn't competing with image decoding.
    precacheImage(const AssetImage(AppImages.onboarding1), context);
  }

  /// Signed in (saved session) → Home; onboarding already seen → Log in;
  /// first launch → Onboarding.
  void _goNext() {
    if (!mounted) return;
    final auth = context.read<AuthProvider>();
    final route = auth.isSignedIn
        ? RoutesManager.main
        : auth.onboardingDone
        ? RoutesManager.login
        : RoutesManager.onboarding;
    if (!kReleaseMode) debugPrint('[Splash] done -> $route');
    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.lightBgBrand,
        body: LayoutBuilder(
          builder: (context, constraints) => AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => _buildFrame(constraints),
          ),
        ),
      ),
    );
  }

  Widget _buildFrame(BoxConstraints constraints) {
    final cx = constraints.maxWidth / 2;
    final cy = constraints.maxHeight / 2;

    final reveal = _reveal.value;
    final settle = _settle.value;
    final textIn = _textIn.value;

    // Sizes per Figma frame: Start → Reveal → Brand.
    final glow = 60 + (260 - 60) * reveal + (170 - 260) * settle;
    final ring = 60 + (330 - 60) * reveal + (230 - 330) * settle;
    final mark = 64 + (150 - 64) * reveal + (120 - 150) * settle;
    // Mark centre moves from screen centre (406 on 812) up to 300.
    final markCy = cy - 106 * settle;

    Widget circle(double size, Widget child) => Positioned(
      left: cx - size / 2,
      top: markCy - size / 2,
      width: size,
      height: size,
      child: child,
    );

    return Stack(
      children: [
        circle(glow, SvgPicture.asset(AppSvgs.splashGlow, fit: BoxFit.fill)),
        circle(ring, SvgPicture.asset(AppSvgs.splashRing, fit: BoxFit.fill)),
        circle(
          mark,
          Opacity(
            opacity: _revealFade.value,
            child: FittedBox(child: const BrandMark(size: 120)),
          ),
        ),

        // Wordmark: top 440 on 812 = 34 below centre; slides up 16.
        Positioned(
          left: 0,
          right: 0,
          top: cy + 34 + 16 * (1 - textIn),
          child: Opacity(
            opacity: textIn,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: AppStrings.brandPart1,
                    style: TextStyle(color: AppColors.lightTextOnBrand),
                  ),
                  TextSpan(
                    text: AppStrings.brandPart2,
                    style: TextStyle(color: AppColors.lightBgAccent),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
              style: AppTextStyles.display32Bold,
            ),
          ),
        ),

        // Tagline: 500 → 492 on 812.
        Positioned(
          left: 24,
          right: 24,
          top: cy + 86 + 8 * (1 - textIn),
          child: Opacity(
            opacity: textIn,
            child: Text(
              AppStrings.tagline,
              textAlign: TextAlign.center,
              style: AppTextStyles.body16Regular.copyWith(
                color: AppColors.lightTextOnBrand,
              ),
            ),
          ),
        ),

        // Loader: top 730 → 700 on 812 (bottom 74 → 104).
        Positioned(
          left: cx - 20,
          bottom: 74 + 30 * textIn,
          width: 40,
          height: 8,
          child: Opacity(
            opacity: textIn,
            child: SvgPicture.asset(AppSvgs.splashLoader, fit: BoxFit.fill),
          ),
        ),
      ],
    );
  }
}
