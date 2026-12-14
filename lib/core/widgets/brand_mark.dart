import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../resources/images.dart';

/// Brand Mark component (Figma 116:9779): sun, two pyramids and the Nile.
/// Part positions are the Figma insets as fractions of [size].
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        children: [
          _part(AppSvgs.markSun, t: .0482, r: .1756, b: .5909, l: .4634),
          _part(
            AppSvgs.markRearPyramid,
            t: .3555,
            r: .0195,
            b: .2640,
            l: .4195,
          ),
          _part(
            AppSvgs.markFrontPyramid,
            t: .2628,
            r: .2585,
            b: .2201,
            l: .0195,
          ),
          _part(AppSvgs.markNile, t: .8209, r: .0274, b: .0482, l: .0328),
        ],
      ),
    );
  }

  Widget _part(
    String asset, {
    required double t,
    required double r,
    required double b,
    required double l,
  }) {
    return Positioned(
      top: size * t,
      right: size * r,
      bottom: size * b,
      left: size * l,
      child: SvgPicture.asset(asset, fit: BoxFit.fill),
    );
  }
}
