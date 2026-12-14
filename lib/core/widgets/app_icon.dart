import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../resources/dimens.dart';

/// SVG icon from AppIcons, recoloured with a token colour.
/// Pass [color] = null to keep the SVG's own colours (brand marks).
/// Directional icons set [mirrorInRtl] so they flip in Arabic.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.asset, {
    super.key,
    this.size = AppSizes.iconMd,
    this.color,
    this.mirrorInRtl = false,
  });

  final String asset;
  final double size;
  final Color? color;
  final bool mirrorInRtl;

  @override
  Widget build(BuildContext context) {
    Widget icon = SvgPicture.asset(
      asset,
      width: size,
      height: size,
      fit: BoxFit.contain,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color!, BlendMode.srcIn),
    );
    if (mirrorInRtl && Directionality.of(context) == TextDirection.rtl) {
      icon = Transform.flip(flipX: true, child: icon);
    }
    return icon;
  }
}
