import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/generated/app_asset.dart';
import 'package:bon/src/presentation/dashboard/widgets/security_feature_item.dart';
import 'package:bon/src/presentation/widgets/dotted_divider.dart';
import 'package:flutter/material.dart';

class SecuritySection extends StatelessWidget {
  const SecuritySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.securityPadding),
      decoration: BoxDecoration(color: AppColors.securityBackground),
      child: Column(
        children: [
          // Lock Icon
          Center(
            child: Image.asset(
              AppAsset.imagesBgRemovalBackgroundRemoved,
              width: 119,
              height: 154,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.lock, color: AppColors.white, size: 32);
              },
            ),
          ),

          const SizedBox(height: 24),

          // Main Heading
          Text(
            AppStrings.secureAndPrivate,
            textAlign: TextAlign.center,
            style: AppTextStyles.securityHeading,
          ),

          const SizedBox(height: 32),

          // Dotted Divider
          DottedDivider(
            color: AppColors.white.withValues(alpha: 0.3),
            dotWidth: 4.0,
            dotSpacing: 4.0,
          ),

          const SizedBox(height: AppSpacing.securityFeatureGap),

          // Security Features Row
          Row(
            children: [
              Expanded(child: SecurityFeatureItem(text: AppStrings.liveAlerts)),
              const SizedBox(width: 32),
              Expanded(
                child: SecurityFeatureItem(text: AppStrings.neverSellData),
              ),
            ],
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
