import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6C63FF);
  static const Color accent = Color(0xFF5AB2FF);

  // Gradient Colors
  static const Color gradientStart = Color(0xFF6C63FF);
  static const Color gradientEnd = Color(0xFF5AB2FF);

  // Background Colors
  static const Color background = Color(0xFFFDFDFE);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Text Colors
  static const Color darkText = Color(0xFF1E1E2F);
  static const Color greyText = Color(0xFFA0AEC0);

  // Status Colors
  static const Color success = Color(0xFF22C55E);
  static const Color successDark = Color(0xFF16A34A);
  static const Color error = Color(0xFFEF4444);
  static const Color errorDark = Color(0xFFDC2626);
  static const Color warning = Color(0xFFF59E0B);

  // Common Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color white70 = Color(0xB3FFFFFF); // 70% opacity
  static const Color white60 = Color(0x99FFFFFF); // 60% opacity
  static const Color white54 = Color(0x8AFFFFFF); // 54% opacity
  static const Color white50 = Color(0x80FFFFFF); // 50% opacity
  static const Color white15 = Color(0x26FFFFFF); // 15% opacity
  static const Color white10 = Color(0x1AFFFFFF); // 10% opacity
  static const Color white08 = Color(0x14FFFFFF); // 8% opacity
  static const Color white05 = Color(0x0DFFFFFF); // 5% opacity

  // Gradient Background Colors
  static const Color gradientBgStart = Color(0xFFF8F9FF);
  static const Color gradientBgMiddle = Color(0xFFEEF4FF);
  static const Color gradientBgEnd = Color(0xFFF5F0FF);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF1E1E2F);
  static const Color darkCardBackground = Color(0xFF2D2D3F);
  static const Color lightText = Color(0xFFFDFDFE);

  // Subscription Card Colors
  static const Color subscriptionCardStart = Color(0xFF1A1A2E);
  static const Color subscriptionCardEnd = Color(0xFF16213E);

  // Subscription Card Gradient
  static const LinearGradient subscriptionCardGradient = LinearGradient(
    colors: [subscriptionCardStart, subscriptionCardEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Border Colors (with opacity baked in)
  static const Color borderLight = Color(
    0x4DA0AEC0,
  ); // greyText with ~30% opacity
  static const Color dividerLight = Color(
    0x33A0AEC0,
  ); // greyText with ~20% opacity

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradientVertical = LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [success, successDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient errorGradient = LinearGradient(
    colors: [error, errorDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientBgStart, gradientBgMiddle, gradientBgEnd],
  );
}
