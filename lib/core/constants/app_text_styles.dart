import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  // Font families
  static const String foundersGrotesk = 'Founders Grotesk';
  static const String sfPro = 'SF Pro Display';

  // Status bar
  static final statusBarTime = TextStyle(
    color: Colors.black,
    fontSize: 17,
    fontFamily: sfPro,
    fontWeight: FontWeight.w500,
    height: 1.29,
  );

  // App bar
  static const appBarTitle = TextStyle(
    color: AppColors.textLabel,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w300,
    letterSpacing: 1.44,
  );

  // Dashboard card titles
  static const cardTitle = TextStyle(
    color: AppColors.textDark,
    fontSize: 14,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w400,
    letterSpacing: 1.12,
  );

  // Dashboard card values
  static const cardValue = TextStyle(
    color: Colors.black,
    fontSize: 14,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.68,
  );

  // Section headers
  static const sectionHeader = TextStyle(
    color: AppColors.textGrey,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.44,
  );

  // Bill count
  static const billCount = TextStyle(
    color: AppColors.textGrey,
    fontSize: 9,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w300,
    letterSpacing: 1.08,
  );

  // Bill card title
  static const billCardTitle = TextStyle(
    color: Colors.black,
    fontSize: 14,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.68,
  );

  // Bill card number
  static const billCardNumber = TextStyle(
    color: Colors.black,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w300,
    letterSpacing: 1.44,
  );

  // Pay button
  static const payButton = TextStyle(
    color: Colors.white,
    fontSize: 10,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.20,
  );

  // Due date
  static const dueDate = TextStyle(
    color: AppColors.dangerRed,
    fontSize: 8,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.32,
  );

  // Offer card titles
  static const offerCardTitle = TextStyle(
    color: Colors.black,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.44,
  );

  // Offer count number
  static const offerCountNumber = TextStyle(
    color: Colors.black,
    fontSize: 16,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w500,
    height: 1.81,
    letterSpacing: 0.64,
  );

  // Offer count text
  static const offerCountText = TextStyle(
    color: Colors.black,
    fontSize: 8,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w300,
    letterSpacing: 0.16,
  );

  // Notification title
  static const notificationTitle = TextStyle(
    color: Colors.black,
    fontSize: 11,
    fontFamily: sfPro,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.30,
  );

  // Notification subtitle
  static const notificationSubtitle = TextStyle(
    color: Colors.black,
    fontSize: 9,
    fontFamily: sfPro,
    fontWeight: FontWeight.w300,
    height: 1.33,
    letterSpacing: 0.30,
  );

  // Notification time
  static final notificationTime = TextStyle(
    color: AppColors.blackAlpha32,
    fontSize: 8,
    fontFamily: sfPro,
    fontWeight: FontWeight.w300,
    height: 1.50,
    letterSpacing: 0.30,
  );

  // Invite section main heading
  static const inviteMainHeading = TextStyle(
    color: Colors.white,
    fontSize: 32,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w700,
    height: 1,
  );

  // Invite section subtitle
  static const inviteSubtitle = TextStyle(
    color: Colors.white,
    fontSize: 14,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w400,
    height: 1.36,
    letterSpacing: 0.28,
  );

  // Invite button
  static const inviteButton = TextStyle(
    color: AppColors.surfaceCard,
    fontSize: 14,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.12,
  );

  // CredGPT main heading
  static const credGptHeading = TextStyle(
    color: Colors.black,
    fontSize: 26,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w600,
    height: 0.92,
    letterSpacing: 1.04,
  );

  // CredGPT subtitle
  static const credGptSubtitle = TextStyle(
    color: Colors.black,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w300,
    letterSpacing: 1.44,
  );

  // CredGPT questions
  static const credGptQuestion = TextStyle(
    color: Colors.black,
    fontSize: 14,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w400,
    height: 1.14,
    letterSpacing: 0.28,
  );

  // Start chat button
  static const startChatButton = TextStyle(
    color: AppColors.surfaceCard,
    fontSize: 14,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.12,
  );

  // Feature card title
  static const featureCardTitle = TextStyle(
    color: Colors.black,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.44,
  );

  // Feature card description
  static const featureCardDescription = TextStyle(
    color: AppColors.textGrey,
    fontSize: 14,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w400,
    height: 1.14,
    letterSpacing: 0.28,
  );

  // Security main heading
  static const securityHeading = TextStyle(
    color: Colors.white,
    fontSize: 26,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w600,
    height: 0.92,
    letterSpacing: 1.04,
  );

  // Security feature text
  static const securityFeature = TextStyle(
    color: AppColors.securityText,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w300,
    letterSpacing: 1.44,
  );

  // Navigation active
  static const navActive = TextStyle(
    color: Colors.black,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w300,
    letterSpacing: 1.44,
  );

  // Navigation inactive
  static const navInactive = TextStyle(
    color: AppColors.navInactive,
    fontSize: 12,
    fontFamily: foundersGrotesk,
    fontWeight: FontWeight.w300,
    letterSpacing: 1.44,
  );
}
