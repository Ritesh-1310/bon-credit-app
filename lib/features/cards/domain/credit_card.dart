import 'package:flutter/foundation.dart';

@immutable
class CreditCard {
  final String id;
  final String name;
  final String bank;
  final double apr;
  final String network;
  final String annualFee;
  final List<String> benefits;

  final String cardNumber;
  final String expiry;
  final String holder;

  const CreditCard({
    required this.id,
    required this.name,
    required this.bank,
    required this.apr,
    required this.network,
    required this.annualFee,
    required this.benefits,
    required this.cardNumber,
    required this.expiry,
    required this.holder,
  });
}
