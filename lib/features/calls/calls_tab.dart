import 'package:flutter/material.dart';

class CallsTab extends StatelessWidget {
  const CallsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // Create Call Link
        const ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: Color(0xFF075E54),
            child: Icon(Icons.link, color: Colors.white, size: 28),
          ),
          title: Text('Create call link', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text('Share a link for your WhatsApp call', style: TextStyle(color: Colors.grey)),
        ),
        
        // Divider
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text('Recent', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
        ),

        // Call Logs
        _buildCallItem('Johny Bro', 'Yesterday, 10:07 AM', Icons.call_made, Colors.green, Icons.call, 'https://i.pravatar.cc/150?img=12'),
        _buildCallItem('Flutter Devs', 'Yesterday, 8:30 AM', Icons.call_missed, Colors.red, Icons.videocam, 'https://i.pravatar.cc/150?img=14'),
        _buildCallItem('Betty Manager', 'Monday, 5:00 PM', Icons.call_received, Colors.green, Icons.call, 'https://i.pravatar.cc/150?img=5'),
      ],
    );
  }

  Widget _buildCallItem(String name, String time, IconData statusIcon, Color statusColor, IconData typeIcon, String imageUrl) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        radius: 24,
        backgroundImage: NetworkImage(imageUrl),
      ),
      title: Text(
        name,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: statusColor == Colors.red ? Colors.red : Colors.black),
      ),
      subtitle: Row(
        children: [
          Icon(statusIcon, size: 16, color: statusColor),
          const SizedBox(width: 4),
          Text(time, style: const TextStyle(color: Colors.grey)),
        ],
      ),
      trailing: IconButton(
        icon: Icon(typeIcon, color: const Color(0xFF075E54)),
        onPressed: () {},
      ),
    );
  }
}