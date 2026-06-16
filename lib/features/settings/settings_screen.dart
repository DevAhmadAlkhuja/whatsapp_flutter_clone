import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          const ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            leading: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.grey,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
            ),
            title: Text('My Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            subtitle: Text('Hey there! I am using WhatsApp.', style: TextStyle(color: Colors.grey)),
            trailing: Icon(Icons.qr_code, color: Color(0xFF075E54)),
          ),
          const Divider(thickness: 0.5),
          _buildSettingsItem(Icons.key, 'Account', 'Security notifications, change number'),
          _buildSettingsItem(Icons.lock, 'Privacy', 'Block contacts, disappearing messages'),
          _buildSettingsItem(Icons.chat, 'Chats', 'Theme, wallpapers, chat history'),
          _buildSettingsItem(Icons.notifications, 'Notifications', 'Message, group & call tones'),
          _buildSettingsItem(Icons.data_usage, 'Storage and data', 'Network usage, auto-download'),
          _buildSettingsItem(Icons.help_outline, 'Help', 'Help center, contact us, privacy policy'),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Padding(
        padding: const EdgeInsets.only(top: 8.0, bottom: 8.0, left: 8.0),
        child: Icon(icon, color: Colors.grey.shade600, size: 28),
      ),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
      onTap: () {},
    );
  }
}