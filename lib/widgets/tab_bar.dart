import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/widgets/tab_bar_item.dart';

class TelegramTabBar extends StatelessWidget {
  const TelegramTabBar({
    super.key,
    required this.width,
    required this.height,
    required this.tabBarItems,
  });

  final double width;
  final double height;
  final List<TabBarItem> tabBarItems;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Center(
        child: Container(
          height: 36,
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
              for (TabBarItem tabBarItem in tabBarItems)
                TabBarItem(
                  isSelected: tabBarItem.isSelected,
                  title: tabBarItem.title,
                  isMuted: tabBarItem.isMuted,
                  unreadCount: tabBarItem.unreadCount,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
