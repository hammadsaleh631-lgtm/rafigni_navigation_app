import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';

class BentoTile extends StatelessWidget {
  final Widget? child;
  final String? imageUrl;
  final LinearGradient? overlayGradient;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final bool border;

  const BentoTile({
    super.key,
    this.child,
    this.imageUrl,
    this.overlayGradient,
    this.padding,
    this.backgroundColor,
    this.border = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24.r),
        border: border ? Border.all(color: AppColors.outlineVariant.withOpacity(0.1)) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 10),
            blurRadius: 20,
          )
        ],
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl!),
                fit: BoxFit.cover,
                onError: (_, __) {},
              )
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (overlayGradient != null)
              Container(
                decoration: BoxDecoration(gradient: overlayGradient),
              ),
            if (child != null)
              Padding(
                padding: padding ?? EdgeInsets.zero,
                child: child!,
              ),
          ],
        ),
      ),
    );
  }
}
