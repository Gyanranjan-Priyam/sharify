import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_sizes.dart';

/// Custom progress bar widget
class ProgressBar extends StatelessWidget {
  final double progress; // 0.0 to 100.0
  final double height;
  final Color? color;
  final Color? backgroundColor;
  final String? label;

  const ProgressBar({
    super.key,
    required this.progress,
    this.height = AppSizes.progressBarHeight,
    this.color,
    this.backgroundColor,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final progressColor = color ?? AppColors.transferActive;
    final bgColor = backgroundColor ?? AppColors.surfaceVariant;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: AppSizes.spaceS),
        ],
        Stack(
          children: [
            Container(
              height: height,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(height / 2),
              ),
            ),
            FractionallySizedBox(
              widthFactor: (progress / 100).clamp(0.0, 1.0),
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  color: progressColor,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
