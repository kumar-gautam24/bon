import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/generated/app_asset.dart';
import 'package:flutter/material.dart';

class BillCard extends StatelessWidget {
  final String logoPath;
  final String cardName;
  final String cardNumber;
  final String payAmount;
  final String dueDate;
  final VoidCallback? onPayTap;

  const BillCard({
    super.key,
    required this.logoPath,
    required this.cardName,
    required this.cardNumber,
    required this.payAmount,
    required this.dueDate,
    this.onPayTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        children: [
          // Logo section
          Container(
            width: AppSpacing.billCardLogoSize,
            height: AppSpacing.billCardLogoSize,
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.borderLight),
            ),
            child: Image.asset(
              AppAsset.imagesEfa91e94e6b87acdc1674ae3371565551,
              width: 80,
              height: 80,
            ),
          ),

          const SizedBox(width: 16),

          // Card details section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(cardName, style: AppTextStyles.billCardTitle),

                const SizedBox(height: 4),

                Text(cardNumber, style: AppTextStyles.billCardNumber),
              ],
            ),
          ),

          // Payment section
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Pay button
              GestureDetector(
                onTap: onPayTap,
                child: Container(
                  height: 20,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(color: AppColors.black),
                  child: Center(
                    child: Text(payAmount, style: AppTextStyles.payButton),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Due date
              Text(dueDate, style: AppTextStyles.dueDate),
            ],
          ),
        ],
      ),
    );
  }
}
