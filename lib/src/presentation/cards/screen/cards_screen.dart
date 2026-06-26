import 'package:bon/src/presentation/widgets/coming_soon_widget.dart';
import 'package:flutter/material.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonWidget(
      title: 'CARDS COMING SOON',
      subtitle: 'Manage all your credit cards in one place.',
      icon: Icons.credit_card_outlined,
    );
  }
}
