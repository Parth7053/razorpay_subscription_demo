import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/data/model/user_model.dart';
import '../../data/model/plan_model.dart';

class SubscriptionCard extends StatelessWidget {
  final UserModel user;
  final PlanModel? plan;
  final bool isCancelling;
  final VoidCallback onManagePressed;

  const SubscriptionCard({
    super.key,
    required this.user,
    this.plan,
    this.isCancelling = false,
    required this.onManagePressed,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          // Main Card
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: AppColors.subscriptionCardGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.subscriptionCardStart.withValues(alpha: 0.4),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Decorative circles
                Positioned(
                  top: -30,
                  right: -30,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.success.withValues(alpha: 0.1),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -40,
                  left: -40,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withValues(alpha: 0.08),
                    ),
                  ),
                ),
                // Content
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row
                      Row(
                        children: [
                          // Premium Icon with glow
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.success,
                                  AppColors.success.withValues(alpha: 0.7),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.success.withValues(
                                    alpha: 0.4,
                                  ),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.workspace_premium,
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
                                  plan?.name ?? AppStrings.premiumPlan,
                                  style: AppTextStyles.cardTitle,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: AppColors.success,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      user.subscriptionStatus.toUpperCase(),
                                      style: AppTextStyles.cardSubtitle(
                                        AppColors.success.withValues(
                                          alpha: 0.9,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // Price Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.white10,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.white10),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  plan?.formattedPrice ?? '-',
                                  style: AppTextStyles.cardPrice,
                                ),
                                Text(
                                  '/${plan?.periodText ?? 'mo'}',
                                  style: AppTextStyles.cardPricePeriod,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Stats Row
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.white05,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.white08),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _StatItem(
                                icon: Icons.play_arrow_rounded,
                                label: AppStrings.started,
                                value: user.subscriptionStart != null
                                    ? dateFormat.format(user.subscriptionStart!)
                                    : '-',
                              ),
                            ),
                            Container(
                              height: 40,
                              width: 1,
                              color: AppColors.white10,
                            ),
                            Expanded(
                              child: _StatItem(
                                icon: Icons.refresh_rounded,
                                label: AppStrings.renews,
                                value: user.subscriptionEnd != null
                                    ? dateFormat.format(user.subscriptionEnd!)
                                    : '-',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Manage Button
                      SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          onPressed: isCancelling ? null : onManagePressed,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.white60,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: const BorderSide(color: AppColors.white15),
                            ),
                          ),
                          child: isCancelling
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.white54,
                                  ),
                                )
                              : Text(
                                  AppStrings.manageSubscription,
                                  style: AppTextStyles.buttonText.copyWith(
                                    color: AppColors.white70,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.success.withValues(alpha: 0.8), size: 20),
        const SizedBox(height: 6),
        Text(label, style: AppTextStyles.cardLabel),
        const SizedBox(height: 2),
        Text(value, style: AppTextStyles.cardValue),
      ],
    );
  }
}
