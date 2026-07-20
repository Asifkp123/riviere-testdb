import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Widgets/showDialogs/MarkVacation_showDialog.dart';
import 'loadMoreForPendingTask.dart';



class PendingTaskOnvacations extends StatefulWidget {
  PendingTaskOnvacations({super.key});

  @override
  State<PendingTaskOnvacations> createState() => _PendingTaskOnvacationsState();
}

class _PendingTaskOnvacationsState extends State<PendingTaskOnvacations> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT= ScrollController();



  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("MARK VACATION",context);
    });
  }

  @override
  Widget build(BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;

    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Expanded(
        child: Column(
            children: [
              sizedBoxHT8,
              Consumer<PendingTasksProvider>(
                  builder: (context,val,child) {
                    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: height/16.5,
                          width: width/3.8,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(8)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Row(mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text_Widget(text: "Customer On Vacation", fontSize: width/138,fontweight: FontWeight.w500,),
                                sizedBoxWT30,
                                Text_Widget(text: val.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        InkWell(
                          onTap: () {
                            val.exportActivityReportToExcel("MARK VACATION",context);
                          },
                          child: Container(
                            height: height/16.5,
                            width: width/7.5,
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
                                Image.asset("assets/web/images/excel icon.png",scale:4.5,),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: "Download",
                                  fontSize: width/108,
                                  fontweight: wt500,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }
              ),
              sizedBoxHT8,
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  height: height / 1.2,
                  // width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: Consumer<PendingTasksProvider>(
                            builder: (context, val, child) {
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          color: tableblue,
                                          borderRadius: BorderRadius.circular(8)
                                      ),
                                      height: 54,
                                      // width: width,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: width / 19,
                                            child: Text(
                                              "SL.No",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          // SizedBox(
                                          //   width: width / 9,
                                          //   child: Center(
                                          //     child: Text(
                                          //       "Customer ID",
                                          //       style: GoogleFonts.poppins(
                                          //         color: primary,
                                          //         fontWeight: FontWeight.w500,
                                          //         fontSize: width / 100,
                                          //       ),
                                          //     ),
                                          //   ),
                                          // ),
                                          SizedBox(
                                            width: width / 10,
                                            child: Text(
                                              "Region",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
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
                                                fontSize: width/ 120,
                                              ),
                                            ),),
                                          SizedBox(
                                            width: width / 9,
                                            child:  Text(
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                                "Agent Name"),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width/ 120,
                                                ),
                                                "Customer Type"),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                              "Customer Name",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width/ 9,
                                            child: Text(
                                              "Customer ID",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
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
                                                fontSize: width/ 120,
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
                                                fontSize: width/ 120,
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
                                                fontSize: width/ 120,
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
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 9,
                                            child: Text(
                                              "Vacation Start Date",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 9,
                                            child: Text(
                                              "Vacation End Date",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 9,
                                            child: Text(
                                              "Next Delivery Date",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 9,
                                            child: Text(
                                              "Assigned To",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 9,
                                            child: Text(
                                              "Message",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 10,
                                            child: Text(
                                              "Edit",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize:  width/ 120,
                                              ),
                                            ),
                                          ),
                                          Scrollbar(
                                            controller: verticalScrollCT,
                                            scrollbarOrientation:
                                            ScrollbarOrientation.right,
                                            thumbVisibility: true,
                                            thickness: 8,
                                            child: SingleChildScrollView(
                                              controller: verticalScrollCT,
                                              physics:
                                              const BouncingScrollPhysics(),
                                              padding:
                                              const EdgeInsets.only(left: 8),
                                              scrollDirection: Axis.vertical,
                                              child: child,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Flexible(
                                      fit: FlexFit.tight,
                                      child: SingleChildScrollView(
                                          scrollDirection: Axis.vertical,
                                          child: Consumer2<PendingTasksProvider,CustomerCareWebMainProvider>
                                            (builder: (context, tValue,pValue, _) {


                                            if (tValue.isLoadingFetchpendingTask) {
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
                                            else if (tValue.pendingTaskList.isEmpty) {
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
                                                  9: FixedColumnWidth(width/9.5),
                                                  10:FixedColumnWidth(width/9),
                                                  11:FixedColumnWidth(width/9),
                                                  12:FixedColumnWidth(width/9),
                                                  13:FixedColumnWidth(width/9),
                                                  14:FixedColumnWidth(width/9),
                                                  15:FixedColumnWidth(width/9),
                                                  16:FixedColumnWidth(width/10),
                                                },
                                                children:List.generate(tValue.pendingTaskList.length, (index) {
                                                  var activity=tValue.pendingTaskList[index];
                                                  Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                  return TableRow(
                                                    decoration: BoxDecoration(
                                                      color: colorRow,
                                                    ),
                                                    children: [

                                                      tableCellText((activity.sl).toString(), width, height, customHeight: height / 20),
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
                                                      tableCellText(activity.vacationFromDate, width, height),
                                                      tableCellText(activity.vacationToDate, width, height),
                                                      tableCellText(activity.customerNextDeliveryDate, width, height),
                                                      tableCellText(activity.assignedTo, width, height),
                                                      tableCellText(activity.customerMessage, width, height),

                                                      TableCell(
                                                        child: InkWell(
                                                          onTap: () {
                                                            pValue.setVacationDates(fromDate:  activity.vacationFromDate,
                                                              toDate: activity.vacationToDate,
                                                              nextDeliveryDate: activity.customerNextDeliveryDate,
                                                              customerMessage: activity.customerMessage,
                                                            );
                                                            pValue.initialiseMarkVacation(
                                                              context: context,
                                                              customerId: activity.customerId,
                                                              isEdit: true,
                                                              docId: activity.id, // Assuming docId is available in activity
                                                              vacationFromDate: activity.vacationFromDate,
                                                              vacationToDate: activity.vacationToDate,
                                                              customerNextDeliveryDate: activity.customerNextDeliveryDate,
                                                              customerMessage: activity.customerMessage,
                                                            );
                                                          },
                                                          child: Container(
                                                            alignment: Alignment.centerLeft,
                                                            height: height / 15,
                                                            child: Container(
                                                              width: width / 18,
                                                              height: height / 26,
                                                              decoration: BoxDecoration(
                                                                color: Colors.blueAccent,
                                                                borderRadius: BorderRadius.circular(8),
                                                              ),
                                                              child: Center(
                                                                child: Text_Widget(
                                                                  text: "Edit",
                                                                  fontSize: width / 135,
                                                                  color: Colors.white,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),                                              ],
                                                  );
                                                }),

                                              );
                                            }



                                          })),
                                    ),
                                  ],
                                ),
                              );
                            }
                        ),
                      ),
                      PaginationForPendingTaskWidget(callType: "MARK VACATION")

                    ],
                  ),
                ),
              ),
            ],
          // ),
        ),
      ),
    );
  }

  Widget tableCellText(String text, double width, double height, {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15, // Default height if not provided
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
}
