import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryWhite,
      body: Center(
        child: Text(
          'Settings',
          style: TextStyle(fontSize: 80),
          textAlign: .center,
        ),
      ),
    );
  }
}
