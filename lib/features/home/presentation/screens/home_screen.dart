import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/home_provider.dart';
import '../../../../providers/saved_places_provider.dart';
import '../home_navigation.dart';
import '../widgets/filters_sheet.dart';
import '../widgets/home_sections.dart';
import '../widgets/home_top_bar.dart';

/// Home tab (Figma 36:813): greeting top bar, search bar, Top rated banner,
/// Categories row and Most searched rail, with loading / error / empty states.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<HomeProvider>().ensureLoaded();
      context.read<SavedPlacesProvider>().ensureLoaded();
    });
  }

  Future<void> _openFilters() async {
    final filters = await showFiltersSheet(context);
    if (filters != null && mounted) await openSearch(context, filters: filters);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    final bottomPadding = MediaQuery.paddingOf(context).bottom + AppSpacing.s16;

    final Widget content = switch (provider.state) {
      LoadState.initial || LoadState.loading => const HomeSkeleton(),
      LoadState.error => ErrorStateView(
        isNetworkError: provider.isNetworkError,
        onRetry: provider.load,
      ),
      LoadState.empty => CenteredState(
        child: StateMessage(
          icon: AppIcons.search,
          title: AppStrings.homeEmptyTitle,
          message: AppStrings.homeEmptyBody,
          onRetry: provider.load,
        ),
      ),
      LoadState.loaded => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s24,
        children: [
          TopRatedSection(places: provider.data!.topRated),
          CategoriesSection(categories: provider.data!.categories),
          MostSearchedSection(places: provider.data!.mostSearched),
        ],
      ),
    };
    final isMessage =
        provider.state == LoadState.error || provider.state == LoadState.empty;

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const HomeTopBar(),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s16,
                AppSpacing.s4,
                AppSpacing.s16,
                AppSpacing.s24,
              ),
              child: AppSearchBar(
                onTap: () => openSearch(context),
                onFilterTap: _openFilters,
              ),
            ),
            Expanded(
              child: isMessage
                  ? Padding(
                      padding: EdgeInsets.only(bottom: bottomPadding),
                      child: content,
                    )
                  : RefreshIndicator(
                      color: AppColors.lightBgBrand,
                      onRefresh: provider.load,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.only(bottom: bottomPadding),
                        child: content,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
