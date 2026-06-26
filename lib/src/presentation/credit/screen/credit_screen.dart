import 'package:bon/src/presentation/widgets/coming_soon_widget.dart';
import 'package:flutter/material.dart';

class CreditScreen extends StatelessWidget {
  const CreditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonWidget(
      title: 'CREDIT COMING SOON',
      subtitle: 'Track your credit score, reports, and insights.',
      icon: Icons.credit_score_outlined,
    );
  }
}
