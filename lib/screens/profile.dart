import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telegram_clone/core/constants/assets.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/widgets/avatar.dart';
import 'package:telegram_clone/widgets/custom_placeholder.dart';
import 'package:telegram_clone/widgets/tab_bar.dart';
import 'package:telegram_clone/widgets/tab_bar_item.dart';

import '../core/constants/colors.dart';

// The height of the blue header in the Figma frame.
const profileHeaderHeight = 333.0;

class Profile extends StatefulWidget {
  const Profile({super.key, required this.user});

  final User user;

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool get _isMe {
    return widget.user.id == getMe().id;
  }

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: secondaryWhite,
      appBar: ProfileAppBar(
        user: widget.user,
        isMe: _isMe,
      ),
      body: Column(
        children: [
          profileHeader(widget.user, _isMe),
          profileDetails(widget.user, _isMe),
          if (!_isMe) ...[
            tabBar(_onItemTapped, _selectedIndex),
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: [
                  postsGrid(widget.user, _isMe),
                  CustomPlaceholder(body: 'Gifts', fontSize: 50),
                  CustomPlaceholder(body: 'Media', fontSize: 50),
                  CustomPlaceholder(body: 'Files', fontSize: 50),
                  CustomPlaceholder(body: 'Music', fontSize: 50),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfileAppBar({
    super.key,
    required this.user,
    required this.isMe,
  });

  final User user;
  final bool isMe;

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
        automaticallyImplyLeading: false,
        // White status bar icons, because the header behind them is blue.
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leadingWidth: 44,
        leading: isMe
            ? Padding(
                padding: EdgeInsets.only(left: 6),
                child: profileIcon(scanQrCode),
              )
            : Padding(
                padding: EdgeInsets.only(left: 6),
                child: profileBackIcon(backArrow, context),
              ),
        actionsPadding: EdgeInsets.only(right: 6),
        actions: [profileIcon(profileMoreOptions)],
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

Widget profileBackIcon(String iconPath, BuildContext context) {
  return SizedBox(
    width: 38,
    height: 38,
    child: IconButton(
      padding: EdgeInsets.all(9),
      onPressed: () {
        Navigator.of(context).pop();
      },
      icon: Image.asset(iconPath, width: 20, height: 20),
    ),
  );
}

Widget profileHeader(User user, bool isMe) {
  return SizedBox(
    height: profileHeaderHeight,
    child: Stack(
      children: [
        Container(
          width: double.infinity,
          height: profileHeaderHeight,
          color: profileBackground,
        ),
        if (isMe)
          Positioned(
            top: -5,
            height: profileHeaderHeight,
            child: Image.asset(
              profileHeaderBackground,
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
          child: profileActions(user, isMe),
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
              BoxShadow(color: profileShadow, blurRadius: 10),
            ],
          ),
          child: Avatar(
            userName: user.name,
            radius: 49,
            imageUrl: user.avatarUrl,
            margin: 3,
            profileBackground: profileBackground,
            gradient: user.hasStory
                ? LinearGradient(
                    colors: [primaryWhite, primaryWhite],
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
                  profilePremiumBadge,
                ),
              ),
            ),
        ],
      ),
      Text(
        user.status,
        style: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: profileOnlineStatus,
        ),
      ),
    ],
  );
}

Widget profileActions(User user, bool isME) {
  return Row(
    spacing: 8,
    children: [
      if (isME) ...[
        profileButton(setProfilePhoto, 'Set Photo', 21, 23),
        profileButton(editProfile, 'Edit Info', 16, 16),
        profileButton(profileSettings, 'Settings', 21, 20),
      ],
      if (user.id != 0) ...[
        profileButton(messageAction, 'Message', 20, 20),
        profileButton(muteNotifications, 'Mute', 20, 18),
        profileButton(callAction, 'Call', 20, 20),
        profileButton(giftAction, 'Gift', 21, 20),
      ],
    ],
  );
}

Widget profileButton(
  String iconPath,
  String title,
  double assetHeight,
  double assetWidth,
) {
  Widget buttonContent = Column(
    children: [
      SizedBox(
        height: 24,
        width: 24,
        child: Center(
          child: Image.asset(
            iconPath,
            height: assetHeight,
            width: assetWidth,
          ),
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
        backgroundColor: profileActionButtonBackground,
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

Widget profileDetails(User user, bool isMe) {
  return Padding(
    padding: EdgeInsets.fromLTRB(12, isMe ? 6 : 28, 12, 10),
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
        style: TextStyle(fontSize: 12, height: 1.8, color: primaryGrey),
      ),
    ],
  );
}

Widget tabBar(ValueChanged<int> onItemTapped, int selectedIndex) {
  List<TabBarItem> tabBarItems = [
    TabBarItem(title: 'Posts', isMuted: false),
    TabBarItem(title: 'Gifts', isMuted: false),
    TabBarItem(title: 'Media', isMuted: false),
    TabBarItem(title: 'Files', isMuted: false),
    TabBarItem(title: 'Music', isMuted: false),
  ];

  return Padding(
    padding: const EdgeInsets.all(14),
    child: TelegramTabBar(
      onItemTapped: onItemTapped,
      selectedIndex: selectedIndex,
      horizontalMargin: 12,
      verticalMargin: 8,
      height: 36,
      tabBarItems: tabBarItems,
    ),
  );
}

Widget postsGrid(User user, bool isMe) {
  if (user.posts.isEmpty) {
    return const Center(
      child: Text(
        'The posts list is empty',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }

  return Container(
    clipBehavior: .antiAlias,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(25),
        topRight: Radius.circular(25),
      ),
    ),
    child: GridView(
      padding: EdgeInsets.only(
        right: 1,
        left: 1,
        bottom: isMe ? 100 : 50,
      ),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 255,
      ),
      children: [
        for (String postUrl in user.posts)
          Padding(
            padding: const EdgeInsets.only(left: 1, right: 1, bottom: 1),
            child: Image.network(
              postUrl,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.error,
                size: 40,
              ),
              fit: .cover,
            ),
          ),
      ],
    ),
  );
}
