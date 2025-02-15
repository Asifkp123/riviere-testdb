import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../Constants/fontSize.dart';

class CalendarTextfield_Widget extends StatelessWidget {
  final String? label;
  final Color? iconColor;
  const CalendarTextfield_Widget({
    super.key,
    this.label,
    this.iconColor,
  });


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: InkWell(
        onTap: () {
          onTapFunction(context);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
                  onTap: () {
                    onTapFunction(context);
                  },
                  readOnly: true,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: font14,
                      color: black0000,
                    ),
                  ),
                  controller: datePickerController,
                  //readOnly: true,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.only(bottom: 8),
                    hintText: label,
                    // label: Text(
                    //   label!,
                    //   style: GoogleFonts.poppins(
                    //     textStyle: TextStyle(
                    //       fontSize: font14,
                    //       color: grey5454,
                    //     ),
                    //   ),
                    // ),
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    suffixIcon: Icon(
                      Icons.calendar_month_outlined,
                      color: iconColor ?? blue3F9D,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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


///for to date
class CalendarTodateTextfield_Widget extends StatelessWidget {
  final String? label;
  final Color? iconColor;
  const CalendarTodateTextfield_Widget({
    super.key,
    this.label,
    this.iconColor,
  });


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: InkWell(
        onTap: () {
          onTapToFunction(context);
        },
        child: TextField(
          onTap: () {
            onTapToFunction(context);
          },
          readOnly: true,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: font14,
              color: black0000,
            ),
          ),
          controller: toDatePickerController,
          //readOnly: true,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(bottom: 8),
            hintText: label,
            // label: Text(
            //   label!,
            //   style: GoogleFonts.poppins(
            //     textStyle: TextStyle(
            //       fontSize: font14,
            //       color: grey5454,
            //     ),
            //   ),
            // ),
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            suffixIcon: Icon(
              Icons.calendar_month_outlined,
              color: iconColor ?? blue3F9D,
            ),
          ),
        ),
      ),
    );
  }
}

TextEditingController toDatePickerController = TextEditingController();

void onTapToFunction(BuildContext context) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    lastDate: DateTime.now(),
    firstDate: DateTime(2015),
    initialDate: DateTime.now(),
  );

  if (pickedDate != null) {
    toDatePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
  }
}
