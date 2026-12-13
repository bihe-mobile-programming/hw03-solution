import 'package:flutter/material.dart';
import 'package:telegram_clone/models/chat.dart';
import 'package:telegram_clone/screens/widgets/home_chat_item.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key, required this.chats});

  final  List<Chat> chats;

  @override
  Widget build(BuildContext context) {
      return Column(
        children: [
          // One row for each chat in the list above.
          for (Chat chat in chats) HomeChatItem(chat: chat),
        ],
      );

  }
}

