import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../Constants/fontSize.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveProvider.dart';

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
    return Center(
      child: TextField(
        onTap: () {
          onTapFunction(context);
        },
        keyboardType: const TextInputType.numberWithOptions(),
        style: GoogleFonts.poppins(
          textStyle: TextStyle(
            fontSize: font14,
            color: black0000,
          ),
        ),
        controller: datePickerController,
        readOnly: true,
        decoration: InputDecoration(
          hintText: label,
          // label:Text(label!,
          //     style: GoogleFonts.poppins(
          //       textStyle:  TextStyle(
          // fontSize: font14,
          //   color:grey5454,
          // ),), ),
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          suffixIcon: IconButton(
            icon: Icon(
              Icons.calendar_month_outlined,
              color: iconColor ?? blue3F9D,
            ),
            onPressed: () {
              onTapFunction(context);
              // pickEnquiryDate(context);
            },
          ),
        ),
      ),
    );
  }
}

TextEditingController datePickerController =
    TextEditingController(); // Method to show the date picker
// Future<void> pickEnquiryDate(BuildContext context) async {
//   final DateTime? pickedDate = await showDatePicker(
//     context: context,
//     initialDate: datePickerController.text.isNotEmpty
//         ? DateFormat('dd-MM-yyyy').parse(datePickerController.text)
//         : DateTime.now(),
//     firstDate: DateTime(2000),
//     lastDate: DateTime(2101),
//   );
//
//   if (pickedDate != null) {
//     // Update the text controller with the selected date
//     datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
//   }
// }

void onTapFunction(BuildContext context) async {
  SalesExecutiveProvider salesExecutiveAddEnquiryScreenProvider =Provider.of<SalesExecutiveProvider>(context, listen: false);
  DateTime? pickedDate = await showDatePicker(
    context: context,
    lastDate: DateTime(2200),
    firstDate: DateTime.now(),
    initialDate: DateTime.now(),
  );

  if (pickedDate != null) {
    salesExecutiveAddEnquiryScreenProvider.enquiryFollowUpDate=pickedDate;
    datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
  }
}

class CalendarTextfield_WidgetToDate extends StatelessWidget {
  final String? label;
  final Color? iconColor;
  const CalendarTextfield_WidgetToDate({
    super.key,
    this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextField(
        onTap: () {
          onTapFunctionForToDate(context);
        },
        keyboardType: const TextInputType.numberWithOptions(),
        style: GoogleFonts.poppins(
          textStyle: TextStyle(
            fontSize: font14,
            color: black0000,
          ),
        ),
        controller: todatePickerController,
        readOnly: true,
        decoration: InputDecoration(
          hintText: label,
          // label:Text(label!,
          //     style: GoogleFonts.poppins(
          //       textStyle:  TextStyle(
          // fontSize: font14,
          //   color:grey5454,
          // ),), ),
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          suffixIcon: IconButton(
            icon: Icon(
              Icons.calendar_month_outlined,
              color: iconColor ?? blue3F9D,
            ),
            onPressed: () {},
          ),
        ),
      ),
    );
  }
}

TextEditingController todatePickerController = TextEditingController();

void onTapFunctionForToDate(BuildContext context) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    lastDate: DateTime.now(),
    firstDate: DateTime(2015),
    initialDate: DateTime.now(),
  );

  if (pickedDate != null) {
    todatePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
  }
}
