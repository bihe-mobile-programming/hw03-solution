import 'package:flutter/material.dart';
import 'package:telegram_clone/models/chat.dart';
import 'package:telegram_clone/screens/widgets/home_chat_item.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key, required this.chats});

  final List<Chat> chats;

  @override
  Widget build(BuildContext context) {
    if (chats.isEmpty) {
      return const Center(
        child: Text(
          'The chat list is empty',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      );
    }

    return ListView.builder(
      // Space for the bottom bar and the new chat button,
      // so they do not cover the last chat.
      padding: EdgeInsets.only(bottom: 160),
      itemCount: chats.length,
      itemBuilder: (context, index) => HomeChatItem(chat: chats[index]),
    );
  }
}
