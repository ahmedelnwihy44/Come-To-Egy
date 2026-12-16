import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/colors.dart';
import '../../../../core/resources/dimens.dart';
import '../../../../core/resources/images.dart';
import '../../../../core/resources/strings.dart';
import '../../../../core/resources/text_styles.dart';
import '../../../../core/routes/routes_manager.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/place_image.dart';
import '../../../../core/widgets/rating_stars.dart';
import '../../../../core/models/review.dart';
import '../../../../core/widgets/reviews/review_labels.dart';
import '../../../../providers/reviews_provider.dart';
import '../../../smart_trip/presentation/widgets/memories_widgets.dart';
import '../reviews_navigation.dart';
import '../../../../core/utils/data_text.dart';

/// Write a review: hotel (Figma 85:6694) or place (271:10909). The place or
/// hotel, overall stars with a word, detail ratings (hotels only), "You
/// travelled as" / "You visited as", title, review text (500 max), photos
/// (10 max), a note on who sees it, and Post review.
class WriteReviewScreen extends StatefulWidget {
  const WriteReviewScreen({super.key});

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  final _title = TextEditingController();
  final _text = TextEditingController();
  final _textFocus = FocusNode();

  static Map<String, String> get _detailLabels => {
    'cleanliness': AppStrings.detailCleanliness,
    'location': AppStrings.detailLocation,
    'staff': AppStrings.detailStaff,
    'value': AppStrings.detailValue,
  };

  @override
  void initState() {
    super.initState();
    _textFocus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _title.dispose();
    _text.dispose();
    _textFocus.dispose();
    super.dispose();
  }

  Future<void> _addPhotos() async {
    final skipped = await context.read<WriteReviewProvider>().addPhotos();
    if (skipped > 0 && mounted) {
      showAppSnackBar(
        context,
        AppStrings.photosLimitReached(WriteReviewProvider.maxPhotos),
      );
    }
  }

