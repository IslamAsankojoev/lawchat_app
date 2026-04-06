import 'package:flutter/material.dart';

const List<Map<String, String>> chatItems = [
  {"title": "Как быстро открыть свой ИП"},
  {"title": "Можно ли изменить имя в паспорте"},
  {"title": "Как получить ID карту"},
];

class ChatItem {
  const ChatItem(this.label, this.icon, this.selectedIcon);

  final String label;
  final Widget icon;
  final Widget selectedIcon;
}

const List<ChatItem> chatItemsList = <ChatItem>[
  ChatItem(
    'Как быстро открыть свой ИП',
    Icon(Icons.chat_rounded),
    Icon(Icons.chat),
  ),
  ChatItem(
    'Можно ли изменить имя в паспорте очень длинное название',
    Icon(Icons.chat_rounded),
    Icon(Icons.chat),
  ),
  ChatItem(
    'Как получить ID карту',
    Icon(Icons.chat_rounded),
    Icon(Icons.chat),
  ),
];
