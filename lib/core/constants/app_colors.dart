import 'package:flutter/material.dart';

class AppColors {
  // Existing Primary colors
  static const Color primaryColor = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFF5F5F5);

  // Existing Status colors
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningOrange = Color(0xFFFF9800);
  static const Color errorRed = Color(0xFFF44336);

  // Existing Text colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);

  // New Dashboard Colors (from Figma)
  static const Color textLabel = Color(0xFF302C2C);
  static const Color textDark = Color(0xFF333333);
  static const Color textGrey = Color(0xFF9D9D9D);
  static const Color dangerRed = Color(0xFFD70015);
  static const Color primaryBlue = Color(0xFF1F68B8);

  // Borders and Surfaces
  static const Color borderLight = Color(0xFFEEEEEE);
  static const Color surfaceCard = Color(0xFFF7F7F7);

  // Notification colors
  static const Color notificationPink = Color(0xFFF5597D);
  static const Color notificationBrown = Color(0xFF8B4513);

  // Phone mockup
  static const Color phoneBackground = Color(0xFFBDC9E7);

  // Gradient colors for invite section
  static const Color gradientBlue = Color(0xFF6052A);
  static const Color gradientPurple = Color(0xFF7F92DB);

  // Security section
  static const Color securityBackground = Color(0xFF000000);
  static const Color securityText = Color(0xFFD8D8D8);

  // Navigation
  static const Color navInactive = Color(0xFFCCCCCC);

  // Alpha variations for transparency
  static Color blackAlpha32 = Colors.black.withValues(alpha: 0.32);
  static Color blackAlpha8 = Colors.black.withValues(alpha: 0.08);
}
