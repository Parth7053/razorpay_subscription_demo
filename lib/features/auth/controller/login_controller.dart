import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/validators.dart';
import '../data/repo/auth_repository.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepositoryImpl();

  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool rememberMe = true.obs;
  final RxString emailError = ''.obs;
  final RxString passwordError = ''.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  /// Validate email
  String? validateEmail(String? value) => Validators.validateEmail(value);

  /// Validate password
  String? validatePassword(String? value) => Validators.validatePassword(value);

  /// Login with email and password
  Future<void> login() async {
    // Clear previous errors
    emailError.value = '';
    passwordError.value = '';

    // Validate form
    if (!formKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;

    try {
      final result = await _authRepository.signIn(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      if (result.success) {
        AppSnackbar.showSuccess(message: result.message);
        Get.offAllNamed(AppRoutes.home);
      } else {
        AppSnackbar.showError(message: result.message);
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// Navigate to sign up
  void goToSignUp() {
    Get.toNamed(AppRoutes.signUp);
  }

  /// Navigate to forgot password
  void goToForgotPassword() {
    Get.toNamed(AppRoutes.forgotPassword);
  }
}
