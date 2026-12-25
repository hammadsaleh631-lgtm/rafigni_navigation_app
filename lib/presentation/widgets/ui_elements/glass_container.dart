import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';

class GlassContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final double blur;
  final double opacity;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool showBorder;
  final Color? color;
  final Border? customBorder;

  const GlassContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.blur = 30, // Elevated blur for soft look
    this.opacity = 0.7, // Higher opacity to represent frosted glass over mesh
    this.borderRadius = 32, // Default to lg (32px)
    this.padding,
    this.margin,
    this.showBorder = true,
    this.color,
    this.customBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        boxShadow: [
          // Gentle ambient shadow instead of harsh drop shadow
          BoxShadow(
            color: color?.withOpacity(0.04) ?? AppColors.primary.withOpacity(0.04),
            blurRadius: 32,
            offset: const Offset(0, 10),
          ),
        ],
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: color ?? AppColors.surfaceContainerLowest.withOpacity(opacity),
              borderRadius: BorderRadius.circular(borderRadius),
              border: showBorder
                  ? (customBorder ?? AppColors.ghostBorder())
                  : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
