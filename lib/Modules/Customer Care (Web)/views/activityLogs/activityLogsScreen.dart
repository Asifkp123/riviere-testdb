import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Constants/myColors.dart'
    as myColors; // Added in previous step
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../activity_serviceRequest_tab_screen_for-care.dart';
import 'activityLogLocationShiftScreen.dart';
import 'activityLogOnVacation.dart';
import 'activityLogsCallBackScreen.dart';
import 'activityLogsNewConnectionScreen.dart';
import 'activityLogsOtherCallScreen.dart';
import 'activityLogsPhoneOrder.dart';
import 'activityLogsProductReturn.dart';
import 'activityLogsServiceRequestsScreen.dart';
import 'activyLogsTicketRised.dart';
import 'activityLogsCancelledOrderScreen.dart';
import 'widgets/activityLogPaginationWidget.dart';

class Activitylogsscreen extends StatefulWidget {
  const Activitylogsscreen({super.key});

  @override
  State<Activitylogsscreen> createState() => _ActivitiesCustomTabCareWebState();
}

class _ActivitiesCustomTabCareWebState extends State<Activitylogsscreen> {
  int selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        child:
            Consumer<ActivityLogsProvider>(builder: (context, carePro, child) {
          return Column(
            children: [
              sizedBoxHT16,
              Container(
                height: height / 10,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: InkWell(
                              onTap: () {
                                back(context);
                              },
                              child: const Icon(
                                Icons.arrow_back_ios_new,
                                color: grey4F4F,
                                size: 15,
                              )),
                        ),
                        const SizedBox(width: 10),
                        const Text_Widget(
                          text: "Activity Logs",
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: black1111,
                        ),
                        const SizedBox(width: 10),
                        IconDropDown(),
                        const SizedBox(
                          width: 10,
                        ),
                        Consumer<ActivityLogsProvider>(
                          builder: (context, provider, child) {
                            if (provider.dateRanges.isNotEmpty &&
                                !provider.dateRanges
                                    .contains(provider.selectedWeek)) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                provider.selectCusWeekDate(
                                    provider.dateRanges.first);
                              });
                            }
                            if (![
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
                            ].contains(provider.selectedMonth)) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                provider.selectMonth("Select Month");
                              });
                            }

