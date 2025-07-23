import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/controllers/pagination_provider.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../ExistingCustomer_Details.dart';

// Placeholder for undefined constants
const double standardPadding = 16.0;
const Color blueDDF3 = Color(0xFFDDF3FF); // Example color
const Color whiteF4F4 = Color(0xFFF4F4F4);
const Color whiteFFFF = Color(0xFFFFFFFF);
const Color blueECFF = Color(0xFFECFFFF);
const Color greenFFC7 = Color(0xFFFFC7C7);
const FontWeight wt500 = FontWeight.w500;
const double font12 = 12.0;
const Color black1111 = Color(0xFF111111);

// Placeholder for undefined providers and models
class PendingTaskCallBackForCC extends StatefulWidget {
  const PendingTaskCallBackForCC({super.key});

  @override
  _PendingTaskCallBackForCCState createState() => _PendingTaskCallBackForCCState();
}

class _PendingTaskCallBackForCCState extends State<PendingTaskCallBackForCC> {
  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("CALL_BACK",context);

    });
  }

  Widget build(BuildContext context) {
    final ScrollController verticalScrollController = ScrollController();
    var width=MediaQuery.of(context).size.width;

    final height = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    return Flexible(
      fit: FlexFit.tight,
      child: Column(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            fit: FlexFit.tight,
            child: Padding(
              padding: const EdgeInsets.all(standardPadding),
              child: Consumer2<PendingTasksProvider,CustomerCareWebMainProvider>(
                builder: (context, val,carePro, _) {
                  if (val.isLoadingFetchpendingTask) {
                    return const Center(child: CircularProgressIndicator(color: Colors.blue));
                  }
                  if (val.pendingTaskList.isEmpty) {
                    return Center(
                      child: Text("No records found", style: GoogleFonts.poppins(color: Colors.black54)),
                    );
                  }

                  final headings = [
                    "SL.No", "Region", "Route", "Customer Name",
                    "Customer ID", "Phone Number", "Customer Message", "Date", "Time",
                    "Forwarded By", "Remarks", "Called By", "Date ", "Time "
                  ];
                  // final paginatedTasks = paginationProvider.getPaginatedPendingtasks(val.filterpendingTaskList);
                  return SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Main scrollable content
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SingleChildScrollView(
                              // controller: verticalScrollController,
                              scrollDirection: Axis.vertical,
                              child: DataTable(
                                border: const TableBorder.symmetric(
                                  inside: BorderSide(color: Colors.transparent),
                                ),
                                columnSpacing: 0,
                                horizontalMargin: 0,
                                headingRowColor: MaterialStateProperty.all(blueDDF3),
                                dataRowColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                                  return null; // Use default color
                                }),
                                columns: headings.map((heading) => DataColumn(
                                  label: SizedBox(
                                    width: 150,
                                    child: Text(
                                      heading,
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.poppins(
                                        fontWeight:heading=='Date '||heading=='Time '?FontWeight.bold:wt500,
                                        fontSize: font12,
                                        color: black1111,
                                      ),
                                    ),
                                  ),
                                )).toList(),
                                rows: val.pendingTaskList.asMap().entries.map((entry) {
                                  final i = entry.key;
                                  final task = entry.value;

                                  return DataRow(
                                    color: MaterialStateProperty.all(
                                      i % 2 == 1 ? whiteF4F4 : whiteFFFF,
                                    ),
                                    cells: [
                                      "${i + 1}",
                                      task.customerRegion,
                                      task.customerRoute,
                                      task.customerName,
                                      task.customerId,
                                      task.customerMainPhoneNumber,
                                      task.customerMessage.isEmpty ? "----------" : task.customerMessage,
                                      task.date,
                                      task.time,
                                      task.agentName,
                                      task.complaintBrief.isEmpty ? "----------" : task.complaintBrief,
                                      task.calledBy,
                                      task.calledDate,
                                      task.calledTime,
                                    ].map((cellData) => DataCell(
                                      InkWell(
                                        onTap: () async {
                                          print(task.id+"asdasdasddddddddddddddd");
                                          // await carePro.fetchCustomerDetailsNewStructure(task.customerId,context);                                        carePro.fetchCustomerDetailsNewStructure(task.customerPhoneNumber[0],context);
                                          await carePro.  fetchCustomerDetailsForExistingCus(task.customerId);                                      carePro.fetchCustomerDetailsNewStructure(task.customerPhoneNumber[0],context);
                                          callNext(
                                            ExistingCustomer_Details(
                                              customer:task.customerId,
                                              region: task.customerRegion,
                                              customers:[] ,

                                            ),
                                            context,
                                          );

                    print("hvkjdnvkjsdnkj");
                                        },
                                        child: Container(
                                          width: 150,
                                          child: Text(
                                            cellData,
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.poppins(
                                              fontWeight:i==12||i==13?FontWeight.bold:wt500,
                                              fontSize: i==12||i==13?14:font12,
                                              color: black1111,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )).toList(),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),

                        // Fixed Status column
                        Container(
                          width: 130,
                          decoration: BoxDecoration(
                            border: Border(left: BorderSide(color: Colors.grey.shade300, width: 1)),
                          ),
                          child: SingleChildScrollView(
                            controller: verticalScrollController,
                            physics: const NeverScrollableScrollPhysics(),
                            child: Column(
                              children: [
                                // Header
                                Container(
                                  height: 56, // DataTable header height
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
                                    height: 48, // DataTable row height
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: i % 2 == 1 ? whiteF4F4 : whiteFFFF,
                                    ),
                                    child: Center(
                                      child: Consumer<PendingTasksProvider>(
                                        builder: (context, value1, child) {
                                          final task = val.pendingTaskList[i];
                                          final cell = task.calledStatus;

                                          if (cell == "Pending" || cell == "Completed") {
                                            return InkWell(
                                              onTap: () {
                                                String currentStatus = task.calledStatus;
                                                String newStatus = currentStatus == "Pending" ? "Completed" : "Pending";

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
                                                            ),
                                                          ),
                                                          sizedBoxHT15,
                                                          Text("Change status to \"$newStatus\"?",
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
                                                                    child:  Center(child: Text("Cancel",
                                                                      style: GoogleFonts.poppins(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 16,
                                                                          color: blue2C3F),
                                                                    ))),
                                                              ),
                                                              sizedBoxWT10,
                                                              InkWell(
                                                                onTap: () async {
                                                                  Navigator.pop(context);

                                                                  await value1.changeCallingStatus(currentStatus, task.id);

                                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                                    const SnackBar(
                                                                      content: Text("Status changed successfully"),
                                                                      backgroundColor: Colors.green,
                                                                      behavior: SnackBarBehavior.floating,
                                                                      duration: Duration(seconds: 2),
                                                                    ),
                                                                  );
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
                                                                    child:  Text("Confirm",
                                                                      style: GoogleFonts.poppins(
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 16,
                                                                          color: clFFFFFF),
                                                                    )),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),

                                                  ),
                                                );
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 3),
                                                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 3),
                                                decoration: BoxDecoration(
                                                  color: cell == "Pending"
                                                      ? const Color(0xff008ED0)
                                                      : const Color(0xFFC7FFC7),
                                                  borderRadius: BorderRadius.circular(5),
                                                ),
                                                child: Text(
                                                  cell,
                                                  style: GoogleFonts.poppins(
                                                    fontWeight: wt500,
                                                    fontSize: font12,
                                                    color: cell == "Pending" ? clF2F2F2 : black1111,
                                                  ),
                                                ),
                                              ),
                                            );
                                          } else if (cell == "Called") {
                                            return Container(
                                              alignment: Alignment.center,
                                              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFADD8E6),
                                                borderRadius: BorderRadius.circular(18),
                                              ),
                                              child: Text(
                                                cell,
                                                style: GoogleFonts.poppins(
                                                  fontWeight: wt500,
                                                  fontSize: font12,
                                                  color: black1111,
                                                ),
                                              ),
                                            );
                                          } else {
                                            return Text(
                                              cell,
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.poppins(
                                                fontWeight: wt500,
                                                fontSize: font12,
                                                color: black1111,
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                    // 🤷🏻‍♀️

                              ],
                            ),

                          ),
                        ),

                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          PaginationForPendingTaskWidget(callType: "CALL_BACK")
       // _buildPagination(context),
        ],
      ),
    );

  }
  TableRow _buildTableRow(
      List<String> cells, {
        required bool isHeading,
        bool isOddRow = false,
        int? rowIndex,
      }) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.asMap().entries.map((entry) {
        final cell = entry.value;
        final cellIndex = entry.key;
        Widget content;

        content = Consumer<PendingTasksProvider>(
          builder: (context, value1, child) {
            final task = rowIndex != null ? value1.pendingTaskList[rowIndex] : null;

            if (cell == "Pending" || cell == "Completed") {
              return InkWell(
                onTap: () {
                  if (task != null) {
                    String currentStatus = task.calledStatus;
                    String newStatus = currentStatus == "Pending" ? "Completed" : "Pending";
///asifff
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Confirm Status Change"),
                        content: Text("Change status to \"$newStatus\"?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () async {
                              Navigator.pop(context);

                              await value1.changeCallingStatus(currentStatus, task.id);

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Status changed successfully"),
                                  backgroundColor: Colors.green,
                                  behavior: SnackBarBehavior.floating,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            child: const Text("Confirm"),
                          ),
                        ],
                      ),
                    );
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 12),
                  decoration: BoxDecoration(
                    color: cell == "Pending"
                        ? const Color(0xff008ED0)
                        : const Color(0xFFC7FFC7),
                    borderRadius: BorderRadius.circular(cell == "Pending" ? 5 : 18),
                  ),
                  child: Text(
                    cell,
                    style: GoogleFonts.poppins(
                      fontWeight: wt500,
                      fontSize: font12,
                      color: cell == "Pending" ? clF2F2F2 : black1111,
                    ),
                  ),
                ),
              );
            } else if (cell == "Called") {
              return Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFADD8E6),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  cell,
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: black1111,
                  ),
                ),
              );
            } else {
              return Text(
                cell,
                textAlign: TextAlign.center,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              );
            }
          },
        );

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }


  // TableRow _buildTableRow(
  //     List<String> cells, {
  //       required bool isHeading,
  //       bool isOddRow = false,
  //       int? rowIndex, // Add rowIndex parameter
  //     }) {
  //   return TableRow(
  //     decoration: BoxDecoration(
  //       color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
  //     ),
  //     children: cells.asMap().entries.map((entry) {
  //       final cell = entry.value;
  //       final cellIndex = entry.key; // This is the column index
  //       Widget content;
  //
  //       // Use Consumer at a higher level to handle both "Pending" and "Completed"
  //       content = Consumer<PendingTasksProvider>(
  //         builder: (context, value1, child) {
  //           // Use rowIndex to access the task
  //           final task = rowIndex != null ? value1.pendingTaskList[rowIndex] : null;
  //
  //           if (cell == "Pending") {
  //             return InkWell(
  //               onTap: () {
  //                 if (task != null) {
  //                   print(task.agentName);
  //                   print("taskaaaa");
  //                   value1.changeCallingStatus(task.calledStatus, task.id); // Assume id exists in task
  //                 }
  //               },
  //               child: Container(
  //                 width: 95,
  //                 alignment: Alignment.center,
  //                 padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
  //                 decoration: BoxDecoration(
  //                   color: Color(0xff008ED0),
  //                   borderRadius: BorderRadius.circular(5),
  //                 ),
  //                 child: Text(
  //                   cell,
  //                   style: GoogleFonts.poppins(
  //                     fontWeight: wt500,
  //                     fontSize: font12,
  //                     color: clF2F2F2,
  //                   ),
  //                 ),
  //               ),
  //             );
  //           } else if (cell == "Completed") {
  //             return InkWell(
  //               onTap: () {
  //                 print("asfdgfgnhsdf");
  //
  //                 if (task != null) {
  //                   value1.changeCallingStatus(task.calledStatus, task.id); // Allow status change
  //                 }
  //               },
  //               child: Container(
  //                 alignment: Alignment.center,
  //                 padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
  //                 decoration: BoxDecoration(
  //                   color: Color(0xFFC7FFC7),
  //                   borderRadius: BorderRadius.circular(18),
  //                 ),
  //                 child: Text(
  //                   cell,
  //                   style: GoogleFonts.poppins(
  //                     fontWeight: wt500,
  //                     fontSize: font12,
  //                     color: black1111,
  //                   ),
  //                 ),
  //               ),
  //             );
  //           } else if (cell == "Called") {
  //             return Container(
  //               alignment: Alignment.center,
  //               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
  //               decoration: BoxDecoration(
  //                 color: Color(0xFFADD8E6),
  //                 borderRadius: BorderRadius.circular(18),
  //               ),
  //               child: Text(
  //                 cell,
  //                 style: GoogleFonts.poppins(
  //                   fontWeight: wt500,
  //                   fontSize: font12,
  //                   color: black1111,
  //                 ),
  //               ),
  //             );
  //           } else {
  //             return Text(
  //               cell,
  //               textAlign: TextAlign.center,
  //               softWrap: true,
  //               overflow: TextOverflow.ellipsis,
  //               style: GoogleFonts.poppins(
  //                 fontWeight: wt500,
  //                 fontSize: font12,
  //                 color: black1111,
  //               ),
  //             );
  //           }
  //         },
  //       );
  //
  //       return Padding(
  //         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
  //         child: content,
  //       );
  //     }).toList(),
  //   );
  // }

  // Placeholder implementations for undefined widgets
  Widget buildSearchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search...',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  List<Widget> buildDateFields(BuildContext context, MainProvider mProvider) {
    return [
      TextField(
        decoration: InputDecoration(
          hintText: 'Start Date',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      TextField(
        decoration: InputDecoration(
          hintText: 'End Date',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
    ];
  }

  Widget buildDropdownField(
      String label,
      List<String> items,
      ValueNotifier<String?> selectedValueNotifier,
      Function(String?) onChanged,
      double width,
      double height,
      double fontSize,
      double iconSize,
      ) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white,
        border: Border.all(color: const Color(0xFF9B9B9B)),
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
      child: ValueListenableBuilder<String?>(
        valueListenable: selectedValueNotifier,
        builder: (context, selectedValue, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: DropdownButton<String>(
              hint: Text(
                label,
                style: TextStyle(
                  fontSize: fontSize,
                  color: Colors.black,
                ),
              ),
              value: selectedValue,
              isExpanded: true,
              underline: Container(),
              icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
              onChanged: (value) {
                selectedValueNotifier.value = value;
                onChanged(value);
              },
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: fontSize,
                      color: Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
  Widget buildSearchButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
      child: const Text('Search'),
    );
  }

  Widget buildReplayButton(MainProvider mProvider) {
    return IconButton(
      icon: const Icon(Icons.refresh),
      onPressed: () {
        // Reset filters or reload data
      },
    );
  }
}
class NoBouncingScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics(); // Clamps scrolling to content bounds
  }
}

/// commented code
// Consumer<PendingTasksProvider>(
//   builder: (context,provider,child) {
//     return Row(
//       children: [
//         Container(
//           width: width / 5.5,
//           height: height / 17,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(30),
//             border: Border.all(color: Colors.grey), // Replace with `grey9B9B`
//             boxShadow: [
//               BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//               BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//             ],
//           ),
//           child: TextFormField(
//             controller: provider.pendingSearchController,
//             decoration: InputDecoration(
//               prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
//               hintText: "Search Customer Name, ID",
//               hintStyle: TextStyle(color: Colors.grey, fontSize: width / 125),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
//             ),
//           ),
//         ),
//         SizedBox(width: 5), // Replace with `sizedBoxWT5`
//         Consumer<PendingTasksProvider>(
//           builder: (context, value, child) {
//             return ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 elevation: 0,
//                 padding: EdgeInsets.zero,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//               ),
//               onPressed: () => value.selectCusFromDate(context),
//               child: Container(
//                 width: width / 9.3,
//                 height: height / 17,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(30),
//                   border: Border.all(color: Colors.grey),
//                   boxShadow: [
//                     BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                     BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
//                     SizedBox(width: 8),
//                     Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//         SizedBox(width: 5),
//         Consumer<PendingTasksProvider>(
//           builder: (context, value, child) {
//             return ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 elevation: 0,
//                 padding: EdgeInsets.zero,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//               ),
//               onPressed: () => value.selectCusToDate(context),
//               child: Container(
//                 width: width / 9.3,
//                 height: height / 17,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(30),
//                   border: Border.all(color: Colors.grey),
//                   boxShadow: [
//                     BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                     BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
//                     SizedBox(width: 8),
//                     Text( formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//         SizedBox(width: 5),
//
//         Consumer<PendingTasksProvider>(
//             builder: (context, cu, _) {
//               return Consumer<PendingTasksProvider>(
//                   builder: (context, val, child) {
//                     return Container(
//                       width: width / 9.3,
//                       height: height / 17,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(30),
//                         border: Border.all(color: Colors.grey),
//                         boxShadow: [
//                           BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                           BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                         ],
//                       ),
//                       child:  Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10),
//                         child: Center(
//                           child: Consumer<PendingTasksProvider>(
//                             builder:
//                                 (context, dropdownState, child) {
//                               if (dropdownState.dateRanges.isNotEmpty &&
//                                   !dropdownState.dateRanges.contains(dropdownState.selectedWeek)) {
//                                 dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
//                               }
//                               return DropdownButtonHideUnderline(
//                                 child: DropdownButton2<dynamic>(
//                                   iconStyleData: IconStyleData(
//                                     icon: Icon(
//                                       Icons
//                                           .keyboard_arrow_down_outlined,
//                                       color: cl000000,
//                                       size: width / 123.42857,
//                                     ),
//                                   ),
//                                   isExpanded: true,
//                                   items: dropdownState.dateRanges
//                                       .map((item) {
//                                     return DropdownMenuItem(
//                                       value: item,
//                                       child: Column(
//                                         mainAxisAlignment:
//                                         MainAxisAlignment
//                                             .spaceBetween,
//                                         crossAxisAlignment:
//                                         CrossAxisAlignment
//                                             .start,
//                                         children: [
//                                           Text(
//                                             item,
//                                             style: TextStyle(
//                                               fontSize: width / 125,
//                                               color: cl000000,
//                                             ),
//                                           ),
//                                           const Divider(
//                                             color: clF2F2F2,
//                                             thickness: 1,
//                                           ),
//                                         ],
//                                       ),
//                                     );
//                                   }).toList(),
//                                   value: dropdownState.selectedWeek,
//                                   onChanged: (value) {
//                                     dropdownState.selectCusWeekDate(value);
//                                     dropdownState.weekClear();
//                                   },
//                                   buttonStyleData: ButtonStyleData(
//                                     // height: height / 18,
//                                     width: width / 8,
//                                   ),
//                                   dropdownStyleData:
//                                   DropdownStyleData(
//                                     maxHeight: height / 3,
//                                   ),
//                                   menuItemStyleData:
//                                   MenuItemStyleData(
//                                     height: height / 12,
//                                   ),
//                                   selectedItemBuilder:
//                                       (BuildContext context) {
//                                     return dropdownState.dateRanges
//                                         .map((item) {
//                                       return Container(
//                                         // height: height /
//                                         //     18,
//                                         // Ensuring the selected item text height matches
//                                         alignment:
//                                         Alignment.centerLeft,
//                                         child: Text(
//                                           item,
//                                           style:
//                                           GoogleFonts.poppins(
//                                             color: dropdownState
//                                                 .selectedWeek ==
//                                                 "Select Week"
//                                                 ? clB4B4B4
//                                                 : cl000000,
//                                             fontWeight:
//                                             FontWeight.w500,
//                                             fontSize: width / 125,
//                                           ),
//                                         ),
//                                       );
//                                     }).toList();
//                                   },
//                                   onMenuStateChange: (isOpen) {
//                                     if (!isOpen) {}
//                                   },
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//                     );
//                   });
//             }),
//
//         SizedBox(width: 5),
//         Consumer<PendingTasksProvider>(
//             builder: (context, cu, _) {
//               return Consumer<PendingTasksProvider>(
//                   builder: (context, val, child) {
//                     return  Container(
//                         width: width / 9.3,
//                         height: height / 17,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Colors.grey),
//                           boxShadow: [
//                             BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                             BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                           ],
//                         ),
//                         child:  Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           child: Center(
//                             child:Consumer<PendingTasksProvider>(
//                               builder:
//                                   (context, dropdownState, child) {
//                                 List<String> months = [
//                                   "Select Month",
//                                   "January",
//                                   "February",
//                                   "March",
//                                   "April",
//                                   "May",
//                                   "June",
//                                   "July",
//                                   "August",
//                                   "September",
//                                   "October",
//                                   "November",
//                                   "December"
//                                 ];
//                                 if (months.isNotEmpty &&
//                                     !months.contains(dropdownState
//                                         .selectedMonth)) {
//                                   dropdownState
//                                       .selectMonth(months.first);
//                                 }
//                                 return DropdownButtonHideUnderline(
//                                   child: DropdownButton2<dynamic>(
//                                     iconStyleData: IconStyleData(
//                                       icon: Icon(
//                                         Icons
//                                             .keyboard_arrow_down_outlined,
//                                         color: cl000000,
//                                         size: width / 120,
//                                       ),
//                                     ),
//                                     isExpanded: true,
//                                     items: months.map((item) {
//                                       return DropdownMenuItem(
//                                         value: item,
//                                         child: Column(
//                                           mainAxisAlignment:
//                                           MainAxisAlignment
//                                               .spaceBetween,
//                                           crossAxisAlignment:
//                                           CrossAxisAlignment
//                                               .start,
//                                           children: [
//                                             Text(
//                                               item,
//                                               style: TextStyle(
//                                                 fontSize: width / 125,
//                                                 color: cl000000,
//                                               ),
//                                             ),
//                                             const Divider(
//                                               color: clF2F2F2,
//                                               thickness: 1,
//                                             ),
//                                           ],
//                                         ),
//                                       );
//                                     }).toList(),
//                                     value:
//                                     dropdownState.selectedMonth,
//                                     onChanged: (value) {
//                                       dropdownState
//                                           .selectMonth(value);
//                                       dropdownState.monthClear();
//                                     },
//                                     buttonStyleData: ButtonStyleData(
//                                       height: height / 5,
//                                       width: width / 8,
//                                     ),
//                                     dropdownStyleData:
//                                     DropdownStyleData(
//                                       maxHeight: height / 3,
//                                     ),
//                                     menuItemStyleData:
//                                     const MenuItemStyleData(
//                                       // height: height / 18,
//                                     ),
//                                     selectedItemBuilder:
//                                         (BuildContext context) {
//                                       return months.map((item) {
//                                         return Container(
//                                           height: height /
//                                               18, // Ensuring the selected item text height matches
//                                           alignment:
//                                           Alignment.centerLeft,
//                                           child: Text(
//                                             item,
//                                             style:
//                                             GoogleFonts.poppins(
//                                               color: dropdownState
//                                                   .selectedMonth == "Select Month"
//                                                   ? clB4B4B4
//                                                   : cl000000,
//                                               fontWeight: FontWeight.w500,
//                                               fontSize: width / 125,
//                                             ),
//                                           ),
//                                         );
//                                       }).toList();
//                                     },
//                                     onMenuStateChange: (isOpen) {
//                                       if (!isOpen) {}
//                                     },
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ));
//                   });
//             }),
//
//         sizedBoxWT5,
//         sizedBoxWT5,
//         Consumer<PendingTasksProvider>(
//           builder: (context, value100, child) {
//             return buildDropdownField(
//               'Select region',
//               value100.regionModelList.map((e) => e.regionName).toList(),
//               value100.selectedPendingTaskRegion,
//                   (value) {
//                 value100.selectedPendingTaskRegion.value = value;
//                 value100.fetchRoutesByRegion(value!);
//                 print("Selected status: $value");
//               },
//               width / 9.3,
//               height / 17,
//               baseIconSize,
//               baseFontSize,
//             );
//           },
//         ),
//         sizedBoxWT5,
//         Consumer<PendingTasksProvider>(
//           builder: (context, value123, child) {
//             return buildDropdownField(
//               'Select Route',
//               value123.routeList,
//               value123.selectedPendingTaskRoute, (value) {
//                 value123.selectedPendingTaskRoute.value = value;
//                 print("Selected status: $value");
//               },
//               width / 9.3,
//               height / 17,
//               baseIconSize,
//               baseFontSize,
//             );
//           },
//         ),
//         sizedBoxWT5,
//
//
//         SizedBox(width: 5),
//         Consumer<PendingTasksProvider>(
//             builder: (context,value100,child) {
//               return ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   elevation: 0,
//                   padding: EdgeInsets.zero,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                 ),
//                 onPressed: () {
//                   value100.fetchInitalPendingTasks("CALL_BACK");
//
//                   // Implement search logic here using the filter values
//                 },
//                 child: Container(
//                   width: width / 10.7,
//                   height: height / 17,
//                   decoration: BoxDecoration(
//                     color: Colors.blue, // Replace with `blue3F9D`
//                     borderRadius: BorderRadius.circular(28),
//                     boxShadow: [
//                       BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                       BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                     ],
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.search, color: Colors.white, size: width / 50),
//                       SizedBox(width: 5),
//                       Text("Search", style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500, color: Colors.white)),
//                     ],
//                   ),
//                 ),
//               );
//             }
//         ),
//         SizedBox(width: 5),
//         Consumer<PendingTasksProvider>(
//           builder: (context,value10,child) {
//             return ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 elevation: 0,
//                 padding: EdgeInsets.zero,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//               ),
//               onPressed: () {
//
//                 value10.resetAndFetchPendingTaskProvider("CALL_BACK");
//                 // Reset filters or reload data
//               },
//               child: Container(
//                 width: width / 38,
//                 height: height / 17,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.blue, // Replace with `blue3F9D`
//                   boxShadow: [
//                     BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                     BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                   ],
//                 ),
//                 child: Icon(Icons.replay, color: Colors.white, size: width / 50),
//               ),
//             );
//           }
//         ),
//       ],
//     );
//   }
// ),
Widget _buildPagination(BuildContext context) {
  return Consumer<PaginationProvider>(
    builder: (context, paginationProvider, child) {
      final adminController = Provider.of<PendingTasksProvider>(context);
      final int totalItems = adminController.filterpendingTaskList.length;
      final int itemsPerPage = 10;
      final int totalPages = (totalItems / itemsPerPage).ceil();
      final int currentPage = paginationProvider.currentPage;

      print('Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPage');

      return Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width - 32,
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPageButton(
                icon: Icons.chevron_left,
                onPressed: currentPage > 1
                    ? () {
                  print('Previous button pressed, currentPage: $currentPage');
                  paginationProvider.previousPage(totalItems: totalItems);
                }
                    : null,
              ),
              ...List.generate(
                totalPages > 5 ? 5 : totalPages,
                    (index) {
                  int startPage = currentPage > 3 ? currentPage - 2 : 1;
                  if (startPage + 4 > totalPages) startPage = (totalPages - 4).clamp(1, totalPages);
                  final pageNumber = startPage + index;
                  return _buildPageButton(
                    text: pageNumber.toString(),
                    isSelected: pageNumber == currentPage,
                    onPressed: () {
                      print('Selecting page: $pageNumber');
                      paginationProvider.setPage(pageNumber, totalItems: totalItems);
                    },
                  );
                },
              ),
              _buildPageButton(
                icon: Icons.chevron_right,
                onPressed: currentPage < totalPages
                    ? () {
                  print('Next button pressed, currentPage: $currentPage, totalPages: $totalPages');
                  paginationProvider.nextPage(totalItems);
                }
                    : null,
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildPageButton({
  String? text,
  IconData? icon,
  bool isSelected = false,
  VoidCallback? onPressed,
}) {
  print('Building page button: text=$text, isSelected=$isSelected');
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4.0),
    child: GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : whiteFFFF,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: grey9B9B),
        ),
        child: Center(
          child: text != null
              ? Text_Widget(
            text: text,
            fontSize: 16,
            fontweight: FontWeight.w500,
            color: isSelected ? whiteFFFF : black1111,
          )
              : Icon(
            icon,
            color: isSelected ? whiteFFFF : black1111,
            size: 24,
          ),
        ),
      ),
    ),
  );
}