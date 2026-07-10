import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/activityModel.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Constants/my_functions.dart';
import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: const Appbar_Widget(title: "Activity", fontSize: 16, fontWeight: FontWeight.w500),
      backgroundColor: whiteF4F4,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              sizedBoxHT8,
              Consumer<CustomerDetailsProvider>(
                builder: (context25, customerPro, child) {
                  return customerPro.customerActivityList.isNotEmpty
                      ? ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    itemCount: customerPro.customerActivityList.length,
                    separatorBuilder: (context58, index) => const SizedBox(height: 10),
                    itemBuilder: (context78, index) {
                      var item = customerPro.customerActivityList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Activity Type Title
                            Text(
                              getActivityType(item.callType),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: wt500,
                                color: black0000,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                              ),
                            ),

                            // Phone Order Details
                            item.callType == "PHONEORDER"
                                ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(
                                  "Phone Order",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: wt500,
                                    color: black0000,
                                    fontFamily: GoogleFonts.poppins().fontFamily,
                                  ),
                                ),
                              ],
                            )
                                : const SizedBox.shrink(),

                            // Ticket Details
                            item.callType == "TICKET"
                                ? Text(
                              item.mainIssue,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: wt500,
                                color: black0000,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                              ),
                            )
                                : const SizedBox.shrink(),

                            // Shift Location Details
                            item.callType == "SHIFT_LOCATION"
                                ? Text(
                              "Shift location to: ${item.shiftedLocation.isNotEmpty ? item.shiftedLocation : 'Unknown location'}",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: wt500,
                                color: black0000,
                              ),
                            )
                                : const SizedBox.shrink(),

                            // Vacation Details
                            item.callType == "MARK VACATION"
                                ? Text(
                              '${item.vacationFromDate}-${item.vacationToDate}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: wt500,
                                color: black0000,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                              ),
                            )
                                : const SizedBox.shrink(),

                            const SizedBox(height: 2),

                            // Date/Time
                            Align(
                              alignment: FractionalOffset.centerRight,
                              child: Text_Widget(
                                text: outputDateTimeFormat.format(item.createdDateTime),
                                fontSize: 11,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  )
                      : Container(
                    height: height / 2,
                    alignment: Alignment.center,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text_Widget(
                          text: "No Activities Found!",
                          fontSize: 13,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT5,
                        sizedBoxHT15,
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String getActivityType(String activity) {
  switch (activity) {
    case 'MARK VACATION':
      return 'Vacation';
    case 'SHIFT_LOCATION':
      return 'Shift Location';
    case 'TICKET':
      return "Register Complaint";
    case 'PHONEORDER':
      return 'Phone Order';
      case 'OTHERCALL':
      return 'Other';
    default:
      return '';
  }
}
