import 'package:flutter/material.dart';
import '../models/app_models.dart';

final User currentUser = User(id: '0', name: 'Me', avatarColor: Colors.grey);

final List<Chat> initialMockChats = [
  Chat(
    id: '1',
    contact: User(id: '101', name: 'FLUTTER Batch23', avatarColor: Colors.blue),
    unreadCount: 3,
    messages: [
      Message(id: 'm1', text: '+91 90807 69068 added +91 47689...', timestamp: DateTime.now().subtract(const Duration(minutes: 5)), isMe: false),
    ],
  ),
  Chat(
    id: '2',
    contact: User(id: '102', name: 'Ben', avatarColor: Colors.deepOrange),
    messages: [
      Message(id: 'm2', text: 'Hi bruh', timestamp: DateTime.now().subtract(const Duration(minutes: 15)), isMe: false),
    ],
  ),
  Chat(
    id: '3',
    contact: User(id: '103', name: 'Betty Manager', avatarColor: Colors.purple),
    messages: [
      Message(id: 'm3', text: 'Mail it when its done', timestamp: DateTime.now().subtract(const Duration(minutes: 30)), isMe: false),
    ],
  ),
  Chat(
    id: '4',
    contact: User(id: '104', name: 'Mom', avatarColor: Colors.grey),
    messages: [
      Message(id: 'm4', text: 'Had coffee???', timestamp: DateTime.now().subtract(const Duration(minutes: 45)), isMe: false),
    ],
  ),
  Chat(
    id: '5',
    contact: User(id: '105', name: 'Johny Bro', avatarColor: Colors.brown),
    messages: [
      Message(id: 'm5', text: 'Wb the meeting?', timestamp: DateTime.now().subtract(const Duration(hours: 2)), isMe: false),
    ],
  ),
  Chat(
    id: '6',
    contact: User(id: '106', name: 'Flutter Devs', avatarColor: Colors.lightBlue),
    messages: [
      Message(id: 'm6', text: 'Johny: Good mrng guys!', timestamp: DateTime.now().subtract(const Duration(hours: 4)), isMe: false),
    ],
  ),
];