import 'package:flutter/material.dart';
import '../../../core/utils/card_gradient.dart';
import 'widgets/credit_card_widget.dart';
import '../domain/credit_card.dart';
import 'widgets/details_card.dart';
import 'widgets/reward_section.dart';

class CardDetailScreen extends StatelessWidget {
  final CreditCard card;

  const CardDetailScreen({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(card.name, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        iconTheme: const IconThemeData(color: Colors.white), 
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// credit card UI
            CreditCardWidget(
              bank: card.bank,
              cardName: card.name,
              cardNumber: card.cardNumber,
              expiry: card.expiry,
              holder: card.holder,
              network: card.network,
              gradient: buildCardGradient(card),
            ),

            /// Details + Rewards
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  DetailsCard(card: card),
                  const SizedBox(height: 16),
                  RewardsSection(benefits: card.benefits), 
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}