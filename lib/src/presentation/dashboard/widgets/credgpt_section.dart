import 'package:bon/core/constants/app_assets.dart';
import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/generated/app_asset.dart';
import 'package:bon/src/presentation/dashboard/widgets/credgpt_question_item.dart';
import 'package:bon/src/presentation/dashboard/widgets/feature_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CredGptSection extends StatelessWidget {
  const CredGptSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // CredGPT Main Section
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.sectionGap),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(
              color: AppColors.borderLight,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: Column(
            children: [
              // Main Heading
              Text(
                AppStrings.meetCredGpt,
                textAlign: TextAlign.center,
                style: AppTextStyles.credGptHeading,
              ),

              const SizedBox(height: 8),

              // Subtitle
              Text(
                AppStrings.credGptSubtitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.credGptSubtitle,
              ),

              const SizedBox(height: 24),

              // Sample Questions
              Column(
                children: [
                  CredGptQuestionItem(
                    question: 'How can i improve my credit score?',
                    onTap: () {
                      print('Question 1 tapped');
                    },
                  ),

                  const SizedBox(height: AppSpacing.credGptQuestionGap),

                  CredGptQuestionItem(
                    question: 'Best cashback cards for groceries?',
                    onTap: () {
                      print('Question 2 tapped');
                    },
                  ),

                  const SizedBox(height: AppSpacing.credGptQuestionGap),

                  CredGptQuestionItem(
                    question: 'How to get out of huge credit card debt?',
                    onTap: () {
                      print('Question 3 tapped');
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Start Chat Button
              SizedBox(
                width: double.infinity,
                height: AppSpacing.credGptButtonHeight,
                child: ElevatedButton(
                  onPressed: () {
                    print('Start Chat pressed');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.black,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.startChat,
                        style: AppTextStyles.startChatButton,
                      ),
                      const Spacer(),
                      SvgPicture.asset(
                        AppAsset.iconsUnion2,
                        width: 16,
                        height: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.sectionGap),

        // Do More with BON Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Header
            Text(AppStrings.doMoreWithBon, style: AppTextStyles.sectionHeader),

            const SizedBox(height: AppSpacing.sectionHeaderGap),

            // Feature Cards Grid (2x2)
            Column(
              children: [
                // First Row
                FeatureCard(
                  iconPath: AppAssets.phonePayIcon,
                  title: AppStrings.payCreditCardBills,
                  description:
                      'Pay all your credit card bills at one place or schedule autopay with BON.',
                  onTap: () {
                    print('Pay Bills feature tapped');
                  },
                ),

                const SizedBox(height: AppSpacing.smallSectionGap),

                FeatureCard(
                  iconPath: AppAssets.phoneCardIcon,
                  title: AppStrings.findTheRightCard,
                  description:
                      'Personalized top picks with real approval odds.',
                  onTap: () {
                    print('Find Card feature tapped');
                  },
                ),

                const SizedBox(height: AppSpacing.smallSectionGap),

                // Second Row
                FeatureCard(
                  iconPath: AppAssets.phoneScoreIcon,
                  title: AppStrings.viewYourCreditScore,
                  description:
                      'See your credit score and report for FREE. Soft pull. No impact.',
                  onTap: () {
                    print('Credit Score feature tapped');
                  },
                ),

                const SizedBox(height: AppSpacing.smallSectionGap),

                FeatureCard(
                  iconPath: AppAssets.phoneChatIcon,
                  title: AppStrings.askBonAnything,
                  description:
                      'CredGPT finds the perfect credit card for you, personalized to your needs',
                  onTap: () {
                    print('Ask BON feature tapped');
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
