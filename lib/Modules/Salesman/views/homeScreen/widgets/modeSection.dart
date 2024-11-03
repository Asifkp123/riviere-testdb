import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';

class Modesection extends StatefulWidget {
  const Modesection({super.key});

  @override
  _ModesectionState createState() => _ModesectionState();
}

class _ModesectionState extends State<Modesection> {
  String selectedMode = "Expand"; // Default selected mode

  void selectMode(String mode) {
    setState(() {
      selectedMode = mode; // Update the selected mode
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconTextButton_Widget(
          image: 'assets/icons/ExpandModeIcon.png',
          iconColor: selectedMode == "Expand" ? Colors.white : blue3F9D,
          borderRadius: 10,
          backgroundColor: selectedMode == "Expand"
              ? Colors.blue
              : whiteFFFF, // Change to your desired selected background color
          labelColor: selectedMode == "Expand"
              ? Colors.white
              : blue3F9D, // Change to your desired selected text color
          fontSize: 12.73,
          label: "Expand Mode",
          height: 40,
          scale: 1,
          onPressed: () => selectMode("Expand"),
        ),
        SizedBox(
          width: 6.36,
        ),
        IconTextButton_Widget(
          image: 'assets/icons/compactModeIcon.png',
          borderRadius: 10,
          backgroundColor: selectedMode == "Compact"
              ? Colors.blue
              : whiteFFFF, // Change to your desired selected background color
          labelColor: selectedMode == "Compact" ? Colors.white : blue3F9D,
          iconColor: selectedMode == "Compact"
              ? Colors.white
              : blue3F9D, // Change to your desired selected text color
          fontSize: 12.73,
          label: "Compact Mode",
          height: 40,
          scale: 1,
          onPressed: () => selectMode("Compact"),
        ),
      ],
    );
  }
}
