import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/widgets/unread_badge.dart';

class TabBarItem extends StatelessWidget {
  const TabBarItem({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.unreadCount,
    this.isMuted = false,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final int? unreadCount;
  final bool isMuted;

  @override
  Widget build(BuildContext context) {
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
                    fontWeight: FontWeight.w500,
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
