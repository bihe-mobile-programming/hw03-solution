import 'package:flutter/material.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/screens/widgets/contacts_list_item.dart';

class ContactsList extends StatefulWidget {
  const ContactsList({super.key, required this.users});

  final List<User> users;

  @override
  State<ContactsList> createState() => _ContactsListState();
}

class _ContactsListState extends State<ContactsList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemCount: widget.users.length,
      itemBuilder: (context, index) =>
          ContactsListItem(user: widget.users[index]),
    );
  }
}
