import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/assets.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/screens/contacts.dart';
import 'package:telegram_clone/screens/home.dart';
import 'package:telegram_clone/screens/profile.dart';
import 'package:telegram_clone/screens/settings.dart';
import 'package:telegram_clone/widgets/avatar.dart';
import 'package:telegram_clone/widgets/bottom_navigation_bar.dart';
import 'package:telegram_clone/widgets/bottom_navigation_bar_item.dart';

class Tabs extends StatefulWidget {
  const Tabs({super.key});

  @override
  State<Tabs> createState() => _TabsState();
}

class _TabsState extends State<Tabs> {
  User currentUser = getMe();
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          Home(title: 'Telegram'),
          Contacts(),
          Settings(),
          Profile(user: currentUser),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        items: [
          BottomNavBarItem(
            title: 'Chats',
            isSelected: _selectedIndex == 0,
            onTap: () => _onItemTapped(0),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2, horizontal: 1),
              child: _selectedIndex == 0
                  ? Image.asset(chatsTabSelected)
                  : Image.asset(chatsTab),
            ),
          ),
          BottomNavBarItem(
            title: 'Contacts',
            isSelected: _selectedIndex == 1,
            onTap: () => _onItemTapped(1),
            child: Container(
              padding: EdgeInsets.all(2),
              child: _selectedIndex == 1
                  ? Image.asset(contactsTabSelected)
                  : Image.asset(contactsTab),
            ),
          ),
          BottomNavBarItem(
            title: 'Settings',
            isSelected: _selectedIndex == 2,
            onTap: () => _onItemTapped(2),
            child: Container(
              padding: EdgeInsets.all(2),
              child: _selectedIndex == 2
                  ? Image.asset(settingsTabSelected)
                  : Image.asset(settingsTab),
            ),
          ),
          BottomNavBarItem(
            title: 'Profile',
            isSelected: _selectedIndex == 3,
            onTap: () => _onItemTapped(3),
            isProfile: true,
            child: profileTabIcon(currentUser),
          ),
        ],
      ),
    );
  }
}

// The user's picture with the unread badge, for the Profile tab.
Widget profileTabIcon(User user) {
  return Stack(
    alignment: .bottomCenter,
    children: [
      Avatar(
        userName: user.name,
        radius: 12,
        imageUrl: user.avatarUrl,
      ),
      Positioned(
        left: 14,
        bottom: 11,
        child: Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            shape: .circle,
            color: Colors.white,
          ),
          child: Center(
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: 2,
                horizontal: 4,
              ),
              decoration: BoxDecoration(
                shape: .circle,
                color: primaryBlue,
              ),
              child: Text(
                '1',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.2,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
