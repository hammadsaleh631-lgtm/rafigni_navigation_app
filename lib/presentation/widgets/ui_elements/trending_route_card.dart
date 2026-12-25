import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';

class TrendingRouteCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String from;
  final String price;
  final VoidCallback? onTap;

  const TrendingRouteCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.from,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280.w,
        height: 380.h,
        margin: EdgeInsets.only(right: 16.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.r),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32.r),
                gradient: LinearGradient(
                  colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.4, 1.0],
                ),
              ),
            ),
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
                        Text(
                          'FROM ${from.toUpperCase()}',
                          style: AppTextStyle.getStyle(10, FontWeight.w700, Colors.white.withOpacity(0.7))
                              .copyWith(letterSpacing: 1.5),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          title,
                          style: AppTextStyle.getStyle(24, FontWeight.w800, Colors.white),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      borderRadius: BorderRadius.circular(9999),
                      boxShadow: [
                        BoxShadow(color: AppColors.orange.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))
                      ],
                    ),
                    child: Text(
                      price,
                      style: AppTextStyle.getStyle(14, FontWeight.w700, Colors.white),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
