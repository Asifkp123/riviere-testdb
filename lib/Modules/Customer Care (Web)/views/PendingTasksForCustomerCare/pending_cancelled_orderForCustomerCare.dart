import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';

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
class PendingCancelledOrderforcustomercare extends StatefulWidget {
  const PendingCancelledOrderforcustomercare({super.key});

  @override

  State<PendingCancelledOrderforcustomercare> createState() => _PendingCancelledOrderforcustomercareState();
}

class _PendingCancelledOrderforcustomercareState extends State<PendingCancelledOrderforcustomercare> {
  @override

  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("CANCELLED_ORDER");
    });
  }
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;

    final height = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    return LayoutBuilder(
      builder: (context, constraints) {
        return  Flexible(
          fit: FlexFit.tight,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child:SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Padding(
                padding: const EdgeInsets.all(standardPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Consumer<PendingTasksProvider>(
                        builder: (context,provider,child) {
                          return Row(
                            children: [
                              Container(
                                width: width / 5.5,
                                height: height / 17,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: Colors.grey), // Replace with `grey9B9B`
                                  boxShadow: [
                                    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                    BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                  ],
                                ),
                                child: TextFormField(
                                  controller: provider.pendingSearchController,
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
                                    hintText: "Search Customer Name, ID",
                                    hintStyle: TextStyle(color: Colors.grey, fontSize: width / 125),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5), // Replace with `sizedBoxWT5`
                              Consumer<PendingTasksProvider>(
                                builder: (context, value, child) {
                                  return ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    ),
                                    onPressed: () => value.selectCusFromDate(context),
                                    child: Container(
                                      width: width / 9.3,
                                      height: height / 17,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(color: Colors.grey),
                                        boxShadow: [
                                          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                                          const SizedBox(width: 8),
                                          Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 5),
                              Consumer<PendingTasksProvider>(
                                builder: (context, value, child) {
                                  return ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    ),
                                    onPressed: () => value.selectCusToDate(context),
                                    child: Container(
                                      width: width / 9.3,
                                      height: height / 17,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(color: Colors.grey),
                                        boxShadow: [
                                          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                                          const SizedBox(width: 8),
                                          Text( formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 5),

                              Consumer<PendingTasksProvider>(
                                  builder: (context, cu, _) {
                                    return Consumer<PendingTasksProvider>(
                                        builder: (context, val, child) {
                                          return Container(
                                            width: width / 9.3,
                                            height: height / 17,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(30),
                                              border: Border.all(color: Colors.grey),
                                              boxShadow: [
                                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                              ],
                                            ),
                                            child:  Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 10),
                                              child: Center(
                                                child: Consumer<PendingTasksProvider>(
                                                  builder:
                                                      (context, dropdownState, child) {
                                                    if (dropdownState
                                                        .dateRanges.isNotEmpty &&
                                                        !dropdownState.dateRanges
                                                            .contains(dropdownState
                                                            .selectedWeek)) {
                                                      dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
                                                    }
                                                    return DropdownButtonHideUnderline(
                                                      child: DropdownButton2<dynamic>(
                                                        iconStyleData: IconStyleData(
                                                          icon: Icon(
                                                            Icons
                                                                .keyboard_arrow_down_outlined,
                                                            color: cl000000,
                                                            size: width / 123.42857,
                                                          ),
                                                        ),
                                                        isExpanded: true,
                                                        items: dropdownState.dateRanges
                                                            .map((item) {
                                                          return DropdownMenuItem(
                                                            value: item,
                                                            child: Column(
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              children: [
                                                                Text(
                                                                  item,
                                                                  style: TextStyle(
                                                                    fontSize: width / 125,
                                                                    color: cl000000,
                                                                  ),
                                                                ),
                                                                const Divider(
                                                                  color: clF2F2F2,
                                                                  thickness: 1,
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        }).toList(),
                                                        value: dropdownState.selectedWeek,
                                                        onChanged: (value) {
                                                          dropdownState.selectCusWeekDate(value);
                                                          dropdownState.weekClear();
                                                        },
                                                        buttonStyleData: ButtonStyleData(
                                                          // height: height / 18,
                                                          width: width / 8,
                                                        ),
                                                        dropdownStyleData:
                                                        DropdownStyleData(
                                                          maxHeight: height / 3,
                                                        ),
                                                        menuItemStyleData:
                                                        MenuItemStyleData(
                                                          height: height / 12,
                                                        ),
                                                        selectedItemBuilder:
                                                            (BuildContext context) {
                                                          return dropdownState.dateRanges
                                                              .map((item) {
                                                            return Container(
                                                              // height: height /
                                                              //     18,
                                                              // Ensuring the selected item text height matches
                                                              alignment:
                                                              Alignment.centerLeft,
                                                              child: Text(
                                                                item,
                                                                style:
                                                                GoogleFonts.poppins(
                                                                  color: dropdownState
                                                                      .selectedWeek ==
                                                                      "Select Week"
                                                                      ? clB4B4B4
                                                                      : cl000000,
                                                                  fontWeight:
                                                                  FontWeight.w500,
                                                                  fontSize: width / 125,
                                                                ),
                                                              ),
                                                            );
                                                          }).toList();
                                                        },
                                                        onMenuStateChange: (isOpen) {
                                                          if (!isOpen) {}
                                                        },
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        });
                                  }),

                              const SizedBox(width: 5),
                              Consumer<PendingTasksProvider>(
                                  builder: (context, cu, _) {
                                    return Consumer<PendingTasksProvider>(
                                        builder: (context, val, child) {
                                          return  Container(
                                              width: width / 9.3,
                                              height: height / 17,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(30),
                                                border: Border.all(color: Colors.grey),
                                                boxShadow: [
                                                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                                  BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                                ],
                                              ),
                                              child:  Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                                child: Center(
                                                  child:Consumer<PendingTasksProvider>(
                                                    builder:
                                                        (context, dropdownState, child) {
                                                      List<String> months = [
                                                        "Select Month",
                                                        "January",
                                                        "February",
                                                        "March",
                                                        "April",
                                                        "May",
                                                        "June",
                                                        "July",
                                                        "August",
                                                        "September",
                                                        "October",
                                                        "November",
                                                        "December"
                                                      ];
                                                      if (months.isNotEmpty &&
                                                          !months.contains(dropdownState
                                                              .selectedMonth)) {
                                                        dropdownState
                                                            .selectMonth(months.first);
                                                      }
                                                      return DropdownButtonHideUnderline(
                                                        child: DropdownButton2<dynamic>(
                                                          iconStyleData: IconStyleData(
                                                            icon: Icon(
                                                              Icons
                                                                  .keyboard_arrow_down_outlined,
                                                              color: cl000000,
                                                              size: width / 120,
                                                            ),
                                                          ),
                                                          isExpanded: true,
                                                          items: months.map((item) {
                                                            return DropdownMenuItem(
                                                              value: item,
                                                              child: Column(
                                                                mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                                crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                                children: [
                                                                  Text(
                                                                    item,
                                                                    style: TextStyle(
                                                                      fontSize: width / 125,
                                                                      color: cl000000,
                                                                    ),
                                                                  ),
                                                                  const Divider(
                                                                    color: clF2F2F2,
                                                                    thickness: 1,
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          }).toList(),
                                                          value:
                                                          dropdownState.selectedMonth,
                                                          onChanged: (value) {
                                                            dropdownState
                                                                .selectMonth(value);
                                                            dropdownState.monthClear();
                                                          },
                                                          buttonStyleData: ButtonStyleData(
                                                            height: height / 5,
                                                            width: width / 8,
                                                          ),
                                                          dropdownStyleData:
                                                          DropdownStyleData(
                                                            maxHeight: height / 3,
                                                          ),
                                                          menuItemStyleData:
                                                          const MenuItemStyleData(
                                                            // height: height / 18,
                                                          ),
                                                          selectedItemBuilder:
                                                              (BuildContext context) {
                                                            return months.map((item) {
                                                              return Container(
                                                                height: height /
                                                                    18, // Ensuring the selected item text height matches
                                                                alignment:
                                                                Alignment.centerLeft,
                                                                child: Text(
                                                                  item,
                                                                  style:
                                                                  GoogleFonts.poppins(
                                                                    color: dropdownState
                                                                        .selectedMonth == "Select Month"
                                                                        ? clB4B4B4
                                                                        : cl000000,
                                                                    fontWeight: FontWeight.w500,
                                                                    fontSize: width / 125,
                                                                  ),
                                                                ),
                                                              );
                                                            }).toList();
                                                          },
                                                          onMenuStateChange: (isOpen) {
                                                            if (!isOpen) {}
                                                          },
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ));
                                        });
                                  }),

                              sizedBoxWT5,
                              sizedBoxWT5,
                              Consumer<PendingTasksProvider>(
                                builder: (context, value100, child) {
                                  return buildDropdownField(
                                    'Select region',
                                    value100.regionModelList.map((e) => e.regionName).toList(),
                                    value100.selectedPendingTaskRegion,
                                        (value) {
                                      value100.selectedPendingTaskRegion.value = value;
                                      value100.fetchRoutesByRegion(value!);
                                      print("Selected status: $value");
                                    },
                                    width / 9.3,
                                    height / 17,
                                    baseIconSize,
                                    baseFontSize,
                                  );
                                },
                              ),
                              sizedBoxWT5,
                              Consumer<PendingTasksProvider>(
                                builder: (context, value123, child) {
                                  return buildDropdownField(
                                    'Select Route',
                                    value123.routeList,
                                    value123.selectedPendingTaskRoute, (value) {
                                    value123.selectedPendingTaskRoute.value = value;
                                    print("Selected status: $value");
                                  },
                                    width / 9.3,
                                    height / 17,
                                    baseIconSize,
                                    baseFontSize,
                                  );
                                },
                              ),
                              sizedBoxWT5,


                              const SizedBox(width: 5),
                              Consumer<PendingTasksProvider>(
                                  builder: (context,value100,child) {
                                    return ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        elevation: 0,
                                        padding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                      ),
                                      onPressed: () {
                                        value100.fetchInitalPendingTasks("CANCELLED_ORDER");

                                        // Implement search logic here using the filter values
                                      },
                                      child: Container(
                                        width: width / 10.7,
                                        height: height / 17,
                                        decoration: BoxDecoration(
                                          color: Colors.blue, // Replace with `blue3F9D`
                                          borderRadius: BorderRadius.circular(28),
                                          boxShadow: [
                                            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                            BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.search, color: Colors.white, size: width / 50),
                                            const SizedBox(width: 5),
                                            Text("Search", style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500, color: Colors.white)),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                              const SizedBox(width: 5),
                              Consumer<PendingTasksProvider>(
                                  builder: (context,value10,child) {
                                    return ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        elevation: 0,
                                        padding: EdgeInsets.zero,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                      ),
                                      onPressed: () {

                                        value10.resetAndFetchPendingTaskProvider("CANCELLED_ORDER");
                                        // Reset filters or reload data
                                      },
                                      child: Container(
                                        width: width / 38,
                                        height: height / 17,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.blue, // Replace with `blue3F9D`
                                          boxShadow: [
                                            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                            BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                          ],
                                        ),
                                        child: Icon(Icons.replay, color: Colors.white, size: width / 50),
                                      ),
                                    );
                                  }
                              ),
                            ],
                          );
                        }
                    ),
                    const SizedBox(height: 20,),
                    Consumer<PendingTasksProvider>(
                      builder: (context, val, _) {
                        final headings = [
                          "SL.No", "Region", "Route", "Customer Name",
                          "Customer ID", "Phone Number", "Customer Message", "Date", "Time",
                          "Forwarded By", "Remarks", "Called By", "Date", "Time",
                          "Status",
                        ];

                        // Map pendingTasks to table rows
                        final List<TableRow> dataRows = [];
                        for (int index = 0; index < val.pendingTaskList.length; index++) {
                          final task = val.pendingTaskList[index];
                          final rowData = [
                            "${index + 1}", // SL.No
                            task.customerRegion,
                            task.customerRoute,
                            task.customerName,
                            task.customerId,
                            task.customerPhoneNumber,
                            task.customerMessage.isEmpty ? "----------" : task.customerMessage,
                            task.date,
                            task.time,
                            task.agentName,
                            task.complaintBrief.isEmpty ? "----------" : task.complaintBrief,
                            task.calledBy, // Placeholder for Called By
                            task.calledDate, // Placeholder for called date
                            task.calledTime, // Placeholder for called time
                            task.calledStatus // Placeholder for Status
                          ];
                          dataRows.add(
                            _buildTableRow(
                              rowData,
                              isHeading: false,
                              isOddRow: index % 2 == 1,
                                rowIndex: index

                            ),
                          );
                        }

                        return SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Table(
                            border: const TableBorder.symmetric(
                              inside: BorderSide(color: Colors.transparent, width: 1),
                            ),
                            columnWidths: {
                              for (int i = 0; i < headings.length; i++) i: const FixedColumnWidth(150),
                            },
                            children: [
                              _buildTableRow(headings, isHeading: true),
                              ...dataRows,
                            ],
                          ),
                        );
                      },
                    ),

                    Consumer<PendingTasksProvider>(
                        builder: (context,val,child) {
                          int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();

                          return Container(
                            height: height / 12,
                            padding: EdgeInsets.only(left: height / 97),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () {
                                    print("Pevioussss");
                                    val.fetchPreviousActivity();
                                  },
                                  child: const Icon(Icons.arrow_back_ios_rounded,size: 15,),
                                ),
                                const SizedBox(width: 20),
                                Row(
                                  children: [
                                    if (val.pendingTaskCurrentPageIndex > 1)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          '1',
                                          style: TextStyle(
                                            fontWeight: 1 == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                            color: 1 == val.pendingTaskCurrentPageIndex ? const Color(0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),
                                    if (val.pendingTaskCurrentPageIndex > 2)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          '2',
                                          style: TextStyle(
                                            fontWeight: 2 == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                            color: 2 == val.pendingTaskCurrentPageIndex ? const Color(0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),

                                    if (val.pendingTaskCurrentPageIndex > 3 && totalPages > 5)
                                      const Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text("..."),
                                      ),

                                    // This condition ensures we only show the previous pages relevant to the current page
                                    if (val.pendingTaskCurrentPageIndex > 3)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          (val.pendingTaskCurrentPageIndex - 2).toString(),
                                          style: TextStyle(
                                            fontWeight: (val.pendingTaskCurrentPageIndex - 2) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                            color: (val.pendingTaskCurrentPageIndex - 2) == val.pendingTaskCurrentPageIndex ? const Color(0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),
                                    if (val.pendingTaskCurrentPageIndex > 2)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          (val.pendingTaskCurrentPageIndex - 1).toString(),
                                          style: TextStyle(
                                            fontWeight: (val.pendingTaskCurrentPageIndex - 1) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                            color: (val.pendingTaskCurrentPageIndex - 1) == val.pendingTaskCurrentPageIndex ? const Color(0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),

                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        val.pendingTaskCurrentPageIndex.toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xffEE2724),
                                        ),
                                      ),
                                    ),

                                    // Make sure to check totalPages to prevent index out of bounds
                                    if (val.pendingTaskCurrentPageIndex < val.pendingTaskCurrentPageIndex)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          (val.pendingTaskCurrentPageIndex + 1).toString(),
                                          style: TextStyle(
                                            fontWeight: (val.pendingTaskCurrentPageIndex + 1) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                            color: (val.pendingTaskCurrentPageIndex + 1) == val.pendingTaskCurrentPageIndex ? const Color(0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),

                                    if (val.pendingTaskCurrentPageIndex < val.pendingTaskCurrentPageIndex - 1)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          (val.pendingTaskCurrentPageIndex + 2).toString(),
                                          style: TextStyle(
                                            fontWeight: (val.pendingTaskCurrentPageIndex + 2) == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                            color: (val.pendingTaskCurrentPageIndex + 2) == val.pendingTaskCurrentPageIndex ? const Color(0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),

                                    if (val.pendingTaskCurrentPageIndex < totalPages - 3)
                                      const Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text("..."),
                                      ),
                                    if (val.pendingTaskCurrentPageIndex > 5)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          val.pendingTaskCurrentPageIndex.toString(),
                                          style: TextStyle(
                                            fontWeight: val.pendingTaskCurrentPageIndex == val.pendingTaskCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
                                            color: val.pendingTaskCurrentPageIndex == val.pendingTaskCurrentPageIndex ? const Color(0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),

                                const SizedBox(width: 20),

                                InkWell(
                                  onTap: () {
                                    print("NEXTtTTTT");
                                    val.fetchNextActivity("TICKET");


                                  },
                                  child: const Icon(Icons.arrow_forward_ios_outlined,size: 15,),
                                ),
                              ],
                            ),
                          );
                        }
                    )

                  ],
                ),
              ),
            ),
          ),
        );


      },
    );
  }

  TableRow _buildTableRow(
      List<String> cells, {
        required bool isHeading,
        bool isOddRow = false,
        int? rowIndex, // Add rowIndex parameter
      }) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.asMap().entries.map((entry) {
        final cell = entry.value;
        final cellIndex = entry.key; // This is the column index
        Widget content;

        // Use Consumer at a higher level to handle both "Pending" and "Completed"
        content = Consumer<PendingTasksProvider>(
          builder: (context, value1, child) {
            // Use rowIndex to access the task

            final task = rowIndex != null ? value1.pendingTaskList[rowIndex] : null;
            if (cell == "Pending") {
              print("sdfsdfsdf");
              return InkWell(
                onTap: () {
                  print(task!.calledStatus);

                  if (task != null) {
                    value1.cancelledOrderAlert(context,task.calledStatus, task.id);

                    // value1.changeCallingStatusCancelledOrder(); // Assume id exists in task
                  }
                },
                child: Container(
                  width: 95,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xff008ED0),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    cell,
                    style: GoogleFonts.poppins(
                      fontWeight: wt500,
                      fontSize: font12,
                      color: clF2F2F2,
                    ),
                  ),
                ),
              );
            } else if (cell == "Completed") {
              return InkWell(
                onTap: () {

                  print("asdffbcccc");

                  if (task != null) {
                    print("lllalaalla");

                    value1.changeCallingStatusCancelledOrder(task.calledStatus, task.id); // Allow status change
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFFC7FFC7),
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
                ),
              );
            } else if (cell == "Called") {
              return Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFADD8E6),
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
      child: Row(
        children: [
          Expanded(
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
          ),
        ],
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