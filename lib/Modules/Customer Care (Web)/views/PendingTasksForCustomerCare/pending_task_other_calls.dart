import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import 'loadMoreForPendingTask.dart';



class PendingTaskOtherCalls extends StatefulWidget {
  PendingTaskOtherCalls({super.key});

  @override
  State<PendingTaskOtherCalls> createState() => _PendingTaskOtherCallsState();
}

class _PendingTaskOtherCallsState extends State<PendingTaskOtherCalls> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT= ScrollController();


  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("OTHERCALL",context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingOtherCallCount();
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
                                Text_Widget(text: "Total", fontSize: width/138,fontweight: FontWeight.w500,),
                                sizedBoxWT30,
                                Text_Widget(text: val.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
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
                                Text_Widget(text: "Attending", fontSize: width/138,fontweight: FontWeight.w500,),
                                sizedBoxWT30,
                                Text_Widget(text: val.otherCall_AttentingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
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
                                Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
                                sizedBoxWT30,
                                Text_Widget(text: val.otherCall_PendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        InkWell(
                          onTap: () {
                            val.exportActivityReportToExcel("OTHERCALL",context);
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
                                            width: width / 7,
                                            child: Text(
                                              "Customer Message",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                              "Remarks",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                              "Follow Up By",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
                                              ),
                                            ),
                                          ),


                                          SizedBox(
                                            width: width / 7,
                                            child: Text(
                                              "Status",
                                              style: GoogleFonts.poppins(
                                                color:Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width/ 120,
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
                                          child: Consumer<PendingTasksProvider>(builder: (context, tval, _) {


                                            if (tval.isLoadingFetchpendingTask) {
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
                                            else if (tval.pendingTaskList.isEmpty) {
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
                                                  9:FixedColumnWidth(width/9.5),
                                                  10:FixedColumnWidth(width/9),
                                                  11:FixedColumnWidth(width/6),
                                                  12:FixedColumnWidth(width/14),
                                                  13:FixedColumnWidth(width/7),
                                                  14:FixedColumnWidth(width/6),
                                                  15:FixedColumnWidth(width/7),
                                                },
                                                children:List.generate(tval.pendingTaskList.length, (index) {
                                                  var activity=tval.pendingTaskList[index];
                                                  Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                  final currentStatus = activity.calledStatus ?? "Pending";
                                                  final List<String> statusOptions = ["Pending", "Attending"];
                                                  final validValue = statusOptions.contains(currentStatus) ? currentStatus : "Pending";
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
                                                      tableCellText(activity.customerMessage, width, height),
                                                      tableCellText(activity.complaintBrief.isNotEmpty?activity.complaintBrief:'', width, height),
                                                      tableCellText(activity.attentingBy, width, height),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.center,
                                                      height: height / 15,
                                                      padding: EdgeInsets.symmetric(horizontal: basePadding),
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          color: validValue == "Pending" ? webBC8 : webFC7,
                                                          borderRadius: BorderRadius.circular(12),
                                                        ),
                                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                                        child: DropdownButtonHideUnderline(
                                                          child: DropdownButton2<String>(
                                                            value: validValue,
                                                            iconStyleData: const IconStyleData(
                                                              icon: Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                                                              iconEnabledColor: Colors.black,
                                                            ),
                                                            dropdownStyleData: DropdownStyleData(
                                                              decoration: BoxDecoration(
                                                                color: Colors.white,
                                                                borderRadius: BorderRadius.circular(8),
                                                              ),
                                                            ),
                                                            style: GoogleFonts.poppins(
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width / 135,
                                                              color: Colors.black,
                                                            ),
                                                            items: statusOptions.map((String value) {
                                                              return DropdownMenuItem<String>(
                                                                value: value,
                                                                child: Text(value),
                                                              );
                                                            }).toList(),
                                                            onChanged: (newValue) async {
                                                              if (newValue != null && newValue != currentStatus) {
                                                                await tval.changeCallingStatusForOtherCall(newValue, activity.id,context);
                                                                ScaffoldMessenger.of(context).showSnackBar(
                                                                  SnackBar(
                                                                    content: Text("Status updated to $newValue"),
                                                                    backgroundColor: Colors.green,
                                                                    behavior: SnackBarBehavior.floating,
                                                                    duration: const Duration(seconds: 2),
                                                                  ),
                                                                );
                                                              }
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  )

                                                    ],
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
                      PaginationForPendingTaskWidget(callType: "OTHERCALL")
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
