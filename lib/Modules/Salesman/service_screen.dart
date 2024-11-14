import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Appbar_Widget(title: "Service", height: 66),
     body: Column(
       children: [

       ],
     ),
    );
  }
}
