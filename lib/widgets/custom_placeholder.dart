import 'package:flutter/material.dart';

class CustomPlaceholder extends StatelessWidget {
  const CustomPlaceholder({super.key, required this.body, required this.fontSize});

  final String body;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        body,
        style: TextStyle(fontSize: fontSize),
        textAlign: .center,
      ),
    );
  }
}