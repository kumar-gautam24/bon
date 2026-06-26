import 'package:bon/core/constants/app_assets.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/src/presentation/dashboard/widgets/dashboard_info_card.dart';
import 'package:flutter/material.dart';

class DashboardInfoSection extends StatelessWidget {
  const DashboardInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Spending Card
        DashboardInfoCard(
          iconPath: AppAssets.chartIcon,
          title: 'SPENDING',
          value: '\$1000',
          onTap: () {
            // Navigate to spending details
          },
        ),

        const SizedBox(height: AppSpacing.cardMarginBottom),

        // Credit Score Card
        DashboardInfoCard(
          iconPath: AppAssets.dollarIcon,

          title: 'CREDIT SCORE',
          value: '740',
          showRedDot: true, // Red dot indicator for credit score
          onTap: () {
            // Navigate to credit score details
          },
        ),

        const SizedBox(height: AppSpacing.cardMarginBottom),

        // Bank Balance Card
        DashboardInfoCard(
          iconPath: AppAssets.bankBuildingIcon,
          title: 'BANK BALANCE',
          value: '\$100,000',
          onTap: () {
            // Navigate to bank balance details
          },
        ),
      ],
    );
  }
}
