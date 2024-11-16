import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ProductWiseSaleScreen extends StatelessWidget {
  const ProductWiseSaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales",
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(
                    left: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: CalendarTextfield_Widget(
                    label: 'From Date',
                    iconColor: black0000,
                  ),
                ),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "5 Gallon Bottle",
                    iconName: 'assets/icons/bottleCup.png',
                    count: 0),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text("Pet Bottles"),
                ),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "350 Ml",
                    iconName: 'assets/icons/smalBottle.png',
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "500 Ml",
                    iconName: 'assets/icons/mediumBottle.png',
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "1L",
                    iconName: 'assets/icons/1lbottle.png',
                    count: 0),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text("Accessories"),
                ),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "Dispencer",
                    iconName: 'assets/dispenser_Img.png',
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "Cooler",
                    iconName: 'assets/icons/cooler.png',
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "BottleRak",
                    iconName: 'assets/icons/bottleRak.png',
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "Cup Older",
                    iconName: 'assets/icons/cupOlder.png',
                    count: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OrderStatusCard1 extends StatelessWidget {
  const OrderStatusCard1(
      {super.key,
      required this.text,
      required this.iconName,
      required this.count});
  final String text;
  final String iconName;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(iconName),
            ),
          ),
          SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          Spacer(),
          Text_Widget(
            color: black0000,
            text: count.toString(),
            fontSize: 15,
            fontweight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
