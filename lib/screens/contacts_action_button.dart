import 'package:flutter/material.dart';

class ContactsActionButton extends StatelessWidget {
  const ContactsActionButton({
    super.key,
    required this.color,
    required this.title,
    required this.child,
  });

  final Color color;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: InkWell(
        onTap: () {},
        child: Row(
          spacing: 18,
          children: [
            actionButtonLogo(color, child),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget actionButtonLogo(Color color, Widget child) {
    return Container(
      width: 28,
      height: 28,
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }
}
