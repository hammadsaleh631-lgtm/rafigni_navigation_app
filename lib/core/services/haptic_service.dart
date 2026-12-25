import 'package:flutter/services.dart';

class HapticService {
  /// Subtle feedback for button taps and item selections
  static Future<void> light() async {
    await HapticFeedback.lightImpact();
  }

  /// Medium feedback for successful actions like booking or sending a message
  static Future<void> medium() async {
    await HapticFeedback.mediumImpact();
  }

  /// Strong feedback for important confirmations or warning states
  static Future<void> heavy() async {
    await HapticFeedback.heavyImpact();
  }

  /// Standard selection feedback
  static Future<void> selection() async {
    await HapticFeedback.selectionClick();
  }
}
