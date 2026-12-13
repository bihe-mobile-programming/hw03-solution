import 'package:flutter/material.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/screens/profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Hide the red DEBUG banner so the screen matches the Figma frame.
      debugShowCheckedModeBanner: false,
      title: 'Telegram Clone',
      home: Profile(user: getMe(),),
    );
  }
}

