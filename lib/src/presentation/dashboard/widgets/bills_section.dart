// bills_section.dart
import 'package:bon/core/constants/app_spacing.dart';
import 'package:bon/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

import 'bill_card.dart';
import 'bills_section_header.dart';

class BillsSection extends StatefulWidget {
  const BillsSection({super.key});

  @override
  State<BillsSection> createState() => _BillsSectionState();
}

class _BillsSectionState extends State<BillsSection>
    with SingleTickerProviderStateMixin {
  static const List<Map<String, String>> _bills = [
    {
      'logoPath': 'assets/icons/bg_removal_Background_removed.png',
      'cardName': 'CHASE SAPPHIRE',
      'cardNumber': '1234 56XX XXXX 2022',
      'payAmount': 'PAY \$848',
      'dueDate': 'PAY BY 03 SEP',
    },
    {
      'logoPath': 'assets/icons/bg_removal_Background_removed.png',
      'cardName': 'CHASE FREEDOM',
      'cardNumber': '1234 56XX XXXX 3456',
      'payAmount': 'PAY \$532',
      'dueDate': 'PAY BY 05 SEP',
    },
    {
      'logoPath': 'assets/icons/bg_removal_Background_removed.png',
      'cardName': 'CHASE UNLIMITED',
      'cardNumber': '1234 56XX XXXX 7890',
      'payAmount': 'PAY \$299',
      'dueDate': 'PAY BY 08 SEP',
    },
    {
      'logoPath': 'assets/icons/bg_removal_Background_removed.png',
      'cardName': 'CHASE RESERVE',
      'cardNumber': '1234 56XX XXXX 4321',
      'payAmount': 'PAY \$675',
      'dueDate': 'PAY BY 10 SEP',
    },
    {
      'logoPath': 'assets/icons/bg_removal_Background_removed.png',
      'cardName': 'CHASE PREMIER',
      'cardNumber': '1234 56XX XXXX 8765',
      'payAmount': 'PAY \$421',
      'dueDate': 'PAY BY 12 SEP',
    },
    {
      'logoPath': 'assets/icons/bg_removal_Background_removed.png',
      'cardName': 'CHASE PLATINUM',
      'cardNumber': '1234 56XX XXXX 5432',
      'payAmount': 'PAY \$789',
      'dueDate': 'PAY BY 15 SEP',
    },
    {
      'logoPath': 'assets/icons/bg_removal_Background_removed.png',
      'cardName': 'CHASE GOLD',
      'cardNumber': '1234 56XX XXXX 6789',
      'payAmount': 'PAY \$345',
      'dueDate': 'PAY BY 18 SEP',
    },
    {
      'logoPath': 'assets/icons/bg_removal_Background_removed.png',
      'cardName': 'CHASE SILVER',
      'cardNumber': '1234 56XX XXXX 9876',
      'payAmount': 'PAY \$567',
      'dueDate': 'PAY BY 20 SEP',
    },
  ];

  late final _BillsAnimationController _animationController;
  List<int> _cardOrder = [];

  @override
  void initState() {
    super.initState();
    _cardOrder = List.generate(_bills.length, (index) => index);
    _animationController = _BillsAnimationController(
      vsync: this,
      onAnimationComplete: _onAnimationComplete,
      onReorderRequired: _onReorderRequired,
    );
  }

  void _onAnimationComplete() {
    setState(() {
      if (_animationController.animatingCardIndex != null) {
        _cardOrder.removeAt(0);
      }
      _animationController.reset();
    });
  }

  void _onReorderRequired() {
    setState(() {
      _animationController.setHasMovedToBack(true);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BillsSectionHeader(
          title: AppStrings.yourUpcomingBills,
          count: '${_cardOrder.length.toString().padLeft(2, '0')} BILLS',
        ),
        const SizedBox(height: AppSpacing.sectionHeaderGap),
        _cardOrder.isEmpty
            ? const _EmptyStateWidget()
            : _BillCardsStack(
                bills: _bills,
                cardOrder: _cardOrder,
                animationController: _animationController,
                onCycleDeck: _cycleDeck,
                onPayTap: _handlePayTap,
              ),
      ],
    );
  }

  void _cycleDeck() {
    if (_animationController.isAnimating) return;

    setState(() {
      _animationController.setAnimatingCardIndex(_cardOrder[0]);
      _animationController.setHasMovedToBack(false);
    });

    _animationController.forward();
  }

  void _handlePayTap(int cardIndex) {
    final bill = _bills[cardIndex];
    debugPrint('Pay tapped for: ${bill['cardName']} - ${bill['payAmount']}');
  }
}

