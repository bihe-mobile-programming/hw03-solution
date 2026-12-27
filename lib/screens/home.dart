import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/assets.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/screens/widgets/home_chat_list.dart';
import 'package:telegram_clone/widgets/circle.dart';
import 'package:telegram_clone/widgets/custom_placeholder.dart';
import 'package:telegram_clone/widgets/tab_bar.dart';
import 'package:telegram_clone/widgets/tab_bar_item.dart';

class Home extends StatefulWidget {
  const Home({
    super.key,
    required this.title,
  });

  final String title;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryWhite,
      appBar: HomeAppBar(title: widget.title),
      body: chatBody(_onItemTapped, _selectedIndex),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: newChatButton(),
    );
  }
}

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 64,
      centerTitle: false,
      titleSpacing: 24,
      // titleSpacing adds 24 on both sides; 5 more before actions makes 29.
      actionsPadding: EdgeInsets.only(left: 5),
      backgroundColor: Colors.white,
      leadingWidth: 94,
      leading: storyAvatars(),
      title: SizedBox(
        width: double.infinity,
        child: Text(
          title,
          maxLines: 1,
          overflow: .ellipsis,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: primaryBlue,
          ),
        ),
      ),
      actions: [
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            onPressed: () {},
            icon: Image.asset(
              searchIcon,
              width: 20,
              height: 20,
            ),
          ),
        ),
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            onPressed: () {},
            icon: Image.asset(
              moreOptions,
              height: 19,
              width: 4.5,
            ),
            iconSize: 20,
          ),
        ),
      ],
    );
  }
}

Widget newChatButton() {
  Widget icon = Image.asset(
    newChatButtonImage,
    width: 22,
    height: 22,
  );

  return Padding(
    padding: const EdgeInsets.only(bottom: 82),
    child: SizedBox(
      width: 46,
      height: 46,

      child: FloatingActionButton(
        backgroundColor: primaryBlue,
        shape: CircleBorder(),
        materialTapTargetSize: .shrinkWrap,
        onPressed: () {},
        child: Center(child: icon),
      ),
    ),
  );
}

// The three overlapping story pictures at the left of the app bar.
Widget storyAvatars() {
  return Center(
    child: SizedBox(
      width: 76,
      height: 32,
      child: Stack(
        children: [
          // The three rings go first, so every picture is drawn above them.
          storyRing(left: 44, gradient: storyGradient),
          storyRing(left: 22, gradient: storyGradient),
          storyRing(left: 0, color: storyRed),
          storyPicture(
            left: 44,
            avatar: AssetImage(
              pepeStoryAvatar,
            ),
          ),
          storyPicture(
            left: 22,
            avatar: AssetImage(dogStoryAvatar),
          ),
          storyPicture(
            left: 0,
            avatar: AssetImage(strawberryStoryAvatar),
            backgroundColor: storyRed,
          ),
        ],
      ),
    ),
  );
}

// The coloured ring around one story picture.
Widget storyRing({required double left, Color? color, Gradient? gradient}) {
  return Positioned(
    left: left,
    child: Circle(radius: 16, color: color, gradient: gradient),
  );
}

// One story picture with its white border, 2 pixels inside its ring.
Widget storyPicture({
  required double left,
  required ImageProvider<Object> avatar,
  Color? backgroundColor,
}) {
  return Positioned(
    left: left + 2,
    top: 2,
    child: Circle(
      radius: 14,
      color: Colors.white,
      child: CircleAvatar(
        radius: 13,
        backgroundImage: avatar,
        backgroundColor: backgroundColor,
      ),
    ),
  );
}

Widget chatBody(ValueChanged<int> onItemTapped, int selectedIndex) {
  return Column(
    children: [
      TelegramTabBar(
        verticalMargin: 8,
        horizontalMargin: 12,
        height: 36,
        items: [
          TabBarItem(
            title: 'All Chats',
            isSelected: selectedIndex == 0,
            onTap: () => onItemTapped(0),
          ),
          TabBarItem(
            title: 'Groups',
            isSelected: selectedIndex == 1,
            onTap: () => onItemTapped(1),
            unreadCount: 6,
            isMuted: true,
          ),
          TabBarItem(
            title: 'WORK',
            isSelected: selectedIndex == 2,
            onTap: () => onItemTapped(2),
            unreadCount: 2,
          ),
          TabBarItem(
            title: 'BOTS',
            isSelected: selectedIndex == 3,
            onTap: () => onItemTapped(3),
          ),
        ],
      ),
      Expanded(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            ChatList(
              chats: getAllChats(),
            ),
            CustomPlaceholder(body: 'Groups', fontSize: 90),
            CustomPlaceholder(body: 'Work', fontSize: 90),
            CustomPlaceholder(body: 'Bots', fontSize: 90),
          ],
        ),
      ),
    ],
  );
}
