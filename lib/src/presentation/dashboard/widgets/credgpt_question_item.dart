import 'package:bon/core/constants/app_assets.dart';
import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CredGptQuestionItem extends StatelessWidget {
  final String question;
  final VoidCallback? onTap;

  const CredGptQuestionItem({super.key, required this.question, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.credGptQuestionPadding),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(
            color: AppColors.borderLight,
            width: AppSpacing.borderWidth,
          ),
        ),
        child: Row(
          children: [
            // Star Icon
            SvgPicture.asset(
              AppAssets.starIcon,
              width: 16,
              height: 16,
              colorFilter: const ColorFilter.mode(
                AppColors.textDark,
                BlendMode.srcIn,
              ),
            ),

            const SizedBox(width: 12),

            // Question Text
            Expanded(
              child: Text(question, style: AppTextStyles.credGptQuestion),
            ),
          ],
        ),
      ),
    );
  }
}
