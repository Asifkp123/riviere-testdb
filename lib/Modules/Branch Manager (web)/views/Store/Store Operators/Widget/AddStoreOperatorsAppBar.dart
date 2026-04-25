import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontWeights.dart';

class Add_StoreOperators_Appbar_WidgetBranch extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final double? height;
  final double? fontSize;
  final FontWeight? fontWeight;

  const Add_StoreOperators_Appbar_WidgetBranch({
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
      automaticallyImplyLeading: false, // Changed to false to remove back button
      centerTitle: true,
      title: Text_Widget(
        text: title,
        fontSize: fontSize ?? font14,
        fontweight: fontWeight ?? wt500,
        color: black0000,
      ),
      actions: [
        IconButton(
          onPressed: onBackPressed ??
                  () {
                Navigator.of(context).pop();
              },
          icon: const Icon(
            Icons.close,
            size: 24,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 66.0);
}
