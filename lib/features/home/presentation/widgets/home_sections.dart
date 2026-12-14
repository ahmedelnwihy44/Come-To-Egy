import 'package:flutter/material.dart';

import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/category_tiles.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../data/models/category_model.dart';
import '../../data/models/place_filters.dart';
import '../../data/models/place_model.dart';
import '../home_navigation.dart';
import 'place_cards.dart';
import 'top_rated_carousel.dart';

const _sidePadding = EdgeInsets.symmetric(horizontal: AppSpacing.s16);

/// "Top rated in Egypt" header + banner carousel.
class TopRatedSection extends StatelessWidget {
  const TopRatedSection({super.key, required this.places});

  final List<PlaceModel> places;

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: _sidePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s12,
        children: [
          const SectionHeader(title: AppStrings.topRatedTitle),
          TopRatedCarousel(places: places),
        ],
      ),
    );
  }
}

/// "Categories" header (See all → All categories) + 5 Mini Tiles.
class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key, required this.categories});

  final List<CategoryModel> categories;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: _sidePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s12,
        children: [
          SectionHeader(
            title: AppStrings.categories,
            action: AppStrings.seeAll,
            onAction: () =>
                Navigator.of(context).pushNamed(RoutesManager.allCategories),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s8,
            children: [
              for (final c in categories)
                Expanded(
                  child: CategoryMiniTile(
                    label: c.shortName,
                    imageUrl: c.imageUrl,
                    onTap: () => openCategory(context, c.id),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// "Most searched" header + horizontal rail of compact cards.
/// See all opens the places sorted by Most searched (no own frame in Figma).
class MostSearchedSection extends StatelessWidget {
  const MostSearchedSection({super.key, required this.places});

  final List<PlaceModel> places;

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s12,
      children: [
        Padding(
          padding: _sidePadding,
          child: SectionHeader(
            title: AppStrings.mostSearched,
            action: AppStrings.seeAll,
            onAction: () => openSearch(
              context,
              filters: const PlaceFilters(sort: PlaceSort.mostSearched),
            ),
          ),
        ),
        SizedBox(
          height: AppSizes.compactCardHeight + AppSpacing.s4,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s16,
              0,
              AppSpacing.s16,
              AppSpacing.s4,
            ),
            itemCount: places.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s12),
            itemBuilder: (_, i) => PlaceCompactCard(place: places[i]),
          ),
        ),
      ],
    );
  }
}

/// Home loading skeleton: banner, category circles and rail cards.
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _sidePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s24,
        children: [
          const SizedBox(
            height: AppSizes.bannerHeight,
            child: SkeletonBox(radius: AppRadius.xl),
          ),
          Row(
            spacing: AppSpacing.s8,
            children: List.generate(
              5,
              (_) => const Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: SkeletonBox(radius: AppRadius.full),
                ),
              ),
            ),
          ),
          SizedBox(
            height: AppSizes.compactCardHeight,
            child: Row(
              spacing: AppSpacing.s12,
              children: List.generate(
                2,
                (_) => const SizedBox(
                  width: AppSizes.compactCardWidth,
                  child: SkeletonBox(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
