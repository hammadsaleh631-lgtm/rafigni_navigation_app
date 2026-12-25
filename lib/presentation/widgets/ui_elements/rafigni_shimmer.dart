import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';

class RafigniShimmer extends StatelessWidget {
  final Widget child;
  final bool enabled;

  const RafigniShimmer({
    super.key,
    required this.child,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    return Shimmer.fromColors(
      baseColor: AppColors.surfaceContainerHigh,
      highlightColor: AppColors.surfaceContainerHighest,
      period: const Duration(milliseconds: 1500),
      child: child,
    );
  }

  /// A pre-styled shape for common skeleton elements
  static Widget skeleton({
    required double width,
    required double height,
    double borderRadius = 12,
    EdgeInsets? margin,
  }) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}
