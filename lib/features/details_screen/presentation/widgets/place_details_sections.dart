import 'package:flutter/material.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/rating_summary.dart';
import '../../../home/data/models/place_details_model.dart';
import '../../../../core/utils/data_text.dart';

/// Badges, title, Google Maps location link, rating + status badge.
class PlaceTitleBlock extends StatelessWidget {
  const PlaceTitleBlock({
    super.key,
    required this.details,
    required this.onLocationTap,
  });

  final PlaceDetailsModel details;
  final VoidCallback onLocationTap;

  @override
  Widget build(BuildContext context) {
    final place = details.place;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s6,
      children: [
        Wrap(
          spacing: AppSpacing.s6,
          runSpacing: AppSpacing.s6,
          children: [
            if (details.categoryBadge.isNotEmpty)
              AppBadge(label: details.categoryBadge, type: AppBadgeType.accent),
            if (details.eraBadge != null) AppBadge(label: details.eraBadge!),
          ],
        ),
        Text(
          tr(place.name),
          style: AppTextStyles.heading24Bold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        Semantics(
          link: true,
          label: AppStrings.openInMaps,
          child: InkWell(
            onTap: onLocationTap,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s4,
              children: [
                const AppIcon(
                  AppIcons.mapPin,
                  size: AppSizes.iconSm,
                  color: AppColors.lightIconBrand,
                ),
                Flexible(
                  child: Text(
                    tr(details.locationLabel),
                    style: AppTextStyles.body14Regular.copyWith(
                      color: AppColors.lightTextBrand,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.lightTextBrand,
                    ),
                  ),
                ),
                const AppIcon(
                  AppIcons.externalLink,
                  size: AppSizes.iconXs,
                  color: AppColors.lightIconBrand,
                ),
              ],
            ),
          ),
        ),
        Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            RatingSummary(rating: place.rating, reviewCount: place.reviewCount),
            if (place.statusLabel != null)
              AppBadge(label: place.statusLabel!, type: AppBadgeType.success),
          ],
        ),
      ],
    );
  }
}

/// Three quick fact cards in a row (icon box, value, label).
class QuickFacts extends StatelessWidget {
  const QuickFacts({super.key, required this.facts});

  final List<PlaceFact> facts;

  static String iconFor(FactIcon icon) => switch (icon) {
    FactIcon.clock => AppIcons.clock,
    FactIcon.landmark => AppIcons.landmark,
    FactIcon.pyramids => AppIcons.pyramids,
    FactIcon.footprints => AppIcons.footprints,
    FactIcon.hourglass => AppIcons.hourglass,
    FactIcon.weight => AppIcons.weight,
    FactIcon.ruler => AppIcons.ruler,
  };

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s8,
        children: [
          for (final fact in facts)
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.s12),
                decoration: BoxDecoration(
                  color: AppColors.lightBgSurface,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.lightBorderDefault),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: AppSizes.factIconBox,
                      height: AppSizes.factIconBox,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.lightBgBrandSubtle,
                        borderRadius: BorderRadius.circular(AppRadius.thumb),
                      ),
                      child: AppIcon(
                        iconFor(fact.icon),
                        size: AppSizes.iconFact,
                        color: AppColors.lightIconBrand,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s6),
                    Text(
                      tr(fact.value),
                      style: AppTextStyles.body14SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                    Text(
                      tr(fact.label),
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.lightTextTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Outlined card used by Overview and Timeline (surface, border, radius lg).
class DetailsCard extends StatelessWidget {
  const DetailsCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: child,
    );
  }
}

/// Overview text, 4 lines with "Read more" / "Read less" when longer.
class OverviewCard extends StatelessWidget {
  const OverviewCard({
    super.key,
    required this.text,
    required this.expanded,
    required this.onToggle,
  });

  static const int collapsedLines = 4;

  final String text;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.body14Regular.copyWith(
      color: AppColors.lightTextSecondary,
    );
    return DetailsCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final painter = TextPainter(
            text: TextSpan(text: tr(text), style: style),
            maxLines: collapsedLines,
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
          )..layout(maxWidth: constraints.maxWidth);
          final overflows = painter.didExceedMaxLines;
          painter.dispose();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s8,
            children: [
              Text(
                tr(text),
                style: style,
                maxLines: expanded ? null : collapsedLines,
                overflow: expanded ? null : TextOverflow.ellipsis,
              ),
              if (overflows)
                InkWell(
                  onTap: onToggle,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: Text(
                    tr(expanded ? AppStrings.readLess : AppStrings.readMore),
                    style: AppTextStyles.body14SemiBold.copyWith(
                      color: AppColors.lightTextBrand,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Timeline: a vertical line with gold dots (the last one brand), year in
/// text/accent and the event below.
class TimelineCard extends StatelessWidget {
  const TimelineCard({super.key, required this.events});

  final List<TimelineEvent> events;

  @override
  Widget build(BuildContext context) {
    return DetailsCard(
      child: Column(
        children: [
          for (var i = 0; i < events.length; i++)
            _TimelineRow(event: events[i], isLast: i == events.length - 1),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.event, required this.isLast});

  final TimelineEvent event;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s12,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s4),
            child: Column(
              children: [
                Container(
                  width: AppSizes.timelineDot,
                  height: AppSizes.timelineDot,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isLast
                        ? AppColors.lightBgBrand
                        : AppColors.lightBgAccent,
                    border: Border.all(
                      color: isLast
                          ? AppColors.timelineRingBrand
                          : AppColors.timelineRingAccent,
                      width: AppSpacing.s3,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                  ),
                ),
                if (!isLast)
                  const Expanded(
                    child: SizedBox(
                      width: AppSizes.timelineLine,
                      child: ColoredBox(color: AppColors.lightBorderDefault),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.s14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(event.year),
                    style: AppTextStyles.caption12SemiBold.copyWith(
                      color: isLast
                          ? AppColors.lightTextBrand
                          : AppColors.lightTextAccent,
                    ),
                  ),
                  Text(
                    tr(event.event),
                    style: AppTextStyles.body14Regular.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Sticky bottom bar: full-width "Book tickets", or the disabled
/// "Tickets unavailable" button with the egymonuments.com note (126:10063).
class TicketsBar extends StatelessWidget {
  const TicketsBar({
    super.key,
    required this.hasTickets,
    required this.onBook,
    this.leading,
  });

  final bool hasTickets;
  final VoidCallback onBook;

  /// Before the button, e.g. Scan again on the scan result (67:5793).
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        AppSpacing.s16,
        AppSpacing.s16,
        MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
      ),
      decoration: const BoxDecoration(
        color: AppColors.lightBgSurface,
        border: Border(top: BorderSide(color: AppColors.lightBorderDefault)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s10,
        children: [
          if (!hasTickets)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s8,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: AppSpacing.s2 / 2),
                  child: AppIcon(
                    AppIcons.info,
                    size: AppSizes.iconSm,
                    color: AppColors.lightIconWarning,
                  ),
                ),
                Expanded(
                  child: Text(
                    AppStrings.ticketsUnavailableNote,
                    style: AppTextStyles.caption12Regular.copyWith(
                      color: AppColors.lightTextWarning,
                    ),
                  ),
                ),
              ],
            ),
          Row(
            spacing: AppSpacing.s12,
            children: [
              ?leading,
              Expanded(
                child: AppButton(
                  label: hasTickets
                      ? AppStrings.bookTickets
                      : AppStrings.ticketsUnavailable,
                  leadingIcon: AppIcons.ticket,
                  onPressed: hasTickets ? onBook : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
