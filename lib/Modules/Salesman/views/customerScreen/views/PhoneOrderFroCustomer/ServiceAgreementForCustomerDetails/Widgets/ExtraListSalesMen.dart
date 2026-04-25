import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';


Widget extraListSalesMen() {
  return Column(
    children: [
      Container(
        padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteFFFF,
        ),
        child: CalendarTextfield_New(),
      ),
      sizedBoxHT15,

      ListView.builder(
        itemCount: 1,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(16.0),
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Five Gallon Bottle',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF2C3F9D),
                          ),
                        ),
                        sizedBoxHT13,
                        Text(
                          'Deposit',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        sizedBoxHT15,
                        Row(
                          children: [
                            Image.asset("assets/userNewAss.png", scale: 4),
                            SizedBox(width: 8),
                            Column(
                              children: [
                                Text(
                                  'Rahman Ali',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Color(0xff545454),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '20 AED / Bottle',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF2C3F9D),
                          ),
                        ),
                        sizedBoxHT13,
                        Row(
                          children: [
                            Row(
                              children: [
                                Text(
                                  '1',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: wt500,
                                    color: Colors.black,
                                  ),
                                ),
                                sizedBoxWT10,
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Container(
                                    height: 19,
                                    width: 0.34,
                                    color: Colors.black,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '20 AED',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: wt500,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        Padding(
                          padding: const EdgeInsets.only(left: 14),
                          child: Text(
                            '08/06/2024',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Color(0xff545454),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxHT15,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 78),
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.black, width: 0.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/export.png",
                        scale: 3,
                      ),
                      SizedBox(
                        width: 7,
                      ),
                      Text_Widget(
                        text: "Agrement PDF",
                        fontSize: 13,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),

      sizedBoxHT15,

      // Facility ListView.builder
      ListView.builder(
        itemCount: 1,  // Change this if you want to add more items
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(16.0),
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Five Gallon Bottle',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF2C3F9D),
                          ),
                        ),
                        sizedBoxHT13,
                        Text(
                          'Facility ',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        sizedBoxHT15,
                        Row(
                          children: [
                            Image.asset("assets/userNewAss.png", scale: 4),
                            SizedBox(width: 8),
                            Column(
                              children: [
                                Text(
                                  'Ali Rahman',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Color(0xff545454),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '50 AED / Bottle',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF2C3F9D),
                          ),
                        ),
                        sizedBoxHT13,
                        Row(
                          children: [
                            Text(
                              '1',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: wt500,
                                color: Colors.black,
                              ),
                            ),
                            sizedBoxWT10,
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Container(
                                height: 19,
                                width: 0.34,
                                color: Colors.black,
                              ),
                            ),
                            sizedBoxWT10,
                            Text(
                              '0 AED',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: wt500,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        Padding(
                          padding: const EdgeInsets.only(left: 14),
                          child: Text(
                            '20/06/2024',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Color(0xff545454),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxHT15,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 78),
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.black, width: 0.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/export.png",
                        scale: 3,
                      ),
                      SizedBox(
                        width: 7,
                      ),
                      Text_Widget(
                        text: "Agrement PDF",
                        fontSize: 13,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}



class CalendarTextfield_New extends StatefulWidget {
  final String? label;
  final Color? iconColor;

  const CalendarTextfield_New({
    super.key,
    this.label,
    this.iconColor,
  });

  @override
  _CalendarTextfield_NewState createState() => _CalendarTextfield_NewState();
}

class _CalendarTextfield_NewState extends State<CalendarTextfield_New> {
  final TextEditingController newDateController = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );

  void onTapFunction(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2015),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        // When the user picks a date, update the controller with the selected date
        newDateController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTapFunction(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Date Value
            Expanded(
              child: Text(
                newDateController.text.isEmpty
                    ? widget.label ?? "Select Date"
                    : newDateController.text,
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            // Calendar Icon
            Icon(
              Icons.calendar_month_outlined,
              color: widget.iconColor ?? Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
