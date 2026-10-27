import 'dart:async';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/all_service_agreementScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/cancelServiceAgreementScreen_new.dart';

import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/cancel_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/extraServiceAgreementScreen_new.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/extra_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/lost_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/new_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/return_service_agreement_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/ServiceAgrementProvider.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/backup.dart';
import '../../Widgets/appbarWidget/navigation_row_widget.dart';
import '../../modalClass/modals.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

// Helper class for Selector
class Tuple2<T1, T2> {
  final T1 item1;
  final T2 item2;
  Tuple2(this.item1, this.item2);
}

String formatAgreementUAETime(DateTime dateTime) {
  String previousFetchedTime = "";
  try {
    int hour = dateTime.hour;
    final String period = hour >= 12 ? "PM" : "AM";
    hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    previousFetchedTime =
        "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";
  } catch (_) {
    previousFetchedTime = "";
  }

  try {
    if (dateTime.millisecondsSinceEpoch == 0) {
      return previousFetchedTime;
    }

    Timestamp getUAETimestamp() {
      final now = dateTime.toUtc();
      final uaeTime = DateTime(
        now.year,
        now.month,
        now.day,
        now.hour + 4,
        now.minute,
        now.second,
        0,
        0,
      );
      return Timestamp.fromMillisecondsSinceEpoch(
        uaeTime.millisecondsSinceEpoch,
      );
    }

    Timestamp ts = getUAETimestamp();
    DateTime uaeDate = ts.toDate();

    String addedTime = "${uaeDate.hour.toString().padLeft(2, '0')}:"
        "${uaeDate.minute.toString().padLeft(2, '0')}:"
        "${uaeDate.second.toString().padLeft(2, '0')}";

    return addedTime;
  } catch (e) {
    return previousFetchedTime;
  }
}


class ServiceAgremenScreen extends StatefulWidget {
  final String fromWhere;

  const ServiceAgremenScreen({required this.fromWhere, super.key});

  @override
  _ServiceAgremenScreenState createState() => _ServiceAgremenScreenState();
}

