import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/card_repository.dart';
import '../domain/credit_card.dart';

final cardRepositoryProvider = Provider<CardRepository>((ref) {
  return const MockCardRepository();
});

final cardsProvider = FutureProvider<List<CreditCard>>((ref) async {
  final repo = ref.watch(cardRepositoryProvider);
  return repo.fetchCards();
});
