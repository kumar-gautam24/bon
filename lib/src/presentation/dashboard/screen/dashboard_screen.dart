import 'package:bon/core/constants/app_assets.dart';
import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:bon/generated/app_asset.dart';
import 'package:bon/src/presentation/cards/screen/cards_screen.dart';
import 'package:bon/src/presentation/credit/screen/credit_screen.dart';
import 'package:bon/src/presentation/dashboard/widgets/bills_section.dart';
import 'package:bon/src/presentation/dashboard/widgets/credgpt_section.dart';
import 'package:bon/src/presentation/dashboard/widgets/dashboard_info_section.dart';
import 'package:bon/src/presentation/dashboard/widgets/invite_friends_section.dart';
import 'package:bon/src/presentation/dashboard/widgets/offer_cards_section.dart';
import 'package:bon/src/presentation/dashboard/widgets/security_section.dart';
import 'package:bon/src/presentation/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  void _onNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const _DashboardAppBar(),
            Expanded(
              child: IndexedStack(
                index: _currentIndex,
                children: [
                  _HomeTab(),
                  const CreditScreen(),
                  const CardsScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.horizontal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.sectionHeaderGap),
          const DashboardInfoSection(),
          const SizedBox(height: AppSpacing.sectionGap),
          const BillsSection(),
          const SizedBox(height: AppSpacing.sectionGap),
          const OfferCardsSection(),
          const SizedBox(height: AppSpacing.sectionGap),
          const InviteFriendsSection(),
          const SizedBox(height: AppSpacing.sectionGap),
          const CredGptSection(),
          const SizedBox(height: AppSpacing.sectionGap),
          const SecuritySection(),
          const SizedBox(height: AppSpacing.navHeight),
        ],
      ),
    );
  }
}

class _DashboardAppBar extends StatelessWidget {
  const _DashboardAppBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.horizontal,
        vertical: 8,
      ),
      decoration: const BoxDecoration(color: AppColors.white),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                side: BorderSide(width: 1, color: AppColors.borderLight),
              ),
            ),
            child: SvgPicture.asset(
              AppAsset.iconsFrame1000011187,
              width: 12,
              height: 12,
            ),
          ),
          const Spacer(),
          Container(
            height: 32,
            width: 110,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderLight, width: 1),
            ),
            child: Center(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(AppAssets.giftIcon, width: 12, height: 12),
                  const SizedBox(width: 8),
                  Text('REWARDS', style: AppTextStyles.appBarTitle),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
