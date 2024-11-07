import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

import '../textWidget/texts_Widget.dart';

class DriverAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final double height; // Make height a required non-nullable field

  const DriverAppBarWidget({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.height, // Remove default value, making it mandatory
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return AppBar(
      backgroundColor: Colors.white, // Replace with whiteFFFF if defined
      toolbarHeight: height,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(4),
        child: CircleAvatar(
          radius: 0.1,
          backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white,
            backgroundImage: AssetImage('assets/person.png'),
          ),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(text: title,
            fontSize: font14,
            color: blue3F9D,
            fontweight: wt600,),
          Text_Widget(text:  subtitle,
            fontSize: font14,
            color: grey5454,
            fontweight: wt600,),
        ],
      ),
      actions: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          height: height ,
          width: width / 4.8,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/riviere.png')),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height); // Height is now non-nullable
}