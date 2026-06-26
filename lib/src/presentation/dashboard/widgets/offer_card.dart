import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OfferCard extends StatefulWidget {
  final String iconPath;
  final String title;
  final String offerCount;
  final String offersText;
  final VoidCallback? onTap;

  const OfferCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.offerCount,
    required this.offersText,
    this.onTap,
  });

  @override
  State<OfferCard> createState() => _OfferCardState();
}

class _OfferCardState extends State<OfferCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _setupAnimation();
  }

  void _setupAnimation() {
    final int endCount = int.tryParse(widget.offerCount) ?? 1;

    _animation = Tween<double>(
      begin: 1.0,
      end: endCount.toDouble(),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        height: AppSpacing.offerCardHeight,
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(
            color: AppColors.borderLight,
            width: AppSpacing.borderWidth,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                widget.iconPath,
                fit: BoxFit.contain,
                width: 28,
                height: 28,
              ),
              const SizedBox(height: 6),
              Text(widget.title, style: AppTextStyles.offerCardTitle),
              const Spacer(),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // The number
                  AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      final displayNumber = _animation.value.floor();
                      final formattedNumber = displayNumber.toString().padLeft(
                        2,
                        '0',
                      );
                      return Text(
                        formattedNumber,
                        style: AppTextStyles.offerCountNumber,
                      );
                    },
                  ),
                  const SizedBox(width: 4),
                  // The "offers" text
                  Text(widget.offersText, style: AppTextStyles.offerCountText),
                  const Spacer(),
                  // The icon
                  SvgPicture.asset(
                    'assets/icons/Frame_1410183016.svg',
                    width: 16,
                    height: 16,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primaryBlue,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
