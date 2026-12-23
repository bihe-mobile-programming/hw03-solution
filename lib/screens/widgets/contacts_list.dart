import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/screens/widgets/contacts_list_item.dart';

class ContactsList extends StatelessWidget {
  const ContactsList({super.key, required this.users});

  final List<User> users;

  @override
  Widget build(BuildContext context) {
    if (users.isEmpty) {
      return const Center(
        child: Text(
          'The contact list is empty',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      );
    }

    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 18, left: 22),
          child: Text(
            'Accounts',
            style: TextStyle(color: primaryBlue),
          ),
        ),
        ...users.map((user) => ContactsListItem(user: user)),
      ],
    );
  }
}
