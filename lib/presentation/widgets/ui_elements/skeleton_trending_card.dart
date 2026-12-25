import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/rafigni_shimmer.dart';

class SkeletonTrendingCard extends StatelessWidget {
  const SkeletonTrendingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return RafigniShimmer(
      child: Container(
        width: 280.w,
        height: 380.h,
        margin: EdgeInsets.only(right: 16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32.r),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 24.h,
              left: 24.w,
              right: 24.w,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RafigniShimmer.skeleton(width: 80.w, height: 10.h),
                        SizedBox(height: 8.h),
                        RafigniShimmer.skeleton(width: 150.w, height: 24.h),
                      ],
                    ),
                  ),
                  RafigniShimmer.skeleton(width: 70.w, height: 35.h, borderRadius: 999),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
