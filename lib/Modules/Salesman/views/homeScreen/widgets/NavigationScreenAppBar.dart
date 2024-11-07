import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class NavigationScreenAppBar extends StatelessWidget {
  const NavigationScreenAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        backgroundColor: whiteFFFF,
        leading: const CircleAvatar(
          backgroundColor: whiteFFFF,
          radius: 2,
          child: CircleAvatar(
            radius: 15,
            backgroundImage: AssetImage('assets/person.png'),
            backgroundColor: grey,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text_Widget(
              text: "Name",
              fontSize: 12.73,
              fontweight: FontWeight.w600,
              color: blue3F9D,
            ),
            Row(
              children: [
                const Text_Widget(
                    text: "Root No :101 A",
                    fontSize: 12.73,
                    fontweight: FontWeight.w600,
                    color: grey5454),
                InkWell(
                  onTap: () {},
                  child: const Icon(
                    Icons.keyboard_arrow_down,
                    color: blue3F9D,
                  ),
                )
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_outlined,
              color: blue3F9D,
            ),
          ),
          IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.info_outline,
                color: blue3F9D,
              ))
        ],
      );
  }
}





