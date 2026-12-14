import 'package:flutter/material.dart';

import '../resources/colors.dart';
import '../resources/dimens.dart';

/// Loading placeholder that pulses between bg/subtle and border/default
/// (CLAUDE.md §7: shimmer skeleton for loading states).
class SkeletonBox extends StatefulWidget {
  const SkeletonBox({super.key, this.radius = AppRadius.lg});

  final double radius;

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => DecoratedBox(
        decoration: BoxDecoration(
          color: Color.lerp(
            AppColors.lightBgSubtle,
            AppColors.lightBorderDefault,
            Curves.easeInOut.transform(_controller.value),
          ),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
    );
  }
}
