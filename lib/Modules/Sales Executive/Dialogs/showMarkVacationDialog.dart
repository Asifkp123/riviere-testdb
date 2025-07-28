import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/TextFormField_Widget.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/calendarTextfield_Widget.dart';
import '../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Driver/Widgets/calenderForMarckVacationToDate.dart';
import '../../Driver/Widgets/calenderForMarkVacation FromDate.dart';

void showMarkVacationDialog(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 15),
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        title: Center(
            child: Text_Widget(
          text: 'Mark Vacation',
          fontSize: font14,
          fontweight: wt600,
        )),
        content: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ///from date
              Align(
                alignment: Alignment.centerLeft,
                child: Text_Widget(
                  text: 'From Date',
                  fontSize: font12,
                  color: grey9B9B,
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              Container(
                  padding: const EdgeInsets.only(left: 12, top: 2),
                  height: height / 18.7,
                  width: width / 1.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: const CalendarTextfield_MarckVacationFromeDate()
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text_Widget(
                  text: 'To Date',
                  fontSize: font12,
                  color: grey9B9B,
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              ///to date
              Container(
                  padding: const EdgeInsets.only(left: 12, top: 2),
                  height: height / 18.7,
                  width: width / 1.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: const CalendarTextfield_MarckVacationToDate()),
              sizedBoxHT20,
              Container(
                height: height / 18.7,
                width: width / 1.1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: TextFormField(
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    hintText: 'Remarks',
                    hintStyle: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font12,
                            fontWeight: wt400)),
                    labelStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: font14,
                        color: black0000,
                      ),
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
                ),
              ),
              sizedBoxHT20,
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font14,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      width: width / 3,
                    ),
                  ),
                  sizedBoxWT5,
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: 'Submit',
                      fontSize: font14,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      width: width / 3,
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}