class _BillCardsStack extends StatelessWidget {
  final List<Map<String, String>> bills;
  final List<int> cardOrder;
  final _BillsAnimationController animationController;
  final VoidCallback onCycleDeck;
  final Function(int) onPayTap;

  const _BillCardsStack({
    required this.bills,
    required this.cardOrder,
    required this.animationController,
    required this.onCycleDeck,
    required this.onPayTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _BillsAnimationConstants.stackHeight,
      child: AnimatedBuilder(
        animation: animationController.controller,
        builder: (context, child) {
          final sortedCards = _getSortedCardData();

          return Stack(
            children: sortedCards.map((data) {
              return _AnimatedBillCard(
                bill: data.bill,
                cardIndex: data.cardIndex,
                stackPosition: data.stackPosition,
                isFrontCard: data.isFrontCard,
                isAnimatingCard: data.isAnimating,
                animationController: animationController,
                onTap: data.isFrontCard && !animationController.isAnimating
                    ? onCycleDeck
                    : null,
                onPayTap: data.isFrontCard && !animationController.isAnimating
                    ? () => onPayTap(data.cardIndex)
                    : null,
              );
            }).toList(),
          );
        },
      ),
    );
  }

  List<_CardData> _getSortedCardData() {
    final cardData = <_CardData>[];
    final visibleCardCount = cardOrder.length < 3 ? cardOrder.length : 3;

    for (var i = 0; i < visibleCardCount; i++) {
      final cardIndex = cardOrder[i];
      cardData.add(
        _CardData(
          cardIndex: cardIndex,
          stackPosition: i,
          bill: bills[cardIndex],
          isAnimating: cardIndex == animationController.animatingCardIndex,
          isFrontCard:
              i == 0 && cardIndex != animationController.animatingCardIndex,
        ),
      );
    }

    cardData.sort((a, b) {
      if (a.isAnimating && animationController.hasMovedToBack) {
        return -1;
      } else if (b.isAnimating && animationController.hasMovedToBack) {
        return 1;
      } else if (a.isAnimating && !animationController.hasMovedToBack) {
        return 1;
      } else if (b.isAnimating && !animationController.hasMovedToBack) {
        return -1;
      }
      return b.stackPosition.compareTo(a.stackPosition);
    });

    return cardData;
  }
}

class _AnimatedBillCard extends StatelessWidget {
  final Map<String, String> bill;
  final int cardIndex;
  final int stackPosition;
  final bool isFrontCard;
  final bool isAnimatingCard;
  final _BillsAnimationController animationController;
  final VoidCallback? onTap;
  final VoidCallback? onPayTap;

  const _AnimatedBillCard({
    required this.bill,
    required this.cardIndex,
    required this.stackPosition,
    required this.isFrontCard,
    required this.isAnimatingCard,
    required this.animationController,
    this.onTap,
    this.onPayTap,
  });

  @override
  Widget build(BuildContext context) {
    final position = _calculatePosition();

    return Positioned(
      key: ValueKey('card_$cardIndex'),
      top: position.topOffset,
      left: position.horizontalInset,
      right: position.horizontalInset,
      child: GestureDetector(
        onTap: onTap,
        child: BillCard(
          logoPath: bill['logoPath']!,
          cardName: bill['cardName']!,
          cardNumber: bill['cardNumber']!,
          payAmount: bill['payAmount']!,
          dueDate: bill['dueDate']!,
          onPayTap: onPayTap,
        ),
      ),
    );
  }

  _CardPosition _calculatePosition() {
    if (isAnimatingCard) {
      return _calculateAnimatingPosition();
    } else if (animationController.animatingCardIndex != null) {
      return _calculateMovingForwardPosition();
    } else {
      return _calculateStaticPosition();
    }
  }

