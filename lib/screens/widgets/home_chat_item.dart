import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/core/utils/random_color.dart';
import 'package:telegram_clone/models/chat.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/screens/profile.dart';
import 'package:telegram_clone/widgets/circle.dart';
import 'package:telegram_clone/widgets/unread_badge.dart';

class HomeChatItem extends StatefulWidget {
  const HomeChatItem({
    super.key,
    required this.chat,
  });

  final Chat chat;

  @override
  State<HomeChatItem> createState() => _HomeChatItemState();
}

class _HomeChatItemState extends State<HomeChatItem> {
  void _onItemTapped(User user) {
    setState(() {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => Scaffold(
            extendBodyBehindAppBar: true,
            appBar: ProfileAppBar(user: user),
            body: ProfileBody(user: user),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (widget.chat.user == null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Profile unavailable')));
          return;
        }
        _onItemTapped(widget.chat.user!);
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Row(
          spacing: 12,
          children: [
            ChatItemAvatar(chat: widget.chat),
            ChatItemData(
              chat: widget.chat,
            ),
            ChatItemDetails(chat: widget.chat),
          ],
        ),
      ),
    );
  }
}

class ChatItemAvatar extends StatelessWidget {
  const ChatItemAvatar({
    super.key,
    required this.chat,
  });

  final Chat chat;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: 52,
      child: Stack(
        children: [
          switch (chat.type) {
            .saved => CircleAvatar(
              radius: 26,
              backgroundImage: AssetImage('assets/images/Saved.png'),
            ),

            .private || .bot => Circle(
              diameter: 52,
              padding: chat.user?.hasStory == true ? 2 : 0,
              gradient: chat.user?.hasStory == true ? storyGradient : null,
              child: Circle(
                color: Colors.white,
                diameter: 52,
                child: CircleAvatar(
                  radius: 26,
                  backgroundColor: profileBackground,
                  backgroundImage: chat.avatarUrl != null
                      ? NetworkImage(
                          chat.avatarUrl!,
                        )
                      : null,
                  child: chat.avatarUrl == null
                      //Needs more work
                      ? Circle(
                          diameter: 52,
                          color: generateRandomColor(),
                          child: Center(
                            child: Text(
                              style: TextStyle(color: profileBackground),
                              chat.user!.name.split(' ').first[0] +
                                  chat.user!.name.split(' ').last[0],
                            ),
                          ),
                        )
                      : null,
                ),
              ),
            ),
          },
          if (chat.user?.isOnline ?? false)
            Positioned(
              top: 39,
              left: 39,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(shape: .circle, color: Colors.white),
                child: Center(
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: .circle,
                      color: telegramGreen,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ChatItemData extends StatelessWidget {
  const ChatItemData({
    super.key,
    required this.chat,
  });

  final Chat chat;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          chatItemTitle(chat),
          SizedBox(height: 6),
          chatItemMessage(chat),
        ],
      ),
    );
  }
}

Row chatItemTitle(Chat chat) {
  return Row(
    children: [
      // Flexible lets a long name shrink and end with "..."
      // instead of pushing the icons off the row.
      Flexible(
        child: Text(
          chat.name,
          maxLines: 1,
          overflow: .ellipsis,
          style: TextStyle(
            fontSize: 15,
            height: 1.2,
            fontWeight: FontWeight(500),
          ),
        ),
      ),
      switch (chat.type) {
        .private => Padding(
          padding: EdgeInsets.only(left: 4),
          child: chat.user!.isPremium
              ? SizedBox(
                  width: 12,
                  height: 12,
                  child: Image.asset('assets/images/premium_status.png'),
                )
              : SizedBox(),
        ),

        _ => Padding(
          padding: EdgeInsets.only(left: 5),
          child: chat.isVerified
              ? SizedBox(
                  width: 12,
                  height: 12,
                  child: Image.asset('assets/images/blue_check.png'),
                )
              : SizedBox(),
        ),
      },
      chat.isMuted && chat.type != .saved
          ? Padding(
              padding: EdgeInsets.only(left: 6),
              child: SizedBox(
                width: 9,
                height: 10,
                child: Image.asset('assets/images/muted.png'),
              ),
            )
          : SizedBox(),
    ],
  );
}

Row chatItemMessage(Chat chat) {
  return Row(
    children: [
      if (chat.filePreviewUrl != null)
        Padding(
          padding: EdgeInsets.only(right: 6),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
            ),
            clipBehavior: .antiAlias,
            width: 18,
            height: 18,
            child: Image.network(
              chat.filePreviewUrl!,
              errorBuilder: (context, error, stackTrace) {
                return Center(child: Icon(Icons.error, size: 18,));
              },
            ),
          ),
        ),
      Expanded(
        child: Text(
          chat.lastMessage,
          maxLines: 1,
          // The design ends long messages with "...".
          overflow: .ellipsis,
          style: TextStyle(
            fontSize: 15,
            height: 1.2,
            fontWeight: FontWeight(400),
            color: chat.filePreviewUrl != null ? telegramBlue : mutedText,
          ),
        ),
      ),
    ],
  );
}

class ChatItemDetails extends StatelessWidget {
  const ChatItemDetails({
    super.key,
    required this.chat,
  });

  final Chat chat;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .end,
      children: [
        chatItemTime(chat),
        SizedBox(height: 10),
        Row(
          mainAxisSize: .min,
          children: [
            if (chat.type == .bot)
              Padding(
                padding: EdgeInsets.only(right: chat.unreadCount != 0 ? 6 : 0),
                child: openButton(),
              ),
            if (chat.unreadCount != 0)
              UnreadBadge(
                count: chat.unreadCount,
                height: 20,
                horizontalPadding: 6,
                fontSize: 13,
                lineHeight: 1.1,
                color: telegramBlue,
              ),
          ],
        ),
      ],
    );
  }
}

// The time of the last message, with the read ticks and the pin icon.
// A pinned chat shows them inside a small rounded box.
Widget chatItemTime(Chat chat) {
  // In the design the time is blue next to the read ticks,
  // and in a pinned chat that is not muted.
  bool isBlue = chat.isPinned ? !chat.isMuted : chat.hasSeenTick;

  Widget time = Row(
    mainAxisSize: .min,
    children: [
      if (chat.hasSeenTick)
        Padding(
          padding: EdgeInsets.only(right: 6),
          child: SizedBox(
            width: 16,
            height: 8,
            child: Image.asset('assets/images/seen.png'),
          ),
        ),
      if (chat.isPinned)
        Padding(
          padding: EdgeInsets.only(right: 5),
          child: SizedBox(
            width: 10,
            height: 10,
            child: Image.asset(
              chat.isMuted
                  ? 'assets/images/muted_pin.png'
                  : 'assets/images/unmuted_pin.png',
            ),
          ),
        ),
      Text(
        chat.lastMessageTime,
        style: TextStyle(
          fontSize: 11,
          height: 1.4,
          color: isBlue ? telegramBlue : mutedText,
        ),
      ),
    ],
  );

  if (!chat.isPinned) {
    return time;
  }
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: chat.isMuted ? mutedPinnedBackground : pinnedBackground,
    ),
    child: time,
  );
}

// The "Open" button of a bot chat.
Widget openButton() {
  return InkWell(
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: telegramBlue,
      ),
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 13),
      child: Text(
        'Open',
        style: TextStyle(fontSize: 14, height: 1.1, color: Colors.white),
      ),
    ),
  );
}
