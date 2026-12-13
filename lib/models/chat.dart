import 'user.dart';

// The kinds of chat in the chat list.
enum ChatType {
  // The user's own Saved Messages.
  saved,

  // A chat with one other user.
  private,

  // A chat with a bot. It shows the Open button.
  bot,
}

// One row of the chat list.
//
// Provided by the teaching team for Assignment 03. Do not change this file.
class Chat {
  const Chat({
    required this.type,
    required this.name,
    required this.lastMessage,
    required this.lastMessageTime,
    this.user,
    this.avatarUrl,
    this.filePreviewUrl,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isMuted = false,
    this.isVerified = false,
    this.hasSeenTick = false,
  });

  final ChatType type;

  // The name on the row.
  final String name;

  // The text of the last message.
  final String lastMessage;

  // The time of the last message, ready to show, such as '9:41' or 'Fri'.
  final String lastMessageTime;

  // The other person in a private chat. Tapping the chat opens the profile
  // of this user.
  // null means the chat has no profile to open: Saved Messages and bots.
  final User? user;

  // The address of the chat picture, for Image.network.
  // null in Saved Messages. Use your own bookmark picture there.
  final String? avatarUrl;

  // The address of the small picture before the last message, for
  // Image.network. null means the last message is plain text.
  final String? filePreviewUrl;

  // The number of unread messages. 0 means no badge.
  final int unreadCount;

  // true when the chat is pinned. Show the pin beside the time.
  final bool isPinned;

  // true when the chat is muted.
  final bool isMuted;

  // true when the chat is verified. Show the blue check beside the name.
  final bool isVerified;

  // true when the other person has read your last message.
  // Show the two blue ticks beside the time.
  final bool hasSeenTick;
}
