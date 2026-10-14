import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import '../../Widgets/serviceRequestForCustomerCare.dart';
import 'loadMoreForPendingTask.dart';


class PendingServiceRequest extends StatefulWidget {
  PendingServiceRequest({super.key});

  @override
  State<PendingServiceRequest> createState() => _PendingServiceRequestState();
}

class _PendingServiceRequestState extends State<PendingServiceRequest> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT= ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("SERVICE_REQUEST",context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingServiceRequestCount();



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
        child: Consumer<PendingTasksProvider>(
              builder: (context,provider,child) {
                return Column(
                  children: [
                    sizedBoxHT8,
                    Consumer<PendingTasksProvider>(
                        builder: (context1,val,child) {
                          int verifiedCustomerCount = val.pendingTaskList.where((activity) => activity.customerStatus.trim().toLowerCase() == "resolved").length;
                          int pendingCount = val.pendingTaskList.length - verifiedCustomerCount;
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
                                      Text_Widget(text: "Total Service Request", fontSize: width/138,fontweight: FontWeight.w500,),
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
                                      Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      Text_Widget(text: val.serviceRequest_PendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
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
                                      Text_Widget(text:  val.serviceRequest_AttendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              InkWell(
                                onTap: () {
                                  print("Tapped SERVICE_REQUEST");
                                  val.exportActivityReportToExcel("SERVICE_REQUEST",context);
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
                            SizedBox(
                              height: height/1.65,
                              child: Consumer2<MainProvider,CustomerCareWebMainProvider>(
                                  builder: (context, val,value, child) {
                                    return SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  // Header Row
                                                  Container(
                                                    decoration: BoxDecoration(
                                                        color: tableblue,
                                                        borderRadius: BorderRadius.circular(8)
                                                    ),
                                                    // padding: EdgeInsets.only(left: 25),
                                                    height: 54,
                                                    // width: width,
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        SizedBox(
                                                          width: width / 19,
                                                          child: Text(
                                                            "  SL.No",
                                                            style: GoogleFonts.poppins(
                                                              color:Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),

                                                        SizedBox(
                                                          width: width / 8,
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
                                                          width: width / 9,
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
                                                              "Customer type"),
                                                        ),


                                                        SizedBox(
                                                          width: width / 10,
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
                                                            "Building Name",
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
                                                            "Floor Number",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 8,
                                                          child: Text(
                                                            "Room Number",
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
                                                            "Requested Date",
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
                                                            "Requested Time",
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
                                                            "Complaint Category",
                                                            style: GoogleFonts.poppins(
                                                              color:Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 8.5,
                                                          child: Text(
                                                            "Complaint",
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
                                                            "Assigned to",
                                                            style: GoogleFonts.poppins(
                                                              color:Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),    SizedBox(
                                                          width: width / 10,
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
                                                          width: width / 9,
                                                          child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "Edit",
                                                                style: GoogleFonts.poppins(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize:  width/ 120,
                                                                ),
                                                              ),
                                                              // SizedBox(
                                                              //   width:8,
                                                              // ),
                                                              // Image.asset("assets/web/images/sort icon.png",scale: height/125,)
                                                            ],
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
                                                  //data row
                                                  Consumer<PendingTasksProvider>(
                                                      builder: (context, tValue, _) {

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
                                                        }
                                                        else {
                                                          return Table(
                                                            columnWidths: {
                                                              0: FixedColumnWidth(
                                                                  width / 19),
                                                              1: FixedColumnWidth(
                                                                  width / 8),
                                                              2: FixedColumnWidth(
                                                                  width / 9),
                                                              3: FixedColumnWidth(
                                                                  width / 9),
                                                              4: FixedColumnWidth(
                                                                  width / 7),
                                                              5: FixedColumnWidth(
                                                                  width / 10),
                                                              6: FixedColumnWidth(
                                                                  width / 9),
                                                              7: FixedColumnWidth(
                                                                  width / 9),
                                                              8: FixedColumnWidth(
                                                                  width / 9.5),
                                                              9: FixedColumnWidth(
                                                                  width / 9.5),
                                                              10: FixedColumnWidth(
                                                                  width / 9),
                                                              11: FixedColumnWidth(
                                                                  width / 8),
                                                              12: FixedColumnWidth(
                                                                  width / 9),
                                                              13: FixedColumnWidth(
                                                                  width / 7),
                                                              14: FixedColumnWidth(
                                                                  width / 9),
                                                              15: FixedColumnWidth(
                                                                  width / 8.5),
                                                              // 16:FixedColumnWidth(width/9),
                                                              16: FixedColumnWidth(
                                                                  width / 10),
                                                              17: FixedColumnWidth(
                                                                  width / 10),18: FixedColumnWidth(
                                                                  width / 10),
                                                              // 18: FixedColumnWidth(
                                                              //     width / 9),
                                                              // 19: FixedColumnWidth(
                                                              //     width / 9),
                                                            },
                                                            children: List.generate(
                                                                tValue.pendingTaskList
                                                                    .length, (index) {
                                                              var activity = tValue.pendingTaskList[index];
                                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                              return TableRow(
                                                                decoration: BoxDecoration(
                                                                  color: colorRow,
                                                                ),

                                                                children: [
                                                                  // SizedBox(width: 25,),
                                                                  tableCellText(
                                                              '       ${activity.sl}',
                                                                      width, height,
                                                                      customHeight: height /
                                                                          20),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerRegion,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerRoute,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .agentName,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerCategory,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerName,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerId,
                                                                      width, height),
                                                                  tableCellText(
                                                                      "${activity
                                                                          .customerPhoneNumber[0]}",
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity.deliveryDay.join(', '),
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerBuildingName,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerFloorNo,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .customerRoomNo,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity.date,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity.time,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .mainIssue,
                                                                      width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .complaintBrief,
                                                                      width, height),
                                                                  // tableCellText("-----------", width, height),
                                                                  tableCellText(
                                                                      activity
                                                                          .assignedTo,
                                                                      width, height),   tableCellText(
                                                                      activity
                                                                          .attentingBy,
                                                                      width, height),

                                                                  ///status
                                                                  TableCell(
                                                                    child: Builder(
                                                                      builder: (context) {
                                                                        final bool isReassign = activity.customerStatus.trim().toUpperCase() == "REASSIGN" ||
                                                                            activity.calledStatus.trim().toUpperCase() == "REASSIGN" ||
                                                                            activity.otherCallStatus.trim().toUpperCase() == "REASSIGN" ||
                                                                            activity.acknowledgmentStatus.trim().toUpperCase() == "REJECTED";
                                                                        final String targetId = activity.serviceRequestId.isNotEmpty
                                                                            ? activity.serviceRequestId
                                                                            : activity.id;
                                                                        return InkWell(
                                                                          onTap: () async {
                                                                            showLoaderDialog(context);
                                                                            try {
                                                                              await value.fetchComplaintCategories();
                                                                              await value.fetchServiceRequestDataToEdit(targetId);
                                                                            } catch (e) {
                                                                              print("Error loading data: $e");
                                                                            } finally {
                                                                              hideLoader(context);
                                                                            }
                                                                            showDialog(
                                                                              context: context,
                                                                              builder: (context) => ServiceRequestForCustomerCare(
                                                                                cusID: activity.customerId,
                                                                                requestId: targetId,
                                                                                isReassign: isReassign,
                                                                              ),
                                                                            );
                                                                          },
                                                                          child: Container(
                                                                            alignment: Alignment.centerLeft,
                                                                            height: height / 15,
                                                                            child: Container(
                                                                              width: width / 18,
                                                                              height: height / 26,
                                                                              decoration: BoxDecoration(
                                                                                color: isReassign ? const Color(0xFFE65100) : Colors.green,
                                                                                borderRadius: BorderRadius.circular(12),
                                                                              ),
                                                                              child: Center(
                                                                                child: Text_Widget(
                                                                                  text: isReassign ? "Reassign" : "Edit",
                                                                                  fontSize: width / 135,
                                                                                  color: isReassign ? Colors.white : Colors.black,
                                                                                  fontweight: FontWeight.w500,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ),
                                                                  ),
                                                                ],
                                                              );
                                                            }),

                                                          );
                                                        }

                                                      } ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: width / 9,
                                            // height: height/1.9,
                                            decoration: BoxDecoration(
                                              // color: tableblue,
                                              border: Border(
                                                left: BorderSide(color: Colors.grey.shade300, width: 1),
                                              ),
                                            ),
                                            child: Column(
                                              children: [
                                                // Status Header
                                                Container(
                                                  width: width / 9,
                                                  height: 54,
                                                  color: tableblue,
                                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Text(
                                                        "Status",
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: width / 120,
                                                        ),
                                                      ),
                                                      SizedBox(width: 8),
                                                      Image.asset(
                                                        "assets/web/images/sort icon.png",
                                                        scale: height / 125,
                                                      ),
                                                    ],
                                                  ),
                                                ),

                                                Consumer<PendingTasksProvider>(
                                                  builder: (context, tValue, _) {
                                                    if (tValue.isLoadingFetchpendingTask) {
                                                      return Container(
                                                        height: height / 2,
                                                        width: width,
                                                        alignment: Alignment.center,
                                                        child: const Column(
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Center(
                                                              child: CircularProgressIndicator(color: Colors.blue),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    } else if (tValue.pendingTaskList.isEmpty) {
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
                                                      return SizedBox(
                                                        child: Column(
                                                          children: List.generate(tValue.pendingTaskList.length, (index) {
                                                            var activity = tValue.pendingTaskList[index];
                                                            Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                            final List<String> statusOptions = ["Pending", "Attending"];
                                                            print(activity.calledStatus);
                                                            print("activity.calledStatus");
                                                            final currentStatus = activity.calledStatus == "-"? "Pending" : activity.calledStatus;
                                                            print(currentStatus);
                                                            print("currentStatus");
                                                            final validValue = statusOptions.contains(currentStatus) ? currentStatus : "Pending";
                                                            print("Building row $index with status: $validValue"); // Debug print

                                                            return Container(
                                                              decoration: BoxDecoration(color: colorRow),
                                                              width: width / 9,
                                                              height: height / 15,
                                                              alignment: Alignment.center,
                                                              padding: EdgeInsets.symmetric(horizontal: 8),
                                                              child: Container(
                                                                width: width / 10, // Adjusted from width / 12
                                                                height: height / 26,
                                                                decoration: BoxDecoration(
                                                                  color: validValue == "Pending" ? tableblue : webFC7,
                                                                  borderRadius: BorderRadius.circular(12),
                                                                ),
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
                                                                        await tValue.changeCallingStatusForServiceRequest(newValue, activity.id, context);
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
                                                            );
                                                          }),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                              ),
                            ),

                            ///pagination

                            PaginationForPendingTaskWidget(callType: "SERVICE_REQUEST")
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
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
