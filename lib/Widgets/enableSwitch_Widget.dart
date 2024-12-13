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
    return Transform.scale(
      scale: 0.5,
      child: Switch(
        value: isSwitched,
        onChanged: toggleSwitch,
        activeColor: whiteFFFF, // Color when the switch is on
        inactiveThumbColor: whiteFFFF, // Color of the thumb when off
        inactiveTrackColor: grey9F9F, // Color of the track when off
        trackColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return redB0004; // Color of the track when on
            }
            return grey9F9F; // Color of the track when off
          },
        ),
      ),
    );
  }
}
