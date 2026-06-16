import 'package:flutter/material.dart';

class User {
  final String id;
  final String name;
  final Color avatarColor;

  User({required this.id, required this.name, required this.avatarColor});
}

class Message {
  final String id;
  final String text;
  final DateTime timestamp;
  final bool isMe;

  Message({required this.id, required this.text, required this.timestamp, required this.isMe});
}

class Chat {
  final String id;
  final User contact;
  final List<Message> messages;
  int unreadCount;

  Chat({required this.id, required this.contact, required this.messages, this.unreadCount = 0});

  Message? get lastMessage => messages.isNotEmpty ? messages.last : null;
}