import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../chat_detail/chat_detail_screen.dart';

class ChatSearchDelegate extends SearchDelegate {
  @override
  List<Widget> buildActions(BuildContext context) {
    return [IconButton(icon: const Icon(Icons.clear), onPressed: () => query = '')];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildSearchResults(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildSearchResults(context);

  Widget _buildSearchResults(BuildContext context) {
    final results = context.read<AppProvider>().searchChats(query);
    if (results.isEmpty) return const Center(child: Text("No chats found."));

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final chat = results[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: chat.contact.avatarColor,
            child: Text(chat.contact.name[0], style: const TextStyle(color: Colors.white)),
          ),
          title: Text(chat.contact.name),
          subtitle: Text(chat.lastMessage?.text ?? ''),
          onTap: () {
            close(context, null);
            Navigator.push(context, MaterialPageRoute(builder: (_) => ChatDetailScreen(chat: chat)));
          },
        );
      },
    );
  }
}