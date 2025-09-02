import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/app_router.dart';
import '../providers/cards_providers.dart';
import 'widgets/card_tile.dart';
import '../domain/credit_card.dart';
import '../../../common/widgets/empty_state.dart';

class CardsScreen extends ConsumerWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardsAsync = ref.watch(cardsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Credit Cards', style: TextStyle(color: Colors.white,),),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            tooltip: 'AI Chat',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.chat),
            icon: const Icon(Icons.smart_toy_outlined, color: Colors.white,),
          ),
        ],
      ),
      body: cardsAsync.when(
        data: (cards) => _CardsList(cards: cards),
        error: (e, _) => EmptyState(
          title: 'Couldn’t load cards',
          message: e.toString(),
          action: ElevatedButton(
            onPressed: () => ref.refresh(cardsProvider),
            child: const Text('Retry'),
          ),
        ),
        loading: () => const LinearProgressIndicator(),
      ),
    );
  }
}

class _CardsList extends StatelessWidget {
  final List<CreditCard> cards;
  const _CardsList({required this.cards});

  @override
  Widget build(BuildContext context) {
    if (cards.isEmpty) {
      return const EmptyState(
        title: 'No cards available',
        message: 'Please check back later.',
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 25),
      child: ListView.builder(
        itemCount: cards.length,
        itemBuilder: (context, i) {
          final card = cards[i];
          return CardTile(
            card: card,
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.cardDetail,
              arguments: card,
            ),
          );
        },
      ),
    );
  }
}
