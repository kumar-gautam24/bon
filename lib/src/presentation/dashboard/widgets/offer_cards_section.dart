import 'package:bon/core/constants/app_assets.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/src/presentation/dashboard/widgets/offer_card.dart';
import 'package:flutter/material.dart';

class OfferCardsSection extends StatelessWidget {
  const OfferCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Text(AppStrings.nextCardOrLoan, style: AppTextStyles.sectionHeader),

        const SizedBox(height: AppSpacing.sectionHeaderGap),

        // Offer Cards Row
        Row(
          children: [
            // Credit Cards Card
            Expanded(
              child: OfferCard(
                iconPath: AppAssets.creditCardIllustration,
                title: AppStrings.creditCards,
                offerCount: '08',
                offersText: AppStrings.offers,
                onTap: () {
                  // Navigate to credit cards offers
                  print('Navigate to Credit Cards');
                },
              ),
            ),

            const SizedBox(width: AppSpacing.offerCardGap),

            // Personal Loans Card
            Expanded(
              child: OfferCard(
                iconPath: AppAssets.moneyStackIllustration,
                title: AppStrings.personalLoans,
                offerCount: '06',
                offersText: AppStrings.offers,
                onTap: () {
                  // Navigate to personal loans offers
                  print('Navigate to Personal Loans');
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
