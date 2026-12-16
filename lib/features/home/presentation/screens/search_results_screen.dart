import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';
import '../../../../providers/search_provider.dart';
import '../../data/models/search_result_model.dart';
import '../home_navigation.dart';
import '../widgets/place_cards.dart';
import '../../../../core/utils/data_text.dart';

/// Search results (Figma 37:979): active search bar, "Showing results for",
/// matching categories and landmarks. Also lists Filters sheet results.
class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key, this.args = const SearchArgs()});

  final SearchArgs args;

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.args.query ?? '',
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final provider = context.read<SearchProvider>();
      final filters = widget.args.filters;
      final query = widget.args.query;
      if (filters != null) {
        provider.applyFilters(filters);
      } else if (query != null && query.trim().isNotEmpty) {
        provider.search(query);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    context.read<SearchProvider>().clear();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SearchProvider>();
    final startEmpty = widget.args.query == null && widget.args.filters == null;

    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.s8,
                AppSpacing.s8,
                AppSpacing.s16,
                AppSpacing.s8,
              ),
              child: Row(
                spacing: AppSpacing.s8,
                children: [
                  Semantics(
                    button: true,
                    label: MaterialLocalizations.of(context).backButtonTooltip,
                    child: InkResponse(
                      onTap: () => Navigator.of(context).maybePop(),
                      radius: AppSizes.searchBack / 2,
                      child: const SizedBox.square(
                        dimension: AppSizes.searchBack,
                        child: Center(
                          child: AppIcon(
                            AppIcons.arrowLeft,
                            size: AppSizes.iconLg,
                            color: AppColors.lightIconPrimary,
                            mirrorInRtl: true,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: AppSearchField(
                      controller: _controller,
                      autofocus: startEmpty,
                      onChanged: provider.onQueryChanged,
                      onSubmitted: provider.search,
                      onClear: _clear,
                    ),
                  ),
                ],
              ),
            ),
            const Expanded(child: _Results()),
          ],
        ),
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SearchProvider>();
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.s16;

    Widget message(Widget child) => Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: CenteredState(child: child),
    );

    switch (provider.state) {
      case LoadState.initial:
        return message(
          StateMessage(
            icon: AppIcons.search,
            title: AppStrings.searchPromptTitle,
            message: AppStrings.searchPromptBody,
          ),
        );
      case LoadState.loading:
        return ListView.separated(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s8,
            AppSpacing.s16,
            bottom,
          ),
          itemCount: 4,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s12),
          itemBuilder: (_, _) => const SizedBox(
            height: AppSizes.landmarkThumb + AppSpacing.s24,
            child: SkeletonBox(),
          ),
        );
      case LoadState.error:
        return message(
          ErrorStateView(
            isNetworkError: provider.isNetworkError,
            onRetry: provider.retry,
          ),
        );
      case LoadState.empty:
        return message(
          StateMessage(
            icon: AppIcons.search,
            title: AppStrings.searchEmptyTitle,
            message: provider.isFilterMode
                ? AppStrings.filterEmptyBody
                : AppStrings.searchEmptyBody(provider.query),
          ),
        );
      case LoadState.loaded:
        break;
    }

    final summary = provider.isFilterMode
        ? AppStrings.showingPlaces(provider.places.length)
        : AppStrings.showingResultsFor(provider.query);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s8,
        AppSpacing.s16,
        bottom,
      ),
      children: [
        Text(
          tr(summary),
          style: AppTextStyles.body14Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        if (provider.categories.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s20),
          SectionHeader(title: AppStrings.categories),
          const SizedBox(height: AppSpacing.s12),
          for (final match in provider.categories)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s8),
              child: _CategoryResultRow(match: match),
            ),
        ],
        if (provider.places.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s20),
          SectionHeader(
            title: AppStrings.landmarks,
            action: AppStrings.resultsCount(provider.places.length),
          ),
          const SizedBox(height: AppSpacing.s12),
          for (final place in provider.places)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s12),
              child: PlaceListCard(place: place),
            ),
        ],
      ],
    );
  }
}

/// Category result row: 56 dp thumb, name + subtitle, chevron.
class _CategoryResultRow extends StatelessWidget {
  const _CategoryResultRow({required this.match});

  final CategoryMatch match;

  @override
  Widget build(BuildContext context) {
    final c = match.category;
    final subtitle = match.byName
        ? '${c.countLabel} ${AppStrings.dot} ${c.areasLabel}'
        : AppStrings.matchesInCategory(match.matchCount);
    const radius = BorderRadius.all(Radius.circular(AppRadius.md));

    return Material(
      color: AppColors.lightBgSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: AppColors.lightBorderDefault),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openCategory(context, c.id),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.s8,
            AppSpacing.s8,
            AppSpacing.s12,
            AppSpacing.s8,
          ),
          child: Row(
            spacing: AppSpacing.s12,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.thumb),
                child: SizedBox.square(
                  dimension: AppSizes.categoryThumb,
                  child: AppImage(c.imageUrl),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(c.name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      tr(subtitle),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const AppIcon(
                AppIcons.chevronRight,
                color: AppColors.lightIconSecondary,
                mirrorInRtl: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
