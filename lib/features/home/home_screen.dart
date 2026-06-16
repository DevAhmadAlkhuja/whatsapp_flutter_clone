import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../chats/chats_tab.dart';
import '../chats/chat_search.dart';
import '../status/status_tab.dart';
import '../calls/calls_tab.dart';
import '../camera/camera_tab.dart';
import '../settings/settings_screen.dart'; // هذا هو السطر الذي يظهر عليه التنبيه

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return DefaultTabController(
      length: 4,
      initialIndex: 1,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('WhatsApp', style: TextStyle(fontWeight: FontWeight.w600)),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => showSearch(context: context, delegate: ChatSearchDelegate()),
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'lang') provider.toggleLanguage();
                
                // هنا يتم استخدام ملف الإعدادات ليختفي التنبيه تماماً
                if (value == 'settings') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  );
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'lang',
                  child: Text('Switch to ${provider.isRtl ? 'English' : 'Arabic'}'),
                ),
                const PopupMenuItem(
                  value: 'settings', 
                  child: Text('Settings'),
                ),
              ],
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            tabs: [
              const Tab(icon: Icon(Icons.camera_alt)),
              Tab(text: provider.translate('chats')),
              Tab(text: provider.translate('status')),
              Tab(text: provider.translate('calls')),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            CameraTab(),
            ChatsTab(),
            StatusTab(),
            CallsTab(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('New Chat Action Triggered')),
            );
          },
          child: const Icon(Icons.message),
        ),
      ),
    );
  }
}