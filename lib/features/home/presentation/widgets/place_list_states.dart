import 'package:flutter/material.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../core/widgets/state_message.dart';

/// Loading skeleton, error and empty states for a list of places; returns
/// null once there are places to show.
Widget? placeListState({
  required LoadState state,
  required bool isNetworkError,
  required VoidCallback onRetry,
}) => switch (state) {
  LoadState.initial || LoadState.loading => const _ListSkeleton(),
  LoadState.error => ErrorStateView(
    isNetworkError: isNetworkError,
    onRetry: onRetry,
  ),
  LoadState.empty => const StateMessage(
    icon: AppIcons.search,
    title: AppStrings.categoryEmptyTitle,
    message: AppStrings.noPlacesListBody,
  ),
  LoadState.loaded => null,
};

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.s12,
      children: List.generate(
        4,
        (_) => const SizedBox(
          height: AppSizes.landmarkThumb + AppSpacing.s24,
          child: SkeletonBox(),
        ),
      ),
    );
  }
}
