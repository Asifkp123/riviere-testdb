import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';
import '../Constants/myColors.dart';

class customerUnavailable_Widget extends StatefulWidget {
  const customerUnavailable_Widget({super.key});

  @override
  State<customerUnavailable_Widget> createState() => _customerUnavailable_WidgetState();
}

class _customerUnavailable_WidgetState extends State<customerUnavailable_Widget> {

  String? selectedReason;
  @override
  Widget build(BuildContext context) {


    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Padding(
      padding: const EdgeInsets.only(left: 16,right: 16),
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
                        value: 'Call Is Not Answered',
                        groupValue: selectedReason,
                      onChanged: (value) {
                        setState(() { });
                      },
                    ),
                  ),
                  Text_Widget(text: "Call Is Not Answered", color: black0000,fontSize: font12,fontweight: wt400),
                ],
              ),
              Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
              Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Radio(
                      value: 'Door Closed',
                      groupValue: selectedReason,
                      onChanged: (value) {
                        setState(() { });
                      },
                    ),
                  ),
                  Text_Widget(text: "Door Closed", color: black0000,fontSize: font12,fontweight: wt400),
                ],
              ),
              Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
              Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Radio(
                      value: 'Gated Community / Building With No Access',
                      groupValue: selectedReason,
                      onChanged: (value) {
                        setState(() { });
                      },
                    ),
                  ),
                  Text_Widget(text: "Gated Community / Building With No Access", color: black0000,fontSize: font12,fontweight: wt400),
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
                        setState(() { });
                      },
                    ),
                  ),
                  Text_Widget(text: "Other Reason", color: black0000,fontSize: font12,fontweight: wt400),
                ],
              ),
              Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
            ],
          ),
        ],
      ),
    );
  }
}
