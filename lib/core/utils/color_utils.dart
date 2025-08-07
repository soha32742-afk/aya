import 'package:flutter/material.dart';

/// Utility class for color operations
class ColorUtils {
  /// Creates a color with specified alpha value
  /// This replaces the deprecated withOpacity method
  static Color withAlpha(Color color, double alpha) {
    return color.withValues(alpha: alpha);
  }

  /// Creates a semi-transparent black color
  static Color blackWithAlpha(double alpha) {
    return Colors.black.withValues(alpha: alpha);
  }

  /// Creates a semi-transparent white color
  static Color whiteWithAlpha(double alpha) {
    return Colors.white.withValues(alpha: alpha);
  }

  /// Creates a semi-transparent grey color
  static Color greyWithAlpha(double alpha) {
    return Colors.grey.withValues(alpha: alpha);
  }

  /// Creates a semi-transparent red color
  static Color redWithAlpha(double alpha) {
    return Colors.red.withValues(alpha: alpha);
  }

  /// Creates a semi-transparent green color
  static Color greenWithAlpha(double alpha) {
    return Colors.green.withValues(alpha: alpha);
  }

  /// Creates a semi-transparent blue color
  static Color blueWithAlpha(double alpha) {
    return Colors.blue.withValues(alpha: alpha);
  }

  /// Common alpha values
  static const double alpha5 = 0.05;
  static const double alpha10 = 0.1;
  static const double alpha20 = 0.2;
  static const double alpha30 = 0.3;
  static const double alpha40 = 0.4;
  static const double alpha50 = 0.5;
  static const double alpha60 = 0.6;
  static const double alpha70 = 0.7;
  static const double alpha80 = 0.8;
  static const double alpha90 = 0.9;
}