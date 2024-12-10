import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/fontWeights.dart';

class Appbar_Widget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final double? height;
  final double? fontSize;
  final FontWeight? fontWeight;

  const Appbar_Widget({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.height,
    this.onBackPressed,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: whiteFFFF,
      toolbarHeight: height ?? 66.0,
      automaticallyImplyLeading: showBackButton,
      leading: showBackButton
          ? IconButton(
              onPressed: onBackPressed ??
                  () {
                    Navigator.of(context).pop();
                  },
              icon: const Icon(
                Icons.arrow_back_ios,
                size: 15,
                color: Colors.black,
              ),
            )
          : null,
      title: Align(
        alignment: const Alignment(-0.25, 0),
        child: Text_Widget(
          text: title,
          fontSize: fontSize ?? font14,
          fontweight: fontWeight ?? wt500,
          color: black0000,
        ),
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 66.0);
}
