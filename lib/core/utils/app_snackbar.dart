import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_strings.dart';
import '../theme/app_colors.dart';

/// Common snackbar utility for consistent messaging across the app
class AppSnackbar {
  AppSnackbar._();

  /// Show success snackbar
  static void showSuccess({
    required String message,
    String title = AppStrings.success,
    Duration duration = const Duration(seconds: 2),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.success,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: duration,
      icon: const Padding(
        padding: EdgeInsets.only(left: 12),
        child: Icon(
          Icons.check_circle_rounded,
          color: AppColors.white,
          size: 28,
        ),
      ),
      shouldIconPulse: false,
    );
  }

  /// Show error snackbar
  static void showError({
    required String message,
    String title = AppStrings.error,
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.error,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: duration,
      icon: const Padding(
        padding: EdgeInsets.only(left: 12),
        child: Icon(Icons.error_rounded, color: AppColors.white, size: 28),
      ),
      shouldIconPulse: false,
    );
  }

  /// Show warning snackbar
  static void showWarning({
    required String message,
    String title = AppStrings.warning,
    Duration duration = const Duration(seconds: 3),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.warning,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: duration,
      icon: const Padding(
        padding: EdgeInsets.only(left: 12),
        child: Icon(Icons.warning_rounded, color: AppColors.white, size: 28),
      ),
      shouldIconPulse: false,
    );
  }

  /// Show info snackbar
  static void showInfo({
    required String message,
    String title = AppStrings.info,
    Duration duration = const Duration(seconds: 2),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.accent,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: duration,
      icon: const Padding(
        padding: EdgeInsets.only(left: 12),
        child: Icon(Icons.info_rounded, color: AppColors.white, size: 28),
      ),
      shouldIconPulse: false,
    );
  }

  /// Show coming soon snackbar
  static void showComingSoon({String feature = AppStrings.thisFeature}) {
    Get.snackbar(
      AppStrings.comingSoon,
      '$feature ${AppStrings.willBeAvailableSoon}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.darkText,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
      icon: const Padding(
        padding: EdgeInsets.only(left: 12),
        child: Icon(
          Icons.access_time_rounded,
          color: AppColors.white,
          size: 28,
        ),
      ),
      shouldIconPulse: false,
    );
  }
}
