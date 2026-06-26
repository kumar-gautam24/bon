import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/src/presentation/dashboard/widgets/phone_mockup.dart';
import 'package:flutter/material.dart';

class InviteFriendsSection extends StatelessWidget {
  const InviteFriendsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 611,
      padding: const EdgeInsets.all(AppSpacing.sectionGap),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.0, 0.10, 0.35, 1.0],

          colors: [
            Color(0xFF06052A),
            Color(0xFF7F92D8),
            Color(0xFFC7D5F7),
            Color(0xFFFFFFFF),
          ],
        ),
      ),
      child: Column(
        children: [
          // Main Heading
          Text(
            AppStrings.inviteYourFriends,
            textAlign: TextAlign.center,
            style: AppTextStyles.inviteMainHeading,
          ),

          const SizedBox(height: 16),

          // Subtitle
          Text(
            AppStrings.inviteSubtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.inviteSubtitle,
          ),

          const SizedBox(height: 32),

          // Phone Mockup with Notifications
          Center(child: PhoneMockup()),
        ],
      ),
    );
  }
}
