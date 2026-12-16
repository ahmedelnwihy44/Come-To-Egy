import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/models/review.dart';
import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/reviews/report_sheets.dart';
import '../../../../core/widgets/reviews/review_labels.dart';
import '../reviews_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// Visitor photo (Figma 272:11124): a review's photos full screen on
/// bg/inverse, close, "1 / 2", a flag to report the photo (272:11152), and
/// who posted it under the photo.
class VisitorPhotoScreen extends StatefulWidget {
  const VisitorPhotoScreen({super.key, required this.args});

  final VisitorPhotoArgs args;

  @override
  State<VisitorPhotoScreen> createState() => _VisitorPhotoScreenState();
}

class _VisitorPhotoScreenState extends State<VisitorPhotoScreen> {
  late final _pages = PageController(initialPage: widget.args.initialIndex);
  late int _index = widget.args.initialIndex;

  Review get _review => widget.args.review;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  Future<void> _report() => showReportSheet<PhotoReportReason>(
    context,
    title: AppStrings.reportPhoto,
    body: AppStrings.reportPhotoBody,
    options: ReportOptions.photo,
    onSubmit: (reason) => widget.args.reviews.reportPhoto(
      _review,
      _review.photos[_index],
      reason,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final photos = _review.photos;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.lightBgInverse,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: AppSizes.topBar,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s16,
                  ),
                  child: Row(
                    children: [
                      AppIconButton(
                        icon: AppIcons.x,
                        semanticLabel: AppStrings.close,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Expanded(
                        child: Semantics(
                          liveRegion: true,
                          label: AppStrings.photoXofY(
                            _index + 1,
                            photos.length,
                          ),
                          excludeSemantics: true,
                          child: Text(
                            tr(
                              AppStrings.photoCounter(
                                _index + 1,
                                photos.length,
                              ),
                            ),
                            textAlign: TextAlign.center,
                            style: AppTextStyles.body14Regular.copyWith(
                              color: AppColors.lightTextInverse,
                            ),
                          ),
                        ),
                      ),
                      AppIconButton(
                        icon: AppIcons.flag,
                        semanticLabel: AppStrings.reportPhoto,
                        onPressed: _report,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pages,
                  itemCount: photos.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (_, i) => InteractiveViewer(
                    maxScale: 4,
                    child: Center(
                      child: AppImage(photos[i], fit: BoxFit.contain),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s16,
                  AppSpacing.s24,
                  AppSpacing.s16,
                  AppSpacing.s32,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(_review.authorName),
                      style: AppTextStyles.body16SemiBold.copyWith(
                        color: AppColors.lightTextInverse,
                      ),
                    ),
                    Text(
                      tr(
                        AppStrings.visitorPhotoMeta(
                          _review.country,
                          Formatters.monthYear(_review.date),
                          _review.title,
                        ),
                      ),
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.darkTextSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s32),
                    Text(
                      AppStrings.visitorPhotoHint,
                      style: AppTextStyles.caption12Regular.copyWith(
                        color: AppColors.darkTextTertiary,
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