class _ServiceAgremenScreenState extends State<ServiceAgremenScreen> {
  bool _isLayoutReady = false;
  ServiceAgreementProvider? _cachedServiceProvider;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _cachedServiceProvider =
            Provider.of<ServiceAgreementProvider>(context, listen: false);
        if (_cachedServiceProvider != null) {
          if (_cachedServiceProvider!.fromDate == null ||
              _cachedServiceProvider!.toDate == null) {
            _cachedServiceProvider!.setDefaultTodayDate();
          }
          if (_cachedServiceProvider!.pendingTaskList.isEmpty &&
              !_cachedServiceProvider!.isLoadingFetchpendingTask) {
            _cachedServiceProvider!.fetchCountOfTotalAgreements(
                "ALL", widget.fromWhere, context);
            _cachedServiceProvider!.fetchInitalPendingTasks(
                "ALL", widget.fromWhere, context);
          }
          // Preload regions in background for better performance
          if (_cachedServiceProvider!.regionModelList.isEmpty) {
            Future.microtask(
                () => _cachedServiceProvider!.fetchActivityRegions());
          }
        }
        setState(() {
          _isLayoutReady = true;
        });
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final servicePro = _cachedServiceProvider ??
        Provider.of<ServiceAgreementProvider>(context, listen: false);

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: Column(
          children: [
            Container(
              height: 70,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                children: [
                  IgnorePointer(
                    ignoring: !_isLayoutReady,
                    child: InkWell(
                      onTap: _isLayoutReady ? () => back(context) : null,
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: grey4F4F,
                        size: 15,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text_Widget(
                    text: "Service Agreements",
                    fontSize: 14,
                    fontweight: FontWeight.w600,
                    color: black1111,
                  ),
                  const SizedBox(width: 20),
                  const Expanded(
                    child: SizedBox(
                      height: 60,
                      child: NavigationRowWidget(
                        backgroundColor: Colors.transparent,
                        selectedItemColor: Colors.white,
                        unselectedItemColor: Colors.white70,
                        textColor: Colors.white,
                        brandName: "Rivière",
                        selectedPage: "Agreements",
                        padding:
                            EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        brandSpacing: 50,
                        from: "Table",
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                const SizedBox(width: 10),
                IconDropDown(fromWhere: widget.fromWhere),
                sizedBoxWT5,
                SizedBox(
                  height: 40,
                  width: 210,
                  child: TextFormField(
                    controller: servicePro.pendingSearchController,
                    // onChanged: (value) {
                    //   // carePro.activitySearchController.text = value;
                    // },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search,
                          color: Colors.grey, size: 20),
                      hintText: "Search Customer Name , Id",
                      hintStyle: GoogleFonts.poppins(
                        color: const Color(0xFF545454),
                        fontWeight: FontWeight.w500,
                        fontSize: width / 125,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide:
                        BorderSide(color: Colors.grey.shade400),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide:
                        BorderSide(color: Colors.grey.shade400),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.grey.shade400),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                    ),
                  ),
                ),
                sizedBoxWT5,
                Selector<ServiceAgreementProvider,
                    Tuple2<DateTime?, DateTime?>>(
                  selector: (context, provider) =>
                      Tuple2(provider.fromDate, provider.toDate),
                  builder: (context, dateRange, child) {
                    return LayoutBuilder(
                      builder: (context, constraints) {
                        return IgnorePointer(
                          ignoring: !_isLayoutReady,
                          child: GestureDetector(
                            onTap: constraints.maxWidth > 0 && _isLayoutReady
                                ? () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        bool isManual = false;

                                        final startController =
                                            TextEditingController(
                                          text: dateRange.item1 != null
                                              ? "${dateRange.item1!.day.toString().padLeft(2, '0')}/${dateRange.item1!.month.toString().padLeft(2, '0')}/${dateRange.item1!.year}"
                                              : "",
                                        );
                                        final endController =
                                            TextEditingController(
                                          text: dateRange.item2 != null
                                              ? "${dateRange.item2!.day.toString().padLeft(2, '0')}/${dateRange.item2!.month.toString().padLeft(2, '0')}/${dateRange.item2!.year}"
                                              : "",
                                        );

                                        return StatefulBuilder(
                                          builder: (context, setState) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              title: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    isManual
                                                        ? "Enter Dates"
                                                        : "Date",
                                                    style: const TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(
                                                      isManual
                                                          ? Icons.calendar_today
                                                          : Icons.edit,
                                                      color: Colors.blue,
                                                    ),
                                                    onPressed: () => setState(
                                                        () => isManual =
                                                            !isManual),
                                                  ),
                                                ],
                                              ),
                                              content: SizedBox(
                                                height: 300,
                                                width: 300,
                                                child: isManual
                                                    ? Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          const SizedBox(
                                                              height: 20),
                                                          TextField(
                                                            controller:
                                                                startController,
                                                            keyboardType:
                                                                TextInputType
                                                                    .datetime,
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .digitsOnly, // Only allow numbers
                                                              LengthLimitingTextInputFormatter(
                                                                  10), // Max DD/MM/YYYY = 10 chars
                                                              DateInputFormatter(), // Auto-insert slashes
                                                            ],
                                                            decoration:
                                                                InputDecoration(
                                                              labelText:
                                                                  "From Date (DD/MM/YYYY)",
                                                              hintText:
                                                                  "DD/MM/YYYY",
                                                              border:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                              ),
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              height: 20),
                                                          TextField(
                                                            controller:
                                                                endController,
                                                            keyboardType:
                                                                TextInputType
                                                                    .datetime,
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .digitsOnly,
                                                              LengthLimitingTextInputFormatter(
                                                                  10),
                                                              DateInputFormatter(),
                                                            ],
                                                            decoration:
                                                                InputDecoration(
                                                              labelText:
                                                                  "To Date (DD/MM/YYYY)",
                                                              hintText:
                                                                  "DD/MM/YYYY",
                                                              border:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    : SfDateRangePicker(
                                                        maxDate: DateTime.now(),
                                                        selectionMode:
                                                            DateRangePickerSelectionMode
                                                                .range,
                                                        onSelectionChanged:
                                                            (DateRangePickerSelectionChangedArgs
                                                                args) {
                                                          if (args.value
                                                              is PickerDateRange) {
                                                            servicePro
                                                                .setActivityAllDate(
                                                                    args);
                                                          }
                                                        },
                                                        initialSelectedRange:
                                                            PickerDateRange(
                                                          dateRange.item1,
                                                          dateRange.item2,
                                                        ),
                                                      ),
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    servicePro
                                                        .setActivityAllDateClear();
                                                    Navigator.pop(context);
                                                  },
                                                  child: const Text(
                                                    "Clear",
                                                    style: TextStyle(
                                                        color: Colors.grey),
                                                  ),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    if (isManual) {
                                                      try {
                                                        List<String> d1 =
                                                            startController.text
                                                                .split('/');
                                                        List<String> d2 =
                                                            endController.text
                                                                .split('/');

                                                        DateTime start =
                                                            DateTime(
                                                          int.parse(d1[2]),
                                                          int.parse(d1[1]),
                                                          int.parse(d1[0]),
                                                        );
                                                        DateTime end = DateTime(
                                                          int.parse(d2[2]),
                                                          int.parse(d2[1]),
                                                          int.parse(d2[0]),
                                                        );

                                                        servicePro
                                                            .setActivityAllDate(
                                                          DateRangePickerSelectionChangedArgs(
                                                            PickerDateRange(
                                                                start, end),
                                                          ),
                                                        );
                                                      } catch (e) {
                                                        debugPrint(
                                                            "Invalid date format entered");
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          const SnackBar(
                                                            content: Text(
                                                                "Invalid date format! Use DD/MM/YYYY"),
                                                            backgroundColor:
                                                                Colors.red,
                                                          ),
                                                        );
                                                        return;
                                                      }
                                                    }
                                                    Navigator.pop(context);
                                                  },
                                                  child: const Text(
                                                    "OK",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                    );
                                  }
                                : null,
                            child: Container(
                              height: 40,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade400),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.calendar_month,
                                      size: 16, color: Colors.black26),
                                  const SizedBox(width: 5),
                                  Text(
                                    dateRange.item1 != null &&
                                            dateRange.item2 != null
                                        ? "${dateRange.item1!.day.toString().padLeft(2, '0')}/${dateRange.item1!.month.toString().padLeft(2, '0')}/${dateRange.item1!.year} - ${dateRange.item2!.day.toString().padLeft(2, '0')}/${dateRange.item2!.month.toString().padLeft(2, '0')}/${dateRange.item2!.year}"
                                        : " Date ",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: dateRange.item1 != null &&
                                              dateRange.item2 != null
                                          ? Colors.black
                                          : grey9B9B,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
                sizedBoxWT5,
                // Selector<ServiceAgreementProvider, String>(
                //   selector: (context, provider) =>
                //       provider.selectedMonth ?? 'Select Month',
                //   builder: (context, selectedMonth, child) {
                //     const months = [
                //       "Select Month",
                //       "January",
                //       "February",
                //       "March",
                //       "April",
                //       "May",
                //       "June",
                //       "July",
                //       "August",
                //       "September",
                //       "October",
                //       "November",
                //       "December"
                //     ];
                //     return Container(
                //       width: width / 7,
                //       height: 40,
                //       decoration: BoxDecoration(
                //         color: Colors.white,
                //         borderRadius: BorderRadius.circular(30),
                //         border: Border.all(color: Colors.grey.shade400),
                //       ),
                //       child: Padding(
                //         padding: const EdgeInsets.symmetric(horizontal: 10),
                //         child: Center(
                //           child: DropdownButtonHideUnderline(
                //             child: DropdownButton2<String>(
                //               iconStyleData: const IconStyleData(
                //                 icon: Icon(
                //                   Icons.keyboard_arrow_down_outlined,
                //                   color: grey4F4F,
                //                   size: 20,
                //                 ),
                //               ),
                //               isExpanded: true,
                //               items: months.map((item) {
                //                 return DropdownMenuItem(
                //                   value: item,
                //                   child: Column(
                //                     mainAxisAlignment:
                //                         MainAxisAlignment.spaceBetween,
                //                     crossAxisAlignment:
                //                         CrossAxisAlignment.start,
                //                     children: [
                //                       Text(
                //                         item,
                //                         style: const TextStyle(
                //                           fontSize: 14,
                //                           color: cl000000,
                //                         ),
                //                       ),
                //                       const Divider(
                //                         color: clF2F2F2,
                //                         thickness: 1,
                //                       ),
                //                     ],
                //                   ),
                //                 );
                //               }).toList(),
                //               value: selectedMonth,
                //               onChanged: _isLayoutReady
                //                   ? (value) {
                //                       try {
                //                         // Execute immediately without delay
                //                         servicePro.selectMonth(value!);
                //                         print("fffffffffffffffffff $value");
                //                         servicePro.updateWeeksForMonth(value);
                //                         servicePro.monthClear();
                //                       } catch (e) {
                //                         print("Error in month selection: $e");
                //                       }
                //                     }
                //                   : null,
                //               buttonStyleData:
                //                   ButtonStyleData(width: width / 8),
                //               dropdownStyleData:
                //                   DropdownStyleData(maxHeight: height / 3),
                //               menuItemStyleData: const MenuItemStyleData(),
                //               selectedItemBuilder: (BuildContext context) {
                //                 return months.map((item) {
                //                   return Container(
                //                     alignment: Alignment.centerLeft,
                //                     child: Text(
                //                       item,
                //                       style: TextStyle(
                //                         fontFamily: 'Poppins',
                //                         color: selectedMonth == "Select Month"
                //                             ? clB4B4B4
                //                             : cl000000,
                //                         fontWeight: FontWeight.w500,
                //                         fontSize: 14,
                //                       ),
                //                     ),
                //                   );
                //                 }).toList();
                //               },
                //             ),
                //           ),
                //         ),
                //       ),
                //     );
                //   },
                // ),
                // sizedBoxWT5,
                // Selector<ServiceAgreementProvider,
                //     Tuple2<String, List<String>>>(
                //   selector: (context, provider) => Tuple2(
                //     provider.selectedWeek ?? 'Select Week',
                //     provider.dateRangesdd,
                //   ),
                //   builder: (context, data, child) {
                //     final selectedWeek = data.item1;
                //     final weekList = data.item2;
                //
                //     return Container(
                //       width: width / 7,
                //       height: 40,
                //       decoration: BoxDecoration(
                //         color: Colors.white,
                //         borderRadius: BorderRadius.circular(30),
                //         border: Border.all(color: Colors.grey.shade400),
                //       ),
                //       child: Padding(
                //         padding: const EdgeInsets.symmetric(horizontal: 10),
                //         child: Center(
                //           child: DropdownButtonHideUnderline(
                //             child: DropdownButton2<String>(
                //               iconStyleData: const IconStyleData(
                //                 icon: Icon(
                //                   Icons.keyboard_arrow_down_outlined,
                //                   color: grey4F4F,
                //                   size: 20,
                //                 ),
                //               ),
                //               isExpanded: true,
                //               items: weekList.map((item) {
                //                 return DropdownMenuItem(
                //                   value: item,
                //                   child: Column(
                //                     mainAxisAlignment:
                //                         MainAxisAlignment.spaceBetween,
                //                     crossAxisAlignment:
                //                         CrossAxisAlignment.start,
                //                     children: [
                //                       Text(
                //                         item,
                //                         style: const TextStyle(
                //                           fontSize: 14,
                //                           color: cl000000,
                //                         ),
                //                       ),
                //                       const Divider(
                //                         color: clF2F2F2,
                //                         thickness: 1,
                //                       ),
                //                     ],
                //                   ),
                //                 );
                //               }).toList(),
                //               value: selectedWeek,
                //               onChanged: _isLayoutReady
                //                   ? (value) {
                //                       try {
                //                         servicePro.selectCusWeekDate(value!);
                //                         servicePro.weekClear();
                //                       } catch (e) {
                //                         print("Error in week selection: $e");
                //                       }
                //                     }
                //                   : null,
                //               buttonStyleData:
                //                   ButtonStyleData(width: width / 8),
                //               dropdownStyleData:
                //                   DropdownStyleData(maxHeight: height / 3),
                //               menuItemStyleData:
                //                   MenuItemStyleData(height: height / 12),
                //               selectedItemBuilder: (BuildContext context) {
                //                 return weekList.map((item) {
                //                   return Container(
                //                     alignment: Alignment.centerLeft,
                //                     child: Text(
                //                       item,
                //                       style: TextStyle(
                //                         fontFamily: 'Poppins',
                //                         color: selectedWeek == "Select Week"
                //                             ? clB4B4B4
                //                             : cl000000,
                //                         fontWeight: FontWeight.w500,
                //                         fontSize: 14,
                //                       ),
                //                     ),
                //                   );
                //                 }).toList();
                //               },
                //             ),
                //           ),
                //         ),
                //       ),
                //     );
                //   },
                // ),
                // const SizedBox(
                //   width: 20,
                // ),
                Expanded(
                  flex: 1,
                  child:
                      Selector<ServiceAgreementProvider, Tuple2<bool, String>>(
                    selector: (context, provider) => Tuple2(
                      provider.isAgreementFilterBool,
                      provider.tabOptions[provider.selectedTabIndex]['label'],
                    ),
                    builder: (context, data, child) {
                      final isFilterActive = data.item1;
                      final selectedLabel = data.item2;
                      return Row(
                        children: [
                          IgnorePointer(
                            ignoring: !_isLayoutReady,
                            child: InkWell(
                              onTap: _isLayoutReady
                                  ? () async {
                                      try {
                                        // Execute immediately without delay
                                        print(
                                            "kjhhhhhhhhhhhhhh selectedLabel=$selectedLabel");

                                        await servicePro
                                            .fetchInitalPendingTasks(
                                                selectedLabel.toUpperCase(),
                                                widget.fromWhere,
                                                context);
                                        await servicePro
                                            .fetchCountOfTotalAgreements(
                                                selectedLabel.toUpperCase(),
                                                widget.fromWhere,
                                                context);
                                      } catch (e) {
                                        print("Error in Apply button: $e");
                                      }
                                    }
                                  : null,
                              child: Container(
                                height: 40,
                                width: 160,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  // color: isFilterActive ? blue3F9D : clr818181,
                                  color: servicePro.isAgreementFilterBool
                                      ? blue3F9D
                                      : Colors.grey,

                                  borderRadius: BorderRadius.circular(27),
                                ),
                                alignment: Alignment.center,
                                child: const Text_Widget(
                                  text: 'Apply',
                                  fontSize: 15,
                                  fontweight: FontWeight.w500,
                                  color: whiteF4F4,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          IgnorePointer(
                            ignoring: !_isLayoutReady,
                            child: InkWell(
                              onTap: _isLayoutReady
                                  ? () {
                                      try {
                                        print(
                                            "jjjjjjjjjjjjjjjjjjjjj selectedLabel $selectedLabel");
                                        // Execute immediately without delay
                                        servicePro
                                            .resetAndFetchPendingTaskProvider(
                                                selectedLabel,
                                                widget.fromWhere,
                                                context);
                                      } catch (e) {
                                        print("Error in Reset button: $e");
                                      }
                                    }
                                  : null,
                              child: Container(
                                width: 40,
                                padding: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blue3F9D,
                                ),
                                child: const Icon(
                                  Icons.replay,
                                  size: 20,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          ),
                          const Spacer(),
                          Selector<ServiceAgreementProvider, bool>(
                            selector: (context, provider) =>
                                provider.isExportingExcel,
                            builder: (context, isExporting, child) {
                              return InkWell(
                                onTap: isExporting
                                    ? null
                                    : () {
                                        print("Downloading complete excel...");
                                        servicePro.exportServiceAgreementExcel(
                                          servicePro.tabOptions[servicePro.selectedTabIndex]['label']
                                              .toString()
                                              .toUpperCase(),
                                          context,
                                          fromWhere: widget.fromWhere,
                                        );
                                      },
                                child: Container(
                                  height: height / 16.5,
                                  width: width / 10,
                                  decoration: BoxDecoration(
                                    color: clFFFFFF,
                                    borderRadius: BorderRadius.circular(8),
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
                                  child: isExporting
                                      ? const Center(
                                          child: SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                      Color(0xff238D3E)),
                                            ),
                                          ),
                                        )
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/web/images/excel icon.png",
                                              scale: 4.5,
                                              color: const Color(0xff238D3E),
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: "Download",
                                              fontSize: width / 108,
                                              fontweight: wt500,
                                              color: const Color(0xff238D3E),
                                            ),
                                          ],
                                        ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(width: 16.0),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
            sizedBoxWT5,
            sizedBoxHT8,
            Expanded(
              child: Selector<ServiceAgreementProvider, String>(
                selector: (context, provider) =>
                    provider.tabOptions[provider.selectedTabIndex]['label'],
                builder: (context, selectedLabel, child) {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _buildTabContent(selectedLabel, widget.fromWhere),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(String selectedLabel, String fromWhere) {
    switch (selectedLabel) {
      case "All":
        return AllServiceAgreementScreen(
            key: const ValueKey('all'), fromWhere: fromWhere);
      case "New":
        return NewServiceAgreementScreen(
            key: const ValueKey('new'), fromWhere: fromWhere);
      case "Extra":
        return ExtraServiceAgreementScreenNew(
            //ExtraServiceAgreementScreen(
            key: const ValueKey('extra'),
            fromWhere: fromWhere);
      case "Return":
        return ReturnServiceAgreementScreen(
            key: const ValueKey('return'), fromWhere: fromWhere);
      case "Lost":
        return LostServiceAgreementScreen(
            key: const ValueKey('lost'), fromWhere: fromWhere);
      case "Cancel":
        return CancelServiceAgreementScreenNew(
            //CancelServiceAgreementScreen(
            key: const ValueKey('cancel'),
            fromWhere: fromWhere);
      default:
        return NewServiceAgreementScreen(
            key: const ValueKey('new'), fromWhere: fromWhere);
    }
  }
}

class IconDropDown extends StatefulWidget {
  final String fromWhere;

  const IconDropDown({super.key, required this.fromWhere});

  @override
  State<IconDropDown> createState() => _IconDropDownState();
}

class _IconDropDownState extends State<IconDropDown> {
  bool _isInitialized = false;
  ServiceAgreementProvider? _cachedProvider;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_isInitialized) {
        _cachedProvider =
            Provider.of<ServiceAgreementProvider>(context, listen: false);

        // ✅ Preload all tab options & data in the background
        _cachedProvider!.initializeTabOptions(context, widget.fromWhere);
        _cachedProvider!.prefetchAllAgreementTypes(context); // <-- NEW

        _isInitialized = true;
      }
    });
  }

  void _handleDropdownSelection(
      int newIndex, ServiceAgreementProvider provider) {
    if (provider.tabOptions.isEmpty || newIndex >= provider.tabOptions.length) {
      print("Invalid tab index: $newIndex");
      return;
    }

    final selectedLabel = provider.tabOptions[newIndex]['label'];
    print("Dropdown selection: index=$newIndex, label=$selectedLabel");

    // ✅ Just update selection instantly
    provider.setSelectedTabIndex(newIndex);

    // Data is either cached or already prefetching
    // provider.useCachedOrFetch(selectedLabel, widget.fromWhere, context);
    provider.fetchInitalPendingTasks(
        selectedLabel.toUpperCase(), widget.fromWhere, context);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ServiceAgreementProvider>(
      builder: (context, provider, child) {
        return Selector<ServiceAgreementProvider,
            Tuple2<int, List<Map<String, dynamic>>>>(
          selector: (context, provider) =>
              Tuple2(provider.selectedTabIndex, provider.tabOptions),
          builder: (context, data, child) {
            final selectedTabIndex = data.item1;
            final tabOptions = data.item2;

            return Container(
              height: 40,
              width: 180,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: clFFFFFF,
                border: Border.all(color: Colors.grey.shade400, width: 1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: selectedTabIndex,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: grey4F4F,
                    size: 20,
                  ),
                  isExpanded: true,
                  items: [
                    const DropdownMenuItem<int>(
                      value: -1,
                      enabled: false,
                      child: Text(
                        'Service Agreement',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    ...tabOptions.asMap().entries.map((entry) {
                      int index = entry.key;
                      Map<String, dynamic> option = entry.value;
                      return DropdownMenuItem<int>(
                        value: index,
                        child: Text(
                          option['label'],
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                  onChanged: (int? newIndex) {
                    if (newIndex != null && newIndex != -1) {
                      _handleDropdownSelection(newIndex, provider);
                    }
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// class IconDropDown extends StatefulWidget {
//   final String fromWhere;
//
//   const IconDropDown({super.key, required this.fromWhere});
//
//   @override
//   State<IconDropDown> createState() => _IconDropDownState();
// }
//
// class _IconDropDownState extends State<IconDropDown> {
//   bool _isInitialized = false;
//   ServiceAgreementProvider? _cachedProvider;
//
//   @override
//   void initState() {
//     super.initState();
//     // Initialize immediately without waiting for post frame callback
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       print("hiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii");
//       if (mounted && !_isInitialized) {
//         _cachedProvider =
//             Provider.of<ServiceAgreementProvider>(context, listen: false);
//         // Initialize tab options immediately for faster first-time response
//         _cachedProvider!.initializeTabOptions(context, widget.fromWhere);
//         _isInitialized = true;
//       }
//     });
//
//     // Also try to initialize immediately if possible
//     if (!_isInitialized) {
//       try {
//         _cachedProvider =
//             Provider.of<ServiceAgreementProvider>(context, listen: false);
//         if (_cachedProvider != null) {
//           _cachedProvider!.initializeTabOptions(context, widget.fromWhere);
//           _isInitialized = true;
//         }
//       } catch (e) {
//         // If context is not ready, the post frame callback will handle it
//         print("Context not ready for immediate initialization: $e");
//       }
//     }
//   }
//
//   // Proper function to handle dropdown selection
//   void _handleDropdownSelection(
//       int newIndex, ServiceAgreementProvider provider) {
//     try {
//       // Check if provider and tabOptions are valid
//       if (provider.tabOptions.isNotEmpty &&
//           newIndex < provider.tabOptions.length) {
//         final selectedLabel = provider.tabOptions[newIndex]['label'];
//         print("Dropdown selection: index=$newIndex, label=$selectedLabel");
//
//         // Use provider's function instead of direct action access
//         Future.delayed(Duration(milliseconds: 10), () {
//           try {
//             provider.executeTabActionImmediate(
//                 selectedLabel, widget.fromWhere, context);
//           } catch (e) {
//             print("Error in delayed action execution: $e");
//           }
//         });
//       } else {
//         print("Invalid tab index: $newIndex");
//       }
//     } catch (e) {
//       print("Error in dropdown selection: $e");
//     }
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ServiceAgreementProvider>(
//       builder: (context, provider, child) {
//         return Selector<ServiceAgreementProvider,
//             Tuple2<int, List<Map<String, dynamic>>>>(
//           selector: (context, provider) =>
//               Tuple2(provider.selectedTabIndex, provider.tabOptions),
//           builder: (context, data, child) {
//             final selectedTabIndex = data.item1;
//             final tabOptions = data.item2;
//             return Container(
//               height: 40,
//               width: 180,
//               padding: const EdgeInsets.all(5),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade400, width: 1),
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: DropdownButtonHideUnderline(
//                 child: DropdownButton<int>(
//                   value: selectedTabIndex,
//                   style: GoogleFonts.poppins(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w400,
//                     color: Colors.black,
//                   ),
//                   icon: const Icon(
//                     Icons.keyboard_arrow_down,
//                     color: grey4F4F,
//                     size: 20,
//                   ),
//                   isExpanded: true,
//                   items: [
//                     const DropdownMenuItem<int>(
//                       value: -1,
//                       enabled: false,
//                       child: Text(
//                         'Service Agreement',
//                         style: TextStyle(
//                           fontFamily: 'Poppins',
//                           fontSize: 14,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                     ...tabOptions.asMap().entries.map((entry) {
//                       int index = entry.key;
//                       Map<String, dynamic> option = entry.value;
//                       return DropdownMenuItem<int>(
//                         value: index,
//                         child: Text(
//                           option['label'],
//                           style: const TextStyle(
//                             fontFamily: 'Poppins',
//                             fontSize: 14,
//                             color: Colors.black,
//                           ),
//                         ),
//                       );
//                     }).toList(),
//                   ],
//                   onChanged: (int? newIndex) {
//                     if (newIndex != null && newIndex != -1) {
//                       _handleDropdownSelection(newIndex, provider);
//                     }
//                   },
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
