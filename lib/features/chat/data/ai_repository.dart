import 'dart:convert';
import 'package:http/http.dart' as http;
import '../domain/message.dart';

abstract class AIRepository {
  Future<Message> sendMessage({
    required String prompt,
    required List<Message> history,
  });
}

/// OpenAI implementation (Chat Completions).
/// Provide API key at runtime:
/// flutter run --dart-define=OPENAI_API_KEY=sk-...
class OpenAIApiRepository implements AIRepository {
  final String _apiKey = const String.fromEnvironment('OPENAI_API_KEY');
  final String model;

  OpenAIApiRepository({this.model = 'gpt-4o-mini'}) {
    if (_apiKey.isEmpty) {
      // Soft check; still allow app to run but calls will fail with 401.
      // You can surface a nicer warning in UI if desired.
    }
  }

  @override
  Future<Message> sendMessage({
    required String prompt,
    required List<Message> history,
  }) async {
    final uri = Uri.parse('https://api.openai.com/v1/chat/completions');

    final messages = <Map<String, dynamic>>[
      {
        'role': 'system',
        'content':
            'You are a concise, friendly assistant inside a credit card comparison app. Keep answers brief and practical.',
      },
      ...history.map((m) => m.toOpenAIJson()),
      Message(role: Role.user, text: prompt).toOpenAIJson(),
    ];

    final payload = {
      'model': model,
      'messages': messages,
      'temperature': 0.3,
      'max_tokens': 300,
    };

    final resp = await http.post(
      uri,
      headers: {
        'Authorization': 'Bearer $_apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(payload),
    );

    if (resp.statusCode >= 200 && resp.statusCode < 300) {
      final body = jsonDecode(resp.body) as Map<String, dynamic>;
      final choices = body['choices'] as List?;
      final content = (choices?.first?['message']?['content'] as String?)?.trim();
      if (content == null || content.isEmpty) {
        return Message.fromAssistant('Hmm, I couldn’t generate a response.');
      }
      return Message.fromAssistant(content);
    } else {
      /// Basic fallback message
      return Message.fromAssistant(
        'API error (${resp.statusCode}). Please check your API key or try again.',
      );
    }
  }
}
