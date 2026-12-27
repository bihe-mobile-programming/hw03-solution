import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({
    super.key,
    required this.items,
  });

  final List<Widget> items;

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
        child: Row(children: items),
      ),
    );
  }
}
