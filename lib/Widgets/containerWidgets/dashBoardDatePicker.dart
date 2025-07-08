import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

import '../../Constants/myColors.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';

class DashBoardContainerDatePicker extends StatelessWidget {
  String userId;
   DashBoardContainerDatePicker({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Consumer2<SalesExecutiveHomeScreenProvider,SalesExecutiveProvider>(
              builder: (context58,salesEXHomePro,salesExPro,child) {
                return InkWell(
                  onTap: () {
                    salesEXHomePro.updateDateController("Current Month");
                    salesEXHomePro.toggleDashBoardContainerVisibility(false);
                    DateTime now = DateTime.now();
                    DateTime firstDate = DateTime(now.year, now.month, 1);
                    DateTime lastDayOfMonth = (now.month < 12)
                        ? DateTime(now.year, now.month + 1, 0)
                        : DateTime(now.year + 1, 1, 0);
                    DateTime endDate = DateTime(
                        lastDayOfMonth.year,
                        lastDayOfMonth.month,
                        lastDayOfMonth.day,
                        23,
                        59,
                        59);
                    salesExPro.fetchSalesReportForSalesExecutive(userId,firstDate,endDate);

                  },
                  child: Container(
                    width: width,
                    padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 12),
                     child: Text(
                      'Current Month',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                );
              }
            ),
            const Divider(
              color: Colors.grey,
              thickness: 0.2,
              indent: 0,
              endIndent: 0,
            ),
            Consumer2<SalesExecutiveHomeScreenProvider,SalesExecutiveProvider>(
                builder: (context58,salesEXHomePro,salesExPro,child) {
                return InkWell(
                  onTap: () {
                    DateTime now = DateTime.now();
                    int prevMonth = now.month - 1;
                    int year = now.year;
                    if (prevMonth == 0) {
                      prevMonth = 12;
                      year--;
                    }
                    DateTime firstDate = DateTime(year, prevMonth, 1);
                    DateTime lastDayOfMonth = DateTime(year, now.month, 0);
                    DateTime endDate = DateTime(
                        lastDayOfMonth.year,
                        lastDayOfMonth.month,
                        lastDayOfMonth.day,
                        23,
                        59,
                        59);
                    salesEXHomePro.updateDateController("Last Month");
                    salesEXHomePro.toggleDashBoardContainerVisibility(false);
                    salesExPro.fetchSalesReportForSalesExecutive(userId,firstDate,endDate);


                  },
                  child: Container(
                    width: width,
                    padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 12),
                    child: Text(
                      'Last Month',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                );
              }
            ),

            const Divider(
              color: Colors.grey,
              thickness: 0.2,
              indent: 0,
              endIndent: 0,
            ),
            Consumer2<SalesExecutiveHomeScreenProvider,SalesExecutiveProvider>(
                builder: (context58,salesEXHomePro,salesExPro,child) {
                return InkWell(
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: ColorScheme.light(primary: blue3F9D)
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (pickedDate != null) {
                      salesEXHomePro.updateDate(pickedDate);
                      salesEXHomePro.datePickerDashBoardController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
                      DateTime firstDate = DateTime(pickedDate.year, pickedDate.month, pickedDate.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      salesExPro.fetchSalesReportForSalesExecutive(userId,firstDate,endDate);


                    }
                    salesEXHomePro.toggleDashBoardContainerVisibility(false);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 12),
                    width: width,
                    child: Text(
                      'Select Date',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                );
              }
            ),
          ],
        ),
      ),
    );
  }
}
