import 'dart:ui';

import 'package:bon/core/constants/app_assets.dart';
import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/generated/app_asset.dart';
import 'package:bon/src/presentation/dashboard/widgets/notification_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PhoneMockup extends StatelessWidget {
  const PhoneMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSpacing.invitePhoneWidth,
      height: AppSpacing.invitePhoneHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ShaderMask(
            shaderCallback: (Rect bounds) {
              return LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.55, 0.65, .80],
                colors: [
                  Colors.white,
                  Colors.white,
                  Colors.white.withValues(alpha: 0.3),
                  Colors.transparent,
                ],
              ).createShader(bounds);
            },
            blendMode: BlendMode.dstIn,
            child: Container(
              width: AppSpacing.invitePhoneWidth,
              height: AppSpacing.invitePhoneHeight,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppSpacing.invitePhoneRadius),
                  topRight: Radius.circular(AppSpacing.invitePhoneRadius),
                ),
                border: Border(
                  top: BorderSide(
                    color: AppColors.black,
                    width: AppSpacing.invitePhoneBorder,
                  ),
                  left: BorderSide(
                    color: AppColors.black,
                    width: AppSpacing.invitePhoneBorder,
                  ),
                  right: BorderSide(
                    color: AppColors.black,
                    width: AppSpacing.invitePhoneBorder,
                  ),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: AppSpacing.invitePhoneBorder,
                    top: AppSpacing.invitePhoneBorder,
                    child: ImageFiltered(
                      imageFilter: ImageFilter.blur(
                        sigmaX: 27.0,
                        sigmaY: 27.0,
                        tileMode: TileMode.decal,
                      ),
                      child: Container(
                        width:
                            AppSpacing.invitePhoneWidth -
                            (AppSpacing.invitePhoneBorder * 2),
                        height: 338,
                        decoration: BoxDecoration(
                          color: AppColors.phoneBackground,
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 72,
                    top: 24,
                    child: Container(
                      width: AppSpacing.inviteNotchWidth,
                      height: AppSpacing.inviteNotchHeight,
                      decoration: BoxDecoration(
                        color: AppColors.black,
                        borderRadius: BorderRadius.circular(56),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: -25,
            top: 86,
            child: SizedBox(
              width: 273,
              child: NotificationCard(
                avatarPath: AppAssets.profileAvatar1,
                avatarColor: AppColors.notificationPink,
                title: '\$100 credited in your account.',
                subtitle: 'Hey Peter, your one more friend, joined BON.',
                time: 'Now',
                showCircleAvatar: true,
              ),
            ),
          ),
          Positioned(
            left: -25,
            top: 180,
            child: SizedBox(
              width: 273,
              child: NotificationCard(
                avatarPath:
                    AppAsset.images363f8b114907f86d4b9555c1242ba7ca89907660,
                avatarColor: AppColors.notificationBrown,
                title: '\$20 credited in your account.',
                subtitle: 'Hey Peter, your four friend joined BON.',
                time: 'Now',
              ),
            ),
          ),
          Positioned(
            left: -25,
            top: 320,
            child: SizedBox(
              width: 273,
              height: 52,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.black,
                  foregroundColor: AppColors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.inviteFriends,
                      style: AppTextStyles.inviteButton,
                    ),
                    SvgPicture.asset(
                      AppAsset.iconsUnion2,
                      width: 16,
                      height: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
