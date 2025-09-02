import 'package:flutter/material.dart';
import '../../../../core/utils/card_gradient.dart';
import '../../../cards/domain/credit_card.dart';

class CardTile extends StatelessWidget {
  final CreditCard card;
  final VoidCallback? onTap;

  const CardTile({super.key, required this.card, this.onTap});

  Widget _chipIcon() {
    return Container(
      width: 50,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: Colors.yellow.shade700,
      ),
    );
  }

  Widget _networkLogo(String network) {
    IconData icon;
    switch (network.toLowerCase()) {
      case 'visa':
        icon = Icons.credit_card;
        break;
      case 'mastercard':
        icon = Icons.credit_card;
        break;
      case 'rupay':
        icon = Icons.payment;
        break;
      default:
        icon = Icons.account_balance;
    }
    return Icon(icon, color: Colors.white, size: 22); 
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: buildCardGradient(card),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Card Name
              Row(
                children: [
                  /// Bank/Network logo
                  _networkLogo(card.network),
                  const SizedBox(width: 6),
                  /// Card Name
                  Text(
                    card.bank,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              /// Chip Icon
              _chipIcon(),
              const SizedBox(height: 20),
              /// Card number
              Text(
                card.cardNumber.replaceRange(0, 12, "**** **** ****"),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Card Holder Name
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "CARD HOLDER",
                        style: TextStyle(color: Colors.white70, fontSize: 10),
                      ),

                      Text(
                        card.holder,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  /// Expiry
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "VALID THRU",
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        card.expiry,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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
