import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';
import '../Constants/myColors.dart';

class costomerCanceled_Widget extends StatefulWidget {
  const costomerCanceled_Widget({super.key});

  @override
  State<costomerCanceled_Widget> createState() => _costomerCanceled_WidgetState();
}

class _costomerCanceled_WidgetState extends State<costomerCanceled_Widget> {

  String? selectedReason;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Column(
        children: [
          Column(
            children: [
              Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Radio(
                      activeColor: blue8ED0,
                      value: 'Financial Constraints',
                      groupValue: selectedReason,
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                  ),
                  Text_Widget(text: "Financial Constraints",
                      color: black0000,
                      fontSize: font12,
                      fontweight: wt400),
                ],
              ),
              Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
              Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Radio(
                      value: 'Dissatisfied with delivery time',
                      groupValue: selectedReason,
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                  ),
                  Text_Widget(text: "Dissatisfied with delivery time",
                      color: black0000,
                      fontSize: font12,
                      fontweight: wt400),
                ],
              ),
              Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
              Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Radio(
                      value: 'Customer On Vacation',
                      groupValue: selectedReason,
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                  ),
                  Text_Widget(text: "Customer On Vacation",
                      color: black0000,
                      fontSize: font12,
                      fontweight: wt400),
                ],
              ),
              Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
              Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Radio(
                      value: 'Other Reason',
                      groupValue: selectedReason,
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                  ),
                  Text_Widget(text: "Other Reason",
                      color: black0000,
                      fontSize: font12,
                      fontweight: wt400),
                ],
              ),
              Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
            ],
          ),
        ],
      ),
    );
  }}