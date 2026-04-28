import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/fontSize.dart';


class CalendarTextfield_WidgetToDateNew extends StatelessWidget {
  final String? label;
  final Color? iconColor;
  const CalendarTextfield_WidgetToDateNew({
    super.key,
    this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<DriverProvider>(
      builder: (context,value,child) {
        return Center(
          child: TextField(
            onTap: () {
              onTapFunctionForToDate(context,value.todatePickerControllerNew);
            },
            keyboardType: const TextInputType.numberWithOptions(),
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: font14,
                color: black0000,
              ),
            ),
            controller: value.todatePickerControllerNew,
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
    );
  }
}

void onTapFunctionForToDate(BuildContext context, TextEditingController controller) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    lastDate: DateTime.now(),
    firstDate: DateTime(2015),
    initialDate: DateTime.now(),
  );

  if (pickedDate != null) {
    controller.text = DateFormat('dd-MM-yyyy').format(pickedDate);
  }
}
Widget buildDatePicker(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  final height = MediaQuery.of(context).size.height;

  return Container(
    padding: const EdgeInsets.only(left: 12, top: 2),
    height: height / 18.7,
    width: width / 1.1,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14),
      color: whiteFFFF,
    ),
    child: const CalendarTextfield_WidgetToDateNew(
      iconColor: black0000,
    ),
  );
}
