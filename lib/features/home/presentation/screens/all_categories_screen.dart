import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/category_tiles.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/categories_provider.dart';
import '../home_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// All categories (Figma 109:11875): intro line + 2-column Category Tiles.
class AllCategoriesScreen extends StatefulWidget {
  const AllCategoriesScreen({super.key});

  @override
  State<AllCategoriesScreen> createState() => _AllCategoriesScreenState();
}

class _AllCategoriesScreenState extends State<AllCategoriesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<CategoriesProvider>().ensureLoaded();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoriesProvider>();
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.s16;
    const grid = SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisExtent: AppSizes.categoryTileHeight,
      mainAxisSpacing: AppSpacing.s12,
      crossAxisSpacing: AppSpacing.s12,
    );

    final Widget body = switch (provider.state) {
      LoadState.initial || LoadState.loading => GridView.builder(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s8,
          AppSpacing.s16,
          bottom,
        ),
        gridDelegate: grid,
        itemCount: 6,
        itemBuilder: (_, _) => const SkeletonBox(),
      ),
      LoadState.error => Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: ErrorStateView(
          isNetworkError: provider.isNetworkError,
          onRetry: provider.load,
        ),
      ),
      LoadState.empty => Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: CenteredState(
          child: StateMessage(
            icon: AppIcons.search,
            title: AppStrings.homeEmptyTitle,
            message: AppStrings.homeEmptyBody,
            onRetry: provider.load,
          ),
        ),
      ),
      LoadState.loaded => CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s16,
              AppSpacing.s8,
              AppSpacing.s16,
              AppSpacing.s16,
            ),
            sliver: SliverToBoxAdapter(
              child: Text(
                tr(AppStrings.allCategoriesIntro(provider.categories.length)),
                style: AppTextStyles.body14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.s16,
              0,
              AppSpacing.s16,
              bottom,
            ),
            sliver: SliverGrid.builder(
              gridDelegate: grid,
              itemCount: provider.categories.length,
              itemBuilder: (context, i) {
                final c = provider.categories[i];
                return CategoryTile(
                  name: c.name,
                  countLabel: c.countLabel,
                  imageUrl: c.imageUrl,
                  onTap: () => openCategory(context, c.id),
                );
              },
            ),
          ),
        ],
      ),
    };

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: Column(
        children: [
          AppTopBar(title: AppStrings.allCategories),
          Expanded(child: body),
        ],
      ),
    );
  }
}
