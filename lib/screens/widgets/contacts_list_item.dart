import 'dart:math';

import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/assets.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/screens/profile.dart';
import 'package:telegram_clone/widgets/avatar.dart';
import 'package:telegram_clone/widgets/online_dot.dart';

class ContactsListItem extends StatefulWidget {
  const ContactsListItem({super.key, required this.user});

  final User user;

  @override
  State<ContactsListItem> createState() => _ContactsListItemState();
}

class _ContactsListItemState extends State<ContactsListItem> {
  late final _PremiumBadgeAsset? _premiumBadge;

  @override
  void initState() {
    super.initState();
    _premiumBadge = widget.user.isPremium
        ? _premiumBadgeAssets[Random().nextInt(_premiumBadgeAssets.length)]
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    final isOnline = user.isOnline;
    final badge = _premiumBadge;

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => Profile(user: user),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: Row(
          spacing: 13,
          children: [
            Stack(
              children: [
                Avatar(
                  userName: user.name,
                  radius: 22,
                  gradient: user.hasStory ? storyGradient : null,
                  imageUrl: user.avatarUrl,
                ),
                if (isOnline) OnlineDot(top: 31, left: 31, diameter: 7),
              ],
            ),
            Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Text(user.name),
                    if (badge != null) ...[
                      Padding(
                        padding: const EdgeInsets.only(left:  2),
                        child: Image.asset(
                          badge.path,
                          width: badge.size,
                          height: badge.size,
                        ),
                      ),
                      SizedBox(width: 1),
                    ],
                  ],
                ),
                Text(
                  user.status,
                  style: TextStyle(
                    color: isOnline ? primaryBlue : primaryGrey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PremiumBadgeAsset {
  const _PremiumBadgeAsset(this.path, this.size);

  final String path;
  final double size;
}

const _premiumBadgeAssets = [
  _PremiumBadgeAsset(premiumBellBadge, 22),
  _PremiumBadgeAsset(premiumMoonBadge, 15),
  _PremiumBadgeAsset(premiumStarBadge, 16),
];
