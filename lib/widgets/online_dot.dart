import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';

class OnlineDot extends StatelessWidget {
  const OnlineDot({
    super.key,
    required this.top,
    required this.left,
    required this.diameter,
  });

  final double top;
  final double left;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      child: Container(
        width: diameter + 2,
        height: diameter + 2,
        decoration: BoxDecoration(shape: .circle, color: Colors.white),
        child: Center(
          child: Container(
            width: diameter,
            height: diameter,
            decoration: BoxDecoration(
              shape: .circle,
              color: primaryGreen,
            ),
          ),
        ),
      ),
    );
  }
}
