import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

class CustomAlertDialog1 extends StatefulWidget {
  @override
  _CustomAlertDialog1State createState() => _CustomAlertDialog1State();
}

class _CustomAlertDialog1State extends State<CustomAlertDialog1> {
  String _selectedOption = 'Shortage';
  final TextEditingController _fiveGallonController = TextEditingController();
  final TextEditingController _accessoryController = TextEditingController();
  final TextEditingController _petBottleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SpecialOrderStatusCard(
              text: "5 Gallon Bottle",
              iconName: 'assets/icons/bottleCup.png',
              count: 0),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Text("Pet Bottles"),
          ),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "350 Ml",
              iconName: 'assets/icons/smalBottle.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "500 Ml",
              iconName: 'assets/icons/mediumBottle.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "1L", iconName: 'assets/icons/1lbottle.png', count: 0),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Text("Accessories"),
          ),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Dispencer",
              iconName: 'assets/dispenser_Img.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Cooler", iconName: 'assets/icons/cooler.png', count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "BottleRak",
              iconName: 'assets/icons/bottleRak.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Cup Older",
              iconName: 'assets/icons/cupOlder.png',
              count: 0),
          SizedBox(height: 10),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SecondaryButton_Widget(
                  text: "Cancel",
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  backgroundColor: blue3F9D,
                ),
              ),
              sizedBoxWT10,
              Expanded(
                child: PrimaryButton_Widget(
                  text: "Submit",
                  onPressed: () {},
                  textColor: whiteFFFF,
                  backgroundColor: blue3F9D,
                  fontSize: 13,
                  fontweight: FontWeight.w600,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
