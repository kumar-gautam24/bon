import 'dart:async';

import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:bon/src/data/models/bill_model.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class StackedBillCards extends StatefulWidget {
  final List<BillModel>? bills;

  const StackedBillCards({super.key, this.bills});

  @override
  State<StackedBillCards> createState() => _StackedBillCardsState();
}

class _StackedBillCardsState extends State<StackedBillCards>
    with TickerProviderStateMixin {
  List<int> _cardOrder = [];
  bool _isAnimating = false;
  late AnimationController _swapController;
  // ====== NEW: Added rotation controller for new animation ======
  late AnimationController _rotateController;
  late Animation<double> _rotationAnimation;
  late Animation<Offset> _slideAnimation;
  int? _animatingCardIndex; // Track which card is animating
  // ==============================================================
  Color _color = Colors.green;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _cardOrder = List.generate(widget.bills?.length ?? 0, (index) => index);
    _setupAnimations();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _color = _color == Colors.green ? Colors.transparent : Colors.green;
      });
    });
  }

  void _setupAnimations() {
    _swapController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // ====== NEW: Setup rotation and slide animations ======
    _rotateController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Rotation animation - rotates around 30 degrees
    _rotationAnimation =
        Tween<double>(
          begin: 0.0,
          end: 0.52, // ~30 degrees in radians
        ).animate(
          CurvedAnimation(
            parent: _rotateController,
            curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
          ),
        );

    // ====== FIXED: Card goes UP during animation ======
    _slideAnimation =
        TweenSequence<Offset>([
          TweenSequenceItem(
            tween: Tween(
              begin: Offset.zero,
              end: const Offset(0, -1.0), // Move UP
            ),
            weight: 50,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: const Offset(0, -1.0),
              end: Offset.zero, // Stay mostly up
            ),
            weight: 50,
          ),
        ]).animate(
          CurvedAnimation(parent: _rotateController, curve: Curves.easeInOut),
        );

    // Update card order after animation completes
    _rotateController.addStatusListener((status) {
      if (status == AnimationStatus.forward) {
        setState(() => _isAnimating = true);
      } else if (status == AnimationStatus.completed) {
        setState(() {
          _animatingCardIndex = null;
          _isAnimating = false;
        });
        _rotateController.reset();
      }
    });
    _rotateController.addListener(() {
      // When slide animation reaches 50% (peak), move card to back
      if (_rotateController.value >= 0.5 &&
          _animatingCardIndex != null &&
          _cardOrder.contains(_animatingCardIndex!)) {
        setState(() {
          final index = _cardOrder.indexOf(_animatingCardIndex!);
          if (index != -1) {
            final card = _cardOrder.removeAt(index);
            _cardOrder.add(card); // Move to back
          }
        });
      }
    });
    // ======================================================

    // Keep existing listener for backward compatibility
    _swapController.addStatusListener((status) {
      if (status == AnimationStatus.forward) {
        setState(() => _isAnimating = true);
      } else if (status == AnimationStatus.completed) {
        setState(() => _isAnimating = false);
      }
    });
  }

  @override
  void dispose() {
    _swapController.dispose();
    _rotateController.dispose();
    _timer.cancel();
    super.dispose();
  }

  void _swapToCard(int tappedIndex) {
    if (_isAnimating) return;

    // Don't do anything if the front card is tapped
    // if (tappedIndex == _cardOrder[0]) return;

    // ====== NEW: Start rotation animation for bringing card to front ======
    setState(() {
      _animatingCardIndex = tappedIndex;
    });

    _rotateController.forward();
    // ===================================================================
  }

  @override
  Widget build(BuildContext context) {
    final bills = widget.bills ?? [];
    if (bills.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: 500,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // ====== FIXED: Render non-animating cards first (in reverse order) ======
              ..._cardOrder.reversed
                  .where((index) => index != _animatingCardIndex)
                  .map((index) {
                    final bill = bills[index];
                    final stackPosition = _cardOrder.indexOf(index);

                    return AnimatedBuilder(
                      key: ValueKey(index),
                      animation: Listenable.merge([
                        _rotateController,
                        _swapController,
                      ]),
                      builder: (context, child) {
                        return _buildStackedCard(
                          bill: bill,
                          index: index,
                          stackPosition: stackPosition,
                          isActive: index == _cardOrder[0],
                          isAnimating: false,
                          onTap: () => _swapToCard(index),
                        );
                      },
                    );
                  }),
              // ====== FIXED: Render animating card last (on top) ======
              if (_animatingCardIndex != null)
                AnimatedBuilder(
                  key: ValueKey(_animatingCardIndex),
                  animation: _rotateController,
                  builder: (context, child) {
                    final bill = bills[_animatingCardIndex!];
                    final stackPosition = _cardOrder.indexOf(
                      _animatingCardIndex!,
                    );

                    return _buildStackedCard(
                      bill: bill,
                      index: _animatingCardIndex!,
                      stackPosition: stackPosition,
                      isActive: _animatingCardIndex == _cardOrder[0],
                      isAnimating: true,
                      onTap: () {},
                    );
                  },
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  // ====== COMPLETELY RESTRUCTURED: New build method with animation transforms ======
  Widget _buildStackedCard({
    required BillModel? bill,
    required int index,
    required int stackPosition,
    required bool isActive,
    required bool isAnimating,
    required VoidCallback onTap,
  }) {
    Widget card = GestureDetector(
      onTap: onTap,
      child: _buildCreditCard(bill, isActive),
    );

    // Apply special animation if this card is animating
    if (isAnimating) {
      return AnimatedBuilder(
        animation: _rotateController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(
              0,
              -70 + (_slideAnimation.value.dy * 150), // Move UP (negative dy)
            ),
            child: Transform.rotate(
              alignment: Alignment.center,
              origin: const Offset(-1, -1),
              angle: 270,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: card,
              ),
            ),
          );
        },
      );
    }

    // Normal stack positioning for non-animating cards
    final offset = _getCardOffset(stackPosition);
    final scale = _getCardScale(stackPosition);

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      top: 150 + offset.dy, // Center vertically with offset
      left: 20 + offset.dx,
      right: 20 - offset.dx,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 400),
        scale: scale,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 400),
          opacity: _getCardOpacity(stackPosition),
          child: card,
        ),
      ),
    );
  }
  // ===============================================================================

  // ====== REMOVED: Old _getStackOrder method - no longer needed ======

  // ====== UPDATED: Simplified offset for cleaner stacking ======
  Offset _getCardOffset(int stackPosition) {
    return switch (stackPosition) {
      0 => const Offset(0, 0), // Front card - centered
      1 => const Offset(0, 15), // Second card - slightly down (reduced from 10)
      2 => const Offset(0, 30), // Third card - more down (reduced from 20)
      _ => const Offset(0, 40), // Rest - furthest down
    };
  }

  // ====== UPDATED: More subtle scale differences ======
  double _getCardScale(int stackPosition) {
    return switch (stackPosition) {
      0 => 1.0, // Front card - full size
      1 => 0.95, // Second card - slightly smaller (changed from 1.0)
      2 => 0.90, // Third card - smaller (changed from 1.0)
      _ => 0.85, // Rest - smallest
    };
  }

  double _getCardOpacity(int stackPosition) {
    return switch (stackPosition) {
      0 => 1.0, // Front card - fully visible
      1 => 0.95, // Middle card - slightly faded (changed from 1.0)
      2 => 0.9, // Back card - more faded (changed from 1.0)
      _ => 0.85, // Rest
    };
  }

  // ====== NO CHANGES: Credit card building remains the same ======
  Widget _buildCreditCard(BillModel? bill, bool isActive) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors:
              bill?.cardBrand?.gradientColors ??
              CardBrand.generic.gradientColors,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Card Brand Logo
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                bill?.cardBrand?.displayText ?? 'CARD',
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Status Badge
          Positioned(
            top: 20,
            left: 20,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Shimmer(
                duration: const Duration(seconds: 2),
                interval: const Duration(milliseconds: 500),
                color: Colors.white,
                colorOpacity: 0.3,
                enabled: isActive,
                direction: const ShimmerDirection.fromLTRB(),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: bill?.status?.color ?? AppColors.grey,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    bill?.status?.displayText ?? '',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Card Details - Only show on active card
          if (isActive) ...[
            // Card Number
            Positioned(
              top: 70,
              left: 20,
              child: Text(
                bill?.maskedCardNumber ?? '**** **** **** ****',
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 2,
                ),
              ),
            ),

            // Cardholder Name & Expiry
            Positioned(
              bottom: 50,
              left: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.cardHolderName,
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: 0.7),
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    bill?.cardholderName?.toUpperCase() ?? '',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            // Expiry Date
            Positioned(
              bottom: 50,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    AppStrings.expiry,
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: 0.7),
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      // blinking dot for expiry date
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: _color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        bill?.expiryDate ?? 'MM/YY',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],

          // Bill Amount & Due Date - Always visible
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  bill?.amount ?? '',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  bill?.dueDate ?? '',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.9),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
