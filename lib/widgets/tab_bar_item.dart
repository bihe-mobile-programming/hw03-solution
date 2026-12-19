import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/widgets/unread_badge.dart';

class TabBarItem extends StatelessWidget {
  const TabBarItem({
    super.key,
    this.selectedIndex,
    required this.title,
    this.unreadCount,
    required this.isMuted,
    this.index,
    this.onTap,
  });

  final int? selectedIndex;
  final String title;
  final int? unreadCount;
  final bool isMuted;
  final int? index;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    var isSelected = selectedIndex == index;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 28,
          decoration: isSelected
              ? BoxDecoration(
                  color: selectedBackground,
                  borderRadius: BorderRadius.circular(14),
                )
              : null,
          child: Center(
            child: Row(
              mainAxisSize: .min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: isSelected ? primaryBlue : primaryGrey,
                    fontWeight: FontWeight(500),
                  ),
                ),
                SizedBox(width: 4),
                if (unreadCount != null)
                  UnreadBadge(
                    count: unreadCount,
                    height: 16,
                    horizontalPadding: 4,
                    fontSize: 10,
                    lineHeight: 1.2,
                    color: isMuted ? primaryGrey : primaryBlue,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
