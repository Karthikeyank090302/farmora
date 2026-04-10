// lib/features/chatbot/providers/chatbot_provider.dart
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../models/chat_message_model.dart';

// ── Chatbot State ────────────────────────────────────────────────────────────
class ChatbotState {
  final List<ChatMessage> messages;
  final bool isLoading;
  final String? error;

  const ChatbotState({
    this.messages = const [],
    this.isLoading = false,
    this.error,
  });

  ChatbotState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
    String? error,
  }) {
    return ChatbotState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// ── Chatbot Notifier ─────────────────────────────────────────────────────────
class ChatbotNotifier extends StateNotifier<ChatbotState> {
  ChatbotNotifier() : super(const ChatbotState()) {
    _addWelcome();
  }

  void _addWelcome() {
    state = state.copyWith(
      messages: [
        ChatMessage.assistant(
          '🌿 **Namaste!** I\'m **Krishi AI**, your personal farming assistant.\n\n'
          'I can help you with:\n'
          '• 🥦 Finding fresh seasonal produce\n'
          '• 🌱 Farming tips and crop advice\n'
          '• 🧴 Fertilizer and pesticide guidance\n'
          '• 📦 Order tracking and support\n'
          '• 🌾 Soil health and cultivation tips\n\n'
          'How can I help you today?',
        ),
      ],
    );
  }

  Future<void> sendMessage(String userText) async {
    if (userText.trim().isEmpty) return;

    final userMsg = ChatMessage.user(userText.trim());
    final loadingMsg = ChatMessage.assistant('', isLoading: true);

    state = state.copyWith(
      messages: [...state.messages, userMsg, loadingMsg],
      isLoading: true,
      error: null,
    );

    try {
      final response = await _callAnthropicApi(userText.trim());

      final msgs = [...state.messages]..removeWhere((m) => m.isLoading);
      msgs.add(ChatMessage.assistant(response));

      state = state.copyWith(messages: msgs, isLoading: false);
    } catch (e) {
      final msgs = [...state.messages]..removeWhere((m) => m.isLoading);
      msgs.add(ChatMessage.assistant(
        '⚠️ Sorry, I couldn\'t connect right now. '
        'Please check your internet connection and try again.',
      ));
      state = state.copyWith(
        messages: msgs,
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<String> _callAnthropicApi(String userMessage) async {
    // ── Read API key securely from .env ──────────────────────
    final apiKey = dotenv.env['ANTHROPIC_API_KEY'] ?? '';

    if (apiKey.isEmpty || apiKey == 'your-api-key-here') {
      return '⚙️ **Setup required:** Please add your Anthropic API key to the `.env` file.\n\n'
          'Open `.env` in the project root and set:\n'
          '`ANTHROPIC_API_KEY=sk-ant-api03-...`\n\n'
          'Get your key at **console.anthropic.com**';
    }

    // Build conversation history (exclude loading/system messages)
    final history = state.messages
        .where((m) => !m.isLoading)
        .map((m) => {
              'role': m.role == MessageRole.user ? 'user' : 'assistant',
              'content': m.content,
            })
        .toList();

    final response = await http
        .post(
          Uri.parse('https://api.anthropic.com/v1/messages'),
          headers: {
            'Content-Type': 'application/json',
            'x-api-key': apiKey,               // ✅ Loaded from .env, never hardcoded
            'anthropic-version': '2023-06-01',
          },
          body: jsonEncode({
            'model': 'claude-sonnet-4-20250514',
            'max_tokens': 1024,
            'system': '''You are Krishi AI, an expert agricultural assistant for Farmora — 
an Indian farm-to-table e-commerce platform. You help farmers and customers with:
- Seasonal produce advice (Indian seasons: Kharif, Rabi, Zaid)
- Soil health, fertilizers, pesticides (prefer organic options first)
- Crop diseases and remedies with practical solutions
- Order tracking, product recommendations on Farmora
- General farming tips for Indian agriculture
- Irrigation and water management techniques
- Government schemes for farmers (PM-KISAN, Soil Health Card, etc.)
- Post-harvest storage and value addition tips

Keep responses friendly, practical and concise. Use emojis sparingly for key points.
Respond in English. For technical farming terms, add brief explanations in parentheses.
Focus on Indian agricultural context — Tamil Nadu, Maharashtra, Punjab, UP regions especially.
When recommending products, suggest organic/natural options before chemical ones.''',
            'messages': history,
          }),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final content = data['content'] as List<dynamic>;
      return content
          .where((c) => c['type'] == 'text')
          .map((c) => c['text'] as String)
          .join('\n');
    } else if (response.statusCode == 401) {
      return '🔑 **Invalid API key.** Please check your `.env` file.\n\n'
          'Make sure `ANTHROPIC_API_KEY` is set correctly.';
    } else if (response.statusCode == 429) {
      return '⏳ **Rate limit reached.** Please wait a moment and try again.';
    } else {
      throw Exception('API error ${response.statusCode}: ${response.body}');
    }
  }

  void clearChat() {
    state = const ChatbotState();
    _addWelcome();
  }
}

final chatbotProvider =
    StateNotifierProvider<ChatbotNotifier, ChatbotState>((ref) {
  return ChatbotNotifier();
});
