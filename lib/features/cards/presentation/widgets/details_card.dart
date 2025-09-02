import 'package:flutter/material.dart';
import '../../domain/credit_card.dart';
import 'detail_row.dart';

class DetailsCard extends StatelessWidget {
  final CreditCard card;

  const DetailsCard({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Card Details",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 12),
            DetailRow(title: "Bank", value: card.bank, icon: Icons.account_balance),
            DetailRow(title: "Card Name", value: card.name, icon: Icons.credit_card),
            DetailRow(title: "Interest Rate", value: "${card.apr}%", icon: Icons.percent),
            DetailRow(title: "Annual Fee", value: card.annualFee, icon: Icons.attach_money),
          ],
        ),
      ),
    );
  }
}