// import 'dart:html' as html;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'keyboard_helper_stub.dart'
if (dart.library.html) 'keyboard_helper_web.dart' as helper;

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

  bool isF2Pressed = false;
  String? designation;

  @override
  void initState() {
    super.initState();
    _loadDesignation();
    WidgetsBinding.instance.addPostFrameCallback((_) {

      if (mounted) {
        focusNode.requestFocus();
      }
    });
  }
  Future<void> _loadDesignation() async {
    print('Laoding Designation');
    final prefs = await SharedPreferences.getInstance();

    if (mounted) {
      setState(() {
        designation = prefs.getString("Designation")?.trim().toLowerCase();
        print(designation);
      });
    }
  }
  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }
  void openAdvancedSearchWindow() {
    focusNode.unfocus();
    helper.openAdvancedSearchWindow();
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
              LogicalKeyboardKey.f2 &&
              !isF2Pressed) {
            _loadDesignation();
            isF2Pressed = true;
            print(" F2 clicked at designation $designation");
            if (designation == "customer care") {
              openAdvancedSearchWindow();
            }
          }
        }

        // KEY UP
        if (event is KeyUpEvent) {

          if (event.logicalKey ==
              LogicalKeyboardKey.f2) {

            isF2Pressed = false;
          }
        }
      },

      child: widget.child,
    );
  }
}