import 'package:flutter/material.dart';

class Circle extends StatelessWidget {
  const Circle({
    super.key,
    required this.diameter,
    this.padding = 1.5,
    this.gradient,
    this.color,
    this.child,
  });

  final double diameter;
  final double? padding;
  final Gradient? gradient;
  final Color? color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      padding: EdgeInsets.all(padding!),
      decoration: BoxDecoration(
        shape: .circle,
        color: color,
        gradient: gradient,
      ),
      child: child,
    );
  }
}
