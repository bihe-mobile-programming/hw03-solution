import 'package:flutter/material.dart';

class UnreadBadge extends StatelessWidget {
  const UnreadBadge({
    super.key,
    this.count,
    required this.height,
    required this.horizontalPadding,
    required this.fontSize,
    required this.lineHeight,
    required this.color,
  });

  final int? count;
  final double height;
  final double horizontalPadding;
  final double fontSize;
  final double lineHeight;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      // A minimum width instead of a fixed width, so "12" or "99+" fits.
      constraints: BoxConstraints(minWidth: height),
      alignment: .center,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(height / 2),
        color: color,
      ),
      child: Text(
        '$count',
        style: TextStyle(
          fontSize: fontSize,
          height: lineHeight,
          color: Colors.white,
        ),
      ),
    );
  }
}
