import 'package:flutter/material.dart';
import '../features/cards/presentation/cards_screen.dart';
import '../features/cards/presentation/card_detail_screen.dart';
import '../features/chat/presentation/chat_screen.dart';
import '../features/cards/domain/credit_card.dart';

class AppRoutes {
  static const cards = '/';
  static const cardDetail = '/card-detail';
  static const chat = '/chat';
}

final Map<String, WidgetBuilder> appRoutes = {
  AppRoutes.cards: (_) => const CardsScreen(),
  AppRoutes.chat: (_) => const ChatScreen(),
  AppRoutes.cardDetail: (context) {
    final card = ModalRoute.of(context)!.settings.arguments as CreditCard;
    return CardDetailScreen(card: card);
  },
};
