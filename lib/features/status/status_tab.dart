import 'package:flutter/material.dart';

class StatusTab extends StatelessWidget {
  const StatusTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // My Status Section
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Stack(
            children: [
              const CircleAvatar(
                radius: 26,
                backgroundColor: Colors.grey,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'), // صورة وهمية
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF25D366),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, size: 18, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
          title: const Text('My status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: const Text('Tap to add status update', style: TextStyle(color: Colors.grey)),
        ),
        
        // Divider text
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.grey.shade200,
          child: Text('Recent updates', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
        ),

        // Recent Updates List
        _buildStatusItem('Betty Manager', '24 minutes ago', 'https://i.pravatar.cc/150?img=5', true),
        _buildStatusItem('Johny Bro', 'Today, 10:30 AM', 'https://i.pravatar.cc/150?img=12', true),

        // Divider text
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.grey.shade200,
          child: Text('Viewed updates', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
        ),

        // Viewed Updates List
        _buildStatusItem('Mom', 'Yesterday, 9:00 PM', 'https://i.pravatar.cc/150?img=9', false),
      ],
    );
  }

  Widget _buildStatusItem(String name, String time, String imageUrl, bool isRecent) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isRecent ? const Color(0xFF25D366) : Colors.grey.shade400,
            width: 2.5,
          ),
        ),
        child: CircleAvatar(
          radius: 22,
          backgroundImage: NetworkImage(imageUrl),
        ),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      subtitle: Text(time, style: const TextStyle(color: Colors.grey)),
    );
  }
}