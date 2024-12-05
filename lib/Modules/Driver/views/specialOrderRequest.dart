import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog1.dart';
import 'package:riviere/Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class specialOrderRequest extends StatelessWidget {
  const specialOrderRequest({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Special Order Request',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          child: CustomAlertDialog1(
            onSubmit: () {},
          ),
        ),
      ),
    );
  }
}
