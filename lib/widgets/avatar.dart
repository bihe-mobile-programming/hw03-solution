import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/core/utils/random_color.dart';
import 'package:telegram_clone/widgets/circle.dart';

class Avatar extends StatelessWidget {
  const Avatar({
    super.key,
    this.imageUrl,
    this.radius = 26,
    this.assetName,
    this.margin = 2,
    this.gradient,
    required this.userName, this.profileBackground,
  });

  final String? imageUrl;
  final double radius;
  final double margin;
  final String? assetName;
  final Gradient? gradient;
  final String userName;
  final Color? profileBackground;

  @override
  Widget build(BuildContext context) {
    if (assetName != null) {
      return assetAvatar(radius, assetName!);
    }

    return networkAvatar(imageUrl, radius, gradient, margin, userName, profileBackground);
  }
}

Widget assetAvatar(double radius, String assetName) {
  return CircleAvatar(
    radius: radius,
    backgroundImage: AssetImage('assets/images/$assetName'),
  );
}

Widget networkAvatar(
  String? imageUrl,
  double radius,
  Gradient? gradient,
  double margin,
  String userName,
  Color? profileBackground
) {

  profileBackground = profileBackground ?? tabBarBackground;
  final avatar = CircleAvatar(
  radius: gradient != null ? radius - margin * 2 : radius,
      backgroundColor: imageUrl == null ? generateRandomColor() : null,
    backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
    child: imageUrl == null
        ? Text(
            getInitials(userName),
            style: TextStyle(color: profileBackground),
          )
        : null,
  );

  if (gradient == null) return avatar;

  return Circle(
    radius: radius,
    gradient: gradient,
    child: Circle(
      radius: radius - margin,
      color: profileBackground,
      child: avatar,
    ),
  );
}

String getInitials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));

  if (name.trim().isEmpty) return '';

  if (parts.length == 1) {
    return parts.first[0].toUpperCase();
  }

  return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
}