  _CardPosition _calculateAnimatingPosition() {
    final animationValue = animationController.controller.value;

    if (animationValue <= 0.5) {
      final phase1Progress = animationValue * 2;
      return _CardPosition(
        topOffset:
            _BillsPositionCalculator.getTopOffset(0) -
            (_BillsAnimationConstants.liftHeight * phase1Progress),
        horizontalInset: _BillsPositionCalculator.getHorizontalInset(0),
      );
    } else {
      final phase2Progress = (animationValue - 0.5) * 2;
      final startTop =
          _BillsPositionCalculator.getTopOffset(0) -
          _BillsAnimationConstants.liftHeight;
      final endTop = _BillsPositionCalculator.getTopOffset(2);

      final startInset = _BillsPositionCalculator.getHorizontalInset(0);
      final endInset = _BillsPositionCalculator.getHorizontalInset(2);

      return _CardPosition(
        topOffset: startTop + ((endTop - startTop) * phase2Progress),
        horizontalInset:
            startInset + ((endInset - startInset) * phase2Progress),
      );
    }
  }

  _CardPosition _calculateMovingForwardPosition() {
    final animationValue = animationController.controller.value;

    if (animationValue > 0.3) {
      final moveProgress = (animationValue - 0.3) / 0.7;
      final targetPosition = stackPosition == 0 ? 0 : stackPosition - 1;

      final currentTop = _BillsPositionCalculator.getTopOffset(stackPosition);
      final targetTop = _BillsPositionCalculator.getTopOffset(targetPosition);

      final currentInset = _BillsPositionCalculator.getHorizontalInset(
        stackPosition,
      );
      final targetInset = _BillsPositionCalculator.getHorizontalInset(
        targetPosition,
      );

      return _CardPosition(
        topOffset: currentTop + ((targetTop - currentTop) * moveProgress),
        horizontalInset:
            currentInset + ((targetInset - currentInset) * moveProgress),
      );
    }

    return _calculateStaticPosition();
  }

  _CardPosition _calculateStaticPosition() {
    return _CardPosition(
      topOffset: _BillsPositionCalculator.getTopOffset(stackPosition),
      horizontalInset: _BillsPositionCalculator.getHorizontalInset(
        stackPosition,
      ),
    );
  }
}

class _BillsAnimationController {
  late final AnimationController controller;
  final VoidCallback onAnimationComplete;
  final VoidCallback onReorderRequired;

  int? animatingCardIndex;
  bool hasMovedToBack = false;
  bool isAnimating = false;

  _BillsAnimationController({
    required TickerProvider vsync,
    required this.onAnimationComplete,
    required this.onReorderRequired,
  }) {
    controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: vsync,
    );

    controller.addListener(() {
      if (controller.value >= 0.5 && !hasMovedToBack) {
        onReorderRequired();
      }
    });

    controller.addStatusListener((status) {
      if (status == AnimationStatus.forward) {
        isAnimating = true;
      } else if (status == AnimationStatus.completed) {
        onAnimationComplete();
      }
    });
  }

  void setAnimatingCardIndex(int? index) {
    animatingCardIndex = index;
  }

  void setHasMovedToBack(bool value) {
    hasMovedToBack = value;
  }

  void forward() {
    controller.forward();
  }

  void reset() {
    animatingCardIndex = null;
    isAnimating = false;
    hasMovedToBack = false;
    controller.reset();
  }

  void dispose() {
    controller.dispose();
  }
}

class _BillsPositionCalculator {
  static double getTopOffset(int stackPosition) {
    return stackPosition * 12.0;
  }

  static double getHorizontalInset(int stackPosition) {
    return stackPosition * 8.0;
  }
}

class _BillsAnimationConstants {
  static const double cardHeight = 80.0;
  static const double stackHeight = cardHeight + 20;
  static const double liftHeight = 80.0;
}

class _CardData {
  final int cardIndex;
  final int stackPosition;
  final Map<String, String> bill;
  final bool isAnimating;
  final bool isFrontCard;

  _CardData({
    required this.cardIndex,
    required this.stackPosition,
    required this.bill,
    required this.isAnimating,
    required this.isFrontCard,
  });
}

class _CardPosition {
  final double topOffset;
  final double horizontalInset;

  _CardPosition({required this.topOffset, required this.horizontalInset});
}

class _EmptyStateWidget extends StatelessWidget {
  const _EmptyStateWidget();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _BillsAnimationConstants.stackHeight,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              size: 40,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            Text(
              'All bills cleared for now!',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
