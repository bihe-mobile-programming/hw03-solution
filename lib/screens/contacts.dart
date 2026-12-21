import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/assets.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/screens/contacts_action_button.dart';
import 'package:telegram_clone/screens/widgets/contacts_list.dart';

class Contacts extends StatelessWidget {
  const Contacts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryWhite,
      appBar: ContactsAppBar(),
      body: Padding(
        padding: EdgeInsetsGeometry.only(top: 7, left: 14, right: 14),
        child: Column(
          mainAxisSize: .min,
          spacing: 18,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 9, horizontal: 19),
              decoration: BoxDecoration(
                color: primaryWhite,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                spacing: 18,
                children: [
                  ContactsActionButton(
                    color: secondryBlue,
                    title: 'Invite Friends',
                    child: Image.asset(inviteFriends),
                  ),
                  ContactsActionButton(
                    color: primaryGreen,
                    title: 'Recent Calls',
                    child: Image.asset(callAction),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: primaryWhite,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ContactsList(users: getUsers()),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(right: 6, bottom: 92),
        child: SizedBox(
          width: 46,
          height: 46,
          child: FloatingActionButton(
            heroTag: null,
            onPressed: () {},
            shape: CircleBorder(),
            backgroundColor: primaryBlue,
            child: SizedBox(
              width: 21,
              height: 16,
              child: Image.asset(addContactButton),
            ),
          ),
        ),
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
      backgroundColor: secondaryWhite,
      title: Text('Contacts'),
      actions: [
        IconButton(
          onPressed: () {},
          icon: SizedBox(
            width: 20,
            height: 14,
            child: Image.asset(contactsSortIcon),
          ),
        ),
      ],
    );
  }
}
