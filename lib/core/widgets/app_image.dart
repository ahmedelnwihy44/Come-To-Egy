import 'package:flutter/material.dart';

import '../resources/colors.dart';

/// Shows an image from a URL (real API), a bundled asset path (mock data) or
/// a `data:` URI (a photo just picked), so models can carry any of them
/// without UI changes. Falls back to bg/subtle.
class AppImage extends StatelessWidget {
  const AppImage(this.source, {super.key, this.fit = BoxFit.cover});

  final String source;
  final BoxFit fit;

  bool get _isNetwork =>
      source.startsWith('http://') || source.startsWith('https://');

  bool get _isData => source.startsWith('data:');

  @override
  Widget build(BuildContext context) {
    Widget fallback(BuildContext _, Object _, StackTrace? _) =>
        const ColoredBox(color: AppColors.lightBgSubtle);

    if (_isData) {
      final bytes = UriData.parse(source).contentAsBytes();
      return Image.memory(
        bytes,
        fit: fit,
        gaplessPlayback: true,
        errorBuilder: fallback,
      );
    }
    return _isNetwork
        ? Image.network(source, fit: fit, errorBuilder: fallback)
        : Image.asset(source, fit: fit, errorBuilder: fallback);
  }
}
