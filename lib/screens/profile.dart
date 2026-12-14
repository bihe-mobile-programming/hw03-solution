import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/widgets/circle.dart';
import 'package:telegram_clone/widgets/tab_bar.dart';
import 'package:telegram_clone/widgets/tab_bar_item.dart';

import '../core/constants/colors.dart';

// The height of the blue header in the Figma frame.
const profileHeaderHeight = 333.0;

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          profileHeader(user),
          profileDetails(user),
          tabBar(),
          postsGird(user),
        ],
      ),
    );
  }
}

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfileAppBar({
    super.key,
    required this.user,
  });

  final User user;

  @override
  Size get preferredSize => const Size.fromHeight(103);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 65),
      child: AppBar(
        primary: false,
        toolbarHeight: 38,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        // White status bar icons, because the header behind them is blue.
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leadingWidth: 44,
        leading: user.id == 0
            ? Padding(
                padding: EdgeInsets.only(left: 6),
                child: profileIcon('assets/images/scan.png'),
              )
            : null,
        actionsPadding: EdgeInsets.only(right: 6),
        actions: [profileIcon('assets/images/more_profile.png')],
      ),
    );
  }
}

Widget profileIcon(String iconPath) {
  return SizedBox(
    width: 38,
    height: 38,
    child: IconButton(
      padding: EdgeInsets.all(9),
      onPressed: () {
        // Add the scan or menu action here.
      },
      icon: Image.asset(iconPath, width: 20, height: 20),
    ),
  );
}

Widget profileHeader(User user) {
  return SizedBox(
    height: profileHeaderHeight,
    child: Stack(
      children: [
        Container(
          width: double.infinity,
          height: profileHeaderHeight,
          color: profileHeaderBlue,
        ),
        if (user.id == 0)
          Positioned(
            top: -5,
            height: profileHeaderHeight,
            child: Image.asset(
              'assets/images/profile_background.png',
              // Cover the header on screens wider than the picture.
              fit: .cover,
            ),
          ),
        Column(
          children: [
            SizedBox(height: 86),
            profileSummary(user),
          ],
        ),
        Positioned(
          left: 14,
          right: 14,
          bottom: 16,
          child: profileActions(user),
        ),
      ],
    ),
  );
}

Widget profileSummary(User user) {
  return Column(
    children: [
      Center(
        child: Container(
          width: 98,
          height: 98,
          decoration: BoxDecoration(
            shape: .circle,
            boxShadow: [
              BoxShadow(color: profileAvatarGlow, blurRadius: 10),
            ],
          ),
          child: user.hasStory
              ? Circle(
                  color: profileBackground,
                  diameter: 98,
                  child: Circle(
                    color: profileHeaderBlue,
                    diameter: 88,
                    child: CircleAvatar(
                      radius: 42,
                      backgroundImage: user.avatarUrl != null
                          ? NetworkImage(user.avatarUrl!)
                          : null,
                      child: user.avatarUrl == null
                          ? Text(
                              user.name.split(' ').first[0] +
                                  user.name.split(' ').last[0],
                            )
                          : null,
                    ),
                  ),
                )
              : CircleAvatar(
                  radius: 49,
                  backgroundImage: user.avatarUrl != null
                      ? NetworkImage(user.avatarUrl!)
                      : null,
                  child: user.avatarUrl == null
                      ? Text(
                          user.name.split(' ').first[0] +
                              user.name.split(' ').last[0],
                        )
                      : null,
                ),
        ),
      ),
      SizedBox(height: 18),
      Row(
        mainAxisSize: .min,
        children: [
          Text(
            user.name,
            style: TextStyle(
              fontSize: 20,
              height: 1.1,
              fontWeight: FontWeight(500),
              color: Colors.white,
            ),
          ),
          SizedBox(width: 4),
          if (user.isPremium)
            SizedBox(
              width: 18,
              height: 18,
              child: SizedBox(
                width: 18,
                height: 18,
                child: Image.asset(
                  'assets/images/premium_status_profile.png',
                ),
              ),
            ),
        ],
      ),
      Text(
        user.isOnline ? 'online' : user.lastSeen,
        style: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: profileOnlineText,
        ),
      ),
    ],
  );
}

Widget profileActions(User user) {
  return Row(
    spacing: 8,
    children: [
      if (user.id == 0) ...[
        profileButton(
          'assets/images/set_photo.png',
          'Set Photo',
        ),
        profileButton('assets/images/edit.png', 'Edit Info'),
        profileButton(
          'assets/images/settings_profile.png',
          'Settings',
        ),
      ],
      if (user.id != 0) ...[
        profileButton('assets/images/message.png', 'Message'),
        profileButton('assets/images/notification.png', 'Mute'),
        profileButton('assets/images/call.png', 'Call'),
        profileButton('assets/images/gift.png', 'Gift'),
      ],
    ],
  );
}

Widget profileButton(String iconPath, String title) {
  Widget buttonContent = Column(
    children: [
      SizedBox(
        height: 24,
        width: 24,
        child: Center(
          child: Image.asset(iconPath),
        ),
      ),
      SizedBox(height: 4),
      Text(
        title,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight(500),
          color: Colors.white,
          height: 1.1,
        ),
      ),
    ],
  );

  return Expanded(
    child: TextButton(
      style: TextButton.styleFrom(
        backgroundColor: profileActionBlue,
        foregroundColor: Colors.white,
        padding: EdgeInsets.all(6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      onPressed: () {
        // Add the action for this profile button here.
      },
      child: buttonContent,
    ),
  );
}

Widget profileDetails(User user) {
  return Padding(
    padding: EdgeInsets.fromLTRB(12, 28, 12, 10),
    child: Container(
      // Fill the width that the padding leaves.
      width: double.infinity,
      height: 180,
      padding: EdgeInsets.symmetric(horizontal: 19, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Column(
        spacing: 14,
        crossAxisAlignment: .start,
        children: [
          profileDetailItem(user.phone, 'Mobile'),
          profileDetailItem(user.username, 'Username'),
          profileDetailItem(user.birthday, 'Birthday'),
        ],
      ),
    ),
  );
}

Widget profileDetailItem(String value, String label) {
  return Column(
    mainAxisSize: .min,
    crossAxisAlignment: .start,
    children: [
      Text(
        value,
        style: TextStyle(fontSize: 16, height: 1.5),
      ),
      Text(
        label,
        style: TextStyle(fontSize: 12, height: 1.8, color: profileLabelText),
      ),
    ],
  );
}

Widget tabBar() {
  List<TabBarItem> tabBarItems = [
    TabBarItem(isSelected: true, title: 'Posts', isMuted: false),
    TabBarItem(title: 'Gifts', isMuted: false),
    TabBarItem(title: 'Media', isMuted: false),
    TabBarItem(title: 'Files', isMuted: false),
    TabBarItem(title: 'Music', isMuted: false),
  ];

  return Padding(
    padding: const EdgeInsets.all(14),
    child: TelegramTabBar(width: 384, height: 36, tabBarItems: tabBarItems),
  );
}

Widget postsGird(User user) {
  return GridView(
    padding: EdgeInsets.all(0),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
    children: [
      for (String postUrl in user.posts) Image.network(postUrl, errorBuilder: (context, error, stackTrace) => Icon(Icons.error, size: 40,),),
    ],
  );
}
