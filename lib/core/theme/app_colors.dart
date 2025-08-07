import 'package:flutter/material.dart';

class AppColors {
  // Light Theme Colors - Soft Blue and Purple
  static const Color primaryLight = Color(0xFF6B73FF);
  static const Color secondaryLight = Color(0xFF9C27B0);
  static const Color accentLight = Color(0xFF00BCD4);
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color surfaceLight = Colors.white;
  static const Color textPrimaryLight = Color(0xFF2D3748);
  static const Color textSecondaryLight = Color(0xFF718096);
  static const Color cardLight = Colors.white;
  static const Color borderLight = Color(0xFFE2E8F0);

  // Alternative Light Theme - Light Green, White, Gray
  static const Color primaryLightAlt = Color(0xFF4CAF50);
  static const Color secondaryLightAlt = Color(0xFF81C784);
  static const Color backgroundLightAlt = Color(0xFFF5F5F5);
  static const Color cardLightAlt = Colors.white;

  // Dark Theme Colors
  static const Color primaryDark = Color(0xFF8B5CF6);
  static const Color secondaryDark = Color(0xFFE91E63);
  static const Color accentDark = Color(0xFF00E5FF);
  static const Color backgroundDark = Color(0xFF1A202C);
  static const Color surfaceDark = Color(0xFF2D3748);
  static const Color textPrimaryDark = Color(0xFFF7FAFC);
  static const Color textSecondaryDark = Color(0xFFE2E8F0);
  static const Color cardDark = Color(0xFF2D3748);
  static const Color borderDark = Color(0xFF4A5568);

  // Common Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Auction Status Colors
  static const Color activeAuction = Color(0xFF10B981);
  static const Color endingSoon = Color(0xFFF59E0B);
  static const Color ended = Color(0xFF6B7280);

  // Gradient Colors
  static const LinearGradient primaryGradientLight = LinearGradient(
    colors: [primaryLight, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradientDark = LinearGradient(
    colors: [primaryDark, secondaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradientLight = LinearGradient(
    colors: [Colors.white, Color(0xFFF8F9FA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradientDark = LinearGradient(
    colors: [Color(0xFF2D3748), Color(0xFF4A5568)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}