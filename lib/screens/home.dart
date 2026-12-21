import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/assets.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/screens/widgets/home_chat_list.dart';
import 'package:telegram_clone/widgets/circle.dart';
import 'package:telegram_clone/widgets/custom_placeholder.dart';
import 'package:telegram_clone/widgets/tab_bar.dart';
import 'package:telegram_clone/widgets/tab_bar_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.title,
  });

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
    return Column(
      children: [
        AppBar(
          // primary: false,
          toolbarHeight: 64,
          centerTitle: false,
          titleSpacing: 24,
          // titleSpacing adds 24 on both sides; 5 more before actions makes 29.
          actionsPadding: EdgeInsets.only(left: 5),
          backgroundColor: Colors.white,
          leadingWidth: 94,
          leading: StoryAvatars(),
          title: SizedBox(
            width: double.infinity,
            child: Text(
              title,
              maxLines: 1,
              overflow: .ellipsis,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight(400),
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
    padding: const EdgeInsets.only(right: 20, bottom: 102),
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

class StoryAvatars extends StatelessWidget {
  const StoryAvatars({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 76,
        height: 32,
        child: InkWell(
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
      ),
    );
  }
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
  List<TabBarItem> tabBarItems = [
    TabBarItem(title: 'All Chats', isMuted: false),
    TabBarItem(
      title: 'Groups',
      isMuted: true,
      unreadCount: 6,
    ),
    TabBarItem(
      title: 'WORK',
      isMuted: false,
      unreadCount: 2,
    ),
    TabBarItem(title: 'BOTS', isMuted: false),
  ];

  return Column(
    children: [
      TelegramTabBar(
        onItemTapped: onItemTapped,
        selectedIndex: selectedIndex,
        verticalMargin: 8,
        horizontalMargin: 12,
        height: 36,
        tabBarItems: tabBarItems,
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
