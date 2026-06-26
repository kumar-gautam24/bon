import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/generated/app_asset.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FeatureCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String description;
  final VoidCallback? onTap;

  const FeatureCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.description,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.featureCardPadding),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border(
            bottom: BorderSide(
              color: AppColors.borderLight,
              width: AppSpacing.borderWidth,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: AppSpacing.featureCardIconSize,
              height: 80,
              decoration: BoxDecoration(color: AppColors.lightGrey),
              child: Image.asset(
                iconPath,
                width: AppSpacing.featureCardIconSize,
                height: AppSpacing.featureCardIconSize,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(width: AppSpacing.featureCardGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(title, style: AppTextStyles.featureCardTitle),
                      const Spacer(),
                      // Icon section
                      SizedBox(
                        width: AppSpacing.infocardIconSize,
                        height: AppSpacing.infocardIconSize,
                        child: SvgPicture.asset(
                          AppAsset.iconsUnion3,
                          width: AppSpacing.infocardIconSize,
                          height: AppSpacing.infocardIconSize,
                          colorFilter: const ColorFilter.mode(
                            AppColors.textDark,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Description
                  Text(
                    description,
                    style: AppTextStyles.featureCardDescription,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  // Arrow indicator
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
