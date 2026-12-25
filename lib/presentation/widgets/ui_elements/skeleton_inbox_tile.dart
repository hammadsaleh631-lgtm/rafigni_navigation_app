import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/rafigni_shimmer.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';

class SkeletonInboxTile extends StatelessWidget {
  const SkeletonInboxTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          RafigniShimmer.skeleton(width: 44.w, height: 44.w, borderRadius: 22),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                RafigniShimmer.skeleton(width: 100.w, height: 16.h),
                SizedBox(height: 8.h),
                RafigniShimmer.skeleton(width: 200.w, height: 14.h),
              ],
            ),
          ),
          RafigniShimmer.skeleton(width: 16.w, height: 16.w, borderRadius: 4),
        ],
      ),
    );
  }
}
