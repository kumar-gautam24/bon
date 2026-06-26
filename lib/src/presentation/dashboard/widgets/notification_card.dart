import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  final String avatarPath;
  final Color avatarColor;
  final String title;
  final String subtitle;
  final String time;
  final bool showCircleAvatar;

  const NotificationCard({
    super.key,
    required this.avatarPath,
    required this.avatarColor,
    required this.title,
    required this.subtitle,
    required this.time,
    this.showCircleAvatar = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.notificationCardPadding),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.notificationCardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildAvatar(),
          const SizedBox(width: AppSpacing.notificationContentGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.notificationTitle),
                const SizedBox(height: AppSpacing.notificationTextGap),
                Text(subtitle, style: AppTextStyles.notificationSubtitle),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(time, style: AppTextStyles.notificationTime),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    if (showCircleAvatar) {
      return Container(
        width: AppSpacing.notificationAvatarSize,
        height: AppSpacing.notificationAvatarSize,
        decoration: BoxDecoration(color: avatarColor, shape: BoxShape.circle),
        child: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Image.asset(
              avatarPath,
              width: AppSpacing.notificationAvatarSize * 0.6,
              height: AppSpacing.notificationAvatarSize * 0.6,
              fit: BoxFit.contain,
            ),
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(50),
      child: Image.asset(
        avatarPath,
        width: AppSpacing.notificationAvatarSize,
        height: AppSpacing.notificationAvatarSize,
        fit: BoxFit.contain,
      ),
    );
  }
}
