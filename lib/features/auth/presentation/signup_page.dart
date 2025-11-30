import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/app_widgets.dart';
import '../controller/signup_controller.dart';

class SignUpPage extends GetView<SignUpController> {
  const SignUpPage({super.key});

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
                  const SizedBox(height: 20),

                  // Back Button
                  IconButton(
                    onPressed: controller.goToLogin,
                    icon: const Icon(Icons.arrow_back_ios),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),

                  const SizedBox(height: 20),

                  // Logo
                  const Center(child: AppLogo(size: 64, showText: false)),

                  const SizedBox(height: 24),

                  // Title
                  const Text(
                    AppStrings.createAccount,
                    style: AppTextStyles.headingLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    AppStrings.signUpToGetStarted,
                    style: AppTextStyles.bodyLarge,
                  ),

                  const SizedBox(height: 32),

                  // Name Field
                  AppTextField(
                    label: AppStrings.fullName,
                    hint: AppStrings.enterFullName,
                    controller: controller.nameController,
                    validator: controller.validateName,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    prefixIcon: const Icon(
                      Icons.person_outline,
                      color: AppColors.greyText,
                    ),
                  ),

                  const SizedBox(height: 20),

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
                    hint: AppStrings.createPassword,
                    controller: controller.passwordController,
                    validator: controller.validatePassword,
                    obscureText: true,
                    textInputAction: TextInputAction.next,
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: AppColors.greyText,
                    ),
                  ),

                  const SizedBox(height: 8),
                  const Text(
                    AppStrings.passwordHint,
                    style: AppTextStyles.bodySmall,
                  ),

                  const SizedBox(height: 20),

                  // Confirm Password Field
                  AppTextField(
                    label: AppStrings.confirmPassword,
                    hint: AppStrings.confirmYourPassword,
                    controller: controller.confirmPasswordController,
                    validator: controller.validateConfirmPassword,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: AppColors.greyText,
                    ),
                    onSubmitted: (_) => controller.signUp(),
                  ),

                  const SizedBox(height: 20),

                  // Terms & Conditions Checkbox
                  Obx(
                    () => Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 24,
                          width: 24,
                          child: Checkbox(
                            value: controller.agreeToTerms.value,
                            onChanged: (value) {
                              controller.agreeToTerms.value = value ?? false;
                            },
                            activeColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Wrap(
                            children: [
                              const Text(
                                AppStrings.iAgreeTo,
                                style: AppTextStyles.bodyMedium,
                              ),
                              GestureDetector(
                                onTap: () {
                                  // TODO: Show Terms of Service
                                },
                                child: const Text(
                                  AppStrings.termsOfService,
                                  style: AppTextStyles.linkBold,
                                ),
                              ),
                              const Text(
                                AppStrings.and,
                                style: AppTextStyles.bodyMedium,
                              ),
                              GestureDetector(
                                onTap: () {
                                  // TODO: Show Privacy Policy
                                },
                                child: const Text(
                                  AppStrings.privacyPolicy,
                                  style: AppTextStyles.linkBold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Sign Up Button
                  Obx(
                    () => PrimaryButton(
                      text: AppStrings.createAccount,
                      onPressed: controller.signUp,
                      isLoading: controller.isLoading.value,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Login Link
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          AppStrings.alreadyHaveAccount,
                          style: AppTextStyles.bodyMedium,
                        ),
                        TextLinkButton(
                          text: AppStrings.signIn,
                          onPressed: controller.goToLogin,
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
