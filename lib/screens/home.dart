import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/data/sample_data.dart';
import 'package:telegram_clone/screens/widgets/home_chat_list.dart';
import 'package:telegram_clone/widgets/bottom_navigation_bar.dart';
import 'package:telegram_clone/widgets/circle.dart';
import 'package:telegram_clone/widgets/unread_badge.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        primary: false,
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: CustomAppBarWidget(title: title),
        ),
        body: chatBody(),
        floatingActionButton: Padding(
          // Scaffold already leaves 16 pixels at the right and bottom.
          padding: EdgeInsets.only(right: 4, bottom: 64),
          child: newChatButton(),
        ),
      ),
    );
  }
}

class CustomAppBarWidget extends StatelessWidget {
  const CustomAppBarWidget({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      primary: false,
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
            color: telegramBlue,
          ),
        ),
      ),
      actions: [
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            padding: EdgeInsets.all(14),
            onPressed: () {},
            icon: Image.asset('assets/images/search.png'),
            iconSize: 20,
          ),
        ),
        SizedBox(
          width: 48,
          height: 48,
          child: IconButton(
            padding: EdgeInsets.symmetric(horizontal: 22, vertical: 15),
            onPressed: () {},
            icon: Image.asset('assets/images/more.png'),
            iconSize: 20,
          ),
        ),
      ],
    );
  }
}

Widget newChatButton() {
  Widget icon = Image.asset(
    'assets/images/new_chat.png',
    width: 22,
    height: 22,
  );

  return SizedBox(
    width: 46,
    height: 46,
    child: FloatingActionButton(
      tooltip: 'Start a chat',
      backgroundColor: newChatButtonBlue,
      elevation: 0,
      shape: CircleBorder(),
      materialTapTargetSize: .shrinkWrap,
      onPressed: () {
        // Add the code for starting a chat here when that screen is ready.
      },
      child: Center(child: icon),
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
                child: ClipOval(
                  child: Image.asset('assets/images/Pepe.png', fit: .cover),
                ),
              ),
              storyPicture(
                left: 22,
                child: ClipOval(
                  child: Image.asset('assets/images/Dog.png', fit: .cover),
                ),
              ),
              storyPicture(
                left: 0,
                child: CircleAvatar(
                  backgroundColor: storyRed,
                  child: Image.asset('assets/images/Strawberry.png'),
                ),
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
    child: Circle(diameter : 32, color: color, gradient: gradient),
  );
}

// One story picture with its white border, 2 pixels inside its ring.
Widget storyPicture({required double left, required Widget child}) {
  return Positioned(
    left: left + 2,
    top: 2,
    child: Circle(diameter: 28, color: Colors.white, child: child),
  );
}

Widget chatBody() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 12),
    child: Column(
      children: [
        tabBar(),
        Expanded(
          child: ChatList(
            chats: getChats(),
          ),
        ),
        CustomBottomNavigationBar(selectedIndex: 0,),
      ],
    ),
  );
}

Widget tabBar() {
  return SizedBox(
    height: 52,
    child: Center(
      child: Container(
        height: 36,
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: tabBarBackground,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 5,
            ),
          ],
        ),
        child: Row(
          children: [
            tabBarItem(
              isSelected: true,
              title: 'All Chats',
              isMuted: false,
            ),
            tabBarItem(
              isSelected: false,
              title: 'Groups',
              isMuted: true,
              unreadCount: 6,
            ),
            tabBarItem(
              isSelected: false,
              title: 'WORK',
              isMuted: false,
              unreadCount: 2,
            ),
            tabBarItem(
              isSelected: false,
              title: 'Bots',
              isMuted: true,
            ),
          ],
        ),
      ),
    ),
  );
}

Widget tabBarItem({
  required bool isSelected,
  required String title,
  int? unreadCount,
  required bool isMuted,
}) {
  // Expanded gives each of the four tabs the same share of the bar.
  return Expanded(
    child: InkWell(
      child: Container(
        height: 28,
        decoration: isSelected
            ? BoxDecoration(
                color: selectedBackground,
                borderRadius: BorderRadius.circular(14),
              )
            : null,
        child: Center(
          child: Row(
            mainAxisSize: .min,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? telegramBlue : mutedText,
                  fontWeight: FontWeight(500),
                ),
              ),
              SizedBox(width: 4),
              if (unreadCount != null)
                UnreadBadge(
                  count: unreadCount,
                  height: 16,
                  horizontalPadding: 4,
                  fontSize: 10,
                  lineHeight: 1.2,
                  color: isMuted ? mutedText : telegramBlue,
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
