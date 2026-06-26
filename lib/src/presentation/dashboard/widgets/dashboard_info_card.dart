import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashboardInfoCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String value;
  final bool showRedDot;
  final VoidCallback? onTap;

  const DashboardInfoCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.value,
    this.showRedDot = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSpacing.infocardHeight,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          children: [
            // Icon section
            SizedBox(
              width: AppSpacing.infocardIconSize,
              height: AppSpacing.infocardIconSize,
              child: SvgPicture.asset(
                iconPath,
                width: AppSpacing.infocardIconSize,
                height: AppSpacing.infocardIconSize,
                colorFilter: const ColorFilter.mode(
                  AppColors.textDark,
                  BlendMode.srcIn,
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Title section
            Expanded(child: Text(title, style: AppTextStyles.cardTitle)),

            // Value and indicator section
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Red dot indicator for credit score
                if (showRedDot) ...[RedDot(), const SizedBox(width: 7)],

                // Value text
                Text(value, style: AppTextStyles.cardValue),

                const SizedBox(width: 12),

                // Arrow icon
                SizedBox(
                  width: AppSpacing.infocardArrowSize,
                  height: AppSpacing.infocardArrowSize,
                  child: SvgPicture.asset(
                    'assets/icons/Union-3.svg',
                    width: AppSpacing.infocardArrowSize,
                    height: AppSpacing.infocardArrowSize,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RedDot extends StatefulWidget {
  const RedDot({super.key});

  @override
  State<RedDot> createState() => _RedDotState();
}

class _RedDotState extends State<RedDot> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: AppColors.dangerRed.withValues(alpha: 0.4),
        shape: BoxShape.circle,
      ),
      child: FadeTransition(
        opacity: _controller,
        child: Container(
          margin: const EdgeInsets.all(1.5),
          decoration: const BoxDecoration(
            color: AppColors.dangerRed,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
