import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';

class TelegramTabBar extends StatelessWidget {
  const TelegramTabBar({
    super.key,
    required this.height,
    required this.items,
    required this.horizontalMargin,
    required this.verticalMargin,
  });

  final double horizontalMargin;
  final double verticalMargin;
  final double height;
  final List<Widget> items;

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
        color: primaryWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(children: items),
    );
  }
}
