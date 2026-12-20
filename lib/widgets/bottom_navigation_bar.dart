import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/widgets/bottom_navigation_bar_item.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    required this.navBarItems,
  });

  final int selectedIndex;
  final ValueChanged<int> onItemTapped;
  final List<BottomNavBarItem> navBarItems;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 42, bottom: 32, right: 42, top: 10),
      width: 328,
      height: 56,
      decoration: BoxDecoration(
        color: primaryWhite,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5)],
      ),
      child: Padding(
        padding: EdgeInsets.all(4),
        child: Row(
          children: [
            for (int i = 0; i < navBarItems.length; i++)
              BottomNavBarItem(
                isSelected: selectedIndex == i,
                title: navBarItems[i].title,
                isProfile: navBarItems[i].isProfile,
                onItemTapped: () => onItemTapped(i),
                child: navBarItems[i].child,
              ),
          ],
        ),
      ),
    );
  }
}
