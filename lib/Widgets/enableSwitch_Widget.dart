import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class EnableSwitch_Widget extends StatefulWidget {
  final ValueChanged<bool>? onSwitchChanged; // Callback to return the switch state

  const EnableSwitch_Widget({
    super.key,
     this.onSwitchChanged, // Require the callback
  });

  @override
  _EnableSwitch_WidgetState createState() => _EnableSwitch_WidgetState();
}

class _EnableSwitch_WidgetState extends State<EnableSwitch_Widget> {
  bool isSwitched = false; // Manage state internally

  void toggleSwitch(bool value) {
    setState(() {
      isSwitched = value;
    });
    // Notify the parent widget about the switch state change
    widget.onSwitchChanged!(value);
  }

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.5,
      child: Switch(
        value: isSwitched,
        onChanged: toggleSwitch,
        activeColor: Colors.white, // Color when the switch is on
        inactiveThumbColor: Colors.white, // Color of the thumb when off
        inactiveTrackColor: Colors.grey, // Color of the track when off
        trackColor: MaterialStateProperty.resolveWith<Color?>(
              (Set<MaterialState> states) {
            if (states.contains(MaterialState.selected)) {
              return Colors.red; // Color of the track when on
            }
            return Colors.grey; // Color of the track when off
          },
        ),
      ),
    );
  }
}
