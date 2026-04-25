import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Controllers/testPaginationProvider.dart';
import '../../Widgets/showDialogs/raise_a_ticket.dart';
import 'loadMoreForPendingTask.dart'; // Changed to PaginationProviderTest

class PendingTaskNewPhoneOrderRecheduledScreen extends StatefulWidget {
  const PendingTaskNewPhoneOrderRecheduledScreen({super.key});

  @override
  _PendingTaskCancelledOrdersForCCState createState() => _PendingTaskCancelledOrdersForCCState();
}

class _PendingTaskCancelledOrdersForCCState extends State<PendingTaskNewPhoneOrderRecheduledScreen> {
  @override
  void initState() {
    super.initState();
    // Call fetchPendingTasks when the widget is first initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("Rescheduled",context);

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

                    sizedBoxHT8,
                    Flexible(
                      fit: FlexFit.tight,
                      child: Container(
                        height: height / 1.3,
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
                                      child: Row(crossAxisAlignment: CrossAxisAlignment.start,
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
                                                                        _buildDataCell(activity.deliveryDay.join(', '), width / 9.5, width, height),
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
                                                                      activity.calledStatus.toUpperCase()=="COMPLETED"?SizedBox(width: width*.1,):_buildEditCell(activity, width, height, context),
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
                                                        height: height / 15,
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
                                      ),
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
