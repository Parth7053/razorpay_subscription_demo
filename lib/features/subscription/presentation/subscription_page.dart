import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../home/data/model/plan_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/loading_widget.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/feature_list_item.dart';
import '../../../shared/widgets/error_state_widget.dart';
import '../../../shared/widgets/empty_state_widget.dart';
import '../controller/subscription_controller.dart';

class SubscriptionPage extends GetView<SubscriptionController> {
  const SubscriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.subscriptionPlans),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget(message: AppStrings.loadingPlans);
        }

        if (controller.errorMessage.isNotEmpty) {
          return ErrorStateWidget(
            message: controller.errorMessage.value,
            onRetry: controller.loadPlans,
          );
        }

        if (controller.plans.isEmpty) {
          return const EmptyStateWidget(
            message: AppStrings.noPlansAvailable,
            icon: Icons.card_membership_outlined,
          );
        }

        return RefreshIndicator(
          onRefresh: controller.loadPlans,
          color: AppColors.primary,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.plans.length,
            itemBuilder: (context, index) {
              final plan = controller.plans[index];
              return _buildPlanCard(context, plan, index);
            },
          ),
        );
      }),
    );
  }

  Widget _buildPlanCard(BuildContext context, PlanModel plan, int index) {
    // Highlight the middle plan as popular
    final isPopular = index == 1 && controller.plans.length > 1;

    return Obx(() {
      final isCurrentPlan = controller.isCurrentPlan(plan.id);

      return AppCard(
        margin: const EdgeInsets.only(bottom: 16),
        borderColor: isCurrentPlan
            ? AppColors.success
            : (isPopular ? AppColors.primary : null),
        child: Column(
          children: [
            if (isCurrentPlan)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(14),
                    topRight: Radius.circular(14),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: AppColors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      AppStrings.currentPlan,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.badgeLarge.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              )
            else if (isPopular)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(14),
                    topRight: Radius.circular(14),
                  ),
                ),
                child: Text(
                  AppStrings.mostPopular,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.badgeLarge.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(plan.name, style: AppTextStyles.headingSmall),
                            const SizedBox(height: 4),
                            Text(
                              plan.description ?? AppStrings.subscriptionPlan,
                              style: AppTextStyles.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            plan.formattedPrice,
                            style: AppTextStyles.priceLarge(
                              isCurrentPlan
                                  ? AppColors.success
                                  : AppColors.primary,
                            ),
                          ),
                          Text(
                            '/${plan.periodText}',
                            style: AppTextStyles.bodyMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (plan.features.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    const Divider(color: AppColors.dividerLight),
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.featuresIncluded,
                      style: AppTextStyles.labelLarge,
                    ),
                    const SizedBox(height: 12),
                    ...plan.features.map(
                      (feature) => FeatureListItem(text: feature),
                    ),
                  ],
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: isCurrentPlan
                        ? _buildCurrentPlanButton()
                        : _buildSubscribeButton(plan),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildCurrentPlanButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.success.withAlpha(26),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.success),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, color: AppColors.success, size: 20),
          const SizedBox(width: 8),
          Text(
            AppStrings.activePlan,
            style: AppTextStyles.buttonPrimary.copyWith(
              color: AppColors.success,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscribeButton(PlanModel plan) {
    return Obx(
      () => PrimaryButton(
        text: AppStrings.subscribeNow,
        onPressed: controller.isSubscribing.value
            ? null
            : () => controller.subscribeToPlan(plan),
        isLoading: controller.isSubscribing.value,
      ),
    );
  }
}
