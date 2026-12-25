import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';

class SplashHeroView extends StatefulWidget {
  final VoidCallback onTabDown;
  const SplashHeroView({super.key, required this.onTabDown});

  @override
  State<SplashHeroView> createState() => _SplashHeroViewState();
}

class _SplashHeroViewState extends State<SplashHeroView> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat(reverse: true);
    _bounceAnimation = Tween<double>(begin: 0, end: 15).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1A1A1A),
            Colors.black.withOpacity(0.8),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        image: const DecorationImage(
          image: AssetImage('assets/images/algiers_skyline.png'),
          fit: BoxFit.cover,
          opacity: 0.6,
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            // Center content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 120.w,
                    height: 120.w,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.3),
                          blurRadius: 50,
                          spreadRadius: 10,
                        )
                      ],
                    ),
                    child: Icon(Icons.explore, color: Colors.white, size: 60.sp),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'Rafigni',
                    style: AppTextStyle.getStyle(48, FontWeight.w900, Colors.white)
                        .copyWith(letterSpacing: -2, shadows: [
                      BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))
                    ]),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'DISCOVER ALGERIA',
                    style: AppTextStyle.getStyle(12, FontWeight.w800, Colors.white.withOpacity(0.8))
                        .copyWith(letterSpacing: 4),
                  ),
                ],
              ),
            ),
            // Bottom prompt
            Positioned(
              bottom: 40.h,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: widget.onTabDown,
                child: AnimatedBuilder(
                  animation: _bounceAnimation,
                  builder: (context, child) {
                    final l10n = AppLocalizations.of(context)!;
                    return Transform.translate(
                      offset: Offset(0, _bounceAnimation.value),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(l10n.scrollToStart,
                              style: AppTextStyle.getStyle(10, FontWeight.w800, Colors.white.withOpacity(0.6))),
                          Icon(Icons.keyboard_arrow_down, color: Colors.white.withOpacity(0.6)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
