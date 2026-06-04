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
  final Color? backgroundColor;
  final FontWeight? fontWeight;
  final List<Widget>? actions;

  // NEW
  final IconData? actionIcon;
  final VoidCallback? onActionTap;

  const Appbar_Widget({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.height,
    this.onBackPressed,
    this.fontSize,
    this.fontWeight,
    this.backgroundColor,
    this.actions,
    this.actionIcon,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: backgroundColor ?? whiteFFFF,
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
          size: 18,
          color: Colors.black,
        ),
      )
          : null,
      centerTitle: true,
      title: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Text_Widget(
          text: title,
          fontSize: fontSize ?? font15,
          fontweight: fontWeight ?? wt600,
          color: black0000,
        ),
      ),

      actions: [
        if (actionIcon != null)
          IconButton(
            onPressed: onActionTap,
            icon: Icon(
              actionIcon,
              color: Colors.black,
            ),
          ),
        ...?actions,
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 66.0);
}
class Appbar_WidgetBM extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final double? height;
  final double? fontSize;
  final Color? backgroundColor;
  final FontWeight? fontWeight;
  final List<Widget>? actions;

  const Appbar_WidgetBM({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.height,
    this.onBackPressed,
    this.fontSize,
    this.fontWeight,
    this.backgroundColor,
    this.actions
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: backgroundColor ?? whiteFFFF, //Color(0xFFF9F9F9),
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
          size: 18,
          color: Colors.black,
        ),
      )
          : null,
      centerTitle: true,
      title: Text_Widget(
        text: title,
        fontSize: fontSize ?? font15,
        fontweight: fontWeight ?? wt600,
        color: black0000,
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 66.0);
}

class Appbar_WidgetSalesMen extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final double? height;
  final double? fontSize;
  final Color? backgroundColor;
  final FontWeight? fontWeight;
  final List<Widget>? actions;

  const Appbar_WidgetSalesMen({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.height,
    this.onBackPressed,
    this.fontSize,
    this.fontWeight,
    this.backgroundColor,
    this.actions
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: backgroundColor ?? whiteFFFF, //Color(0xFFF9F9F9),
      toolbarHeight: height ?? 66.0,
      automaticallyImplyLeading: showBackButton,
      leading: showBackButton
          ? IconButton(
        onPressed: onBackPressed,
        icon: const Icon(
          Icons.arrow_back_ios,
          size: 18,
          color: Colors.black,
        ),
      )
          : null,

      centerTitle: true,
      title: Text_Widget(
        text: title,
        fontSize: fontSize ?? font15,
        fontweight: fontWeight ?? wt600,
        color: black0000,
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 66.0);
}
