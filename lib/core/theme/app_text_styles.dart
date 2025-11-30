import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Centralized text styles for the app
class AppTextStyles {
  AppTextStyles._();

  // ==================== HEADINGS ====================

  /// Large heading - 28px bold dark
  static const TextStyle headingLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  /// Medium heading - 24px bold dark
  static const TextStyle headingMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  /// Small heading - 20px bold dark
  static const TextStyle headingSmall = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  // ==================== TITLES ====================

  /// Title large - 22px bold white (for cards)
  static const TextStyle titleLargeWhite = TextStyle(
    color: AppColors.white,
    fontSize: 22,
    fontWeight: FontWeight.bold,
    letterSpacing: 0.5,
  );

  /// Title medium - 18px bold dark
  static const TextStyle titleMedium = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  /// Title small - 16px bold dark
  static const TextStyle titleSmall = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  // ==================== BODY TEXT ====================

  /// Body large - 16px regular grey
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    color: AppColors.greyText,
  );

  /// Body medium - 14px regular dark
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    color: AppColors.darkText,
  );

  /// Body small - 12px regular grey
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    color: AppColors.greyText,
  );

  // ==================== LABELS ====================

  /// Label large - 14px medium dark
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.darkText,
  );

  /// Label medium - 12px medium grey
  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.greyText,
  );

  /// Label small - 14px regular grey
  static const TextStyle labelSmall = TextStyle(
    fontSize: 14,
    color: AppColors.greyText,
  );

  // ==================== BUTTON TEXT ====================

  /// Button primary - 16px semibold white
  static const TextStyle buttonPrimary = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    letterSpacing: 0.5,
  );

  /// Button secondary - 16px semibold primary
  static const TextStyle buttonSecondary = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    letterSpacing: 0.5,
  );

  /// Button text - 16px medium dark
  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.darkText,
  );

  // ==================== LINK TEXT ====================

  /// Link text - 14px primary with underline
  static const TextStyle link = TextStyle(
    fontSize: 14,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
  );

  /// Link text bold - 14px semibold primary
  static const TextStyle linkBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  // ==================== CARD STYLES (WHITE TEXT) ====================

  /// Card title - 22px bold white
  static const TextStyle cardTitle = TextStyle(
    color: AppColors.white,
    fontSize: 22,
    fontWeight: FontWeight.bold,
    letterSpacing: 0.5,
  );

  /// Card subtitle - 12px semibold (for status badges)
  static TextStyle cardSubtitle(Color color) => TextStyle(
    color: color,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 1,
  );

  /// Card price - 18px bold white
  static const TextStyle cardPrice = TextStyle(
    color: AppColors.white,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  /// Card price period - 11px white60
  static const TextStyle cardPricePeriod = TextStyle(
    color: AppColors.white60,
    fontSize: 11,
  );

  /// Card label - 11px medium white50
  static const TextStyle cardLabel = TextStyle(
    color: AppColors.white50,
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );

  /// Card value - 13px semibold white
  static const TextStyle cardValue = TextStyle(
    color: AppColors.white,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  // ==================== INPUT STYLES ====================

  /// Input label - 14px medium dark
  static const TextStyle inputLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.darkText,
  );

  /// Input text - 16px regular dark
  static const TextStyle inputText = TextStyle(
    fontSize: 16,
    color: AppColors.darkText,
  );

  /// Input hint - 16px regular grey
  static const TextStyle inputHint = TextStyle(
    color: AppColors.greyText,
    fontSize: 16,
  );

  // ==================== ERROR STYLES ====================

  /// Error text - 14px error color
  static const TextStyle error = TextStyle(
    fontSize: 14,
    color: AppColors.error,
  );

  /// Error small - 12px error color
  static const TextStyle errorSmall = TextStyle(
    fontSize: 12,
    color: AppColors.error,
  );

  // ==================== BADGE STYLES ====================

  /// Badge text - 10px bold white
  static const TextStyle badge = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  /// Badge large - 12px bold
  static const TextStyle badgeLarge = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );

  // ==================== PRICE STYLES ====================

  /// Price large - 24px bold
  static TextStyle priceLarge(Color color) =>
      TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color);

  /// Price medium - 18px bold
  static TextStyle priceMedium(Color color) =>
      TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color);

  /// Price period - 10px grey
  static const TextStyle pricePeriod = TextStyle(
    fontSize: 10,
    color: AppColors.greyText,
  );

  // ==================== HELPER METHODS ====================

  /// Copy with custom color
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  /// Copy with custom size
  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }

  /// Copy with custom weight
  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }
}
