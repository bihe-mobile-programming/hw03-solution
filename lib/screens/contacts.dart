import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';

class Contacts extends StatelessWidget {
  const Contacts({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Contacts',
        style: TextStyle(fontSize: 80),
        textAlign: .center,
      ),
    );
  }
}

class ContactsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ContactsAppBar({
    super.key,
  });


  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: profileBackground,
      title: Text('Contacts'),
      actions: [
        IconButton(onPressed: () {}, icon: SizedBox(width: 20, height: 14,child: Image.asset('assets/images/contacts_order.png'),))
      ],
    );
  }
}
