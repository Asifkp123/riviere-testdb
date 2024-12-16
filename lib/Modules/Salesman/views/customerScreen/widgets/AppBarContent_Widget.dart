
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class AppBar_Widget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onBackPressed;
  final double height;
  final PreferredSizeWidget? bottom;

  const AppBar_Widget({
    Key? key,
    required this.title,
    required this.onBackPressed,
    required this.height,
    this.bottom,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: onBackPressed,
      ),
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height + (bottom?.preferredSize.height ?? 0));
}
