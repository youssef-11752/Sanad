import 'package:flutter/foundation.dart';
import 'package:sanad/features/sanad_assistant/data/sanad_assistant_service.dart';

enum AssistantRole { customer, provider }

class ChatMessage {
  const ChatMessage({
    required this.text,
    required this.isUser,
    required this.createdAt,
  });

  final String text;
  final bool isUser;
  final DateTime createdAt;
}

class SanadAssistantProvider extends ChangeNotifier {
  SanadAssistantProvider({
    required this.role,
    required this.languageCode,
    SanadAssistantService? service,
  }) : _service = service ?? SanadAssistantService();

  final AssistantRole role;
  final String languageCode;
  final SanadAssistantService _service;

  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  String? _error;

  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;
  String? get error => _error;

  String get roleLabel =>
      role == AssistantRole.customer ? 'customer' : 'provider';

  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || _isLoading) return;

    _error = null;
    _messages.add(
      ChatMessage(text: trimmed, isUser: true, createdAt: DateTime.now()),
    );
    _isLoading = true;
    notifyListeners();

    try {
      final reply = await _service.sendMessage(
        message: trimmed,
        role: roleLabel,
        languageCode: languageCode,
      );
      _messages.add(
        ChatMessage(text: reply, isUser: false, createdAt: DateTime.now()),
      );
    } catch (e, stackTrace) {
      debugPrint('Sanad Assistant request failed: $e\n$stackTrace');
      _error = e.toString();
      _messages.add(
        ChatMessage(
          text: languageCode == 'ar'
              ? 'حصل خطأ، حاول تاني بعد شوية.'
              : 'Something went wrong. Please try again.',
          isUser: false,
          createdAt: DateTime.now(),
        ),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
