import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';

class BottomNavBarItem extends StatelessWidget {
  const BottomNavBarItem({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.isProfile = false,
    required this.child,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isProfile;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: InkWell(
        onTap: onTap,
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
                  color: isSelected ? primaryBlue : null,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 11,
                  height: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
