import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/place_lists_provider.dart';
import '../widgets/place_cards.dart';
import '../widgets/place_list_states.dart';
import '../../../../core/utils/data_text.dart';

/// Related places (Figma 345:11550): "Places near Pyramids of Giza and
/// similar spots you may like." and a list of landmark cards.
class RelatedPlacesScreen extends StatelessWidget {
  const RelatedPlacesScreen({super.key, required this.placeName});

  final String placeName;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RelatedPlacesProvider>();
    final state = placeListState(
      state: provider.state,
      isNetworkError: provider.isNetworkError,
      onRetry: provider.load,
    );
    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.relatedPlaces),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s4,
          AppSpacing.s16,
          MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
        ),
        children: [
          Text(
            tr(AppStrings.relatedPlacesIntro(placeName)),
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.s16),
          state ??
              Column(
                spacing: AppSpacing.s12,
                children: [
                  for (final place in provider.places)
                    PlaceListCard(place: place),
                ],
              ),
        ],
      ),
    );
  }
}
