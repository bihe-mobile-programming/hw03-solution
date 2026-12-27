import 'package:flutter/material.dart';
import 'package:telegram_clone/core/constants/assets.dart';
import 'package:telegram_clone/core/constants/colors.dart';
import 'package:telegram_clone/models/user.dart';
import 'package:telegram_clone/screens/profile.dart';
import 'package:telegram_clone/widgets/avatar.dart';
import 'package:telegram_clone/widgets/online_dot.dart';

class ContactsListItem extends StatelessWidget {
  const ContactsListItem({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    // The badge depends on the id, so a user always has the same badge.
    // The premium ids are 1, 3, 6 and 9. Dividing by 3 first gives 0, 1, 2
    // and 3, so the users get different badges.
    final badge =
        _premiumBadgeAssets[user.id ~/ 3 % _premiumBadgeAssets.length];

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
                if (user.isOnline) OnlineDot(top: 33, left: 33, diameter: 7),
              ],
            ),
            Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Text(user.name),
                    if (user.isPremium) ...[
                      Padding(
                        padding: const EdgeInsets.only(left: 2),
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
                    color: user.isOnline ? primaryBlue : primaryGrey,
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
