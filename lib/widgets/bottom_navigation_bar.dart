import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/models/user.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({
    super.key,
    required this.selectedIndex,
  });

  final int selectedIndex;

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  late User currentUser;

  @override
  void initState() {
    currentUser = getMe();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 14, left: 42, bottom: 22, right: 42),
      child: Container(
        width: 328,
        height: 56,
        decoration: BoxDecoration(
          color: navBarBackground,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5)],
        ),
        child: Padding(
          padding: EdgeInsets.all(4),
          child: Row(
            children: [
              bottomNavBarItem(
                title: 'Chats',
                isSelected: widget.selectedIndex == 0,
                isProfile: false,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 2, horizontal: 1),
                  child: widget.selectedIndex == 0 ? Image.asset('assets/images/chats_selected.png') : Image.asset('assets/images/chats.png'),
                ),
              ),
              bottomNavBarItem(
                title: 'Contacts',
                isSelected: widget.selectedIndex == 1,
                isProfile: false,
                child: Container(
                  padding: EdgeInsets.all(2),
                  child: widget.selectedIndex == 1 ? Image.asset('assets/images/contacts_selected.png') : Image.asset('assets/images/contacts.png'),
                ),
              ),
              bottomNavBarItem(
                title: 'Settings',
                isSelected: widget.selectedIndex == 2,
                isProfile: false,
                child: Container(
                  padding: EdgeInsets.all(2),
                  child: widget.selectedIndex == 2 ? Image.asset('assets/images/settings_selected.png') : Image.asset('assets/images/settings.png'),
                ),
              ),
              bottomNavBarItem(
                title: 'Profile',
                isSelected: widget.selectedIndex == 3,
                isProfile: true,
                child: Stack(
                  alignment: .bottomCenter,
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundImage: currentUser.avatarUrl != null
                          ? NetworkImage(currentUser.avatarUrl!)
                          : null,
                      child: currentUser.avatarUrl == null
                      // needs more work
                          ? Text(
                              currentUser.name.split(' ').first[0] +
                                  currentUser.name.split(' ').last[0],
                            )
                          : null,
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
                              color: telegramBlue,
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
            ],
          ),
        ),
      ),
    );
  }
}

Widget bottomNavBarItem({
  required Widget child,
  required String title,
  required bool isSelected,
  required bool isProfile,
}) {
  return Flexible(
    child: Container(
      width: 80,
      height: 48,
      padding: EdgeInsets.symmetric(vertical: isProfile ? 2 : 5),
      decoration: isSelected
          ? BoxDecoration(
              color: selectedBackground,
              borderRadius: BorderRadius.circular(24),
            )
          : null,
      child: Column(
        children: [
          SizedBox(
            width: isProfile ? 32 : 24,
            height: isProfile ? 29 : 24,
            child: child,
          ),
          SizedBox(height: 3),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? telegramBlue : null,
              fontWeight: isSelected ? FontWeight(700) : FontWeight(500),
              fontSize: 11,
              height: 1,
            ),
          ),
        ],
      ),
    ),
  );
}
