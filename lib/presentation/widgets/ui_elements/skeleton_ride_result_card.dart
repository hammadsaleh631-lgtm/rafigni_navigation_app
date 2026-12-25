import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/rafigni_shimmer.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/glass_container.dart';

class SkeletonRideResultCard extends StatelessWidget {
  const SkeletonRideResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Row(
              children: [
                RafigniShimmer.skeleton(width: 48.w, height: 48.w, borderRadius: 24),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RafigniShimmer.skeleton(width: 100.w, height: 16.h),
                      SizedBox(height: 8.h),
                      RafigniShimmer.skeleton(width: 40.w, height: 12.h),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    RafigniShimmer.skeleton(width: 60.w, height: 20.h),
                    SizedBox(height: 4.h),
                    RafigniShimmer.skeleton(width: 40.w, height: 10.h),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16.h),
            const Divider(color: Colors.white24),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RafigniShimmer.skeleton(width: 80.w, height: 14.h),
                RafigniShimmer.skeleton(width: 80.w, height: 14.h),
                RafigniShimmer.skeleton(width: 70.w, height: 35.h, borderRadius: 12),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
