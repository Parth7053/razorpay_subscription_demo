import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/validators.dart';
import '../data/repo/auth_repository.dart';

class ForgotPasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepositoryImpl();

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final RxBool isLoading = false.obs;
  final RxBool emailSent = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  /// Validate email
  String? validateEmail(String? value) => Validators.validateEmail(value);

  /// Send password reset email
  Future<void> sendResetEmail() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;

    try {
      final result = await _authRepository.resetPassword(
        emailController.text.trim(),
      );

      if (result.success) {
        emailSent.value = true;
        AppSnackbar.showSuccess(message: result.message);
      } else {
        AppSnackbar.showError(message: result.message);
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// Go back to login
  void goBack() {
    Get.back();
  }
}
