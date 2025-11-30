import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/validators.dart';
import '../data/repo/auth_repository.dart';

class SignUpController extends GetxController {
  final AuthRepository _authRepository = AuthRepositoryImpl();

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool agreeToTerms = false.obs;

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  /// Validate name
  String? validateName(String? value) => Validators.validateName(value);

  /// Validate email
  String? validateEmail(String? value) => Validators.validateEmail(value);

  /// Validate password (strong validation for signup)
  String? validatePassword(String? value) =>
      Validators.validateStrongPassword(value);

  /// Validate confirm password
  String? validateConfirmPassword(String? value) =>
      Validators.validateConfirmPassword(value, passwordController.text);

  /// Sign up with email and password
  Future<void> signUp() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (!agreeToTerms.value) {
      AppSnackbar.showWarning(
        title: AppStrings.termsRequired,
        message: AppStrings.pleaseAgreeToTerms,
      );
      return;
    }

    isLoading.value = true;

    try {
      final result = await _authRepository.signUp(
        email: emailController.text.trim(),
        password: passwordController.text,
        name: nameController.text.trim(),
      );

      if (result.success) {
        AppSnackbar.showSuccess(
          message: result.message,
          duration: const Duration(seconds: 3),
        );
        Get.offAllNamed(AppRoutes.login);
      } else {
        AppSnackbar.showError(message: result.message);
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// Navigate to login
  void goToLogin() {
    Get.back();
  }
}
