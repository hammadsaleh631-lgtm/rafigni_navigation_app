import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/glass_container.dart';

class StatsGlassCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> avatarUrls;

  const StatsGlassCard({
    super.key,
    required this.title,
    this.subtitle = 'Drivers available',
    required this.avatarUrls,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: EdgeInsets.all(16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  shape: BoxShape.circle,
                  boxShadow: [AppColors.ambientShadowSecondary],
                ),
                child: Icon(Icons.explore, color: Colors.white, size: 24.sp),
              ),
              SizedBox(width: 16.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: AppTextStyle.getStyle(16, FontWeight.w700, AppColors.onSurface)),
                  SizedBox(height: 2.h),
                  Text(subtitle, style: AppTextStyle.getStyle(12, FontWeight.w500, AppColors.onSurfaceVariant)),
                ],
              ),
            ],
          ),
          // User Avatars stack
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              avatarUrls.length > 3 ? 4 : avatarUrls.length,
              (index) {
                final isLast = index == (avatarUrls.length > 3 ? 3 : avatarUrls.length - 1);
                
                Widget avatarNode;
                if (index == 3) {
                  avatarNode = Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: AppColors.onSurface,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '+2k',
                      style: AppTextStyle.getStyle(10, FontWeight.w700, Colors.white),
                    ),
                  );
                } else {
                  avatarNode = Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                      image: DecorationImage(
                        image: NetworkImage(avatarUrls[index]),
                        fit: BoxFit.cover,
                        onError: (exception, stackTrace) {}, // Suppress broken image crashes
                      ),
                    ),
                  );
                }

                // Width factor overlaps the avatars
                return Align(
                  widthFactor: isLast ? 1.0 : 0.6,
                  child: avatarNode,
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
