import 'package:flutter/material.dart';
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
    List<BottomNavBarItem> navBarItems = [
      BottomNavBarItem(
        title: 'Chats',
        isProfile: false,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 2, horizontal: 1),
          child: _selectedIndex == 0
              ? Image.asset('assets/images/chats_selected.png')
              : Image.asset('assets/images/chats.png'),
        ),
      ),
      BottomNavBarItem(
        title: 'Contacts',
        isProfile: false,
        onItemTapped: () {},
        child: Container(
          padding: EdgeInsets.all(2),
          child: _selectedIndex == 1
              ? Image.asset('assets/images/contacts_selected.png')
              : Image.asset('assets/images/contacts.png'),
        ),
      ),
      BottomNavBarItem(
        title: 'Settings',
        isProfile: false,
        onItemTapped: () {},
        child: Container(
          padding: EdgeInsets.all(2),
          child: _selectedIndex == 2
              ? Image.asset('assets/images/settings_selected.png')
              : Image.asset('assets/images/settings.png'),
        ),
      ),
      BottomNavBarItem(
        title: 'Profile',
        isProfile: true,
        onItemTapped: () {},
        child: Stack(
          alignment: .bottomCenter,
          children: [
            Avatar(
              userName: currentUser.name,
              radius: 12,
              imageUrl: currentUser.avatarUrl,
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
        ),
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomePage(title: 'Telegram'),
          Contacts(),
          Settings(),
          Profile(user: currentUser),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
        navBarItems: navBarItems,
      ),
    );
  }
}
