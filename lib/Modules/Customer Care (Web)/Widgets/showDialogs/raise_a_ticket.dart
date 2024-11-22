import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class raise_a_ticket extends StatefulWidget {
  const raise_a_ticket({super.key});

  @override
  State<raise_a_ticket> createState() => _raise_a_ticketState();
}

class _raise_a_ticketState extends State<raise_a_ticket> {
  final List<String> options = [
    "Quality",
    "Service",
    "Leaking",
    "Cooler",
    "Replacement"
  ];

  int selectedValue = 1;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text_Widget(
            text: "Raise a Ticket",
            fontSize: font12,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT5,
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Quality",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 1,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Service",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 2,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Leaking",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 3,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Cooler",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 4,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Replacement",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 5,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
