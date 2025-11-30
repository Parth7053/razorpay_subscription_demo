import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/services/supabase_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/action_card.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/plan_card_horizontal.dart';
import '../controller/home_controller.dart';
import 'widgets/subscription_card.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  static const _planColors = [
    AppColors.primary,
    AppColors.accent,
    AppColors.success,
    AppColors.error,
  ];

  @override
  Widget build(BuildContext context) {
    final supabaseService = Get.find<SupabaseService>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        backgroundColor: AppColors.background,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: AppColors.greyText),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.fetchPlans,
        color: AppColors.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section or Subscription Details
              Obx(
                () =>
                    controller.currentUser.value?.hasActiveSubscription == true
                    ? Obx(
                        () => SubscriptionCard(
                          user: controller.currentUser.value!,
                          plan: controller.currentPlan.value,
                          isCancelling: controller.isCancelling.value,
                          onManagePressed: _showCancelDialog,
                        ),
                      )
                    : _buildWelcomeSection(supabaseService),
              ),

              const SizedBox(height: 32),

              // Quick Actions
              const SectionHeader(title: AppStrings.quickActions),
              const SizedBox(height: 16),
              _buildActionCards(),

              const SizedBox(height: 32),

              // Plans Section
              SectionHeader(
                title: AppStrings.availablePlans,
                actionText: AppStrings.viewAll,
                onActionTap: controller.navigateToSubscriptions,
              ),
              const SizedBox(height: 16),
              _buildPlansSection(),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(SupabaseService supabaseService) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(51),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.white.withAlpha(51),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.person,
                  color: AppColors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.welcomeBackComma,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.white70,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      supabaseService.user?.email ?? AppStrings.user,
                      style: AppTextStyles.titleMedium.copyWith(
                        color: AppColors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            AppStrings.manageSubscriptions,
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white70),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(AppStrings.cancelSubscription),
        content: const Text(AppStrings.cancelSubscriptionConfirmation),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              AppStrings.keepSubscription,
              style: AppTextStyles.bodyMedium,
            ),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.cancelSubscription();
            },
            child: Text(AppStrings.cancel, style: AppTextStyles.error),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCards() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ActionCard(
                icon: Icons.subscriptions_outlined,
                title: AppStrings.subscriptions,
                subtitle: AppStrings.viewPlans,
                color: AppColors.primary,
                onTap: controller.navigateToSubscriptions,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ActionCard(
                icon: Icons.history,
                title: AppStrings.history,
                subtitle: AppStrings.payments,
                color: AppColors.accent,
                onTap: () => AppSnackbar.showComingSoon(
                  feature: AppStrings.paymentHistory,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ActionCard(
                icon: Icons.account_circle_outlined,
                title: AppStrings.profile,
                subtitle: AppStrings.settings,
                color: AppColors.success,
                onTap: () => AppSnackbar.showComingSoon(
                  feature: AppStrings.profileSettings,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ActionCard(
                icon: Icons.support_agent,
                title: AppStrings.support,
                subtitle: AppStrings.getHelp,
                color: AppColors.error,
                onTap: () =>
                    AppSnackbar.showComingSoon(feature: AppStrings.support),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPlansSection() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(32.0),
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        );
      }

      if (controller.errorMessage.isNotEmpty) {
        return ErrorStateWidget(
          message: controller.errorMessage.value,
          onRetry: controller.fetchPlans,
        );
      }

      if (controller.plans.isEmpty) {
        return const EmptyStateWidget(
          message: AppStrings.noPlansAvailable,
          icon: Icons.inbox_outlined,
        );
      }

      return SizedBox(
        height: 180,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.plans.length,
          itemBuilder: (context, index) {
            final plan = controller.plans[index];
            final color = _planColors[index % _planColors.length];
            return PlanCardHorizontal(
              plan: plan,
              color: color,
              onTap: controller.navigateToSubscriptions,
              isLast: index == controller.plans.length - 1,
            );
          },
        ),
      );
    });
  }

  void _showLogoutDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(AppStrings.logout),
        content: const Text(AppStrings.logoutConfirmation),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(AppStrings.cancel, style: AppTextStyles.bodyMedium),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.logout();
            },
            child: Text(AppStrings.logout, style: AppTextStyles.error),
          ),
        ],
      ),
    );
  }
}
