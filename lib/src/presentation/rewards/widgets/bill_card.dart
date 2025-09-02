import 'package:bon/core/constants/app_colors.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:bon/src/data/models/bill_model.dart';
import 'package:flutter/material.dart';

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

  @override
  void initState() {
    super.initState();
    _cardOrder = List.generate(widget.bills?.length ?? 0, (index) => index);
    _setupAnimations();
  }

  void _setupAnimations() {
    _swapController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // this one prevents accidental taps during animation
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
    super.dispose();
  }

  void _swapToCard(int tappedIndex) {
    if (_isAnimating) return;
    // Find the index of the card currently at the front.
    final currentFrontCardIndex = _cardOrder[0];

    // Don't do anything if the front card is tapped.
    if (tappedIndex == currentFrontCardIndex) return;

    // Find the position of the tapped card in the order list.
    final positionOfTappedCard = _cardOrder.indexOf(tappedIndex);

    setState(() {
      // Swap the tapped card with the front card.
      _cardOrder[0] = tappedIndex;
      _cardOrder[positionOfTappedCard] = currentFrontCardIndex;
    });

    _swapController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final bills = widget.bills ?? [];
    if (bills.isEmpty) return const SizedBox.shrink();

    // Create a list of the card indices [0, 1, 2]
    final List<int> indices = List.generate(bills.length, (i) => i);

    // sorting needed to ensure correct stacking order
    indices.sort((a, b) {
      final orderA = _getStackOrder(a);
      final orderB = _getStackOrder(b);
      return orderA.compareTo(orderB);
    });

    return Column(
      children: [
        SizedBox(
          height: 500,
          child: Stack(
            children: indices.map((index) {
              final bill = bills[index];
              return AnimatedBuilder(
                key: ValueKey(index),
                animation: _swapController,
                builder: (context, child) {
                  return _buildStackedCard(
                    bill: bill,
                    index: index,
                    isActive: index == _cardOrder[0],
                    onTap: () => _swapToCard(index),
                  );
                },
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStackedCard({
    required BillModel? bill,
    required int index,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final stackOrder = _getStackOrder(index);
    final offset = _getCardOffset(stackOrder);
    final scale = _getCardScale(stackOrder);
    final opacity = _getCardOpacity(stackOrder);

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      top: offset.dy,
      left: offset.dx,
      right: offset.dx,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()..scale(scale),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 400),
          opacity: opacity,
          child: GestureDetector(
            onTap: onTap,
            child: _buildCreditCard(bill, isActive),
          ),
        ),
      ),
    );
  }

  int _getStackOrder(int cardIndex) {
    return _cardOrder.indexOf(cardIndex);
  }

  Offset _getCardOffset(int stackOrder) {
    return switch (stackOrder) {
      0 => const Offset(0, 0), // Front card
      1 => const Offset(30, 200), // Middle card
      _ => const Offset(10, 250), // Back card
    };
  }

  double _getCardScale(int stackOrder) {
    return switch (stackOrder) {
      0 => 1.0, // Front card - full size
      1 => 0.97, // Middle card - slightly smaller
      _ => 0.97, // Back card - smallest
    };
  }

  double _getCardOpacity(int stackOrder) {
    return switch (stackOrder) {
      0 => 1.0, // Front card - fully visible
      1 => 1, // Middle card - slightly faded
      _ => 1, // Back card - most faded
    };
  }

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
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
