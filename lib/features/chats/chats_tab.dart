import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../chat_detail/chat_detail_screen.dart';

class ChatsTab extends StatelessWidget {
  const ChatsTab({super.key});

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    if (time.day == now.day && time.month == now.month && time.year == now.year) {
      return "${time.hour > 12 ? time.hour - 12 : time.hour}:${time.minute.toString().padLeft(2, '0')} ${time.hour >= 12 ? 'PM' : 'AM'}";
    }
    return "Yesterday";
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final chats = provider.chats;

    return ListView.builder(
      itemCount: chats.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return ListTile(
            leading: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Icon(Icons.archive_outlined, color: Color(0xFF075E54)),
            ),
            title: Text(
              provider.translate('archived'),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            trailing: const Text('7', style: TextStyle(color: Color(0xFF075E54), fontWeight: FontWeight.bold)),
          );
        }

        final chat = chats[index - 1];
        final lastMsg = chat.lastMessage;

        return ListTile(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ChatDetailScreen(chat: chat)),
          ),
          leading: CircleAvatar(
            radius: 24,
            backgroundColor: chat.contact.avatarColor,
            child: Text(
              chat.contact.name[0].toUpperCase(),
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          title: Text(
            chat.contact.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Row(
            children: [
              if (lastMsg != null && lastMsg.isMe) 
                const Icon(Icons.done_all, size: 16, color: Colors.blue),
              if (lastMsg != null && lastMsg.isMe) 
                const SizedBox(width: 4),
              Expanded(
                child: Text(
                  lastMsg?.text ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                lastMsg != null ? _formatTime(lastMsg.timestamp) : '',
                style: TextStyle(
                  fontSize: 12,
                  color: chat.unreadCount > 0 ? const Color(0xFF25D366) : Colors.grey,
                ),
              ),
              if (chat.unreadCount > 0)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0xFF25D366),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    chat.unreadCount.toString(),
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}