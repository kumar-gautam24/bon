import 'package:bon/core/constants/app_colors.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum BillStatus {
  paid(AppColors.successGreen, 'Paid'),
  pending(AppColors.warningOrange, 'Pending'),
  overdue(AppColors.errorRed, 'Overdue');

  const BillStatus(this.color, this.displayText);

  final Color color;
  final String displayText;
}

enum CardBrand {
  visa(
    [Color(0xFF1A1F71), Color(0xFF0F4C75)],
    'VISA',
    Color(0xFF1A1F71),
    'visa',
  ),
  mastercard(
    [Color(0xFFEB001B), Color(0xFFFF5F00)],
    'MC',
    Color(0xFFEB001B),
    'mastercard',
  ),
  amex(
    [Color(0xFF006FCF), Color(0xFF0099CC)],
    'AMEX',
    Color(0xFF006FCF),
    'amex',
  ),
  generic(
    [AppColors.grey, Color(0xFF757575)],
    'CARD',
    AppColors.grey,
    'generic',
  );

  const CardBrand(
    this.gradientColors,
    this.displayText,
    this.primaryColor,
    this.brandName,
  );

  final List<Color> gradientColors;
  final String displayText;
  final Color primaryColor;
  final String brandName;

  static CardBrand fromString(String? brand) {
    return switch (brand?.toLowerCase()) {
      'visa' => CardBrand.visa,
      'mastercard' => CardBrand.mastercard,
      'amex' => CardBrand.amex,
      _ => CardBrand.generic,
    };
  }
}

class BillModel extends Equatable {
  final String? cardholderName;
  final String? maskedCardNumber;
  final String? expiryDate;
  final String? cardType;
  final String? amount;
  final String? dueDate;
  final BillStatus? status;
  final CardBrand? cardBrand;

  const BillModel({
    this.cardholderName,
    this.maskedCardNumber,
    this.expiryDate,
    this.cardType,
    this.amount,
    this.dueDate,
    this.status,
    this.cardBrand,
  });

  @override
  List<Object?> get props => [
    cardholderName,
    maskedCardNumber,
    expiryDate,
    cardType,
    amount,
    dueDate,
    status,
    cardBrand,
  ];
}

class MockDataService {
  static List<BillModel> getBills() {
    return [
      const BillModel(
        cardholderName: 'John Smith',
        maskedCardNumber: '**** **** **** 1234',
        expiryDate: '12/26',
        cardType: 'Credit Card',
        amount: '\$234.50',
        dueDate: 'Due Sep 15, 2024',
        status: BillStatus.paid,
        cardBrand: CardBrand.mastercard,
      ),
      const BillModel(
        cardholderName: 'Sarah Johnson',
        maskedCardNumber: '**** **** **** 5678',
        expiryDate: '08/27',
        cardType: 'Credit Card',
        amount: '\$89.20',
        dueDate: 'Due Sep 22, 2024',
        status: BillStatus.pending,
        cardBrand: CardBrand.visa,
      ),
      const BillModel(
        cardholderName: 'Mike Davis',
        maskedCardNumber: '**** **** **** 9012',
        expiryDate: '03/25',
        cardType: 'Credit Card',
        amount: '\$156.75',
        dueDate: 'Due Aug 30, 2024',
        status: BillStatus.overdue,
        cardBrand: CardBrand.visa,
      ),
    ];
  }
}
