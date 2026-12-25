import 'package:flutter/material.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/presentation/splash_screen/widgets/splash_hero_view.dart';
import 'package:rafigni_navigation_app/presentation/splash_screen/widgets/onboarding_slide_view.dart';
import 'package:rafigni_navigation_app/presentation/splash_screen/widgets/bento_grid_view.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 600),
      curve: Curves.fastOutSlowIn,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: PageView(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        physics: const ClampingScrollPhysics(), // Prevent bouncy overscroll on splash
        children: [
          SplashHeroView(onTabDown: _nextPage),
          OnboardingSlideView(
            step: '01',
            title1: 'Adventure',
            title2: 'Awaits.',
            title2Color: AppColors.primary,
            description: l10n.discoverTravel,
            buttonText: 'Next Journey',
            gradient: AppColors.goldenSaharaGradient,
            imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ca/Tadrart_Acacus%2C_Sahara.jpg/800px-Tadrart_Acacus%2C_Sahara.jpg',
            onNext: _nextPage,
            isImageRight: true,
          ),
          OnboardingSlideView(
            step: '02',
            title1: 'Coastline',
            title2: 'Elegance.',
            title2Color: AppColors.secondary,
            description: l10n.discoverTravel, // Fallback for now
            buttonText: 'Final Step',
            gradient: AppColors.mediterraneanBlueGradient,
            imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/14/Vue_sur_Sidi_Fredj_%2C_Alger.jpg/800px-Vue_sur_Sidi_Fredj_%2C_Alger.jpg',
            onNext: _nextPage,
            isImageRight: false,
          ),
          const BentoGridView(),
        ],
      ),
    );
  }
}
