
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/myColors.dart';
import 'package:provider/provider.dart';
import '../../Providers/MainProvider.dart';


class LeftCalendarTextFieldWidget extends StatelessWidget {
  final String? label;
  final Color? iconColor;
  final bool isFromDate;

  const LeftCalendarTextFieldWidget({
    super.key,
    this.label,
    this.iconColor,
    this.isFromDate = true,
  });

  @override
  Widget build(BuildContext context) {

    final selectedDate = isFromDate
        ? context.watch<MainProvider>().fromDate
        : context.watch<MainProvider>().toDate;

    final dateController = TextEditingController(
      text: selectedDate != null
          ? DateFormat('dd-MM-yyyy').format(selectedDate)
          : '',
    );

    return Center(
      child: TextField(
        onTap: (){
          if (isFromDate) {
            context.read<MainProvider>().openFromDatePicker(context);
          } else {
            context.read<MainProvider>().openToDatePicker(context);
          }
        },
        keyboardType: TextInputType.none,
        style: GoogleFonts.poppins(
          textStyle: TextStyle(
            fontSize: font14,
            color: black1111,
          ),
        ),
        controller: dateController,
        readOnly: true,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: TextStyle(fontSize: font14,fontWeight: FontWeight.w400),
          contentPadding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          prefixIcon: IconButton(
            icon: Icon(
              Icons.calendar_month_outlined,
              color: iconColor ?? Colors.blue,
            ),
            onPressed: () {
              if (isFromDate) {
                context.read<MainProvider>().openFromDatePicker(context);
              } else {
                context.read<MainProvider>().openToDatePicker(context);
              }
            },
          ),
        ),
      ),
    );
  }
}




