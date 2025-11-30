import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/app_widgets.dart';
import '../controller/forgot_password_controller.dart';

class ForgotPasswordPage extends GetView<ForgotPasswordController> {
  const ForgotPasswordPage({super.key});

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
                    onPressed: controller.goBack,
                    icon: const Icon(Icons.arrow_back_ios),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),

                  const SizedBox(height: 40),

                  // Icon
                  Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(26),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.lock_reset,
                        size: 50,
                        color: AppColors.primary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Title
                  const Center(
                    child: Text(
                      AppStrings.forgotPasswordTitle,
                      style: AppTextStyles.headingLarge,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      AppStrings.forgotPasswordDescription,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyLarge.copyWith(height: 1.5),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Email Field
                  Obx(
                    () => controller.emailSent.value
                        ? _buildSuccessMessage()
                        : Column(
                            children: [
                              AppTextField(
                                label: AppStrings.emailAddress,
                                hint: AppStrings.enterRegisteredEmail,
                                controller: controller.emailController,
                                validator: controller.validateEmail,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.done,
                                prefixIcon: const Icon(
                                  Icons.email_outlined,
                                  color: AppColors.greyText,
                                ),
                                onSubmitted: (_) => controller.sendResetEmail(),
                              ),
                              const SizedBox(height: 32),
                              Obx(
                                () => PrimaryButton(
                                  text: AppStrings.sendResetLink,
                                  onPressed: controller.sendResetEmail,
                                  isLoading: controller.isLoading.value,
                                ),
                              ),
                            ],
                          ),
                  ),

                  const SizedBox(height: 32),

                  // Back to Login
                  Center(
                    child: TextLinkButton(
                      text: AppStrings.backToSignIn,
                      onPressed: controller.goBack,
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

  Widget _buildSuccessMessage() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.success.withAlpha(26),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.success.withAlpha(51)),
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: AppColors.white, size: 32),
          ),
          const SizedBox(height: 16),
          const Text(AppStrings.emailSent, style: AppTextStyles.headingSmall),
          const SizedBox(height: 8),
          Text(
            AppStrings.emailSentDescription,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}
