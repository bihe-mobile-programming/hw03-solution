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
    required this.userName,
    this.profileBackground,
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

    return networkAvatar(
      imageUrl,
      radius,
      gradient,
      margin,
      userName,
      profileBackground,
    );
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
  String? userName,
  Color? profileBackground,
) {
  profileBackground = profileBackground ?? primaryWhite;

  var diameter = radius * 2;

  final avatar = Container(
    clipBehavior: Clip.hardEdge,
    width: gradient != null ? diameter - margin * 4 : diameter,
    height: gradient != null ? diameter - margin * 4 : diameter,
    decoration: BoxDecoration(
      color: imageUrl == null ? generateRandomColor() : null,
      borderRadius: BorderRadius.circular(100),
    ),
    child: imageUrl != null
        ? Image.network(
            imageUrl,
            errorBuilder: (context, error, stackTrace) => Icon(
              Icons.error,
              size: 18,
            ),
          )
        : Center(
            child: Text(
              userName != null ? userName[0] : '',
              style: TextStyle(
                color: primaryWhite,
                fontSize: radius <= 26 ? 18 : 30,
              ),
            ),
          ),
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
