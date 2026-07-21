import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/widgets/count_card.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';

class ActivitiesOtherTabScreenForCare extends StatelessWidget {
  ActivitiesOtherTabScreenForCare({super.key});
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  final ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {


          return Column(
            children: [
              sizedBoxHT8,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, val, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Container(
                      //   height: height / 12.5,
                      //   width: width /1.2,
                      //   decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(5),
                      //     child: Column(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: [
                      //         Text_Widget(text: "Total", fontSize: width / 138, fontweight: FontWeight.w500),
                      //         sizedBoxHT5,
                      //         Text_Widget(text: val.activityDocCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      CountCard(
                        title: "Total",
                        value: val.activityDocCount.toString(),
                      ),
                      InkWell(
                        onTap: () {
                          val.exportActivityReportToExcel("OTHERCALL");
                        },
                        child: Container(
                          height: height / 16.5,
                          width: width / 7.5,
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 6,
                                spreadRadius: -0.25,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset("assets/web/images/excel icon.png", scale: 4.5),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Download",
                                fontSize: width / 118,
                                fontweight: wt500,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              sizedBoxHT8,
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  height: height / 1.2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: Consumer<CustomerCareWebMainProvider>(
                          builder: (context, val, child) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: tableblue,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    height: 54,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: width / 19,
                                          child: Text(
                                            "  SL.No",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text(
                                            "Region",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Text(
                                            "Route",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Agent Name",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 7,
                                          child: Text(
                                            "Customer Type",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 7,
                                          child: Text(
                                            "Customer Name",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Customer ID",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Mobile Number",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9.5,
                                          child: Text(
                                            "Service Day",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9.5,
                                          child: Text(
                                            "Date",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                            "Time",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 7,
                                          child: Text(
                                            "Customer Message",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 7,
                                          child: Text(
                                            "Remark",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, tValue, _) {
                                          if (tValue.isLoadingFetchActivity) {
                                            return Container(
                                              height: height / 2,
                                              width: width,
                                              alignment: Alignment.center,
                                              child: const Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Center(
                                                    child: CircularProgressIndicator(color: Colors.blue,),
                                                  ),
                                                ],
                                              ),
                                            );
                                          }
                                          else if (tValue.activityList.isEmpty) {
                                            return Container(
                                              height: height / 2,
                                              width: width,
                                              alignment: Alignment.center,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    "No records found",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black54,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: width / 80,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          } else {
                                            return Table(
                                              columnWidths: {
                                                0: FixedColumnWidth(width / 19),
                                                1: FixedColumnWidth(width / 10),
                                                2: FixedColumnWidth(width / 10),
                                                3: FixedColumnWidth(width / 9),
                                                4: FixedColumnWidth(width / 7),
                                                5: FixedColumnWidth(width / 7),
                                                6: FixedColumnWidth(width / 9),
                                                7: FixedColumnWidth(width / 9),
                                                8: FixedColumnWidth(width / 9.5),
                                                9: FixedColumnWidth(width / 9.5),
                                                10: FixedColumnWidth(width / 9),
                                                11: FixedColumnWidth(width / 7),
                                                12: FixedColumnWidth(width / 7),
                                              },
                                              children: List.generate(tValue.activityList.length, (index) {
                                                var activity = tValue.activityList[index];
                                                Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                return TableRow(
                                                  decoration: BoxDecoration(
                                                    color: colorRow,
                                                  ),
                                                  children: [
                                                    tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),
                                                    tableCellText(activity.customerRegion, width, height),
                                                    tableCellText(activity.customerRoute, width, height),
                                                    tableCellText(activity.agentName, width, height),
                                                    tableCellText(activity.customerCategory, width, height),
                                                    tableCellText(activity.customerName, width, height),
                                                    tableCellText(activity.customerId, width, height),
                                                    tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                    tableCellText(activity.deliveryDay.join(', '), width, height),
                                                    tableCellText(activity.date, width, height),
                                                    tableCellText(activity.time, width, height),
                                                    tableCellText(activity.customerMessage, width, height),
                                                    tableCellText(activity.remarks, width, height),
                                                  ],
                                                );
                                              }),
                                            );
                                          }

                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: PaginationWidget(callType: "OTHERCALL"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget tableCellText(String text, double width, double height, {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15,
        padding: const EdgeInsets.only(left: 8),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: width / 135,
          ),
        ),
      ),
    );
  }

  String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "Select Date";
  }
}
