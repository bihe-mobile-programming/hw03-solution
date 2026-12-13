// One person in the app.
//
// Provided by the teaching team for Assignment 03. Do not change this file.
class User {
  const User({
    required this.id,
    required this.name,
    required this.username,
    required this.phone,
    required this.birthday,
    required this.lastSeen,
    this.avatarUrl,
    this.isOnline = false,
    this.isPremium = false,
    this.hasStory = false,
    this.posts = const [],
  });

  final int id;

  // The name on the screen, such as 'Maya Lindqvist'.
  final String name;

  // The username with its @ sign, such as '@maya'.
  final String username;

  // The phone number, ready to show, such as '+46 70 123 4567'.
  final String phone;

  // The birthday, ready to show, such as 'Jul 06, 2001 (25 years old)'.
  final String birthday;

  // The text to show when the user is not online,
  // such as 'last seen 3 minutes ago'.
  final String lastSeen;

  // The address of the profile picture, for Image.network.
  // null means the user has no picture. Show the first letter of the name
  // on a coloured circle instead.
  final String? avatarUrl;

  // true when the user is online now. Show the green dot.
  final bool isOnline;

  // true when the user has Telegram Premium. Show the star beside the name.
  final bool isPremium;

  // true when the user has a story. Show the ring around the picture.
  final bool hasStory;

  // The addresses of the pictures in the Posts tab of the profile,
  // for Image.network. The list is empty when the user has no posts.
  final List<String> posts;

  // The line under the name: 'online' or the last seen text.
  String get status {
    if (isOnline) {
      return 'online';
    }
    return lastSeen;
  }
}
