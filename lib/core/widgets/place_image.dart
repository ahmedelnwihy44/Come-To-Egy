import 'package:flutter/material.dart';

import '../resources/colors.dart';
import 'app_image.dart';

/// Card photo. Places without a photo get the Figma placeholder: a diagonal
/// sand/300 → turquoise/400 gradient.
class PlaceImage extends StatelessWidget {
  const PlaceImage(
    this.source, {
    super.key,
    this.borderRadius = BorderRadius.zero,
  });

  final String? source;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final image = source == null
        ? const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: [AppColors.placeholderStart, AppColors.placeholderEnd],
              ),
            ),
          )
        : AppImage(source!);
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox.expand(child: image),
    );
  }
}
