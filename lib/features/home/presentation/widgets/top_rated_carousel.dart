import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/page_dots.dart';
import '../../../../core/widgets/place_image.dart';
import '../../data/models/place_model.dart';
import '../home_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// "Top rated in Egypt" slider (Top Rated Banner 35:903): auto-advances
/// every 3 s, pauses while the user swipes; View details opens the place.
class TopRatedCarousel extends StatefulWidget {
  const TopRatedCarousel({super.key, required this.places});

  final List<PlaceModel> places;

  @override
  State<TopRatedCarousel> createState() => _TopRatedCarouselState();
}

class _TopRatedCarouselState extends State<TopRatedCarousel> {
  final PageController _controller = PageController();
  Timer? _timer;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _timer?.cancel();
    if (widget.places.length < 2) return;
    _timer = Timer.periodic(AppDurations.bannerAutoPlay, (_) {
      if (!_controller.hasClients) return;
      final next = (_page + 1) % widget.places.length;
      _controller.animateToPage(
        next,
        duration: AppDurations.slow,
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.bannerHeight,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Stack(
          children: [
            NotificationListener<ScrollNotification>(
              onNotification: (n) {
                // Restart the 3 s timer after a manual swipe.
                if (n is ScrollEndNotification) _startAutoPlay();
                if (n is ScrollStartNotification && n.dragDetails != null) {
                  _timer?.cancel();
                }
                return false;
              },
              child: PageView.builder(
                controller: _controller,
                itemCount: widget.places.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, i) =>
                    _Banner(place: widget.places[i], rank: i + 1),
              ),
            ),
            PositionedDirectional(
              end: AppSpacing.s16,
              bottom: AppSizes.bannerDotsBottom,
              child: IgnorePointer(
                child: PageDots(
                  count: widget.places.length,
                  activeIndex: _page,
                  activeColor: AppColors.lightTextOnBrand,
                  inactiveColor: AppColors.overlayWhite45,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.place, required this.rank});

  final PlaceModel place;
  final int rank;

  @override
  Widget build(BuildContext context) {
    void open() => openPlaceDetails(context, place.id);
    final white = AppTextStyles.body14Regular.copyWith(
      color: AppColors.lightTextOnBrand,
    );

    return GestureDetector(
      onTap: open,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PlaceImage(place.imageUrl),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.55, 1],
                colors: [AppColors.transparent, AppColors.overlayBannerBottom],
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.centerStart,
                end: AlignmentDirectional.centerEnd,
                stops: [0, 0.7],
                colors: [
                  AppColors.overlayBannerSideStart,
                  AppColors.overlayBannerSideEnd,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.s16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s6,
              children: [
                _RankTag(rank: rank),
                Text(
                  tr(place.name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bannerTitle.copyWith(
                    color: AppColors.lightTextOnBrand,
                    shadows: const [
                      Shadow(
                        color: AppColors.overlayTextShadow,
                        offset: Offset(0, 1),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                Row(
                  spacing: AppSpacing.s4,
                  children: [
                    const AppIcon(
                      AppIcons.starFilled,
                      size: AppSizes.iconSm,
                      color: AppColors.overlayStarGold,
                    ),
                    Text(
                      Formatters.rating(place.rating),
                      style: AppTextStyles.body14SemiBold.copyWith(
                        color: AppColors.lightTextOnBrand,
                      ),
                    ),
                    Flexible(
                      child: Text(
                        tr(
                          AppStrings.reviewsCount(
                            Formatters.compactCount(place.reviewCount),
                          ),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: white.copyWith(color: AppColors.overlayWhite85),
                      ),
                    ),
                    Text(
                      AppStrings.dot,
                      style: white.copyWith(color: AppColors.overlayWhite70),
                    ),
                    const AppIcon(
                      AppIcons.mapPin,
                      size: AppSizes.iconXs,
                      color: AppColors.lightIconOnBrand,
                    ),
                    Text(tr(place.city), style: white),
                  ],
                ),
                // Figma spacer (6) between the meta row and the button.
                const SizedBox(height: AppSpacing.s6),
                _ViewDetailsButton(onTap: open),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Frosted "#1 Top rated in Egypt" pill.
class _RankTag extends StatelessWidget {
  const _RankTag({required this.rank});

  final int rank;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.full),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppSpacing.s8 / 2,
          sigmaY: AppSpacing.s8 / 2,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.overlayGlassFill,
            borderRadius: BorderRadius.circular(AppRadius.full),
            border: Border.all(color: AppColors.overlayGlassBorder),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.s8,
              AppSpacing.s3,
              AppSpacing.s10,
              AppSpacing.s3,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s4,
              children: [
                const AppIcon(
                  AppIcons.starFilled,
                  size: AppSizes.iconXs,
                  color: AppColors.overlayStarGold,
                ),
                Flexible(
                  child: Text(
                    tr(AppStrings.topRatedRank(rank)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption12SemiBold.copyWith(
                      color: AppColors.lightTextOnBrand,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Gold "View details →" pill (bg/accent).
class _ViewDetailsButton extends StatelessWidget {
  const _ViewDetailsButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lightBgAccent,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.s14,
            AppSpacing.s6,
            AppSpacing.s12,
            AppSpacing.s6,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s6,
            children: [
              Text(
                AppStrings.viewDetails,
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: AppColors.lightTextOnAccent,
                ),
              ),
              const AppIcon(
                AppIcons.arrowRight,
                size: AppSizes.iconSm,
                color: AppColors.lightTextOnAccent,
                mirrorInRtl: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