                            return Row(
                              children: [
                                // Calendar Picker - same as your original code
                                Consumer<ActivityLogsProvider>(
                                    builder: (context, pendPro, child) {
                                  return Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              title: const Text(" Date "),
                                              content: SizedBox(
                                                height: 300,
                                                width: 300,
                                                child: SfDateRangePicker(
                                                  selectionMode:
                                                      DateRangePickerSelectionMode
                                                          .range,
                                                  onSelectionChanged: (args) {
                                                    if (args.value
                                                        is PickerDateRange) {
                                                      pendPro
                                                          .setActivityAllDate(
                                                              args);
                                                    }
                                                  },
                                                  initialSelectedRange:
                                                      PickerDateRange(
                                                          pendPro.fromDate,
                                                          pendPro.toDate),
                                                  maxDate: DateTime.now(),
                                                ),
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(context),
                                                  child: const Text("OK"),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    pendPro
                                                        .setActivityAllDateClear();
                                                  },
                                                  child: const Text("Clear"),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                        child: Container(
                                          height: 35,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 8),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: Color(0xfff9B9B9B)),
                                            borderRadius:
                                                BorderRadius.circular(30),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(Icons.calendar_month,
                                                  size: 16,
                                                  color: Colors.black),
                                              const SizedBox(width: 5),
                                              Text(
                                                pendPro.fromDate != null &&
                                                        pendPro.toDate != null
                                                    ? "${pendPro.fromDate!.day}/${pendPro.fromDate!.month}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day}/${pendPro.toDate!.month}/${pendPro.toDate!.year}"
                                                    : " Date",
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.black),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                                sizedBoxWT10,

                                // Week Dropdown
                                // Container(
                                //   width: width / 9.3,
                                //   height: 35,
                                //   decoration: BoxDecoration(
                                //     color: Colors.white,
                                //     borderRadius: BorderRadius.circular(30),
                                //     border:
                                //         Border.all(color: Color(0xfff9B9B9B)),
                                //   ),
                                //   child: Padding(
                                //     padding: const EdgeInsets.symmetric(
                                //         horizontal: 10),
                                //     child: Center(
                                //       child: DropdownButtonHideUnderline(
                                //         child: DropdownButton2<dynamic>(
                                //           iconStyleData: IconStyleData(
                                //             icon: Icon(
                                //                 Icons
                                //                     .keyboard_arrow_down_outlined,
                                //                 color: cl000000,
                                //                 size: width / 123.42857),
                                //           ),
                                //           isExpanded: true,
                                //           items:
                                //               provider.dateRanges.map((item) {
                                //             return DropdownMenuItem(
                                //               value: item,
                                //               child: Column(
                                //                 crossAxisAlignment:
                                //                     CrossAxisAlignment.start,
                                //                 children: [
                                //                   Text(item,
                                //                       style: TextStyle(
                                //                           fontSize: width / 125,
                                //                           color: cl000000)),
                                //                   const Divider(
                                //                       color: clF2F2F2,
                                //                       thickness: 1),
                                //                 ],
                                //               ),
                                //             );
                                //           }).toList(),
                                //           value: provider.dateRanges.contains(
                                //                   provider.selectedWeek)
                                //               ? provider.selectedWeek
                                //               : provider.dateRanges.isNotEmpty
                                //                   ? provider.dateRanges.first
                                //                   : null,
                                //           onChanged: (value) {
                                //             provider.selectCusWeekDate(value);
                                //             provider.weekClear();
                                //           },
                                //           buttonStyleData:
                                //               ButtonStyleData(width: width / 8),
                                //           dropdownStyleData: DropdownStyleData(
                                //               maxHeight: height / 3),
                                //           menuItemStyleData: MenuItemStyleData(
                                //               height: height / 12),
                                //           selectedItemBuilder: (context) {
                                //             return provider.dateRanges
                                //                 .map((item) {
                                //               return Container(
                                //                 alignment: Alignment.centerLeft,
                                //                 child: Text(
                                //                   item,
                                //                   style: GoogleFonts.poppins(
                                //                     color:
                                //                         provider.selectedWeek ==
                                //                                 "Select Week"
                                //                             ? cl000000
                                //                             : cl000000,
                                //                     fontWeight: FontWeight.w500,
                                //                     fontSize: width / 125,
                                //                   ),
                                //                 ),
                                //               );
                                //             }).toList();
                                //           },
                                //           onMenuStateChange: (isOpen) {},
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                sizedBoxWT10,

                                // Month Dropdown
                                // Container(
                                //   width: width / 9.3,
                                //   height: 35,
                                //   decoration: BoxDecoration(
                                //     color: Colors.white,
                                //     borderRadius: BorderRadius.circular(30),
                                //     border:
                                //         Border.all(color: Color(0xfff9B9B9B)),
                                //   ),
                                //   child: Padding(
                                //     padding: const EdgeInsets.symmetric(
                                //         horizontal: 10),
                                //     child: Center(
                                //       child: DropdownButtonHideUnderline(
                                //         child: DropdownButton2<dynamic>(
                                //           iconStyleData: IconStyleData(
                                //             icon: Icon(
                                //                 Icons
                                //                     .keyboard_arrow_down_outlined,
                                //                 color: cl000000,
                                //                 size: width / 120),
                                //           ),
                                //           isExpanded: true,
                                //           items: [
                                //             "Select Month",
                                //             "January",
                                //             "February",
                                //             "March",
                                //             "April",
                                //             "May",
                                //             "June",
                                //             "July",
                                //             "August",
                                //             "September",
                                //             "October",
                                //             "November",
                                //             "December"
                                //           ].map((item) {
                                //             return DropdownMenuItem(
                                //               value: item,
                                //               child: Column(
                                //                 crossAxisAlignment:
                                //                     CrossAxisAlignment.start,
                                //                 children: [
                                //                   Text(item,
                                //                       style: TextStyle(
                                //                           fontSize: width / 125,
                                //                           color: cl000000)),
                                //                   const Divider(
                                //                       color: clF2F2F2,
                                //                       thickness: 1),
                                //                 ],
                                //               ),
                                //             );
                                //           }).toList(),
                                //           value: [
                                //             "Select Month",
                                //             "January",
                                //             "February",
                                //             "March",
                                //             "April",
                                //             "May",
                                //             "June",
                                //             "July",
                                //             "August",
                                //             "September",
                                //             "October",
                                //             "November",
                                //             "December"
                                //           ].contains(provider.selectedMonth)
                                //               ? provider.selectedMonth
                                //               : "Select Month",
                                //           onChanged: (value) {
                                //             provider.selectMonth(value);
                                //             provider.monthClear();
                                //           },
                                //           buttonStyleData: ButtonStyleData(
                                //               height: height / 5,
                                //               width: width / 8),
                                //           dropdownStyleData: DropdownStyleData(
                                //               maxHeight: height / 3),
                                //           menuItemStyleData:
                                //               const MenuItemStyleData(),
                                //           selectedItemBuilder: (context) {
                                //             return [
                                //               "Select Month",
                                //               "January",
                                //               "February",
                                //               "March",
                                //               "April",
                                //               "May",
                                //               "June",
                                //               "July",
                                //               "August",
                                //               "September",
                                //               "October",
                                //               "November",
                                //               "December"
                                //             ].map((item) {
                                //               return Container(
                                //                 height: height / 18,
                                //                 alignment: Alignment.centerLeft,
                                //                 child: Text(
                                //                   item,
                                //                   style: GoogleFonts.poppins(
                                //                     color:
                                //                         provider.selectedMonth ==
                                //                                 "Select Month"
                                //                             ? cl000000
                                //                             : cl000000,
                                //                     fontWeight: FontWeight.w500,
                                //                     fontSize: width / 125,
                                //                   ),
                                //                 ),
                                //               );
                                //             }).toList();
                                //           },
                                //           onMenuStateChange: (isOpen) {},
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                // sizedBoxWT10,
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                    Consumer<ActivityLogsProvider>(
                        builder: (context, provider, child) {
                      return Row(
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            onPressed: () {
                              provider.applyInitalActivityLogs(
                                  provider.tabOptions[provider.selectedTabIndex]
                                      ['tab']);
                            },
                            child: Container(
                              width: width / 11.5,
                              height: 35,
                              decoration: BoxDecoration(
                                // color: blue3F9D,
                                color: provider.isActivityLogsFilterActive
                                    ? blue3F9D
                                    : Colors.grey,

                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2)),
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 6,
                                      spreadRadius: -0.25,
                                      offset: const Offset(0, 4)),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.search,
                                      color: whiteFFFF, size: width / 50),
                                  sizedBoxWT5,
                                  Text_Widget(
                                      text: "Search",
                                      fontSize: width / 118,
                                      fontweight: wt500,
                                      color: Colors.white),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          // Reset Button
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            onPressed: () {

                                provider.resetAndFetchActivityLogProvider(
                                    provider.tabOptions[provider.selectedTabIndex]
                                        ['tab']);
                            },
                            child: Container(
                              width: width / 40,
                              height: height / 17,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2)),
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 6,
                                      spreadRadius: -0.25,
                                      offset: const Offset(0, 4)),
                                ],
                              ),
                              child: Icon(Icons.replay,
                                  color: whiteFFFF, size: width / 50),
                            ),
                          ),
                          sizedBoxWT20,
                          InkWell(
                            onTap: () {
                              print("Tapped Ticket");
                              provider.exportActivityReportToExcel(
                                  provider.tabOptions[provider.selectedTabIndex]
                                      ['tab']);
                            },
                            child: Container(
                              height: height / 17,
                              width: 30,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2)),
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 6,
                                      spreadRadius: -0.25,
                                      offset: const Offset(0, 4)),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/excel icon.png",
                                    scale: 4.5,
                                    color: Colors.black,
                                  ),
                                  // sizedBoxWT5,
                                  // Text_Widget(text: "Download", fontSize: width / 108, fontweight: wt500, color: Colors.white),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    })
                  ],
                ),
              ),
              sizedBoxHT16,
              Expanded(
                child: IndexedStack(index: carePro.selectedTabIndex, children: [
                  TabContent(tabName: "All"), // Index 10
                  TabContent(tabName: "Call Back"), // Index 0
                  TabContent(tabName: "Tickets Raised"), // Index 1
                  TabContent(tabName: "Phone Orders"), // Index 2
                  TabContent(tabName: "Location Shifted"), // Index 3
                  TabContent(tabName: "On vacation"), // Index 4
                  TabContent(tabName: "Return Product"), // Index 5
                  TabContent(tabName: "Other"), // Index 6
                  TabContent(tabName: "New Connection"), // Index 7
                  TabContent(tabName: "Service Request"), // Index 8
                  TabContent(tabName: "Cancelled Orders"), // Index 9
                ]),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildTab({
    required String label,
    required int index,
    required String image,
    required double iconsize,
    required Function() ontap,
  }) {
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTabIndex = index;
          print("kjlsmdkasx00");
          ontap();
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selectedTabIndex == index ? blue8ED0 : Colors.white,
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
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Image.asset(
              image,
              scale: iconsize,
              color: selectedTabIndex == index ? Colors.white : grey5454,
            ),
            sizedBoxWT5,
            Text(
              label,
              style: TextStyle(
                fontSize: width / 105,
                color: selectedTabIndex == index ? Colors.white : grey5454,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TabContent extends StatelessWidget {
  final String tabName;

  TabContent({required this.tabName});
  ScrollController verticalScrollCT = ScrollController();
  @override
  Widget build(BuildContext context) {
    print(tabName);
    print("tabNametabName");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    switch (tabName) {
      case "Tickets Raised":
        return ActivityLogsTicketRisedScreen();
      case "Call Back":
        return Activitylogscallbackscreen();
      case "Phone Orders":
        return Activitylogsphoneorder();
      case "Location Shifted":
        return ActivityLogLocationShiftScreen();
      case "On vacation":
        return ActivityLogOnVacation();
      case "Other":
        return Activitylogsothercallscreen();
      case "Service Request":
        return ActivitylogsServiceRequestsScreen();
      case "New Connection":
        return ActivityLogsNewConnectionScreen();
      case "Return Product":
        return ActivityLogsProductReturn();
      case "Cancelled Orders":
        return ActivityLogsCancelledOrderScreen();
      case "All":
        return AllActivityLogsScreen();
      default:
        print("No matching tab for: $tabName");
        return SizedBox();
    }
  }
}

class IconDropDown extends StatefulWidget {
  IconDropDown({super.key});

  @override
  State<IconDropDown> createState() => _IconDropDownState();
}

class _IconDropDownState extends State<IconDropDown> {
  @override
  Widget build(BuildContext context) {
    ActivityLogsProvider pro =
        Provider.of<ActivityLogsProvider>(context, listen: false);
    return Container(
      height: 35,
      width: 180,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xfff9B9B9B)),
        borderRadius: BorderRadius.circular(30),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: pro.selectedTabIndex,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: wt400,
            color: Colors.black,
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
          isExpanded: true,
          items: [
            DropdownMenuItem<int>(
              value: -1,
              enabled: false,
              child: SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Call Type',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                        onTap: () {
                          back(context);
                        },
                        child: const Icon(Icons.close,
                            size: 16, color: Colors.black)),
                  ],
                ),
              ),
            ),
            ...pro.tabOptions.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> option = entry.value;
              return DropdownMenuItem<int>(
                value: index,
                child: Row(
                  children: [
                    Image.asset(
                      option['Image'],
                      width: 14,
                      height: 14,
                      color: Colors.black,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      option['label'],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
          onChanged: (int? newIndex) {
            if (newIndex != null && newIndex != -1) {
              setState(() {
                pro.selectedTabIndex = newIndex;
                  pro.tabOptions[newIndex]['action'](pro);
              });
            }
          },
        ),
      ),
    );
  }
}

