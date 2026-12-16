import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../providers/directions_provider.dart';
import '../../data/models/directions.dart';
import '../directions_navigation.dart';
import '../widgets/directions_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Choose start point (Figma 104:10910) and Where to? (104:11044).
/// Pops with the picked [DirectionsPoint], or [SwapPoints] for swap.
class ChoosePointScreen extends StatefulWidget {
  const ChoosePointScreen({super.key});

  @override
  State<ChoosePointScreen> createState() => _ChoosePointScreenState();
}

class _ChoosePointScreenState extends State<ChoosePointScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 300),
      () => context.read<ChoosePointProvider>().setQuery(value),
    );
  }

  void _clear() {
    _debounce?.cancel();
    _controller.clear();
    context.read<ChoosePointProvider>().setQuery('');
  }

  void _pick(DirectionsPoint? point) {
    if (point == null) {
      showAppSnackBar(context, AppStrings.noHotelYet);
      return;
    }
    context.read<ChoosePointProvider>().remember(point);
    Navigator.of(context).pop(point);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChoosePointProvider>();
    final isStart = provider.isStart;
    final choices = provider.choices;
    final searching =
        provider.query.trim().isNotEmpty ||
        provider.anyCity ||
        provider.savedOnly;
    return Scaffold(
      backgroundColor: AppColors.lightBgSurface,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.s8,
                AppSpacing.s8,
                AppSpacing.s16,
                AppSpacing.s8,
              ),
              child: Row(
                spacing: AppSpacing.s4,
                children: [
                  AppIconButton(
                    icon: AppIcons.arrowLeft,
                    semanticLabel: AppStrings.back,
                    mirrorInRtl: true,
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  Flexible(
                    child: Text(
                      tr(
                        isStart
                            ? AppStrings.chooseStartPoint
                            : AppStrings.whereTo,
                      ),
                      style: AppTextStyles.heading20SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
              child: Row(
                spacing: AppSpacing.s8,
                children: [
                  Expanded(
                    child: _InputCard(
                      isStart: isStart,
                      controller: _controller,
                      other: provider.other,
                      onChanged: _onChanged,
                      onClear: _clear,
                    ),
                  ),
                  SwapButton(
                    onPressed: provider.other == null
                        ? null
                        : () => Navigator.of(context).pop(const SwapPoints()),
                  ),
                ],
              ),
            ),
            _Shortcuts(isStart: isStart, provider: provider, onPick: _pick),
            Expanded(
              child: provider.searching
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.lightBgBrand,
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.only(bottom: AppSpacing.s24),
                      children: [
                        if (choices.isEmpty && searching)
                          const _NoResults()
                        else
                          for (final choice in choices)
                            _ChoiceRow(
                              choice: choice,
                              onTap: () => _pick(choice.point),
                            ),
                        if (!provider.anyCity && !provider.savedOnly)
                          _DifferentCityRow(onTap: provider.searchAnyCity),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Field card with the rail (circle-dot → map-pin) and two rows: the one
/// being chosen is a search field, the other shows the other point.
class _InputCard extends StatelessWidget {
  const _InputCard({
    required this.isStart,
    required this.controller,
    required this.other,
    required this.onChanged,
    required this.onClear,
  });

  final bool isStart;
  final TextEditingController controller;
  final DirectionsPoint? other;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final field = SizedBox(
      height: AppSizes.fieldRow,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              autofocus: true,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              cursorColor: AppColors.lightBorderFocus,
              style: AppTextStyles.body16Regular.copyWith(
                color: AppColors.lightTextPrimary,
              ),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: isStart
                    ? AppStrings.searchStartPoint
                    : AppStrings.whereTo,
                hintStyle: AppTextStyles.body16Regular.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
            ),
          ),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, _) => value.text.isEmpty
                ? const SizedBox.shrink()
                : Semantics(
                    button: true,
                    label: AppStrings.clearSearch,
                    excludeSemantics: true,
                    child: InkResponse(
                      onTap: onClear,
                      radius: AppSizes.iconButton / 2,
                      child: const SizedBox.square(
                        dimension: AppSizes.iconButton,
                        child: Center(
                          child: AppIcon(
                            AppIcons.x,
                            size: AppSizes.iconSearchAction,
                            color: AppColors.lightIconSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
    final other = this.other;
    final fixed = SizedBox(
      height: AppSizes.fieldRow,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          tr(other == null ? AppStrings.locationOff : pointName(other)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.body16Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
      ),
    );
    const divider = Divider(
      height: AppSizes.borderThin,
      thickness: AppSizes.borderThin,
      color: AppColors.lightBorderDefault,
    );
    return Container(
      padding: const EdgeInsetsDirectional.only(
        start: AppSpacing.s12,
        end: AppSpacing.s4,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: AppColors.lightBorderFocus,
          width: AppSizes.borderThick,
        ),
      ),
      child: Row(
        spacing: AppSpacing.s12,
        children: [
          const _Rail(),
          Expanded(
            child: Column(
              children: isStart
                  ? [field, divider, fixed]
                  : [fixed, divider, field],
            ),
          ),
        ],
      ),
    );
  }
}

class _Rail extends StatelessWidget {
  const _Rail();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppIcon(
          AppIcons.circleDot,
          size: AppSizes.iconSm,
          color: AppColors.lightIconBrand,
        ),
        Container(
          width: AppSizes.borderThick,
          height: AppSizes.caretHeight,
          margin: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
          color: AppColors.lightBorderStrong,
        ),
        const AppIcon(
          AppIcons.mapPin,
          size: AppSizes.iconSm,
          color: AppColors.lightIconRating,
        ),
      ],
    );
  }
}

class _Shortcuts extends StatelessWidget {
  const _Shortcuts({
    required this.isStart,
    required this.provider,
    required this.onPick,
  });

  final bool isStart;
  final ChoosePointProvider provider;
  final ValueChanged<DirectionsPoint?> onPick;

  @override
  Widget build(BuildContext context) {
    final myLocation = provider.myLocation;
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s16,
        AppSpacing.s16,
        AppSpacing.s12,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.lightBorderDefault)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: AppSpacing.s24,
          children: [
            if (isStart && myLocation != null)
              _Shortcut(
                icon: AppIcons.locateFixed,
                label: AppStrings.myLocation,
                brand: true,
                onTap: () => onPick(myLocation),
              ),
            _Shortcut(
              icon: AppIcons.hotel,
              label: AppStrings.myHotel,
              onTap: () => onPick(provider.hotel),
            ),
            _Shortcut(
              icon: AppIcons.plane,
              label: AppStrings.airportShortcut,
              onTap: () => onPick(provider.airport),
            ),
            if (!isStart)
              _Shortcut(
                icon: AppIcons.bookmark,
                label: AppStrings.savedShortcut,
                brand: provider.savedOnly,
                onTap: provider.toggleSaved,
              ),
          ],
        ),
      ),
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut({
    required this.icon,
    required this.label,
    required this.onTap,
    this.brand = false,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool brand;

  @override
  Widget build(BuildContext context) {
    final color = brand ? AppColors.lightTextBrand : AppColors.lightTextPrimary;
    return Semantics(
      button: true,
      selected: brand,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.fieldRow),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s6,
            children: [
              AppIcon(
                icon,
                size: AppSizes.iconMd,
                color: brand
                    ? AppColors.lightIconBrand
                    : AppColors.lightIconSecondary,
              ),
              Text(
                tr(label),
                style: AppTextStyles.body14SemiBold.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({required this.choice, required this.onTap});

  final PointChoice choice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final point = choice.point;
    final mine = choice.kind == ChoiceKind.myLocation;
    final icon = switch (choice.kind) {
      ChoiceKind.myLocation => AppIcons.locateFixed,
      ChoiceKind.recent => AppIcons.clock,
      ChoiceKind.trip => AppIcons.landmark,
      ChoiceKind.place => switch (point.kind) {
        PointKind.hotel => AppIcons.hotel,
        PointKind.airport => AppIcons.plane,
        PointKind.station => AppIcons.train,
        PointKind.landmark => AppIcons.landmark,
        _ => AppIcons.mapPin,
      },
    };
    final name = mine ? AppStrings.useMyLocation : point.name;
    final distance = choice.distanceKm;
    return Semantics(
      button: true,
      label: [
        name,
        point.address,
        if (point.dayNumber != null) AppStrings.dayTab(point.dayNumber!),
        if (distance != null) AppStrings.distanceKm(distance),
      ].join(', '),
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s12,
          ),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.lightBorderDefault),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s12,
            children: [
              SizedBox(
                width: AppSizes.pointLeadWidth,
                child: Column(
                  spacing: AppSpacing.s2,
                  children: [
                    AppIcon(
                      icon,
                      size: AppSizes.iconMd,
                      color: mine
                          ? AppColors.lightIconBrand
                          : AppColors.lightIconSecondary,
                    ),
                    if (distance != null && !mine)
                      Text(
                        tr(AppStrings.distanceKm(distance)),
                        style: AppTextStyles.caption12Regular.copyWith(
                          color: AppColors.lightTextTertiary,
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: AppSpacing.s8,
                      children: [
                        Flexible(
                          child: Text(
                            tr(name),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style:
                                (mine
                                        ? AppTextStyles.body16SemiBold
                                        : AppTextStyles.body16Regular)
                                    .copyWith(
                                      color: mine
                                          ? AppColors.lightTextBrand
                                          : AppColors.lightTextPrimary,
                                    ),
                          ),
                        ),
                        if (point.dayNumber != null)
                          AppBadge(
                            label: AppStrings.dayTab(point.dayNumber!),
                            type: AppBadgeType.brand,
                          ),
                      ],
                    ),
                    Text(
                      tr(point.address),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body14Regular.copyWith(
                        color: AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DifferentCityRow extends StatelessWidget {
  const _DifferentCityRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s16,
          vertical: AppSpacing.s12,
        ),
        child: Row(
          spacing: AppSpacing.s12,
          children: [
            Container(
              width: AppSizes.iconButton,
              height: AppSizes.iconButton,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.lightBgSubtle,
                shape: BoxShape.circle,
              ),
              child: const AppIcon(
                AppIcons.globe,
                size: AppSizes.iconMd,
                color: AppColors.lightIconSecondary,
              ),
            ),
            Flexible(
              child: Text(
                AppStrings.searchDifferentCity,
                style: AppTextStyles.body14SemiBold.copyWith(
                  color: AppColors.lightTextBrand,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        spacing: AppSpacing.s4,
        children: [
          Text(
            AppStrings.noPointsFound,
            style: AppTextStyles.body16SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
          Text(
            AppStrings.noPointsFoundBody,
            textAlign: TextAlign.center,
            style: AppTextStyles.body14Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
