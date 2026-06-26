import 'package:bon/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class BillsSectionHeader extends StatelessWidget {
  final String title;
  final String count;

  const BillsSectionHeader({
    super.key,
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.sectionHeader),
        Text(count, style: AppTextStyles.billCount),
      ],
    );
  }
}
