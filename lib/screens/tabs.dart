import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/screens/contacts.dart';
import 'package:telegram_clone/screens/home.dart';
import 'package:telegram_clone/screens/profile.dart';
import 'package:telegram_clone/screens/settings.dart';
import 'package:telegram_clone/widgets/bottom_navigation_bar.dart';

class Tabs extends StatefulWidget {
  const Tabs({super.key});

  @override
  State<Tabs> createState() => _TabsState();
}

class _TabsState extends State<Tabs> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<PreferredSizeWidget> headers = [
    HomeAppBar(title: 'Telegram'),
    ContactsAppBar(),
    PreferredSize(
      preferredSize: Size.zero,
      child: SizedBox(),
    ),
    ProfileAppBar(user: getMe()),
  ];

  List<Widget> bodies = [
    HomePage(title: 'Telegram'),
    Contacts(),
    Settings(),
    ProfileBody(user: getMe()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileBackground,
      extendBodyBehindAppBar: _selectedIndex == 3,
      extendBody: true,
      appBar: headers[_selectedIndex],
      body: bodies[_selectedIndex],
      bottomNavigationBar: CustomBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}