class AllActivityLogsScreen extends StatelessWidget {
  AllActivityLogsScreen({super.key});

  final ScrollController _verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Column(
          children: [
            sizedBoxHT16,
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                height: height / 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Flexible(
                      fit: FlexFit.tight,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header row
                            Container(
                              decoration: BoxDecoration(
                                color: tableblue,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              height: 54,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: width / 14,
                                    child: Text(
                                      '  SL.No',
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
                                      'Agent Name',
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
                                      'Customer Name',
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: width / 120,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 8,
                                    child: Text(
                                      'Call Type',
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: width / 120,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 8,
                                    child: Text(
                                      'Date',
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: width / 120,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 8,
                                    child: Text(
                                      'Time',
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
                                      'Status',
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
                            // Data rows
                            Flexible(
                              fit: FlexFit.tight,
                              child: Scrollbar(
                                controller: _verticalScrollCT,
                                scrollbarOrientation: ScrollbarOrientation.right,
                                thumbVisibility: true,
                                thickness: 8,
                                child: SingleChildScrollView(
                                  controller: _verticalScrollCT,
                                  scrollDirection: Axis.vertical,
                                  child: Consumer<ActivityLogsProvider>(
                                    builder: (context, tValue, _) {
                                      if (tValue.isLoadingFetchactivityLogs) {
                                        return Container(
                                          height: height / 2,
                                          width: width,
                                          alignment: Alignment.center,
                                          child: const CircularProgressIndicator(
                                            color: Colors.blue,
                                          ),
                                        );
                                      }
                                      if (tValue.activityLogsList.isEmpty) {
                                        return Container(
                                          height: height / 2,
                                          width: width,
                                          alignment: Alignment.center,
                                          child: Text(
                                            'No records found',
                                            style: GoogleFonts.poppins(
                                              color: Colors.black54,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 80,
                                            ),
                                          ),
                                        );
                                      }
                                      return Table(
                                        columnWidths: {
                                          0: FixedColumnWidth(width / 14),
                                          1: FixedColumnWidth(width / 7),
                                          2: FixedColumnWidth(width / 7),
                                          3: FixedColumnWidth(width / 8),
                                          4: FixedColumnWidth(width / 8),
                                          5: FixedColumnWidth(width / 8),
                                          6: FixedColumnWidth(width / 7),
                                        },
                                        children: List.generate(
                                          tValue.activityLogsList.length,
                                          (index) {
                                            final activity =
                                                tValue.activityLogsList[index];
                                            final colorRow =
                                                index.isEven ? Colors.white : whiteF4F4;
                                            return TableRow(
                                              decoration:
                                                  BoxDecoration(color: colorRow),
                                              children: [
                                                _tableCell(
                                                    '  ${activity.sl}', width, height),
                                                _tableCell(
                                                    activity.agentName, width, height),
                                                _tableCell(
                                                    activity.customerName, width, height),
                                                _callTypeCell(
                                                    activity.callType, width, height),
                                                _tableCell(
                                                    activity.date, width, height),
                                                _tableCell(
                                                    activity.time, width, height),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Container(
                                                      width: width / 18,
                                                      height: height / 26,
                                                      decoration: BoxDecoration(
                                                        color: activity.calledStatus
                                                                    .trim()
                                                                    .toLowerCase() ==
                                                                'completed'
                                                            ? webFC7
                                                            : webBC8,
                                                        borderRadius:
                                                            BorderRadius.circular(12),
                                                      ),
                                                      child: Center(
                                                        child: Text_Widget(
                                                          text: activity.calledStatus,
                                                          fontSize: width / 135,
                                                          color: Colors.black,
                                                          fontweight: FontWeight.w500,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const ActivityLogPaginationWidget(callType: "All"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TableCell _tableCell(String text, double width, double height) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: height / 15,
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

  /// Renders a small colored badge showing the call type label.
  TableCell _callTypeCell(String callType, double width, double height) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: height / 15,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFFE3F2FD),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF90CAF9)),
          ),
          child: Text(
            _formatCallType(callType),
            style: GoogleFonts.poppins(
              color: const Color(0xFF1565C0),
              fontWeight: FontWeight.w500,
              fontSize: width / 140,
            ),
          ),
        ),
      ),
    );
  }

  String _formatCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'CALL_BACK':
        return 'Call Back';
      case 'TICKET':
        return 'Ticket';
      case 'PHONEORDER':
        return 'Phone Order';
      case 'SHIFT_LOCATION':
        return 'Location Shift';
      case 'MARK VACATION':
        return 'On Vacation';
      case 'PRODUCT RETURN':
        return 'Return Product';
      case 'OTHERCALL':
        return 'Other';
      case 'NEW_CONNECTION':
        return 'New Connection';
      case 'SERVICE_REQUEST':
        return 'Service Request';
      case 'CANCELLED_ORDER':
        return 'Cancelled Order';
      default:
        return callType;
    }
  }
}
