import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// A feature list item with checkmark icon
class FeatureListItem extends StatelessWidget {
  final String text;
  final Color? iconColor;
  final double iconSize;

  const FeatureListItem({
    super.key,
    required this.text,
    this.iconColor,
    this.iconSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? AppColors.success;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: iconSize,
            height: iconSize,
            decoration: BoxDecoration(
              color: color.withAlpha(26),
              borderRadius: BorderRadius.circular(iconSize / 2),
            ),
            child: Icon(Icons.check, size: iconSize * 0.7, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: AppTextStyles.bodyMedium)),
        ],
      ),
    );
  }
}
