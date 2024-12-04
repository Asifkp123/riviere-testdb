import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

import '../textWidget/texts_Widget.dart';

class DriverAppbar_WidgetNew extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final double height;

  const DriverAppbar_WidgetNew({
    super.key,
    required this.title,
    required this.subtitle,
    required this.height,
    // required this.height,
  });

//new one
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: Colors.white,
      toolbarHeight: height,
      elevation: 0,
      titleSpacing: 0,
      leading: const CircleAvatar(
        radius: 0.5,
        backgroundColor: Colors.white,
        child: CircleAvatar(
          radius: 15,
          backgroundColor: Colors.white,
          backgroundImage: AssetImage('assets/person.png'),
        ),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: title,
                fontSize: font14,
                color: blue3F9D,
                fontweight: wt600,
              ),
              Text_Widget(
                text: subtitle,
                fontSize: font14,
                color: grey5454,
                fontweight: wt600,
              ),
            ],
          ),
        ],
      ),
      actions: [
        Stack(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              height: height,
              width: width / 4.8,
              child: Icon(
                Icons.notifications_none,
                color: blue3F9D,
                size: 28,
              ),
            ),
            Positioned(
              left: 50,
              top: 18,
              child: CircleAvatar(
                radius: 8,
                backgroundColor: red3B30,
                child: Text_Widget(
                  text: "3",
                  fontSize: font12,
                  fontweight: wt400,
                  color: whiteFFFF,
                ),
              ),
            )
          ],
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
