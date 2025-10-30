import 'package:flutter/material.dart';
import '../services/chat_service.dart';

class ChatProvider extends ChangeNotifier {
  final ChatService _chatService = ChatService();

  final List<Map<String, String>> messages = [
    {
      'sender': 'bot',
      'text': 'Hello 👋, How can I assist you with movies 🎥'
    }
  ];

  bool isLoading = false;

  Future<void> sendMessage(String userMessage) async {
    messages.add({'sender': 'user', 'text': userMessage});
    notifyListeners();

    isLoading = true;
    notifyListeners();

    final reply = await _chatService.sendMessage(userMessage);

    isLoading = false;
    messages.add({'sender': 'bot', 'text': reply});
    notifyListeners();
  }
}
