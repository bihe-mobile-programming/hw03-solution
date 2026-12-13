import '../models/chat.dart';
import '../models/user.dart';

// Sample data for Assignment 03.
//
// Provided by the teaching team. Do not change this file.
// Read the data only through the four functions at the end of the file:
// getMe, getUsers, getChats and getAllChats.

// The address of a profile picture.
String _avatar(int number) {
  return 'https://i.pravatar.cc/300?img=$number';
}

// The address of a picture for the Posts tab.
String _post(int number) {
  return 'https://picsum.photos/id/$number/400/500';
}

// The user of this phone. There is no login yet.
final User _me = User(
  id: 0,
  name: 'Alex Morgan',
  username: '@alex',
  phone: '+1 415 555 0100',
  birthday: 'Feb 01, 2002 (24 years old)',
  lastSeen: 'last seen just now',
  avatarUrl: _avatar(68),
  isOnline: true,
  isPremium: true,
  posts: [_post(10), _post(11), _post(12), _post(13)],
);

final User _maya = User(
  id: 1,
  name: 'Maya Lindqvist',
  username: '@maya',
  phone: '+46 70 123 4567',
  birthday: 'Jul 06, 2001 (25 years old)',
  lastSeen: 'last seen just now',
  avatarUrl: _avatar(5),
  isOnline: true,
  isPremium: true,
  hasStory: true,
  posts: [
    _post(1015),
    _post(1016),
    _post(1018),
    _post(1019),
    _post(1020),
    _post(1021),
  ],
);

final User _daniel = User(
  id: 2,
  name: 'Daniel Okafor',
  username: '@daniel_ok',
  phone: '+234 803 555 0142',
  birthday: 'Mar 14, 1998 (28 years old)',
  lastSeen: 'last seen just now',
  avatarUrl: _avatar(12),
  isOnline: true,
  posts: [_post(1035), _post(1036), _post(1037), _post(1038)],
);

final User _sofia = User(
  id: 3,
  name: 'Sofia Marchetti',
  username: '@sofia',
  phone: '+39 347 555 0198',
  birthday: 'Nov 02, 2000 (26 years old)',
  lastSeen: 'last seen 3 minutes ago',
  avatarUrl: _avatar(9),
  isPremium: true,
  posts: [_post(1039), _post(1040), _post(1041), _post(1043), _post(1044)],
);

final User _kenji = User(
  id: 4,
  name: 'Kenji Watanabe',
  username: '@kenji',
  phone: '+81 90 5550 1234',
  birthday: 'Jan 23, 1999 (27 years old)',
  lastSeen: 'last seen 4 minutes ago',
  avatarUrl: _avatar(14),
  hasStory: true,
  posts: [_post(1047), _post(1048), _post(1049)],
);

final User _elena = User(
  // This user has no profile picture.
  id: 5,
  name: 'Elena Novak',
  username: '@elena',
  phone: '+420 601 555 012',
  birthday: 'May 30, 2002 (24 years old)',
  lastSeen: 'last seen 15 minutes ago',
);

final User _lucas = User(
  id: 6,
  name: 'Lucas Ferreira',
  username: '@lucasf',
  phone: '+55 11 95555 0177',
  birthday: 'Sep 09, 1997 (29 years old)',
  lastSeen: 'last seen 37 minutes ago',
  avatarUrl: _avatar(33),
  isPremium: true,
  posts: [
    _post(1050),
    _post(1051),
    _post(1052),
    _post(1053),
    _post(1054),
    _post(1055),
    _post(1056),
    _post(1057),
  ],
);

final User _amira = User(
  id: 7,
  name: 'Amira Haddad',
  username: '@amira',
  phone: '+961 3 555 019',
  birthday: 'Feb 17, 2001 (25 years old)',
  lastSeen: 'last seen 2 hours ago',
  avatarUrl: _avatar(47),
  posts: [_post(1058), _post(1059)],
);

final User _oliver = User(
  id: 8,
  name: 'Oliver Bennett',
  username: '@oliver',
  phone: '+44 7700 900123',
  birthday: 'Aug 21, 1996 (30 years old)',
  lastSeen: 'last seen just now',
  avatarUrl: _avatar(51),
  isOnline: true,
  hasStory: true,
  posts: [_post(1060), _post(1061), _post(1062), _post(1063)],
);

final User _priya = User(
  id: 9,
  name: 'Priya Raman',
  username: '@priya',
  phone: '+91 98765 55010',
  birthday: 'Dec 05, 2003 (23 years old)',
  lastSeen: 'last seen yesterday',
  avatarUrl: _avatar(45),
  isPremium: true,
  posts: [
    _post(1064),
    _post(1065),
    _post(1066),
    _post(1067),
    _post(1068),
    _post(1069),
  ],
);

