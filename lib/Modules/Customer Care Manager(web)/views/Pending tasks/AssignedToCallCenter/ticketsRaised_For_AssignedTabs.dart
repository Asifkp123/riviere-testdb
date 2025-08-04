

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import '../../../../Customer Care (Web)/Widgets/showDialogs/raise_a_ticket.dart';
import '../../../../Customer Care (Web)/views/PendingTasksForCustomerCare/loadMoreForPendingTask.dart';



class TicketsraisedForAssignedtabs extends StatefulWidget {
  TicketsraisedForAssignedtabs({super.key});

  @override
  State<TicketsraisedForAssignedtabs> createState() => _TicketsraisedForAssignedtabsState();
}

class _TicketsraisedForAssignedtabsState extends State<TicketsraisedForAssignedtabs> {

  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT= ScrollController();
  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("TICKET",context);
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingTaskTicketRaisedCount();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ScrollController verticalScrollController = ScrollController();

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;


    if (kIsWeb) {
      // html.window.onPopState.listen((event) {
      //   event.preventDefault();
      //   html.window.history.pushState(null, '', html.window.location.href);
      //   // Optionally show a dialog or handle navigation logic
      //   // Example: showDialog(context: context, builder: (_) => AlertDialog(...));
      // });
    }

  return PopScope(
    canPop: false, // Prevent popping the route
    onPopInvokedWithResult: (didPop, result) async {
      if (didPop) return; // If already popped, do nothing
      // Add custom logic here, e.g., show a confirmation dialog
      // bool shouldPop = await showDialog(...);
      // if (shouldPop) Navigator.of(context).pop();
    },
    child:Expanded(
      child: Consumer<PendingTasksProvider>(
              builder: (context,provider,child) {
                return
                  Column(
                  children: [
                    const SizedBox(height: 8,),
                    // sizedBoxHT16,
                    // sizedBoxHT16,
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
                                      Text_Widget(text: "Total Tickets Raised", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      // Text_Widget(text: val.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                      Text_Widget(text: val.ticketRaisedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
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
                                      Text_Widget(text: "Resolved", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      // Text_Widget(text: verifiedCustomerCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                      Text_Widget(text: val.ticketRaised_ResolvedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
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
                                      // Text_Widget(text:  pendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                      Text_Widget(text:  val.ticketRaised_PendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              InkWell(
                                onTap: () {
                                  print("dowmloadddd..");
                                  val.exportActivityReportToExcel("TICKET",);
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
                                      Image.asset("assets/images/excel icon.png",scale:4.5,),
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
                                    return Row(
                                      children: [
                                        // Scrollable content area
                                        Expanded(flex: 5,
                                          child: SingleChildScrollView(
                                            physics: ScrollPhysics(),
                                            scrollDirection: Axis.horizontal,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                // Header row (without status column)
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: tableblue,
                                                    borderRadius: const BorderRadius.only(
                                                      topLeft: Radius.circular(8),
                                                      bottomLeft: Radius.circular(0),
                                                    ),
                                                  ),
                                                  height: 54,
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    children: [
                                                      _buildHeaderCell("SL.No", width / 19, width),
                                                      _buildHeaderCell("Region", width / 8, width),
                                                      _buildHeaderCell("Route", width / 9, width),
                                                      _buildHeaderCell("Agent Name", width / 9, width),
                                                      _buildHeaderCell("Customer type", width / 7, width),
                                                      _buildHeaderCell("Customer Name", width / 10, width),
                                                      _buildHeaderCell("Customer ID", width / 9, width),
                                                      _buildHeaderCell("Mobile Number", width / 9, width),
                                                      _buildHeaderCell("Service Day", width / 9.5, width),
                                                      _buildHeaderCell("Building Name", width / 9.5, width),
                                                      _buildHeaderCell("Floor Number", width / 9, width),
                                                      _buildHeaderCell("Room Number", width / 8, width),
                                                      _buildHeaderCell("Ticket Raised Date", width / 9, width),
                                                      _buildHeaderCell("Ticket Raised Time", width / 7, width),
                                                      _buildHeaderCell("Customer Message", width / 9, width),
                                                      _buildHeaderCell("Complaint Category", width / 9, width),
                                                      _buildHeaderCell("Complaint Type", width / 9, width),
                                                      _buildHeaderCell("Category of Issue", width / 9, width),
                                                      _buildHeaderCell("Complaint Brief", width / 8.5, width),
                                                      _buildHeaderCell("Assigned to", width / 10, width),
                                                      _buildHeaderCell("Follow Up By", width / 10, width),
                                                      _buildHeaderCell("Called By", width / 10, width),
                                                      _buildHeaderCell("", width / 10, width), // Edit column
                                                    ],
                                                  ),
                                                ),
                                                // Data rows (without status column)
                                                SingleChildScrollView(
                                                  scrollDirection: Axis.vertical,
                                                  child: Consumer<PendingTasksProvider>(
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
                                                          return Column(
                                                            children: List.generate(tValue.pendingTaskList.length, (index) {
                                                              var activity = tValue.pendingTaskList[index];
                                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                              return Container(
                                                                decoration: BoxDecoration(color: colorRow),
                                                                height: height / 15,
                                                                child: Row(
                                                                  children: [
                                                                    _buildDataCell((activity.sl).toString(), width / 19, width, height),
                                                                    _buildDataCell(activity.customerRegion, width / 8, width, height),
                                                                    _buildDataCell(activity.customerRoute, width / 9, width, height),
                                                                    _buildDataCell(activity.agentName, width / 9, width, height),
                                                                    _buildDataCell(activity.customerCategory, width / 7, width, height),
                                                                    _buildDataCell(activity.customerName, width / 10, width, height),
                                                                    _buildDataCell(activity.customerId, width / 9, width, height),
                                                                    _buildDataCell(
                                                                        activity.customerPhoneNumber != null && activity.customerPhoneNumber.isNotEmpty
                                                                            ? "+ ${activity.customerPhoneNumber[0]}"
                                                                            : "",
                                                                        width / 9, width, height
                                                                    ),
                                                                    _buildDataCell(activity.deliveryDay, width / 9.5, width, height),
                                                                    _buildDataCell(activity.customerBuildingName, width / 9.5, width, height),
                                                                    _buildDataCell(activity.customerFloorNo, width / 9, width, height),
                                                                    _buildDataCell(activity.customerRoomNo, width / 8, width, height),
                                                                    _buildDataCell(activity.date, width / 9, width, height),
                                                                    _buildDataCell(activity.time, width / 7, width, height),
                                                                    _buildDataCell(activity.customerMessage, width / 9, width, height),
                                                                    _buildDataCell(activity.mainIssue, width / 9, width, height),
                                                                    _buildDataCell(activity.subIssue, width / 9, width, height),
                                                                    _buildDataCell(
                                                                        activity.subDetailIssue.isNotEmpty ? activity.subDetailIssue : "-----------",
                                                                        width / 9, width, height
                                                                    ),
                                                                    _buildDataCell(activity.complaintBrief, width / 9, width, height),
                                                                    _buildDataCell(activity.attentingBy, width /9.5, width, height),
                                                                    _buildDataCell(activity.calledBy, width / 9, width, height),
                                                                    _buildDataCell(activity.assignedTo, width / 10, width, height),
                                                                    // Edit button
                                                                    _buildEditCell(activity, width, height, context),
                                                                  ],
                                                                ),
                                                              );
                                                            }),
                                                          );
                                                        }
                                                      }
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Expanded(flex: 1,
                                          child: Container(
                                            alignment: Alignment.topCenter,
                                            width: 130,
                                            decoration: BoxDecoration(
                                              border: Border(left: BorderSide(color: Colors.grey.shade300, width: 1)),
                                            ),
                                            child: SingleChildScrollView(
                                              controller: verticalScrollController,
                                              physics: const NeverScrollableScrollPhysics(),
                                              child: Column(mainAxisAlignment: MainAxisAlignment.start,

                                                children: [
                                                  // Header
                                                  Container(
                                                        height: 54,
                                                    width: double.infinity,
                                                    decoration: const BoxDecoration(color: blueDDF3),
                                                    child: Center(
                                                      child: Text(
                                                        "Status",
                                                        style: GoogleFonts.poppins(
                                                          fontWeight: wt500,
                                                          fontSize: font12,
                                                          color: black1111,
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                                  // Status cells
                                                  for (int i = 0; i < val.pendingTaskList.length; i++)
                                                    Container(
                                                      height: 48,
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color: i % 2 == 1 ? whiteF4F4 : whiteFFFF,
                                                      ),
                                                      child: Center(
                                                        child: Consumer<PendingTasksProvider>(
                                                          builder: (context, value1, child) {

                                                                              final List<String> statusOptions = ["Pending", "Attending", "Completed"];

                                                                              final task = val.pendingTaskList[i];
                                                                              // final cell = task.calledStatus;

                                                                              final cell = task.calledStatus ?? "Pending";
                                                                              final validValue = statusOptions.contains(cell) ? cell : "Pending";
                                          // Optionally add "-" or any fallback value
                                          //                                     final validValue = statusOptions.contains(cell) ? cell : null;
                                                                              return Container(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 8),
                                                                              decoration: BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(5),
                                                                              color: cell == "Pending"
                                                                              ? const Color(0xff008ED0)
                                          : cell == "Attending"
                                                                              ? const Color(0xFFFFF4CC)
                                          : cell == "Completed"
                                                                              ? const Color(0xFFC7FFC7)
                                          : Colors.grey.shade200,
                                                                              ),
                                                                              child: DropdownButtonHideUnderline(
                                                                              child: DropdownButton<String>(
                                                                              value: validValue,
                                                                              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                                                                              dropdownColor: Colors.white,
                                                                              style: GoogleFonts.poppins(
                                                                              fontWeight: wt500,
                                                                              fontSize: font12,
                                                                              color: black1111,
                                                                              ),
                                                                              items: statusOptions.map((String value) {
                                                                              return DropdownMenuItem<String>(
                                                                              value: value,
                                                                              child: Text(value),
                                                                              );
                                                                              }).toList(),
                                                                              onChanged: (newValue) async {
                                                                              if (newValue != null && newValue != cell) {
                                                                              await value1.changeCallingStatus(newValue, task.id);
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
                                                                              );
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                              ),
                            ),
                            // Pagination
                            PaginationForPendingTaskWidget(callType: "TICKET")
                          ],
                        ),
                      ),
                    ),

                ],
                );


                Container(
                  color: Colors.red,
                 height: 500,
                 width: 50,
                );
              }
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
Widget _buildHeaderCell(String text, double width, double screenWidth) {
  return SizedBox(
    width: width,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: screenWidth / 120,
        ),
      ),
    ),
  );
}

// Helper method for data cells
Widget _buildDataCell(String text, double width, double screenWidth, double screenHeight) {
  return SizedBox(
    width: width,
    height: screenHeight / 15,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.w400,
            fontSize: screenWidth / 125,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ),
  );
}

// Helper method for edit cell
Widget _buildEditCell(dynamic activity, double width, double height, BuildContext context) {
  return SizedBox(
    width: width / 10,
    height: height / 15,
    child: Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider1, child) {
          return InkWell(
            onTap: () {
              provider1.initializeTicketData(
                  mainIssue: activity.mainIssue,
                  subIssue: activity.subIssue,
                  subDetailsIssue: activity.subDetailIssue,
                  briefComplaint: activity.complaintBrief,
                  customerMessage: activity.customerMessage,
                  assignedTo: activity.assignedTo,
                  photo: activity.photo
              );

              showDialog(
                context: context,
                builder: (context) {
                  return raise_a_ticket(
                    id: activity.id,
                    customerMessage: activity.customerMessage,
                    mainIssue: activity.mainIssue,
                    subIssue: activity.subIssue,
                    subDetailsIssue: activity.subDetailIssue,
                    briefComplaint: activity.complaintBrief,
                    assignedTo: activity.assignedTo,
                  );
                },
              );
            },
            child: Center(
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
                    )
                ),
              ),
            ),
          );
        }
    ),
  );
}

// Helper method for status cell
Widget _buildStatusCell(dynamic activity, double width, double height, BuildContext context, Color colorRow) {
  return Container(
    height: height / 15,
    decoration: BoxDecoration(color: colorRow),
    child: Consumer<CustomerCareWebMainProvider>(
      builder: (context, value, child) {
        return Center(
          child: Container(
            width: width / 12,
            height: height / 26,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: activity.customerStatus.toUpperCase() == "COMPLETED"
                  ? Colors.green.shade100
                  : Colors.red.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: StatefulBuilder(
                builder: (context, setState) {
                  String selectedStatus = activity.customerStatus == "-" ? "PENDING" : activity.customerStatus.toUpperCase();

                  return DropdownButton<String>(
                    value: selectedStatus,
                    icon: const Icon(Icons.arrow_drop_down, size: 16),
                    isExpanded: true,
                    items: ["PENDING", "COMPLETED"].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(
                          value,
                          style: TextStyle(
                            fontSize: width / 145,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      if (newValue != null && newValue != selectedStatus) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            backgroundColor: whiteF4F4,
                            content: Container(
                              height: height/6,
                              width: width/5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text("Confirm Status Change",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 17,
                                    ),),
                                  sizedBoxHT15,
                                  Text("Change status to \"$newValue\"?",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  sizedBoxHT20,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () => Navigator.pop(context),
                                        child: Container(
                                            padding:const EdgeInsets.symmetric(
                                              horizontal: 25,
                                              vertical: 8,
                                            ),
                                            decoration:BoxDecoration(
                                                borderRadius: BorderRadius.circular(63),
                                                color: clFFFFFF
                                            ),
                                            child: Center(child: Text(
                                              "Cancel",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16,
                                                  color: blue2C3F),
                                            ))),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            selectedStatus = newValue;
                                            activity.customerStatus = newValue;
                                            value.updateCustomerCareTicketStatus(
                                              activity.id,
                                              newValue,
                                            );
                                            Provider.of<PendingTasksProvider>(context, listen: false).changeTicketRaisedStatusCount(newValue);
                                          });
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                              content: Text('Status changed successfully'),
                                              duration: Duration(seconds: 2),
                                              backgroundColor: Colors.green,
                                              behavior: SnackBarBehavior.floating,
                                            ),
                                          );
                                          Navigator.pop(context);
                                        },
                                        child: Container(
                                            padding:const EdgeInsets.symmetric(
                                              horizontal: 25,
                                              vertical: 8,
                                            ),
                                            decoration:BoxDecoration(
                                                borderRadius: BorderRadius.circular(63),
                                                color: blue2C3F
                                            ),
                                            child: Text("Confirm",
                                              style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16,
                                                  color: clFFFFFF),)),
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    ),
  );
}