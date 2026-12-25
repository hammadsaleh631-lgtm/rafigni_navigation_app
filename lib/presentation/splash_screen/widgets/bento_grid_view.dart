import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/core/routes/app_router.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/bento_tile.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';

class BentoGridView extends StatelessWidget {
  const BentoGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      width: double.infinity,
      height: double.infinity,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 24.h),
              FadeInSlide(
                delay: const Duration(milliseconds: 100),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  margin: EdgeInsets.only(bottom: 24.h),
                  decoration: BoxDecoration(
                    color: AppColors.tertiaryContainer.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Text(
                    '03. CULTURE',
                    style: AppTextStyle.getStyle(10, FontWeight.w800, AppColors.tertiary).copyWith(letterSpacing: 2),
                  ),
                ),
              ),
              FadeInSlide(
                delay: const Duration(milliseconds: 200),
                child: Text(
                  'Your Personal',
                  style: AppTextStyle.getStyle(40, FontWeight.w900, AppColors.onSurface).copyWith(height: 1.1),
                  textAlign: TextAlign.center,
                ),
              ),
              FadeInSlide(
                delay: const Duration(milliseconds: 300),
                child: Text(
                  'Oasis.',
                  style: AppTextStyle.getStyle(40, FontWeight.w900, AppColors.primary)
                      .copyWith(height: 1.1, fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 16.h),
              FadeInSlide(
                delay: const Duration(milliseconds: 400),
                child: Text(
                  "We've curated the finest experiences Algeria has to offer. Authentic, premium, and entirely yours.",
                  style: AppTextStyle.getStyle(16, FontWeight.w500, AppColors.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 48.h),

              // Bento Grid Layout
              SizedBox(
                height: 400.h,
                child: Row(
                  children: [
                    // Left Column
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          Expanded(
                            flex: 2,
                             child: FadeInSlide(
                              delay: const Duration(milliseconds: 500),
                              direction: FadeInSlideDirection.btt,
                              child: BentoTile(
                                imageUrl:
                                    'https://upload.wikimedia.org/wikipedia/commons/thumb/9/90/Rue_de_la_casbah_Alger.jpg/800px-Rue_de_la_casbah_Alger.jpg',
                                overlayGradient: LinearGradient(
                                  colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  stops: const [0.4, 1.0],
                                ),
                                padding: EdgeInsets.all(16.w),
                                child: Align(
                                  alignment: Alignment.bottomLeft,
                                  child: Text('The Casbah Heritage',
                                      style: AppTextStyle.getStyle(16, FontWeight.w800, Colors.white)),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Expanded(
                            flex: 1,
                             child: FadeInSlide(
                              delay: const Duration(milliseconds: 600),
                              direction: FadeInSlideDirection.btt,
                              child: BentoTile(
                                backgroundColor: AppColors.primaryContainer.withOpacity(0.1),
                                border: true,
                                padding: EdgeInsets.all(16.w),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(Icons.verified_user, color: AppColors.primary, size: 24.sp),
                                    SizedBox(height: 4.h),
                                    Text('Safe Travels',
                                        style: AppTextStyle.getStyle(14, FontWeight.w800, AppColors.primary)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Right Column
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Expanded(
                            flex: 1,
                             child: FadeInSlide(
                              delay: const Duration(milliseconds: 700),
                              direction: FadeInSlideDirection.btt,
                              child: const BentoTile(
                                imageUrl:
                                    'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b3/Jardin_d%27essai_du_Hamma_-_Alger.jpg/800px-Jardin_d%27essai_du_Hamma_-_Alger.jpg',
                              ),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Expanded(
                            flex: 2,
                             child: FadeInSlide(
                              delay: const Duration(milliseconds: 800),
                              direction: FadeInSlideDirection.btt,
                              child: BentoTile(
                                overlayGradient: const LinearGradient(
                                  colors: AppColors.goldenSaharaGradient,
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                padding: EdgeInsets.all(16.w),
                                child: Align(
                                  alignment: Alignment.bottomLeft,
                                  child:
                                      Text('Ready?', style: AppTextStyle.getStyle(24, FontWeight.w900, Colors.white)),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 48.h),
               FadeInSlide(
                delay: const Duration(milliseconds: 900),
                direction: FadeInSlideDirection.btt,
                child: GestureDetector(
                  onTap: () => GoRouter.of(context).pushReplacement(AppRouter.loginScreen),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 48.w, vertical: 20.h),
                    decoration: BoxDecoration(
                      color: AppColors.onSurface,
                      borderRadius: BorderRadius.circular(9999),
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.onSurface.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))
                      ],
                    ),
                    child: Text('Enter the Oasis', style: AppTextStyle.getStyle(18, FontWeight.w800, Colors.white)),
                  ),
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
