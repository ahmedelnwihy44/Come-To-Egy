import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/place_lists_provider.dart';
import '../../data/repositories/places_repository.dart';
import '../widgets/place_cards.dart';
import '../widgets/place_list_states.dart';
import '../../../../core/utils/data_text.dart';

/// Most searched (Figma 220:10481): intro, This week / This month / All time
/// chips, and the top 10 ranked; 1 to 3 in gold.
class MostSearchedScreen extends StatelessWidget {
  const MostSearchedScreen({super.key});

  static const double _rankWidth = 26;
  static const int _goldRanks = 3;

  static String _periodLabel(SearchPeriod p) => switch (p) {
    SearchPeriod.week => AppStrings.periodWeek,
    SearchPeriod.month => AppStrings.periodMonth,
    SearchPeriod.allTime => AppStrings.periodAllTime,
  };

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MostSearchedProvider>();
    final state = placeListState(
      state: provider.state,
      isNetworkError: provider.isNetworkError,
      onRetry: provider.load,
    );
    final places = provider.places;
    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.mostSearched),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s4,
          AppSpacing.s16,
          AppSpacing.s24,
        ),
        children: [
          Text(
            AppStrings.mostSearchedIntro,
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.s16),
          Wrap(
            spacing: AppSpacing.s8,
            runSpacing: AppSpacing.s8,
            children: [
              for (final p in SearchPeriod.values)
                AppChip(
                  label: _periodLabel(p),
                  selected: provider.period == p,
                  onTap: () => provider.setPeriod(p),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.s16),
          state ??
              Column(
                spacing: AppSpacing.s12,
                children: [
                  for (var i = 0; i < places.length; i++)
                    Row(
                      spacing: AppSpacing.s10,
                      children: [
                        SizedBox(
                          width: _rankWidth,
                          child: Semantics(
                            label: AppStrings.rankLabel(i + 1),
                            excludeSemantics: true,
                            child: Text(
                              tr('${i + 1}'),
                              textAlign: TextAlign.center,
                              style: AppTextStyles.heading20SemiBold.copyWith(
                                color: i < _goldRanks
                                    ? AppColors.lightTextAccent
                                    : AppColors.lightTextTertiary,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: PlaceListCard(
                            place: places[i],
                            showSearches: true,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
        ],
      ),
    );
  }
}
