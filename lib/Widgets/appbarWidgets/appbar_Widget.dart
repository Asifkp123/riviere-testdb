import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/fontWeights.dart';

class Appbar_Widget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final double height;

  const Appbar_Widget({super.key,
  required this.title,
  required this.onBackPressed,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {

    return AppBar(
      backgroundColor: whiteFFFF,
      toolbarHeight:  height,
      leading: IconButton(
        onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
        icon: const Icon(Icons.arrow_back_ios, size: 15),
      ),
      title: Align(
        alignment: const Alignment(-0.25, 0),
        child: Text_Widget(text:
          title,
            fontSize: font16,
            fontweight: wt600,
            color: black0000,

        ),
      ),
    );
  }
  @override
  Size get preferredSize => Size.fromHeight(height);


}
