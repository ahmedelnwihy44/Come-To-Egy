import 'package:flutter/material.dart';

import '../resources/colors.dart';

/// Shows an image from a URL (real API) or a bundled asset path (mock data),
/// so models can carry either without UI changes. Falls back to bg/subtle.
class AppImage extends StatelessWidget {
  const AppImage(this.source, {super.key, this.fit = BoxFit.cover});

  final String source;
  final BoxFit fit;

  bool get _isNetwork =>
      source.startsWith('http://') || source.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    Widget fallback(BuildContext _, Object _, StackTrace? _) =>
        const ColoredBox(color: AppColors.lightBgSubtle);

    return _isNetwork
        ? Image.network(source, fit: fit, errorBuilder: fallback)
        : Image.asset(source, fit: fit, errorBuilder: fallback);
  }
}
