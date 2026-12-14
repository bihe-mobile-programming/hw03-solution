import 'package:flutter/material.dart';
import 'package:telegram_clone/models/chat.dart';
import 'package:telegram_clone/screens/widgets/home_chat_item.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key, required this.chats});

  final List<Chat> chats;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) => HomeChatItem(chat: chats[index]),
      ),
    );
  }
}
