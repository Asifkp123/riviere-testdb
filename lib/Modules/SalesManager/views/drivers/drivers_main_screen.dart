import 'package:flutter/material.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class DriversMainScreen extends StatelessWidget {
  const DriversMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      appBar: Appbar_Widget(title: "Drivers" ,fontSize: 16,fontWeight: FontWeight.w600,),
      body:Column(
        children: [
        ],
      ),
    );
  }
}
