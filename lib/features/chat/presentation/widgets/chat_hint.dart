import 'package:flutter/material.dart';

class ChatHint extends StatelessWidget {
  const ChatHint({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.smart_toy_outlined, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text('Chat with AI', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 6),
            const Text(
              'Example: “Which card is better for frequent flyers?”\n'
              'or “Explain APR in simple terms.”',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
