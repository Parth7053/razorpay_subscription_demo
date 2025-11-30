import 'package:flutter/material.dart';

/// A container for icons with colored background
class IconBox extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double? iconSize;
  final double borderRadius;

  const IconBox({
    super.key,
    required this.icon,
    required this.color,
    this.size = 48,
    this.iconSize,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Icon(icon, color: color, size: iconSize ?? size * 0.5),
    );
  }
}
