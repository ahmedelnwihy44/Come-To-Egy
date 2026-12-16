import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';
import '../resources/images.dart';
import '../resources/strings.dart';
import '../resources/text_styles.dart';
import 'app_image.dart';
import 'app_top_bar.dart';
import '../utils/data_text.dart';

/// Full-screen photo viewer: swipe between [sources], pinch to zoom, close
/// button and "Photo 2 of 3". [heroTags] match the thumbnails' Hero tags.
Future<void> showPhotoViewer(
  BuildContext context, {
  required List<String> sources,
  required int initialIndex,
  required String title,
  List<Object>? heroTags,
}) => Navigator.of(context, rootNavigator: true).push(
  PageRouteBuilder<void>(
    opaque: false,
    barrierColor: AppColors.overlayScrim,
    pageBuilder: (_, _, _) => _PhotoViewer(
      sources: sources,
      initialIndex: initialIndex,
      title: title,
      heroTags: heroTags,
    ),
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  ),
);

class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({
    required this.sources,
    required this.initialIndex,
    required this.title,
    this.heroTags,
  });

  final List<String> sources;
  final int initialIndex;
  final String title;
  final List<Object>? heroTags;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late final _pages = PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tags = widget.heroTags;
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s12,
              ),
              child: Row(
                spacing: AppSpacing.s12,
                children: [
                  AppIconButton(
                    icon: AppIcons.x,
                    semanticLabel: AppStrings.close,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr(widget.title),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.body16SemiBold.copyWith(
                            color: AppColors.lightTextInverse,
                          ),
                        ),
                        if (widget.sources.length > 1)
                          Semantics(
                            liveRegion: true,
                            child: Text(
                              tr(
                                AppStrings.photoXofY(
                                  _index + 1,
                                  widget.sources.length,
                                ),
                              ),
                              style: AppTextStyles.caption12Regular.copyWith(
                                color: AppColors.darkTextSecondary,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pages,
                itemCount: widget.sources.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (_, i) {
                  final image = InteractiveViewer(
                    maxScale: 4,
                    child: Center(
                      child: AppImage(widget.sources[i], fit: BoxFit.contain),
                    ),
                  );
                  return tags == null
                      ? image
                      : Hero(tag: tags[i], child: image);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
