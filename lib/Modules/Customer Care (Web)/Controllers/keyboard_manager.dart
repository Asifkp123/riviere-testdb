// import 'dart:html' as html;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class KeyboardManager extends StatefulWidget {
  final Widget child;

  const KeyboardManager({
    super.key,
    required this.child,
  });

  @override
  State<KeyboardManager> createState() =>
      _KeyboardManagerState();
}

class _KeyboardManagerState
    extends State<KeyboardManager> {

  final FocusNode focusNode = FocusNode();

  bool isF9Pressed = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {

      if (mounted) {
        focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }
  void openAdvancedSearchWindow() {
    focusNode.unfocus();
    // final currentUrl = html.window.location.origin;
    //
    // html.window.open(
    //   '$currentUrl/?screen=advancedSearch',
    //   '_blank',
    //   // 'width=1200,height=700',
    // );
  }

  @override
  Widget build(BuildContext context) {

    return KeyboardListener(
      focusNode: focusNode,
      autofocus: true,

      onKeyEvent: (event) {

        // KEY DOWN
        if (event is KeyDownEvent) {

          if (event.logicalKey ==
              LogicalKeyboardKey.f9 &&
              !isF9Pressed) {

            isF9Pressed = true;

            openAdvancedSearchWindow();
          }
        }

        // KEY UP
        if (event is KeyUpEvent) {

          if (event.logicalKey ==
              LogicalKeyboardKey.f9) {

            isF9Pressed = false;
          }
        }
      },

      child: widget.child,
    );
  }
}