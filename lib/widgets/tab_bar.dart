import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/widgets/tab_bar_item.dart';

class TelegramTabBar extends StatelessWidget {
  const TelegramTabBar({
    super.key,
    required this.height,
    required this.tabBarItems,
    required this.horizontalMargin,
    required this.verticalMargin,
    required this.onItemTapped, required this.selectedIndex,
  });

  final double horizontalMargin;
  final double verticalMargin;
  final double height;
  final int selectedIndex;
  final List<TabBarItem> tabBarItems;
  final ValueChanged<int> onItemTapped;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: verticalMargin,
        horizontal: horizontalMargin,
      ),
      height: height,
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: tabBarBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          for (int i = 0; i < tabBarItems.length; i++)
            TabBarItem(
              index: i,
              selectedIndex: selectedIndex,
              title: tabBarItems[i].title,
              isMuted: tabBarItems[i].isMuted,
              unreadCount: tabBarItems[i].unreadCount,
              onTap: () => onItemTapped(i),
            ),
        ],
      ),
    );
  }
}
