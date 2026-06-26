import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class ComingSoonWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;

  const ComingSoonWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.icon = Icons.schedule,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sectionGap),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: AppColors.textGrey),
            ),
            const SizedBox(height: AppSpacing.gapLarge),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.credGptHeading,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.gapMedium),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: AppTextStyles.credGptSubtitle.copyWith(
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
