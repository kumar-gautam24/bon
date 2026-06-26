// Add this import at the top of your app_assets.dart file

// Then update the AppAssets class to extend or reference AppAsset
import 'package:bon/generated/app_asset.dart';

class AppAssets {
  // Use the generated AppAsset class, but create meaningful mappings

  // Dashboard Icons - mapped from generated assets
  static const String dollarIcon = AppAsset.iconsFrame12278; // $ icon
  static const String chartIcon =
      AppAsset.iconsFrame122781; // Chart/analytics icon
  static const String bankBuildingIcon =
      AppAsset.iconsGroup11889; // Bank building
  static const String arrowRight = AppAsset.iconsUnion3; // Right arrow

  // Offer Cards
  static const String creditCardIllustration = AppAsset
      .imagesGeminiGeneratedImageFazmckfazmckfazm; // Credit card illustration
  static const String moneyStackIllustration =
      AppAsset.imagesGeminiGeneratedImage4se2xa4se2xa4se2; // Money stack
  static const String arrowRightCircle =
      AppAsset.iconsFrame1410183016; // Blue circular arrow

  // Status indicators
  static const String redDotIndicator =
      AppAsset.iconsGroup48095495; // Red dot for credit score

  // CredGPT Section
  static const String starIcon =
      AppAsset.iconsVector; // Star icon for questions

  // Feature Cards (Do More with BON) - phone mockup images
  static const String phonePayIcon =
      AppAsset.imagesImage1857; // Phone with payment screen
  static const String phoneCardIcon =
      AppAsset.imagesImage18571; // Phone with card screen
  static const String phoneScoreIcon =
      AppAsset.imagesImage18572; // Phone with score screen
  static const String phoneChatIcon =
      AppAsset.imagesImage18573; // Phone with chat screen

  // Security Section
  static const String lockIcon = AppAsset.imagesImage1845; // Lock icon/security
  static const String shieldIcon =
      AppAsset.iconsFrame1000011187; // Shield for security features

  // Navigation
  static const String homeIcon = AppAsset.iconsUnion4; // Home icon
  static const String creditIcon = AppAsset.iconsUnion1; // Credit/chart icon
  static const String cardsIcon = AppAsset.iconsUnion2; // Cards icon

  // App Bar
  static const String giftIcon = AppAsset.iconsGroup3; // Gift/rewards icon

  // Profile Avatars (for notifications)
  static const String profileAvatar1 = AppAsset.images1; // First profile avatar
  static const String profileAvatar2 =
      AppAsset.images133; // Second profile avatar

  // Additional images
  static const String phoneImage = AppAsset.imagesImage; // Main phone image
  static const String backgroundImage =
      AppAsset.imagesRectangle; // Background element

  // Chart/Levels
  static const String levelsIcon =
      AppAsset.iconsLevels; // For analytics/levels display
}
