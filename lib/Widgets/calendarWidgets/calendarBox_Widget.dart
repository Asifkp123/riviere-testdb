import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../Constants/myColors.dart';

class CalenderBox_Widget extends StatelessWidget {
  final Color? iconColor;
  const CalenderBox_Widget({super.key, this.iconColor});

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

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      height: height / 18.7,
      width: width / 7.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: IconButton(
        color: black0000,
        icon: Icon(
          Icons.calendar_month_outlined,
          color: iconColor,
        ),
        onPressed: () {
          onTapFunction(context);
        },
      ),
    );
  }
}

class CalenderBoxWithDate_Widget extends StatelessWidget {
  final Color? iconColor;
  const CalenderBoxWithDate_Widget({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    TextEditingController datePickerController = TextEditingController(
        text: DateFormat('dd-MM-yyyy').format(DateTime.now()));
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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

    return Container(
      height: height / 18.7,
      width: width / 3.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: datePickerController,
              readOnly: true,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: 'Poppins',
                package: 'google_fonts',
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.only(left: 8),
              ),
            ),
          ),
          InkWell(
              onTap: () => onTapFunction(context),
              child: Icon(Icons.calendar_month_outlined, color: iconColor)),
          sizedBoxWT3
        ],
      ),
    );
  }
}
