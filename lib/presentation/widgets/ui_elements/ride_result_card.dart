import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/glass_container.dart';

class RideResultCard extends StatelessWidget {
  final String driverName;
  final String driverImageUrl;
  final String price;
  final String time;
  final int availableSeats;
  final double rating;
  final VoidCallback? onBook;
  final VoidCallback? onTap;

  const RideResultCard({
    super.key,
    required this.driverName,
    required this.driverImageUrl,
    required this.price,
    required this.time,
    required this.availableSeats,
    required this.rating,
    this.onBook,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24.r,
                    backgroundImage: NetworkImage(driverImageUrl),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          driverName,
                          style: AppTextStyle.getStyle(
                            16.sp,
                            FontWeight.bold,
                            AppColors.onSurface,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 14.sp),
                            SizedBox(width: 4.w),
                            Text(
                              rating.toString(),
                              style: AppTextStyle.getStyle(
                                12.sp,
                                FontWeight.w600,
                                AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        price,
                        style: AppTextStyle.getStyle(
                          18.sp,
                          FontWeight.w900,
                          AppColors.primary,
                        ),
                      ),
                      Text(
                        'per seat',
                        style: AppTextStyle.getStyle(
                          10.sp,
                          FontWeight.w500,
                          AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Divider(color: AppColors.outlineVariant.withOpacity(0.5)),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoTag(Icons.access_time_rounded, time),
                  _buildInfoTag(
                    Icons.airline_seat_recline_normal_rounded,
                    '$availableSeats seats left',
                  ),
                  ElevatedButton(
                    onPressed: onBook,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                    ),
                    child: const Text('Book'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTag(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 16.sp, color: AppColors.primary),
        SizedBox(width: 6.w),
        Text(
          label,
          style: AppTextStyle.getStyle(
            12.sp,
            FontWeight.w600,
            AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
