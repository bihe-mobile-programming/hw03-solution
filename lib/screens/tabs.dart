import 'package:flutter/material.dart';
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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomePage(title: 'Telegram'),
          Contacts(),
          Settings(),
          ProfileBody(user: getMe())
        ],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}
