import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class BuildingSettings extends StatelessWidget {
  const BuildingSettings({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Build Settings',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
