import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

import '../textWidget/texts_Widget.dart';

class DriverAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final double height;

  const DriverAppBarWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.height,
  });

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
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          height: height,
          width: width / 4.8,
          decoration: const BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/riviere.png')),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
