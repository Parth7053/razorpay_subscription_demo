import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/app_widgets.dart';
import '../controller/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  // Logo
                  const Center(child: AppLogo(size: 80)),

                  const SizedBox(height: 40),

                  // Welcome Text
                  const Text(
                    AppStrings.welcomeBack,
                    style: AppTextStyles.headingLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    AppStrings.signInToContinue,
                    style: AppTextStyles.bodyLarge,
                  ),

                  const SizedBox(height: 40),

                  // Email Field
                  AppTextField(
                    label: AppStrings.emailAddress,
                    hint: AppStrings.enterEmail,
                    controller: controller.emailController,
                    validator: controller.validateEmail,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: AppColors.greyText,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Password Field
                  AppTextField(
                    label: AppStrings.password,
                    hint: AppStrings.enterPassword,
                    controller: controller.passwordController,
                    validator: controller.validatePassword,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: AppColors.greyText,
                    ),
                    onSubmitted: (_) => controller.login(),
                  ),

                  const SizedBox(height: 16),

                  // Remember Me & Forgot Password Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Remember Me Checkbox
                      Obx(
                        () => Row(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: Checkbox(
                                value: controller.rememberMe.value,
                                onChanged: (value) {
                                  controller.rememberMe.value = value ?? false;
                                },
                                activeColor: AppColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              AppStrings.rememberMe,
                              style: AppTextStyles.bodyMedium,
                            ),
                          ],
                        ),
                      ),

                      // Forgot Password
                      TextLinkButton(
                        text: AppStrings.forgotPassword,
                        onPressed: controller.goToForgotPassword,
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Login Button
                  Obx(
                    () => PrimaryButton(
                      text: AppStrings.signIn,
                      onPressed: controller.login,
                      isLoading: controller.isLoading.value,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Or Divider
                  const OrDivider(),

                  const SizedBox(height: 24),

                  // Social Login Buttons
                  SecondaryButton(
                    text: AppStrings.continueWithGoogle,
                    onPressed: () {
                      AppSnackbar.showComingSoon(
                        feature: AppStrings.googleSignIn,
                      );
                    },
                  ),

                  const SizedBox(height: 40),

                  // Sign Up Link
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          AppStrings.dontHaveAccount,
                          style: AppTextStyles.bodyMedium,
                        ),
                        TextLinkButton(
                          text: AppStrings.signUp,
                          onPressed: controller.goToSignUp,
                          fontSize: 14,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