final User _mateo = User(
  id: 10,
  name: 'Mateo Alvarez',
  username: '@mateo',
  phone: '+34 612 555 014',
  birthday: 'Apr 11, 2000 (26 years old)',
  lastSeen: 'last seen 3 days ago',
  avatarUrl: _avatar(59),
  posts: [_post(1070)],
);

final List<User> _users = [
  _maya,
  _daniel,
  _sofia,
  _kenji,
  _elena,
  _lucas,
  _amira,
  _oliver,
  _priya,
  _mateo,
];

// Every chat. The first five are the chats of Part 1.
final List<Chat> _chats = [
  Chat(
    type: ChatType.saved,
    name: 'Saved Messages',
    lastMessage: 'IMG_420.png',
    lastMessageTime: 'Fri',
    filePreviewUrl: 'https://picsum.photos/id/1011/100/100',
    isPinned: true,
    isMuted: true,
  ),
  Chat(
    type: ChatType.private,
    name: _maya.name,
    user: _maya,
    avatarUrl: _maya.avatarUrl,
    lastMessage: 'Table for four, 2 PM be there',
    lastMessageTime: '9:41',
    unreadCount: 1,
    isPinned: true,
  ),
  Chat(
    type: ChatType.private,
    name: _daniel.name,
    user: _daniel,
    avatarUrl: _daniel.avatarUrl,
    lastMessage: 'Check these out!',
    lastMessageTime: '9:22',
    unreadCount: 3,
  ),
  Chat(
    type: ChatType.private,
    name: _sofia.name,
    user: _sofia,
    avatarUrl: _sofia.avatarUrl,
    lastMessage: 'See you tomorrow',
    lastMessageTime: '8:28',
    hasSeenTick: true,
  ),
  Chat(
    type: ChatType.bot,
    name: 'Wallet',
    avatarUrl: 'https://picsum.photos/id/1073/300/300',
    lastMessage: 'Your balance was updated',
    lastMessageTime: '8:12',
    unreadCount: 1,
    isVerified: true,
  ),
  Chat(
    type: ChatType.private,
    name: _kenji.name,
    user: _kenji,
    avatarUrl: _kenji.avatarUrl,
    lastMessage: 'Thanks, got it',
    lastMessageTime: '7:55',
    isMuted: true,
  ),
  Chat(
    type: ChatType.private,
    name: _elena.name,
    user: _elena,
    avatarUrl: _elena.avatarUrl,
    lastMessage: 'Can you send me the file?',
    lastMessageTime: '7:30',
    unreadCount: 12,
  ),
  Chat(
    type: ChatType.private,
    name: _lucas.name,
    user: _lucas,
    avatarUrl: _lucas.avatarUrl,
    lastMessage: 'Happy birthday!',
    lastMessageTime: 'Tue',
    hasSeenTick: true,
  ),
  Chat(
    type: ChatType.private,
    name: _amira.name,
    user: _amira,
    avatarUrl: _amira.avatarUrl,
    lastMessage: 'I will call you later',
    lastMessageTime: 'Tue',
  ),
  Chat(
    type: ChatType.private,
    name: _oliver.name,
    user: _oliver,
    avatarUrl: _oliver.avatarUrl,
    lastMessage: 'The meeting moved to Monday',
    lastMessageTime: 'Mon',
    unreadCount: 2,
    isMuted: true,
  ),
  Chat(
    type: ChatType.private,
    name: _priya.name,
    user: _priya,
    avatarUrl: _priya.avatarUrl,
    lastMessage: 'Sounds good',
    lastMessageTime: 'Sun',
    hasSeenTick: true,
  ),
  Chat(
    type: ChatType.private,
    name: _mateo.name,
    user: _mateo,
    avatarUrl: _mateo.avatarUrl,
    lastMessage: 'Where are you?',
    lastMessageTime: 'Sat',
    unreadCount: 1,
  ),
];

// The current user: the owner of this phone.
User getMe() {
  return _me;
}

// The other users, for the Contacts tab. The current user is not in the list.
List<User> getUsers() {
  return _users;
}

// Part 1: the first five chats. They fit on one screen without scrolling.
List<Chat> getChats() {
  return _chats.sublist(0, 5);
}

// Part 2: every chat. The list is longer than the screen, so it must scroll.
List<Chat> getAllChats() {
  return _chats;
}
