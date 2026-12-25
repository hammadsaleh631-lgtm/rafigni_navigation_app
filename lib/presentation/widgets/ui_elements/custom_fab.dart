import 'package:flutter/material.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';

class CustomFAB extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final bool isSecondary;

  const CustomFAB({
    super.key,
    required this.onPressed,
    required this.icon,
    this.isSecondary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: isSecondary 
                ? AppColors.goldenSaharaGradient 
                : AppColors.mediterraneanBlueGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: (isSecondary ? const Color(0xFFF4A261) : const Color(0xFF3A86FF)).withOpacity(0.4),
              blurRadius: 24,
              offset: const Offset(0, 10),
            )
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }
}
