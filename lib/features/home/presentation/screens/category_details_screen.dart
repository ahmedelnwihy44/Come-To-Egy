import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/over_image_top_bar.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/category_details_provider.dart';
import '../../../../providers/saved_places_provider.dart';
import '../../data/models/category_model.dart';
import '../widgets/place_cards.dart';
import '../../../../core/utils/data_text.dart';

/// Category details (template 37:1233, used for all 10 categories): photo
/// hero, description, city chips and the category's places.
class CategoryDetailsScreen extends StatelessWidget {
  const CategoryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryDetailsProvider>();
    final category = provider.category;
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.s16;

    if (category == null) {
      // First load: no hero yet.
      return Scaffold(
        backgroundColor: AppColors.lightBgSurface,
        body: Column(
          children: [
            const AppTopBar(title: ''),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: bottom),
                child: switch (provider.state) {
                  LoadState.error =>
                    provider.isNotFound
                        ? CenteredState(
                            child: StateMessage(
                              icon: AppIcons.search,
                              title: AppStrings.errorNotFoundTitle,
                              message: AppStrings.errorNotFoundBody,
                            ),
                          )
                        : ErrorStateView(
                            isNetworkError: provider.isNetworkError,
                            onRetry: provider.load,
                          ),
                  _ => const _ListSkeleton(),
                },
              ),
            ),
          ],
        ),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.lightBgSurface,
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _Header(category: category)),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.s16,
                0,
                AppSpacing.s16,
                bottom,
              ),
              sliver: _places(provider),
            ),
          ],
        ),
      ),
    );
  }

  Widget _places(CategoryDetailsProvider provider) {
    if (provider.isLoadingPlaces || provider.state == LoadState.loading) {
      return const SliverToBoxAdapter(child: _ListSkeleton(shrinkWrap: true));
    }
    return switch (provider.state) {
      LoadState.error => SliverToBoxAdapter(
        child: ErrorStateView(
          isNetworkError: provider.isNetworkError,
          onRetry: provider.load,
        ),
      ),
      LoadState.empty => SliverToBoxAdapter(
        child: StateMessage(
          icon: AppIcons.search,
          title: AppStrings.categoryEmptyTitle,
          message: AppStrings.categoryEmptyBody,
        ),
      ),
      _ => SliverList.separated(
        itemCount: provider.places.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s12),
        itemBuilder: (_, i) => PlaceListCard(place: provider.places[i]),
      ),
    };
  }
}

/// Hero photo with title, then the rounded sheet top (description, city
/// chips, count header) overlapping it by 24 dp.
class _Header extends StatelessWidget {
  const _Header({required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryDetailsProvider>();
    final saved = context.select<SavedPlacesProvider, bool>(
      (p) => p.isSaved(category.id),
    );
    final countTitle = provider.city == null
        ? category.countLabel
        : AppStrings.placesCount(provider.places.length);
    const sheetTop = AppSizes.categoryHero - AppSizes.heroSheetOverlap;

    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: AppSizes.categoryHero,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(category.imageUrl),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0, 0.35, 1],
                    colors: [
                      AppColors.overlayCategoryTop,
                      AppColors.transparent,
                      AppColors.overlayCategoryBottom,
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s16,
                  0,
                  AppSpacing.s16,
                  AppSizes.heroSheetOverlap + AppSpacing.s20,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s2,
                  children: [
                    Text(
                      tr(category.title),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.display32Bold.copyWith(
                        color: AppColors.lightTextOnBrand,
                      ),
                    ),
                    Text(
                      tr(
                        '${category.countLabel} ${AppStrings.dot} ${category.areasLabel}',
                      ),
                      style: AppTextStyles.body14Regular.copyWith(
                        color: AppColors.lightTextOnBrand,
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: OverImageTopBar(
                  isSaved: saved,
                  onShare: () =>
                      showAppSnackBar(context, AppStrings.comingSoon),
                  onSave: () => toggleSaved(context, category.id),
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: sheetTop),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s24,
            AppSpacing.s16,
            AppSpacing.s16,
          ),
          decoration: const BoxDecoration(
            color: AppColors.lightBgSurface,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.xl),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s16,
            children: [
              Text(
                tr(category.description),
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  spacing: AppSpacing.s8,
                  children: [
                    AppChip(
                      label: AppStrings.all,
                      selected: provider.city == null,
                      onTap: () => provider.selectCity(null),
                    ),
                    for (final city in category.cities)
                      AppChip(
                        label: city,
                        selected: provider.city == city,
                        onTap: () => provider.selectCity(city),
                      ),
                  ],
                ),
              ),
              SectionHeader(title: countTitle, action: AppStrings.sortTopRated),
            ],
          ),
        ),
      ],
    );
  }
}

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton({this.shrinkWrap = false});

  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      padding: shrinkWrap
          ? EdgeInsets.zero
          : const EdgeInsets.all(AppSpacing.s16),
      itemCount: 4,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s12),
      itemBuilder: (_, _) => const SizedBox(
        height: AppSizes.landmarkThumb + AppSpacing.s24,
        child: SkeletonBox(),
      ),
    );
  }
}
