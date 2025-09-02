import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/message.dart';
import '../data/ai_repository.dart';

/// AI repository provider 
final aiRepositoryProvider = Provider<AIRepository>((ref) => OpenAIApiRepository());

/// A small provider that holds whether the AI is currently typing/responding.
/// The UI should watch this provider to show the typing indicator and disable input.
final typingProvider = StateProvider<bool>((ref) => false);

class ChatController extends AsyncNotifier<List<Message>> {
  @override
  Future<List<Message>> build() async {
    // start with empty conversation
    return [];
  }

  /// Send user prompt to the AI. While the AI is generating the reply,
  /// typingProvider will be set to true to block input and show the typing indicator.
  Future<void> send(String prompt) async {
    // If already typing, ignore new sends
    final currentlyTyping = ref.read(typingProvider);
    if (currentlyTyping) return;

    // Append the user's message immediately so the UI shows it right away
    final previous = state.value ?? [];
    final userMessage = Message(role: Role.user, text: prompt);
    state = AsyncData([...previous, userMessage]);

    // Mark typing true (this is what the UI will watch)
    ref.read(typingProvider.notifier).state = true;

    final repo = ref.read(aiRepositoryProvider);

    try {
      // Call the AI repo with the history (not including this new user message;
      // repo implementation adds the prompt itself into the request).
      final reply = await repo.sendMessage(prompt: prompt, history: previous);

      // Append the AI's reply
      final current = state.value ?? [];
      state = AsyncData([...current, reply]);
    } catch (e, st) {
      // On error, append a friendly assistant message (keeps conversation intact)
      final current = state.value ?? [];
      state = AsyncData([
        ...current,
        Message.fromAssistant('Sorry — I couldn’t get a response. Please try again.')
      ]);
      // Optionally log or rethrow if want to bubble up the error...
    } finally {
      // Turn off typing indicator
      ref.read(typingProvider.notifier).state = false;
    }
  }

  void reset() {
    // Clear messages and typing flag
    state = const AsyncData([]);
    ref.read(typingProvider.notifier).state = false;
  }
}

/// The provider you watch to get the chat messages, and whose .notifier you call send() on.
final chatControllerProvider =
    AsyncNotifierProvider<ChatController, List<Message>>(() => ChatController());