  Future<void> _post() async {
    FocusScope.of(context).unfocus();
    final provider = context.read<WriteReviewProvider>();
    final review = await provider.post();
    if (!mounted) return;
    if (review == null) {
      showAppSnackBar(context, AppStrings.postReviewFailed);
      return;
    }
    // Replacing this screen completes the details page's push with true,
    // so it reloads with the new review.
    await Navigator.of(context).pushReplacementNamed(
      RoutesManager.reviewPosted,
      result: true,
      arguments: ReviewPostedArgs(subject: provider.subject, review: review),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WriteReviewProvider>();
    final subject = provider.subject;
    final isHotel = subject.isHotel;

    return Scaffold(
      backgroundColor: AppColors.lightBgCanvas,
      appBar: AppTopBar(title: AppStrings.writeReview),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s8,
          AppSpacing.s16,
          AppSpacing.s24,
        ),
        children: [
          _SubjectRow(subject: subject),
          const SizedBox(height: AppSpacing.s24),
          _OverallCard(
            question: isHotel
                ? AppStrings.howWasYourStay
                : AppStrings.howWasYourVisit,
            rating: provider.rating,
            onChanged: provider.setRating,
          ),
          if (provider.hasDetailRatings) ...[
            const SizedBox(height: AppSpacing.s24),
            _Title(AppStrings.rateTheDetails),
            const SizedBox(height: AppSpacing.s12),
            _Card(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s10,
              ),
              child: Column(
                children: [
                  for (final key in WriteReviewProvider.detailKeys)
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            tr(_detailLabels[key]!),
                            style: AppTextStyles.body14Regular.copyWith(
                              color: AppColors.lightTextSecondary,
                            ),
                          ),
                        ),
                        Semantics(
                          label: _detailLabels[key],
                          child: RatingStars(
                            value: provider.detailRating(key),
                            onChanged: (v) => provider.setDetailRating(key, v),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.s24),
          _Title(isHotel ? AppStrings.youTravelledAs : AppStrings.youVisitedAs),
          const SizedBox(height: AppSpacing.s12),
          Wrap(
            spacing: AppSpacing.s8,
            runSpacing: AppSpacing.s8,
            children: [
              for (final type in TravelType.values)
                AppChip(
                  label: ReviewLabels.travelType(type),
                  selected: provider.travelType == type,
                  onTap: () => provider.setTravelType(type),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),
          AppTextField(
            label: AppStrings.reviewTitleLabel,
            hint: isHotel
                ? AppStrings.reviewTitleHint
                : AppStrings.reviewTitleHintVisit,
            controller: _title,
            onChanged: provider.setTitle,
            textInputAction: TextInputAction.next,
            inputFormatters: [
              LengthLimitingTextInputFormatter(
                WriteReviewProvider.maxTitleLength,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),
          _ReviewTextArea(
            controller: _text,
            focusNode: _textFocus,
            onChanged: provider.setText,
            length: provider.text.characters.length,
          ),
          const SizedBox(height: AppSpacing.s24),
          _PhotosSection(
            photos: provider.photos,
            canAdd: provider.canAddPhotos,
            onAdd: _addPhotos,
            onRemove: provider.removePhoto,
          ),
          const SizedBox(height: AppSpacing.s24),
          _Note(isHotel: isHotel),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.s16,
          AppSpacing.s14,
          AppSpacing.s16,
          MediaQuery.paddingOf(context).bottom + AppSpacing.s16,
        ),
        decoration: const BoxDecoration(
          color: AppColors.lightBgSurface,
          border: Border(top: BorderSide(color: AppColors.lightBorderDefault)),
        ),
        child: AppButton(
          label: AppStrings.postReview,
          isLoading: provider.isPosting,
          onPressed: provider.canPost ? _post : null,
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      tr(text),
      style: AppTextStyles.body16SemiBold.copyWith(
        color: AppColors.lightTextPrimary,
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.s16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.lightBgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.lightBorderDefault),
      ),
      child: child,
    );
  }
}

/// What is being reviewed: thumb, name, "Giza Plateau · Giza".
class _SubjectRow extends StatelessWidget {
  const _SubjectRow({required this.subject});

  final ReviewSubject subject;

  @override
  Widget build(BuildContext context) {
    return _Card(
      padding: const EdgeInsets.all(AppSpacing.s12),
      child: Row(
        spacing: AppSpacing.s12,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: SizedBox.square(
              dimension: AppSizes.reviewHotelThumb,
              child: PlaceImage(subject.imageUrl),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr(subject.name),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body16SemiBold.copyWith(
                    color: AppColors.lightTextPrimary,
                  ),
                ),
                Text(
                  tr(subject.subtitle),
                  style: AppTextStyles.caption12Regular.copyWith(
                    color: AppColors.lightTextTertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "How was your stay?" / "How was your visit?", large input stars and the
/// rating word.
class _OverallCard extends StatelessWidget {
  const _OverallCard({
    required this.question,
    required this.rating,
    required this.onChanged,
  });

  final String question;
  final int rating;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return _Card(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s16,
        vertical: AppSpacing.s6,
      ),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.s10),
          Text(
            tr(question),
            textAlign: TextAlign.center,
            style: AppTextStyles.heading20SemiBold.copyWith(
              color: AppColors.lightTextPrimary,
            ),
          ),
          RatingStars.input(value: rating, onChanged: onChanged),
          Text(
            tr(ReviewLabels.starsWord(rating)),
            style: AppTextStyles.body14SemiBold.copyWith(
              color: rating == 0
                  ? AppColors.lightTextTertiary
                  : AppColors.lightTextAccent,
            ),
          ),
          const SizedBox(height: AppSpacing.s10),
        ],
      ),
    );
  }
}

/// "Your review" text area with a 142 / 500 counter and helper text.
class _ReviewTextArea extends StatelessWidget {
  const _ReviewTextArea({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.length,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final int length;

  @override
  Widget build(BuildContext context) {
    final focused = focusNode.hasFocus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s6,
      children: [
        Text(
          AppStrings.yourReview,
          style: AppTextStyles.body14SemiBold.copyWith(
            color: AppColors.lightTextPrimary,
          ),
        ),
        AnimatedContainer(
          duration: AppDurations.fast,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s12,
          ),
          decoration: BoxDecoration(
            color: AppColors.lightBgSurface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: focused
                  ? AppColors.lightBorderFocus
                  : AppColors.lightBorderStrong,
              width: focused ? AppSizes.borderMedium : AppSizes.borderThin,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s8,
            children: [
              TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: onChanged,
                minLines: 4,
                maxLines: 8,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                cursorColor: AppColors.lightBorderFocus,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(
                    WriteReviewProvider.maxTextLength,
                  ),
                ],
                style: AppTextStyles.body16Regular.copyWith(
                  color: AppColors.lightTextPrimary,
                ),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: AppStrings.reviewTextHint,
                  hintStyle: AppTextStyles.body16Regular.copyWith(
                    color: AppColors.lightTextTertiary,
                  ),
                ),
              ),
              Text(
                tr(
                  AppStrings.charCount(
                    length,
                    WriteReviewProvider.maxTextLength,
                  ),
                ),
                textAlign: TextAlign.end,
                style: AppTextStyles.caption12Regular.copyWith(
                  color: AppColors.lightTextTertiary,
                ),
              ),
            ],
          ),
        ),
        Text(
          AppStrings.reviewTextHelper,
          style: AppTextStyles.caption12Regular.copyWith(
            color: AppColors.lightTextTertiary,
          ),
        ),
      ],
    );
  }
}

/// "Add photos · 2 / 10", picked photos with a remove (x), and Add.
class _PhotosSection extends StatelessWidget {
  const _PhotosSection({
    required this.photos,
    required this.canAdd,
    required this.onAdd,
    required this.onRemove,
  });

  final List<String> photos;
  final bool canAdd;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s12,
      children: [
        Row(
          children: [
            Expanded(child: _Title(AppStrings.addPhotos)),
            Text(
              tr(
                AppStrings.charCount(
                  photos.length,
                  WriteReviewProvider.maxPhotos,
                ),
              ),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextTertiary,
              ),
            ),
          ],
        ),
        SizedBox(
          height: AppSizes.reviewAddPhoto,
          child: ListView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            children: [
              for (var i = 0; i < photos.length; i++)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: AppSpacing.s8),
                  child: _PickedPhoto(
                    source: photos[i],
                    onRemove: () => onRemove(i),
                  ),
                ),
              if (photos.length < WriteReviewProvider.maxPhotos)
                _AddPhotoTile(onTap: canAdd ? onAdd : null),
            ],
          ),
        ),
      ],
    );
  }
}

