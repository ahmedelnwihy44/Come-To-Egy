import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/load_state.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/utils/external_links.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/skeleton_box.dart';
import '../../../../providers/profile_provider.dart';
import '../../data/models/profile_models.dart';
import '../widgets/profile_widgets.dart';
import '../../../../core/utils/data_text.dart';

/// Help centre (Figma 89:7918): search, FAQ accordion, contacts, about.
class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  Future<void> _launch(BuildContext context, Uri uri) async {
    final ok = await ExternalLinks.openUri(uri);
    if (!ok && context.mounted) {
      showAppSnackBar(context, AppStrings.errorOpenLink);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HelpCenterProvider>();
    final info = provider.info;

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.helpCenterTitle),
      body: switch (provider.state) {
        LoadState.error => ErrorStateView(
          isNetworkError: provider.isNetworkError,
          onRetry: provider.load,
        ),
        LoadState.loaded when info != null => ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s8,
            AppSpacing.s16,
            MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
          ),
          children: [
            _HelpSearch(onChanged: provider.setQuery),
            const SizedBox(height: AppSpacing.s20),
            _Faqs(provider: provider),
            const SizedBox(height: AppSpacing.s20),
            SettingsGroup(
              title: AppStrings.groupContact,
              rows: [
                SettingsRow(
                  icon: AppIcons.mail,
                  title: AppStrings.emailSupport,
                  body: AppStrings.emailSupportBody(info.supportEmail),
                  onTap: () => _launch(
                    context,
                    Uri(scheme: 'mailto', path: info.supportEmail),
                  ),
                ),
                SettingsRow(
                  icon: AppIcons.phone,
                  title: AppStrings.touristHotline,
                  body: AppStrings.touristHotlineBody(info.hotline),
                  onTap: () =>
                      _launch(context, Uri(scheme: 'tel', path: info.hotline)),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s20),
            SettingsGroup(
              title: AppStrings.groupAbout,
              rows: [
                SettingsRow(
                  icon: AppIcons.landmark,
                  title: AppStrings.menuAbout,
                  body: AppStrings.appVersion(info.appVersion),
                  onTap: () =>
                      Navigator.of(context).pushNamed(RoutesManager.aboutApp),
                ),
                SettingsRow(
                  icon: AppIcons.scrollText,
                  title: AppStrings.termsOfUse,
                  onTap: () => Navigator.of(
                    context,
                  ).pushNamed(RoutesManager.termsAndPolicies),
                ),
                SettingsRow(
                  icon: AppIcons.eye,
                  title: AppStrings.privacyPolicy,
                  onTap: () => Navigator.of(
                    context,
                  ).pushNamed(RoutesManager.termsAndPolicies),
                ),
              ],
            ),
          ],
        ),
        _ => ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.s16),
          children: const [
            SizedBox(
              height: AppSizes.buttonLarge,
              child: SkeletonBox(radius: AppRadius.full),
            ),
            SizedBox(height: AppSpacing.s20),
            SizedBox(
              height: AppSizes.reviewCardSkeleton,
              child: SkeletonBox(radius: AppRadius.lg),
            ),
          ],
        ),
      },
    );
  }
}

class _HelpSearch extends StatefulWidget {
  const _HelpSearch({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  State<_HelpSearch> createState() => _HelpSearchState();
}

class _HelpSearchState extends State<_HelpSearch> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppSearchField(
      controller: _controller,
      hint: AppStrings.helpSearchHint,
      onChanged: widget.onChanged,
      onSubmitted: (_) => FocusScope.of(context).unfocus(),
      onClear: () {
        _controller.clear();
        widget.onChanged('');
      },
    );
  }
}

/// FREQUENT QUESTIONS card: one answer open at a time.
class _Faqs extends StatelessWidget {
  const _Faqs({required this.provider});

  final HelpCenterProvider provider;

  @override
  Widget build(BuildContext context) {
    final faqs = provider.faqs;
    return SettingsGroup(
      title: AppStrings.groupFaq,
      rows: faqs.isEmpty
          ? [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.s16),
                child: Text(
                  AppStrings.noHelpResults,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body14Regular.copyWith(
                    color: AppColors.lightTextTertiary,
                  ),
                ),
              ),
            ]
          : [
              for (final f in faqs)
                _FaqRow(
                  key: ValueKey(f.id),
                  item: f,
                  expanded: provider.isExpanded(f.id),
                  onTap: () => provider.toggle(f.id),
                ),
            ],
    );
  }
}

class _FaqRow extends StatelessWidget {
  const _FaqRow({
    super.key,
    required this.item,
    required this.expanded,
    required this.onTap,
  });

  final FaqItem item;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      expanded: expanded,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s14,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: AppSpacing.s12,
                children: [
                  Expanded(
                    child: Text(
                      tr(item.question),
                      style: AppTextStyles.body14SemiBold.copyWith(
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                  AppIcon(
                    expanded ? AppIcons.chevronDown : AppIcons.chevronRight,
                    size: AppSizes.iconMd,
                    color: expanded
                        ? AppColors.lightIconBrand
                        : AppColors.lightIconPrimary,
                    mirrorInRtl: !expanded,
                  ),
                ],
              ),
              AnimatedSize(
                duration: AppDurations.fast,
                alignment: AlignmentDirectional.topStart,
                child: expanded
                    ? Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.s8),
                        child: Text(
                          tr(item.answer),
                          style: AppTextStyles.body14Regular.copyWith(
                            color: AppColors.lightTextSecondary,
                          ),
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
