import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../Constants/myColors.dart';

class CalenderBox_Widget extends StatelessWidget {
  final Color? iconColor;
  const CalenderBox_Widget({super.key,
  this.iconColor});

  @override
  Widget build(BuildContext context) {

    TextEditingController datePickerController = TextEditingController();

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime.now(),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
      );

      if (pickedDate != null) {
        datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      }
    }

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      height:height/18.7,
      width: width/7.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color:whiteFFFF,
      ),
      child:
      IconButton(
        color:black0000 ,
        icon: Icon(Icons.calendar_month_outlined,
        color: iconColor,),
        onPressed: () {
          onTapFunction(context);
        },
      ),
    );
  }
}
