import 'package:flutter/material.dart';

class AppColors {
  static bool isDarkMode = false;

  // --- Kinetic Oasis Palette ---
  static const Color primary = Color(0xFFffab69); // Color(0xFF8a4b11);
  static const Color primaryContainer = Color(0xFFffab69);
  static const Color onPrimaryContainer = Color(0xFF5d2e00);

  static const Color secondary = Color(0xFF29664c);
  static const Color secondaryContainer = Color(0xFFb1f0ce);
  static const Color onSecondaryContainer = Color(0xFF1d5c42);

  static const Color tertiary = Color(0xFF00675f);
  static const Color tertiaryContainer = Color(0xFF77feee);
  static const Color onTertiaryContainer = Color(0xFF006058);

  static const Color surface = Color(0xFFf7f6f5);
  static const Color onSurface = Color(0xFF2e2f2f);
  static const Color surfaceVariant = Color(0xFFdcdddc);
  static const Color onSurfaceVariant = Color(0xFF5b5c5b);

  static const Color surfaceContainerLowest = Color(0xFFffffff);
  static const Color surfaceContainerLow = Color(0xFFf1f1f0);
  static const Color surfaceContainer = Color(0xFFe8e8e7);
  static const Color surfaceContainerHigh = Color(0xFFe2e2e1);
  static const Color surfaceContainerHighest = Color(0xFFdcdddc);

  static const Color outline = Color(0xFF767776);
  static const Color outlineVariant = Color(0xFFadadac);
  static const Color error = Color(0xFFb02500);

  // --- Gradients ---
  static const List<Color> goldenSaharaGradient = [
    Color(0xFFF4A261),
    Color(0xFFFFD166),
  ];

  static const List<Color> mediterraneanBlueGradient = [
    Color(0xFF2EC4B6),
    Color(0xFF3A86FF),
  ];

  // --- Ambient Shadows ---
  static BoxShadow get ambientShadowPrimary => BoxShadow(
    color: primary.withOpacity(0.08),
    blurRadius: 40,
    offset: const Offset(0, 10),
  );

  static BoxShadow get ambientShadowSecondary => BoxShadow(
    color: secondary.withOpacity(0.08),
    blurRadius: 40,
    offset: const Offset(0, 10),
  );

  // --- Ghost Border Logic ---
  static Border ghostBorder({bool isFocus = false}) {
    if (isFocus) {
      return Border.all(
        color: const Color(0xFF3A86FF).withOpacity(0.2),
        width: 1.5,
      );
    }
    return Border.all(color: outlineVariant.withOpacity(0.15), width: 1.5);
  }

  // --- Legacy Mappings (Compatibility) ---
  static Color get active => onSurface;
  static Color get subActive => onSurfaceVariant;

  static Color get onPrimary => Colors.white;
  static Color get nigative =>
      Colors.white; // Used on primary buttons typically

  static Color get warning => error;
  static Color get success => tertiary;
  static Color get info => secondary;

  static List<Color> get primaryGradient => goldenSaharaGradient;
  static List<Color> get accentGradient => mediterraneanBlueGradient;

  static Color get lowStock => const Color(0xFFF59E0B);
  static Color get inStock => tertiary;
  static Color get scaffoldBg => surface;
  static Color get cardBg => surfaceContainerLowest;

  static Color get teal => tertiary;
  static Color get orange => const Color(0xFFF4A261);
  static Color get purple => mediterraneanBlueGradient.last;
  static Color get indigo => mediterraneanBlueGradient.first;

  static Color get bodyText => onSurfaceVariant;
  static Color get subtitleText => outline;
  static Color get divider => surfaceContainerHighest;
  static Color get hintText => outline;

  static Color glassBorder(Brightness brightness) => ghostBorder().top.color;
}
