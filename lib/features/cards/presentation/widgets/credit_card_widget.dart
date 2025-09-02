import 'package:flutter/material.dart';

class CreditCardWidget extends StatelessWidget {
  final String bank;
  final String cardName;
  final String cardNumber;
  final String expiry;
  final String holder;
  final Gradient? gradient;
  final String? network;

  const CreditCardWidget({
    super.key,
    required this.bank,
    required this.cardName,
    required this.cardNumber,
    required this.expiry,
    required this.holder,
    this.gradient,
    this.network,
  });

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

  Widget _networkLogo(String? network) {
    IconData icon;
    switch (network?.toLowerCase()) {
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
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient:
            gradient ??
            const LinearGradient(
              colors: [Color(0xFF4E54C8), Color(0xFF8F94FB)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              /// Bank/Network logo
              _networkLogo(network),
              const SizedBox(width: 6),
              /// Card Name
              Text(
                bank,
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
            cardNumber,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              letterSpacing: 3,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          /// Holder & expiry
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
                    holder,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              /// expiry
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "VALID THRU",
                    style: TextStyle(color: Colors.white70, fontSize: 10),
                  ),
                  Text(
                    expiry,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
