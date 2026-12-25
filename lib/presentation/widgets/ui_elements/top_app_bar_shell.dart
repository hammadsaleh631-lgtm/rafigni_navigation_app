import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';

class TopAppBarShell extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onMenuPressed;
  final VoidCallback? onProfilePressed;
  final String? profileImageUrl;

  const TopAppBarShell({
    super.key,
    this.onMenuPressed,
    this.onProfilePressed,
    this.profileImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: preferredSize.height + MediaQuery.of(context).padding.top,
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top,
            left: 24.w,
            right: 24.w,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.7),
            border: Border(bottom: BorderSide(color: AppColors.goldenSaharaGradient[0].withOpacity(0.1))),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFF4A261).withOpacity(0.1),
                blurRadius: 8,
              )
            ]
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: onMenuPressed ?? () {},
                    icon: Icon(Icons.menu, color: AppColors.onSurfaceVariant),
                  ),
                  SizedBox(width: 8.w),
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: AppColors.goldenSaharaGradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                    child: Text(
                      'Rafigni',
                      style: AppTextStyle.getStyle(24, FontWeight.w900, Colors.white)
                          .copyWith(letterSpacing: -1),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  if (onProfilePressed != null) {
                    onProfilePressed!();
                  }
                },
                child: Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primaryContainer, width: 2),
                    image: profileImageUrl != null
                        ? DecorationImage(image: NetworkImage(profileImageUrl!), fit: BoxFit.cover)
                        : null,
                  ),
                  child: profileImageUrl == null ? Icon(Icons.person, color: AppColors.outline) : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80.0);
}