class _PickedPhoto extends StatelessWidget {
  const _PickedPhoto({required this.source, required this.onRemove});

  final String source;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: AppSizes.reviewAddPhoto,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: PlaceImage(source),
          ),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: Semantics(
              button: true,
              label: AppStrings.removePhoto,
              excludeSemantics: true,
              child: InkResponse(
                onTap: onRemove,
                radius: AppSizes.iconButton / 2,
                // 36 dp target around the 24 dp dot (6 dp from the corner).
                child: const SizedBox.square(
                  dimension: AppSizes.searchAction,
                  child: Center(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.overlayPhotoRemove,
                        shape: BoxShape.circle,
                      ),
                      child: SizedBox.square(
                        dimension: AppSizes.removePhoto,
                        child: Center(
                          child: AppIcon(
                            AppIcons.x,
                            size: AppSizes.iconRemovePhoto,
                            color: AppColors.lightTextInverse,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dashed brand tile with "+ Add".
class _AddPhotoTile extends StatelessWidget {
  const _AddPhotoTile({required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppStrings.addPhotos,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: AppSizes.reviewAddPhoto,
        child: CustomPaint(
          foregroundPainter: const DashedBorderPainter(
            radius: AppRadius.md,
            color: AppColors.lightBorderFocus,
          ),
          child: Material(
            color: AppColors.lightBgBrandSubtle,
            borderRadius: BorderRadius.circular(AppRadius.md),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.s4,
                children: [
                  const AppIcon(
                    AppIcons.plus,
                    size: AppSizes.iconAddPhoto,
                    color: AppColors.lightIconBrand,
                  ),
                  Text(
                    AppStrings.add,
                    style: AppTextStyles.caption12SemiBold.copyWith(
                      color: AppColors.lightTextBrand,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Grey note: the review shows with the user's name and country.
class _Note extends StatelessWidget {
  const _Note({required this.isHotel});

  final bool isHotel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: AppColors.lightBgSubtle,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s10,
        children: [
          const AppIcon(
            AppIcons.info,
            size: AppSizes.iconSearchAction,
            color: AppColors.lightIconSecondary,
          ),
          Expanded(
            child: Text(
              tr(AppStrings.reviewVisibilityNote(hotel: isHotel)),
              style: AppTextStyles.caption12Regular.copyWith(
                color: AppColors.lightTextSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
