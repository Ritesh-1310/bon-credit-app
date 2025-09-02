enum Role { user, assistant }

class Message {
  final Role role;
  final String text;

  const Message({required this.role, required this.text});

  Map<String, dynamic> toOpenAIJson() => {
        'role': role == Role.user ? 'user' : 'assistant',
        'content': text,
      };

  static Message fromAssistant(String text) => Message(role: Role.assistant, text: text);
}
