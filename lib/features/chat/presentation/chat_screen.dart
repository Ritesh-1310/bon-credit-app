import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../chat/providers/chat_providers.dart';
import 'widgets/chat_bubble.dart';
import 'widgets/chat_hint.dart';
import 'widgets/chat_input_field.dart';
import 'widgets/typing_indicator.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleSend() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    // Block sending if AI is typing (read, not watch — we just check now)
    if (ref.read(typingProvider)) return;

    _controller.clear();
    await ref.read(chatControllerProvider.notifier).send(text);
  }

  @override
  Widget build(BuildContext context) {
    final chatAsync = ref.watch(chatControllerProvider);
    final messages = chatAsync.value ?? [];

    // Watch typingProvider so UI rebuilds when typing flag changes
    final isTyping = ref.watch(typingProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Ask AI', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            tooltip: 'Clear chat',
            onPressed: () => ref.read(chatControllerProvider.notifier).reset(),
            icon: const Icon(Icons.delete_outline, color: Colors.white),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E5F5), Color(0xFFEDE7F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: messages.isEmpty && !isTyping
                  ? const ChatHint()
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: messages.length + (isTyping ? 1 : 0),
                      itemBuilder: (_, i) {
                        if (i == messages.length && isTyping) {
                          return const TypingIndicator();
                        }
                        final m = messages[i];
                        return ChatBubble(message: m);
                      },
                    ),
            ),
            SafeArea(
              top: false,
              child: ChatInputField(
                controller: _controller,
                onSend: _handleSend,
                isLoading: isTyping,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
