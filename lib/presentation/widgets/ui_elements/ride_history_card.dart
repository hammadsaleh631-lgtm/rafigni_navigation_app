import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';

enum RideStatus { completed, cancelled, upcoming }

class RideHistoryCard extends StatelessWidget {
  final String from;
  final String to;
  final String date;
  final String time;
  final String price;
  final String driverName;
  final String driverImageUrl;
  final RideStatus status;
  final VoidCallback? onTap;

  const RideHistoryCard({
    super.key,
    required this.from,
    required this.to,
    required this.date,
    required this.time,
    required this.price,
    required this.driverName,
    required this.driverImageUrl,
    this.status = RideStatus.completed,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.outlineVariant.withOpacity(0.12),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            // Route Info
            Row(
              children: [
                _buildRouteIndicator(),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        from,
                        style: AppTextStyle.getStyle(
                          15.sp,
                          FontWeight.w800,
                          AppColors.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        to,
                        style: AppTextStyle.getStyle(
                          15.sp,
                          FontWeight.w800,
                          AppColors.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                _buildStatusBadge(),
              ],
            ),
            SizedBox(height: 12.h),
            Divider(color: AppColors.outlineVariant.withOpacity(0.15), height: 1),
            SizedBox(height: 12.h),
            // Bottom Row: Driver + Price + Date
            Row(
              children: [
                CircleAvatar(
                  radius: 16.r,
                  backgroundImage: NetworkImage(driverImageUrl),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        driverName,
                        style: AppTextStyle.getStyle(
                          13.sp,
                          FontWeight.w700,
                          AppColors.onSurface,
                        ),
                      ),
                      Text(
                        '$date · $time',
                        style: AppTextStyle.getStyle(
                          11.sp,
                          FontWeight.w500,
                          AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  price,
                  style: AppTextStyle.getStyle(
                    16.sp,
                    FontWeight.w900,
                    status == RideStatus.cancelled
                        ? AppColors.error
                        : AppColors.secondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteIndicator() {
    return Column(
      children: [
        Container(
          width: 10.w,
          height: 10.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.tertiary,
              width: 2.5,
            ),
          ),
        ),
        Container(
          width: 2,
          height: 20.h,
          color: AppColors.outlineVariant.withOpacity(0.3),
        ),
        Container(
          width: 10.w,
          height: 10.w,
          decoration: BoxDecoration(
            color: AppColors.goldenSaharaGradient[0],
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge() {
    Color bgColor;
    Color textColor;
    String label;

    switch (status) {
      case RideStatus.completed:
        bgColor = AppColors.secondary.withOpacity(0.1);
        textColor = AppColors.secondary;
        label = 'Completed';
      case RideStatus.cancelled:
        bgColor = AppColors.error.withOpacity(0.1);
        textColor = AppColors.error;
        label = 'Cancelled';
      case RideStatus.upcoming:
        bgColor = AppColors.tertiary.withOpacity(0.1);
        textColor = AppColors.tertiary;
        label = 'Upcoming';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(
        label,
        style: AppTextStyle.getStyle(11.sp, FontWeight.w700, textColor),
      ),
    );
  }
}
