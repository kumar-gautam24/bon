import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/generated/app_asset.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const BottomNavBar({super.key, this.currentIndex = 0, this.onTap});

  @override
  Widget build(BuildContext context) {
    return _buildNavBar();
  }

  Widget _buildNavBar() {
    return Material(
      child: Container(
        height: AppSpacing.navHeight,
        decoration: const BoxDecoration(color: AppColors.white),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Material(
                child: Container(
                  height: AppSpacing.borderWidth,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        AppColors.white,
                        AppColors.black,
                        AppColors.white,
                      ],
                      stops: [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _NavItem(
                    icon: AppAsset.iconsUnion4,
                    label: AppStrings.home,
                    isActive: currentIndex == 0,
                    onTap: () => onTap?.call(0),
                  ),
                  _NavItem(
                    icon: AppAsset.iconsUnion1,
                    label: AppStrings.credit,
                    isActive: currentIndex == 1,
                    onTap: () => onTap?.call(1),
                  ),
                  _NavItem(
                    icon: AppAsset.iconsUnion,
                    label: AppStrings.cards,
                    isActive: currentIndex == 2,
                    onTap: () => onTap?.call(2),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool isActive;
  final VoidCallback? onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: AppSpacing.dimensionLarge,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: AppSpacing.navIconSize,
              height: AppSpacing.navIconSize,
              child: SvgPicture.asset(
                icon,
                width: AppSpacing.navIconSize,
                height: AppSpacing.navIconSize,
                colorFilter: ColorFilter.mode(
                  isActive ? AppColors.black : AppColors.navInactive,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: isActive
                  ? AppTextStyles.navActive
                  : AppTextStyles.navInactive,
            ),
          ],
        ),
      ),
    );
  }
}
