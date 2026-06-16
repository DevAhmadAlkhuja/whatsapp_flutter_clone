import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../data/mock_data.dart';

const Map<String, Map<String, String>> localizedStrings = {
  'en': {
    'chats': 'CHATS', 'status': 'STATUS', 'calls': 'CALLS', 'archived': 'Archived',
    'type_message': 'Message', 'search': 'Search...',
  },
  'ar': {
    'chats': 'الدردشات', 'status': 'الحالة', 'calls': 'المكالمات', 'archived': 'مؤرشفة',
    'type_message': 'رسالة', 'search': 'بحث...',
  }
};

class AppProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');
  Locale get locale => _locale;
  bool get isRtl => _locale.languageCode == 'ar';

  final List<Chat> _chats = List.from(initialMockChats);
  List<Chat> get chats => _chats;

  String translate(String key) {
    return localizedStrings[_locale.languageCode]?[key] ?? key;
  }

  void toggleLanguage() {
    _locale = _locale.languageCode == 'en' ? const Locale('ar') : const Locale('en');
    notifyListeners();
  }

  void sendMessage(String chatId, String text) {
    if (text.trim().isEmpty) return;
    final chatIndex = _chats.indexWhere((c) => c.id == chatId);
    if (chatIndex != -1) {
      _chats[chatIndex].messages.add(
        Message(
          id: DateTime.now().toString(),
          text: text,
          timestamp: DateTime.now(),
          isMe: true,
        ),
      );
      final chat = _chats.removeAt(chatIndex);
      _chats.insert(0, chat);
      notifyListeners();
    }
  }

  List<Chat> searchChats(String query) {
    if (query.isEmpty) return _chats;
    return _chats.where((c) => 
      c.contact.name.toLowerCase().contains(query.toLowerCase()) ||
      (c.lastMessage?.text.toLowerCase().contains(query.toLowerCase()) ?? false)
    ).toList();
  }
}