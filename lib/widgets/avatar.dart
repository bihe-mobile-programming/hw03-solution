import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/widgets/circle.dart';

class Avatar extends StatelessWidget {
  const Avatar({
    super.key,
    this.imageUrl,
    this.radius = 26,
    this.assetPath,
    this.margin = 2,
    this.gradient,
    this.ringColor,
    required this.userName,
    this.profileBackground,
  });

  final String? imageUrl;
  final double radius;
  final double margin;
  final String? assetPath;
  // The ring around the picture: a gradient or one plain colour.
  final Gradient? gradient;
  final Color? ringColor;
  final String userName;
  final Color? profileBackground;

  @override
  Widget build(BuildContext context) {
    if (assetPath != null) {
      return assetAvatar(radius, assetPath!);
    }

    return networkAvatar(
      imageUrl,
      radius,
      gradient,
      ringColor,
      margin,
      userName,
      profileBackground,
    );
  }
}

Widget assetAvatar(double radius, String assetPath) {
  return CircleAvatar(
    radius: radius,
    backgroundImage: AssetImage(assetPath),
  );
}

Widget networkAvatar(
  String? imageUrl,
  double radius,
  Gradient? gradient,
  Color? ringColor,
  double margin,
  String userName,
  Color? profileBackground,
) {
  profileBackground = profileBackground ?? primaryWhite;

  final hasRing = gradient != null || ringColor != null;
  final diameter = radius * 2;
  final pictureSize = hasRing ? diameter - margin * 4 : diameter;

  final avatar = Container(
    clipBehavior: Clip.hardEdge,
    width: pictureSize,
    height: pictureSize,
    decoration: BoxDecoration(
      // The colour depends on the name, so it stays the same on every rebuild.
      color: imageUrl == null
          ? Colors.primaries[userName.length % Colors.primaries.length]
          : null,
      borderRadius: BorderRadius.circular(100),
    ),
    child: imageUrl != null
        ? Image.network(
            imageUrl,
            errorBuilder: (context, error, stackTrace) => Icon(
              Icons.error,
              size: 28,
            ),
          )
        : Center(
            child: Text(
              userName.isEmpty ? '' : userName[0],
              style: TextStyle(
                color: primaryWhite,
                fontSize: radius <= 26 ? 18 : 30,
              ),
            ),
          ),
  );

  if (!hasRing) return avatar;

  return Circle(
    radius: radius,
    color: ringColor,
    gradient: gradient,
    child: Circle(
      radius: radius - margin,
      color: profileBackground,
      child: avatar,
    ),
  );
}
