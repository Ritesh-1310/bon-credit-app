import 'package:flutter/material.dart';
import 'dart:math';

import '../../features/cards/domain/credit_card.dart';

LinearGradient buildCardGradient(CreditCard card) {
  final baseColors = {
    'icici': [
      const Color.fromARGB(255, 178, 152, 125),
      const Color.fromARGB(255, 231, 216, 195),
    ],
    'hdfc': [const Color(0xFF4E54C8), const Color(0xFF8F94FB)],
    'sbi': [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
    'axis': [const Color(0xFF4CAF50), const Color(0xFF81C784)],
    'kotak': [const Color(0xFFEF5350), const Color(0xFFFFCDD2)],
  };

  final lowerBank = card.bank.toLowerCase();
  final colors = baseColors.entries
      .firstWhere(
        (e) => lowerBank.contains(e.key),
        orElse: () => MapEntry('default', [Colors.deepPurple, Colors.indigo]),
      )
      .value;

  final rng = Random(card.id.hashCode);
  final topColor = Color.lerp(
    colors[0],
    Colors.white,
    rng.nextDouble() * 0.1,
  )!;
  final bottomColor = Color.lerp(
    colors[1],
    Colors.black,
    rng.nextDouble() * 0.1,
  )!;

  return LinearGradient(
    colors: [topColor, bottomColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
