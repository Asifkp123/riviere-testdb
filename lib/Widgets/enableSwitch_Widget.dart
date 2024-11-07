import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class EnableSwitch_Widget extends StatefulWidget {
  const EnableSwitch_Widget({super.key});

  @override
  _EnableSwitch_WidgetState createState() => _EnableSwitch_WidgetState();
}

class _EnableSwitch_WidgetState extends State<EnableSwitch_Widget> {
  bool isSwitched = false; // Manage state internally

  void toggleSwitch(bool value) {
    setState(() {
      isSwitched = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return
          Transform.scale(
            scale: 0.5,
            child: Switch(
              value: isSwitched,
              onChanged: toggleSwitch,
              //activeColor: blue3F9D,
              focusColor: grey9F9F,
              trackColor: WidgetStateProperty.all(blue3F9D),
              thumbColor: WidgetStateProperty.all(whiteFFFF),



                ),
          );
  }
}