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
  final TextEditingController? controller;
  const CalendarTextfield_Widget({
    super.key,
    this.label,
    this.iconColor,
     this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
        builder: (context23, provider, child) {
          return TextFormField(
            onTap: () {
              provider.followupPickDate(context, DateTime.now());
            },
            keyboardType: const TextInputType.numberWithOptions(),
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: font14,
                color: black0000,
              ),
            ),
            controller: provider.enquiryCustomerFollowUpDateCt,
            readOnly: true,
            decoration: InputDecoration(
              hintText: label,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: whiteFFFF),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: whiteFFFF),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: whiteFFFF),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: whiteFFFF),
              ),
              filled: true,
              fillColor: whiteFFFF,
              contentPadding: const EdgeInsets.only(left: 12),
              suffixIcon: Icon(
                Icons.calendar_month_outlined,
                color: iconColor ?? blue3F9D,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select followup date';
              }
              return null;
            },
          );
        }
    );
  }
}

// Method to show the date picker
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



class CalendarDateTextFieldWidget extends StatelessWidget {
  final String? label;
  final Color? iconColor;
  final TextEditingController? controller;
  final VoidCallback onPressed;
  const CalendarDateTextFieldWidget({
    super.key,
    this.label,
    this.iconColor,
     this.controller,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(14.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          onTap: onPressed,
          keyboardType: const TextInputType.numberWithOptions(),
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: font14,
              color: black0000,
            ),
          ),
          controller:controller,
          readOnly: true,
          decoration: InputDecoration(
            constraints: const BoxConstraints(
              minHeight: 30,
              maxHeight: 43,
            ),
            fillColor: whiteFFFF,
            filled: true,
            hintText: label,
            hintStyle: const TextStyle(
              fontSize: 12,fontFamily: "Poppins",
            ),
            focusedBorder:  const OutlineInputBorder(
              borderSide: BorderSide(color: whiteFFFF),
              borderRadius: BorderRadius.all(Radius.circular(14.0)),
            ),
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: whiteFFFF),
              borderRadius: BorderRadius.all(Radius.circular(14.0)),
            ),
            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: whiteFFFF),
              borderRadius: BorderRadius.all(Radius.circular(14.0)),
            ),
            disabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: whiteFFFF),
              borderRadius: BorderRadius.all(Radius.circular(14.0)),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                Icons.calendar_month_outlined,
                color: iconColor ?? blue3F9D,
              ),
              onPressed: onPressed,
            ),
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
