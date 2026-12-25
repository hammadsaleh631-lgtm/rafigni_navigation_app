import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_button.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';

class OnboardingSlideView extends StatelessWidget {
  final String step;
  final String title1;
  final String title2;
  final Color title2Color;
  final String description;
  final String buttonText;
  final List<Color> gradient;
  final String imageUrl;
  final VoidCallback onNext;
  final bool isImageRight;

  const OnboardingSlideView({
    super.key,
    required this.step,
    required this.title1,
    required this.title2,
    required this.title2Color,
    required this.description,
    required this.buttonText,
    required this.gradient,
    required this.imageUrl,
    required this.onNext,
    this.isImageRight = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FadeInSlide(
          delay: const Duration(milliseconds: 100),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            margin: EdgeInsets.only(bottom: 24.h),
            decoration: BoxDecoration(
              color: title2Color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Text(
              step.toUpperCase(),
              style: AppTextStyle.getStyle(10, FontWeight.w800, title2Color).copyWith(letterSpacing: 2),
            ),
          ),
        ),
        FadeInSlide(
          delay: const Duration(milliseconds: 200),
          child: Text(
            title1,
            style: AppTextStyle.getStyle(48, FontWeight.w900, AppColors.onSurface).copyWith(height: 1.1),
          ),
        ),
        FadeInSlide(
          delay: const Duration(milliseconds: 300),
          child: Text(
            title2,
            style: AppTextStyle.getStyle(48, FontWeight.w900, title2Color).copyWith(height: 1.1),
          ),
        ),
        SizedBox(height: 32.h),
        FadeInSlide(
          delay: const Duration(milliseconds: 400),
          child: Text(
            description,
            style: AppTextStyle.getStyle(16, FontWeight.w500, AppColors.onSurfaceVariant).copyWith(height: 1.5),
          ),
        ),
        SizedBox(height: 40.h),
        FadeInSlide(
          delay: const Duration(milliseconds: 500),
          child: CustomButton(
            label: buttonText,
            icon: Icons.arrow_downward,
            onPressed: onNext,
            type: CustomButtonType.primary,
            gradientStyle: gradient == AppColors.goldenSaharaGradient
                ? CustomButtonGradient.goldenSahara
                : CustomButtonGradient.mediterraneanBlue,
            expanded: false,
          ),
        ),
      ],
    );

    Widget imageContent = FadeInSlide(
      delay: const Duration(milliseconds: 300),
      direction: isImageRight ? FadeInSlideDirection.rtl : FadeInSlideDirection.ltr,
      child: Container(
        height: 350.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.r),
          boxShadow: [
            BoxShadow(
              color: title2Color.withOpacity(0.2),
              blurRadius: 40,
              offset: const Offset(0, 10),
            )
          ],
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
            onError: (_, __) {},
          ),
        ),
      ),
    );

    return Container(
      color: isImageRight ? AppColors.surface : AppColors.surfaceContainerLow,
      width: double.infinity,
      height: double.infinity,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(32.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: isImageRight
                ? [textContent, SizedBox(height: 32.h), imageContent]
                : [imageContent, SizedBox(height: 48.h), textContent],
          ),
        ),
      ),
    );
  }
}
