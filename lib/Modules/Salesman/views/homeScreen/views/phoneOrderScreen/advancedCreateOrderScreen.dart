import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
//import 'package:riviere/Modules/Sales%20Executive/home_Screen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AdvancedCreateOrderScreen extends StatelessWidget {
  const AdvancedCreateOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
            title: "Create Phone Order",
            onBackPressed: () {
              Navigator.pop(context);
            },
            height: 66),
        body: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 44,
                color: whiteFFFF,
                child: const Row(
                  children: [
                    Text_Widget(
                      fontSize: 14,
                      text: "Select building Name",
                      color: grey5454,
                      fontweight: FontWeight.w400,
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_down)
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 44,
                color: whiteFFFF,
                child: const Row(
                  children: [
                    Text_Widget(
                      fontSize: 14,
                      text: "Select building Name",
                      color: grey5454,
                      fontweight: FontWeight.w400,
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_down)
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 44,
                color: whiteFFFF,
                child: const Row(
                  children: [
                    Text_Widget(
                      fontSize: 14,
                      text: "Select building Name",
                      color: grey5454,
                      fontweight: FontWeight.w400,
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_down)
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
