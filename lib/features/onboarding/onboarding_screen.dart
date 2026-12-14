import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/resources/colors.dart';
import '../../core/resources/images.dart';
import '../../core/resources/strings.dart';
import '../../core/resources/text_styles.dart';
import '../../core/routes/routes_manager.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/page_dots.dart';

class _OnboardingItem {
  const _OnboardingItem(this.image, this.title, this.body);
  final String image;
  final String title;
  final String body;
}

const _items = [
  _OnboardingItem(AppImages.onboarding1, AppStrings.onboarding1Title, AppStrings.onboarding1Body),
  _OnboardingItem(AppImages.onboarding2, AppStrings.onboarding2Title, AppStrings.onboarding2Body),
  _OnboardingItem(AppImages.onboarding3, AppStrings.onboarding3Title, AppStrings.onboarding3Body),
  _OnboardingItem(AppImages.onboarding4, AppStrings.onboarding4Title, AppStrings.onboarding4Body),
];

/// 4 slides + Pick interests make 5 onboarding steps (Page Dots has 5 dots).
const _dotCount = 5;

/// Onboarding (Figma section 2: 20:426, 20:459, 20:503, 20:543).
/// Slide 1 is a full-bleed hero with "Explore Now"; slides 2–4 use a bottom
/// card with Next / Back. Skip and the last Next open Pick interests.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  static const _pageDuration = Duration(milliseconds: 350);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Slide 1 was precached by the splash; load the rest now.
    for (final item in _items.skip(1)) {
      precacheImage(AssetImage(item.image), context);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int get _page => _pageController.page?.round() ?? 0;

  /// Trace of every page change trigger (debug/profile only, silent in release).
  void _log(String action) {
    if (!kReleaseMode) debugPrint('[Onboarding] $action on page $_page');
  }

  void _next() {
    _log('Next');
    if (_page >= _items.length - 1) {
      _finish();
    } else {
      _pageController.nextPage(duration: _pageDuration, curve: Curves.easeOutCubic);
    }
  }

  void _back() {
    _log('Back');
    _pageController.previousPage(duration: _pageDuration, curve: Curves.easeOutCubic);
  }

  void _finish() {
    _log('Finish (Skip / last Next)');
    Navigator.of(context).pushReplacementNamed(RoutesManager.pickInterests);
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: AppColors.lightBgSurface,
        body: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              onPageChanged: (i) {
                if (!kReleaseMode) debugPrint('[Onboarding] page changed -> $i');
              },
              itemCount: _items.length,
              itemBuilder: (context, index) => index == 0
                  ? _HeroSlide(item: _items[0], onExplore: _next)
                  : _CardSlide(
                      item: _items[index],
                      index: index,
                      onNext: _next,
                      onBack: _back,
                    ),
            ),
            // Skip: 8 dp below the status bar, 16 dp from the end edge.
            PositionedDirectional(
              top: topInset + 8,
              end: 16,
              child: _SkipButton(onTap: _finish),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bottom padding: 42 dp in Figma (includes the home indicator area).
double _bottomPadding(BuildContext context) =>
    math.max(42, MediaQuery.paddingOf(context).bottom + 16);

/// Dark gradient behind the status bar and Skip button (140 dp).
class _TopScrim extends StatelessWidget {
  const _TopScrim();

  @override
  Widget build(BuildContext context) {
    return const Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: 140,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0x8C051A1C), Color(0x00051A1C)],
          ),
        ),
      ),
    );
  }
}

/// Slide 1 (20:426): full-screen photo, white bottom fade, content on top.
class _HeroSlide extends StatelessWidget {
  const _HeroSlide({required this.item, required this.onExplore});

  final _OnboardingItem item;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(item.image, fit: BoxFit.cover),
        const _TopScrim(),
        // Bottom fade: 500 of 812 dp, transparent → white 94% at 42% → white.
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: height * 500 / 812,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00FFFFFF), Color(0xF0FFFFFF), Colors.white],
                stops: [0, .42, 1],
              ),
            ),
          ),
        ),
        Positioned(
          left: 24,
          right: 24,
          bottom: _bottomPadding(context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 16,
            children: [
              const PageDots(count: _dotCount, activeIndex: 0),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: AppTextStyles.display32Bold.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
              ),
              Text(
                item.body,
                textAlign: TextAlign.center,
                style: AppTextStyles.body16Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
              AppButton(label: AppStrings.exploreNow, onPressed: onExplore),
            ],
          ),
        ),
      ],
    );
  }
}

/// Slides 2–4 (20:459, 20:503, 20:543): photo on top, rounded bottom card.
class _CardSlide extends StatelessWidget {
  const _CardSlide({
    required this.item,
    required this.index,
    required this.onNext,
    required this.onBack,
  });

  final _OnboardingItem item;
  final int index;
  final VoidCallback onNext;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;

    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: height * 600 / 812,
          child: Image.asset(item.image, fit: BoxFit.cover),
        ),
        const _TopScrim(),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: EdgeInsets.fromLTRB(24, 28, 24, _bottomPadding(context)),
            decoration: const BoxDecoration(
              color: AppColors.lightBgSurface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              // Shadow/lg
              boxShadow: [
                BoxShadow(color: Color(0x0F1C1A16), offset: Offset(0, 4), blurRadius: 8),
                BoxShadow(color: Color(0x1F1C1A16), offset: Offset(0, 12), blurRadius: 32),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                PageDots(count: _dotCount, activeIndex: index),
                Text(
                  item.title,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading24Bold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
                Text(
                  item.body,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body16Regular.copyWith(
                    color: AppColors.lightTextSecondary,
                  ),
                ),
                // Actions: 8 dp top padding, 12 dp between buttons.
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    spacing: 12,
                    children: [
                      AppButton(label: AppStrings.next, onPressed: onNext),
                      AppButton(
                        label: AppStrings.back,
                        onPressed: onBack,
                        type: AppButtonType.secondary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Skip pill: black 30%, 1 dp white border, Body/14 SemiBold.
class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0x4D000000),
      shape: const StadiumBorder(
        side: BorderSide(color: AppColors.lightIconOnBrand),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text(
            AppStrings.skip,
            style: AppTextStyles.body14SemiBold.copyWith(
              color: AppColors.lightTextOnBrand,
            ),
          ),
        ),
      ),
    );
  }
}
