import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_text_styles.dart';
import '../../features/home/data/model/plan_model.dart';
import 'app_card.dart';
import 'icon_box.dart';

/// Horizontal plan card for dashboard display
class PlanCardHorizontal extends StatelessWidget {
  final PlanModel plan;
  final Color color;
  final VoidCallback? onTap;
  final bool isLast;

  const PlanCardHorizontal({
    super.key,
    required this.plan,
    required this.color,
    this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      width: 160,
      margin: EdgeInsets.only(right: isLast ? 0 : 12),
      padding: const EdgeInsets.all(16),
      borderColor: color.withAlpha(51),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBox(
            icon: Icons.diamond_outlined,
            color: color,
            size: 40,
            borderRadius: 10,
          ),
          const SizedBox(height: 12),
          Text(
            plan.name,
            style: AppTextStyles.titleSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            plan.description ?? AppStrings.subscriptionPlan,
            style: AppTextStyles.labelSmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                plan.formattedPrice,
                style: AppTextStyles.priceMedium(color),
              ),
              Text('/${plan.periodText}', style: AppTextStyles.pricePeriod),
            ],
          ),
        ],
      ),
    );
  }
}
