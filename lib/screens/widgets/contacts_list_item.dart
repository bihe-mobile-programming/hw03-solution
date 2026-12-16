import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/screens/profile.dart';
import 'package:telegram_clone/widgets/avatar.dart';
import 'package:telegram_clone/widgets/online_dot.dart';

class ContactsListItem extends StatelessWidget {
  const ContactsListItem({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    final isOnline = user.isOnline;

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => Scaffold(
              extendBodyBehindAppBar: true,
              appBar: ProfileAppBar(user: user),
              body: ProfileBody(user: user),
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: Row(
          spacing: 13,
          children: [
            Stack(
              children: [
                Avatar(
                  userName: user.name,
                  radius: 22,
                  gradient: user.hasStory ? storyGradient : null,
                  imageUrl: user.avatarUrl,
                ),
                if (isOnline) OnlineDot(top: 31, left: 31, diameter: 7),
              ],
            ),
            Column(
              crossAxisAlignment: .start,
              children: [
                Text(user.name),
                Text(
                  isOnline ? 'online' : user.lastSeen,
                  style: TextStyle(
                    color: isOnline ? telegramBlue : profileLabelText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
