import 'package:flutter/material.dart';
import 'package:telegram_clone/models/user.dart';

class ContactsListItem extends StatelessWidget {
  const ContactsListItem({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        spacing: 13,
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(user.avatarUrl ?? 'EN'),
          ),
          Column(
            crossAxisAlignment: .start,
            children: [
              Text(user.name),
              Text(user.lastSeen)
            ],
          ),
        ],
      ),
    );
  }
}
