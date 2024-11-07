import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';

class Modesection extends StatefulWidget {
  final Function(String) onModeSelected;

  const Modesection({super.key, required this.onModeSelected});

  @override
  _ModesectionState createState() => _ModesectionState();
}

class _ModesectionState extends State<Modesection> {
  String selectedMode = "Expand";

  void selectMode(String mode) {
    setState(() {
      selectedMode = mode;
    });
    widget.onModeSelected(mode);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: IconTextButton_Widget(
            image: 'assets/icons/ExpandModeIcon.png',
            iconColor: selectedMode == "Expand" ? Colors.white : blue3F9D,
            borderRadius: 10,
            backgroundColor: selectedMode == "Expand" ? blue3F9D : whiteFFFF,
            labelColor: selectedMode == "Expand" ? Colors.white : blue3F9D,
            fontSize: 12.73,
            label: "Expand Mode",
            height: 40,
            scale: 1,
            onPressed: () => selectMode("Expand"),
          ),
        ),
        const SizedBox(
          width: 6.36,
        ),
        Expanded(
          child: IconTextButton_Widget(
            image: 'assets/icons/compactModeIcon.png',
            borderRadius: 10,
            backgroundColor: selectedMode == "Compact" ? blue3F9D : whiteFFFF,
            labelColor: selectedMode == "Compact" ? Colors.white : blue3F9D,
            iconColor: selectedMode == "Compact" ? Colors.white : blue3F9D,
            fontSize: 12.73,
            label: "Compact Mode",
            height: 40,
            scale: 1,
            onPressed: () => selectMode("Compact"),
          ),
        ),
      ],
    );
  }
}
