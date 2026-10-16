import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/home_screen_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/serviceAgreementService.dart';

import '../../../../../Providers/ServiceAgrementProvider.dart';
import '../../../modalClass/modals.dart';
import 'PaginationForServiceAgrement.dart';
import '../../../../../utils/memory_monitor.dart';

class ReturnServiceAgreementScreen extends StatefulWidget {
  final String fromWhere;
  ReturnServiceAgreementScreen({super.key, required this.fromWhere});

  @override
  State<ReturnServiceAgreementScreen> createState() =>
      _ReturnServiceAgreementScreenState();
}

class _ReturnServiceAgreementScreenState
    extends State<ReturnServiceAgreementScreen> {
  ServiceAgreementProvider? _cachedServiceProvider;
  bool _isLayoutReady = false;
  bool _isDataLoaded = false;

  @override
  void initState() {
    super.initState();
    MemoryMonitor.logWidgetLifecycle(
        'ReturnServiceAgreementScreen', 'initState');
    // Show UI immediately
    setState(() {
      _isLayoutReady = true;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Trigger data loading when screen becomes visible
    if (_cachedServiceProvider == null && !_isDataLoaded) {
      // _loadData();
    }
  }

  void _loadData() {
    if (mounted && !_isDataLoaded) {
      _isDataLoaded = true; // Prevent multiple calls
      MemoryMonitor.logWidgetLifecycle(
          'ReturnServiceAgreementScreen', 'loadData');
      _cachedServiceProvider =
          Provider.of<ServiceAgreementProvider>(context, listen: false);

      // Load data in background without blocking UI
      Future.delayed(Duration(milliseconds: 100), () async {
        try {
          if (_cachedServiceProvider != null && mounted) {
            MemoryMonitor.logProviderState(
                'ServiceAgreementProvider', 'Loading return data');

            // Preload regions in background
            if (_cachedServiceProvider!.regionModelList.isEmpty) {
              _cachedServiceProvider!.fetchActivityRegions();
            }

            // Load return data in background
            _cachedServiceProvider!.fetchCountOfTotalAgreements("RETURN", widget.fromWhere, context);
            _cachedServiceProvider!
                .fetchInitalPendingTasks("RETURN", widget.fromWhere, context);
          }
        } catch (e) {
          print("Error loading return data: $e");
          MemoryMonitor.logProviderState(
              'ServiceAgreementProvider', 'Error: $e');
        }
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget build(BuildContext context) {
    // Use cached provider for better performance
    final servicePro = _cachedServiceProvider ??
        Provider.of<ServiceAgreementProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Consumer<ServiceAgreementProvider>(
          //     builder: (context,provider,child) {
          //       return Row(
          //         children: [
          //           Expanded(
          //             flex: 14,
          //             child: Row(
          //               children: [
          //                 Expanded(
          //                   flex: 3,
          //                   child: Container(
          //                     decoration: BoxDecoration(
          //                       borderRadius: BorderRadius.circular(26.0),
          //                       color: whiteFFFF,
          //                       boxShadow: [
          //                         BoxShadow(
          //                           color: Colors.black.withOpacity(0.1),
          //                           blurRadius: 10,
          //                           spreadRadius: 2,
          //                           offset: Offset(0, 1),
          //                         ),
          //                       ],
          //                     ),
          //                     child: TextFormField(
          //                       controller: provider.pendingSearchController,
          //                       decoration: InputDecoration(
          //                         prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
          //                         hintText: "Search Customer Name, ID",
          //                         hintStyle: TextStyle(color: Colors.grey, fontSize: width / 125),
          //                         filled: true,
          //                         fillColor: Colors.white,
          //                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
          //                       ),
          //                       onChanged: (value) {
          //                         print("searchText: ${provider.pendingSearchController.text}");
          //
          //                       },
          //                     ),
          //                   ),
          //                 ),
          //                 const SizedBox(width: 16.0),
          //                 Expanded(
          //                   flex: 6,
          //                   child: SingleChildScrollView(
          //                     scrollDirection: Axis.horizontal,
          //                     child: Row(
          //                       children: [
          //                         Row(
          //                           children: [
          //
          //                             sizedBoxWT5,
          //                             Consumer<ServiceAgreementProvider>(
          //                               builder: (context, value, child) {
          //                                 return ElevatedButton(
          //                                   style: ElevatedButton.styleFrom(
          //                                     elevation: 0,
          //                                     padding: EdgeInsets.zero,
          //                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          //                                   ),
          //                                   onPressed: () => value.selectCusFromDate(context),
          //                                   child: Container(
          //                                     width: width / 9.3,
          //                                     height: height / 17,
          //                                     decoration: BoxDecoration(
          //                                       color: Colors.white,
          //                                       borderRadius: BorderRadius.circular(30),
          //                                       border: Border.all(color: Colors.grey),
          //                                       boxShadow: [
          //                                         BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
          //                                         BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
          //                                       ],
          //                                     ),
          //                                     child: Row(
          //                                       mainAxisAlignment: MainAxisAlignment.center,
          //                                       children: [
          //                                         Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
          //                                         SizedBox(width: 8),
          //                                         Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
          //                                       ],
          //                                     ),
          //                                   ),
          //                                 );
          //                               },
          //                             ),
          //                             SizedBox(width: 5),
          //                             Consumer<ServiceAgreementProvider>(
          //                               builder: (context, value, child) {
          //                                 return ElevatedButton(
          //                                   style: ElevatedButton.styleFrom(
          //                                     elevation: 0,
          //                                     padding: EdgeInsets.zero,
          //                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          //                                   ),
          //                                   onPressed: () => value.selectCusToDate(context),
          //                                   child: Container(
          //                                     width: width / 9.3,
          //                                     height: height / 17,
          //                                     decoration: BoxDecoration(
          //                                       color: Colors.white,
          //                                       borderRadius: BorderRadius.circular(30),
          //                                       border: Border.all(color: Colors.grey),
          //                                       boxShadow: [
          //                                         BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
          //                                         BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
          //                                       ],
          //                                     ),
          //                                     child: Row(
          //                                       mainAxisAlignment: MainAxisAlignment.center,
          //                                       children: [
          //                                         Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
          //                                         SizedBox(width: 8),
          //                                         Text( ToDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
          //                                       ],
          //                                     ),
          //                                   ),
          //                                 );
          //                               },
          //                             ),
          //                             SizedBox(width: 5),
          //
          //                             Consumer<ServiceAgreementProvider>(
          //                                 builder: (context, cu, _) {
          //                                   return Consumer<ServiceAgreementProvider>(
          //                                       builder: (context, val, child) {
          //                                         return Container(
          //                                           width: width / 9.3,
          //                                           height: height / 17,
          //                                           decoration: BoxDecoration(
          //                                             color: Colors.white,
          //                                             borderRadius: BorderRadius.circular(30),
          //                                             border: Border.all(color: Colors.grey),
          //                                             boxShadow: [
          //                                               BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
          //                                               BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
          //                                             ],
          //                                           ),
          //                                           child:  Padding(
          //                                             padding: const EdgeInsets.symmetric(horizontal: 10),
          //                                             child: Center(
          //                                               child: Consumer<ServiceAgreementProvider>(
          //                                                 builder:
          //                                                     (context, dropdownState, child) {
          //                                                   if (dropdownState.dateRanges.isNotEmpty &&
          //                                                       !dropdownState.dateRanges.contains(dropdownState.selectedWeek)) {
          //                                                     dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
          //                                                   }
          //                                                   return DropdownButtonHideUnderline(
          //                                                     child: DropdownButton2<dynamic>(
          //                                                       iconStyleData: IconStyleData(
          //                                                         icon: Icon(
          //                                                           Icons
          //                                                               .keyboard_arrow_down_outlined,
          //                                                           color: cl000000,
          //                                                           size: width / 123.42857,
          //                                                         ),
          //                                                       ),
          //                                                       isExpanded: true,
          //                                                       items: dropdownState.dateRanges
          //                                                           .map((item) {
          //                                                         return DropdownMenuItem(
          //                                                           value: item,
          //                                                           child: Column(
          //                                                             mainAxisAlignment:
          //                                                             MainAxisAlignment
          //                                                                 .spaceBetween,
          //                                                             crossAxisAlignment:
          //                                                             CrossAxisAlignment
          //                                                                 .start,
          //                                                             children: [
          //                                                               Text(
          //                                                                 item,
          //                                                                 style: TextStyle(
          //                                                                   fontSize: width / 125,
          //                                                                   color: cl000000,
          //                                                                 ),
          //                                                               ),
          //                                                               const Divider(
          //                                                                 color: clF2F2F2,
          //                                                                 thickness: 1,
          //                                                               ),
          //                                                             ],
          //                                                           ),
          //                                                         );
          //                                                       }).toList(),
          //                                                       value: dropdownState.selectedWeek,
          //                                                       onChanged: (value) {
          //                                                         dropdownState.selectCusWeekDate(value);
          //                                                         dropdownState.weekClear();
          //                                                       },
          //                                                       buttonStyleData: ButtonStyleData(
          //                                                         // height: height / 18,
          //                                                         width: width / 8,
          //                                                       ),
          //                                                       dropdownStyleData:
          //                                                       DropdownStyleData(
          //                                                         maxHeight: height / 3,
          //                                                       ),
          //                                                       menuItemStyleData:
          //                                                       MenuItemStyleData(
          //                                                         height: height / 12,
          //                                                       ),
          //                                                       selectedItemBuilder:
          //                                                           (BuildContext context) {
          //                                                         return dropdownState.dateRanges
          //                                                             .map((item) {
          //                                                           return Container(
          //                                                             // height: height /
          //                                                             //     18,
          //                                                             // Ensuring the selected item text height matches
          //                                                             alignment:
          //                                                             Alignment.centerLeft,
          //                                                             child: Text(
          //                                                               item,
          //                                                               style:
          //                                                               GoogleFonts.poppins(
          //                                                                 color: dropdownState
          //                                                                     .selectedWeek ==
          //                                                                     "Select Week"
          //                                                                     ? clB4B4B4
          //                                                                     : cl000000,
          //                                                                 fontWeight:
          //                                                                 FontWeight.w500,
          //                                                                 fontSize: width / 125,
          //                                                               ),
          //                                                             ),
          //                                                           );
          //                                                         }).toList();
          //                                                       },
          //                                                       onMenuStateChange: (isOpen) {
          //                                                         if (!isOpen) {}
          //                                                       },
          //                                                     ),
          //                                                   );
          //                                                 },
          //                                               ),
          //                                             ),
          //                                           ),
          //                                         );
          //                                       });
          //                                 }),
          //
          //                             SizedBox(width: 5),
          //
          //                             Consumer<ServiceAgreementProvider>(
          //                                 builder: (context, cu, _) {
          //                                   return Consumer<ServiceAgreementProvider>(
          //                                       builder: (context, val, child) {
          //                                         return  Container(
          //                                             width: width / 9.3,
          //                                             height: height / 17,
          //                                             decoration: BoxDecoration(
          //                                               color: Colors.white,
          //                                               borderRadius: BorderRadius.circular(30),
          //                                               border: Border.all(color: Colors.grey),
          //                                               boxShadow: [
          //                                                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
          //                                                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
          //                                               ],
          //                                             ),
          //                                             child:  Padding(
          //                                               padding: const EdgeInsets.symmetric(horizontal: 10),
          //                                               child: Center(
          //                                                 child:Consumer<ServiceAgreementProvider>(
          //                                                   builder:
          //                                                       (context, dropdownState, child) {
          //                                                     List<String> months = [
          //                                                       "Select Month",
          //                                                       "January",
          //                                                       "February",
          //                                                       "March",
          //                                                       "April",
          //                                                       "May",
          //                                                       "June",
          //                                                       "July",
          //                                                       "August",
          //                                                       "September",
          //                                                       "October",
          //                                                       "November",
          //                                                       "December"
          //                                                     ];
          //                                                     if (months.isNotEmpty &&
          //                                                         !months.contains(dropdownState
          //                                                             .selectedMonth)) {
          //                                                       dropdownState
          //                                                           .selectMonth(months.first);
          //                                                     }
          //                                                     return DropdownButtonHideUnderline(
          //                                                       child: DropdownButton2<dynamic>(
          //                                                         iconStyleData: IconStyleData(
          //                                                           icon: Icon(
          //                                                             Icons
          //                                                                 .keyboard_arrow_down_outlined,
          //                                                             color: cl000000,
          //                                                             size: width / 120,
          //                                                           ),
          //                                                         ),
          //                                                         isExpanded: true,
          //                                                         items: months.map((item) {
          //                                                           return DropdownMenuItem(
          //                                                             value: item,
          //                                                             child: Column(
          //                                                               mainAxisAlignment:
          //                                                               MainAxisAlignment
          //                                                                   .spaceBetween,
          //                                                               crossAxisAlignment:
          //                                                               CrossAxisAlignment
          //                                                                   .start,
          //                                                               children: [
          //                                                                 Text(
          //                                                                   item,
          //                                                                   style: TextStyle(
          //                                                                     fontSize: width / 125,
          //                                                                     color: cl000000,
          //                                                                   ),
          //                                                                 ),
          //                                                                 const Divider(
          //                                                                   color: clF2F2F2,
          //                                                                   thickness: 1,
          //                                                                 ),
          //                                                               ],
          //                                                             ),
          //                                                           );
          //                                                         }).toList(),
          //                                                         value:
          //                                                         dropdownState.selectedMonth,
          //                                                         onChanged: (value) {
          //                                                           dropdownState
          //                                                               .selectMonth(value);
          //                                                           dropdownState.monthClear();
          //                                                         },
          //                                                         buttonStyleData: ButtonStyleData(
          //                                                           height: height / 5,
          //                                                           width: width / 8,
          //                                                         ),
          //                                                         dropdownStyleData:
          //                                                         DropdownStyleData(
          //                                                           maxHeight: height / 3,
          //                                                         ),
          //                                                         menuItemStyleData:
          //                                                         const MenuItemStyleData(
          //                                                           // height: height / 18,
          //                                                         ),
          //                                                         selectedItemBuilder:
          //                                                             (BuildContext context) {
          //                                                           return months.map((item) {
          //                                                             return Container(
          //                                                               height: height /
          //                                                                   18, // Ensuring the selected item text height matches
          //                                                               alignment:
          //                                                               Alignment.centerLeft,
          //                                                               child: Text(
          //                                                                 item,
          //                                                                 style:
          //                                                                 GoogleFonts.poppins(
          //                                                                   color: dropdownState
          //                                                                       .selectedMonth == "Select Month"
          //                                                                       ? clB4B4B4
          //                                                                       : cl000000,
          //                                                                   fontWeight: FontWeight.w500,
          //                                                                   fontSize: width / 125,
          //                                                                 ),
          //                                                               ),
          //                                                             );
          //                                                           }).toList();
          //                                                         },
          //                                                         onMenuStateChange: (isOpen) {
          //                                                           if (!isOpen) {}
          //                                                         },
          //                                                       ),
          //                                                     );
          //                                                   },
          //                                                 ),
          //                                               ),
          //                                             ));
          //                                       });
          //                                 }),
          //                             sizedBoxWT5,
          //                             Consumer<ServiceAgreementProvider>(
          //                               builder: (context, value100, child) {
          //                                 return buildDropdownField(
          //                                   'Select region',
          //                                   value100.regionModelList.map((e) => e.regionName).toList(),
          //                                   value100.selectedPendingTaskRegion,
          //                                       (value) {
          //                                     value100.selectedPendingTaskRegion.value = value;
          //                                     value100.fetchRoutesByRegion(value!);
          //                                     print("Selected status: $value");
          //                                   },
          //                                   width / 9.3,
          //                                   height / 17,
          //                                   baseIconSize,
          //                                   baseFontSize,
          //                                 );
          //                               },
          //                             ),
          //
          //                             sizedBoxWT5,
          //                             Consumer<ServiceAgreementProvider>(
          //                               builder: (context, value123, child) {
          //                                 return buildDropdownField(
          //                                   'Select Route',
          //                                   value123.routeList,
          //                                   value123.selectedPendingTaskRoute, (value) {
          //                                   value123.selectedPendingTaskRoute.value = value;
          //                                   print("Selected status: $value");
          //                                 },
          //                                   width / 9.3,
          //                                   height / 17,
          //                                   baseIconSize,
          //                                   baseFontSize,
          //                                 );
          //                               },
          //                             ),
          //                             sizedBoxWT5,
          //
          //                           ],
          //                         ),
          //
          //                         // InkWell(
          //                         //   onTap: () {
          //                         //     homeProvider.selectFromDate(context);
          //                         //   },
          //                         //   child: Container(
          //                         //     width: 160,
          //                         //     padding: const EdgeInsets.symmetric(vertical: 12),
          //                         //     decoration: BoxDecoration(
          //                         //       borderRadius: BorderRadius.circular(30),
          //                         //       color: Colors.white,
          //                         //       border: Border.all(color: Colors.grey),
          //                         //     ),
          //                         //     child: Row(
          //                         //       mainAxisAlignment: MainAxisAlignment.center,
          //                         //       children: [
          //                         //         Icon(
          //                         //           Icons.calendar_month,
          //                         //           color: grey5454,
          //                         //           size: 24,
          //                         //         ),
          //                         //         SizedBox(width: 5),
          //                         //         Text(
          //                         //           homeProvider.formattedSelectedFromDate,
          //                         //           style: TextStyle(
          //                         //             fontSize: 15,
          //                         //           ),
          //                         //           overflow: TextOverflow.ellipsis,
          //                         //         ),
          //                         //       ],
          //                         //     ),
          //                         //   ),
          //                         // ),
          //                         // SizedBox(width: 16.0),
          //                         // InkWell(
          //                         //   onTap: () {
          //                         //     homeProvider.selectToDate(context);
          //                         //   },
          //                         //   child: Container(
          //                         //     width: 160,
          //                         //     padding: const EdgeInsets.symmetric(vertical: 12),
          //                         //     decoration: BoxDecoration(
          //                         //       borderRadius: BorderRadius.circular(30),
          //                         //       color: Colors.white,
          //                         //       border: Border.all(color: Colors.grey),
          //                         //     ),
          //                         //     child: Row(
          //                         //       mainAxisAlignment: MainAxisAlignment.center,
          //                         //       children: [
          //                         //         Icon(
          //                         //           Icons.calendar_month,
          //                         //           color: grey5454,
          //                         //           size: 24,
          //                         //         ),
          //                         //         SizedBox(width: 5),
          //                         //         Text(
          //                         //           homeProvider.formattedSelectedToDate,
          //                         //           style: TextStyle(
          //                         //             fontSize: 15,
          //                         //           ),
          //                         //           overflow: TextOverflow.ellipsis,
          //                         //         ),
          //                         //       ],
          //                         //     ),
          //                         //   ),
          //                         // ),
          //                         // SizedBox(width: 16.0),
          //                         // InkWell(
          //                         //   onTap: () {
          //                         //     homeProvider.selectWeek(context);
          //                         //   },
          //                         //   child: Container(
          //                         //     width: 160,
          //                         //     padding: const EdgeInsets.symmetric(vertical: 12),
          //                         //     decoration: BoxDecoration(
          //                         //       borderRadius: BorderRadius.circular(30),
          //                         //       color: whiteFFFF,
          //                         //       border: Border.all(color: grey9B9B),
          //                         //     ),
          //                         //     child: Row(
          //                         //       mainAxisAlignment: MainAxisAlignment.center,
          //                         //       children: [
          //                         //         Icon(
          //                         //           Icons.calendar_month,
          //                         //           color: grey5454,
          //                         //           size: 24,
          //                         //         ),
          //                         //         SizedBox(width: 5),
          //                         //         Text(
          //                         //           homeProvider.formattedSelectedWeek,
          //                         //           style: TextStyle(fontSize: 15),
          //                         //           overflow: TextOverflow.ellipsis,
          //                         //         ),
          //                         //       ],
          //                         //     ),
          //                         //   ),
          //                         // ),
          //                         // SizedBox(width: 16.0),
          //                         // InkWell(
          //                         //   onTap: () {
          //                         //     homeProvider.selectMonth(context);
          //                         //   },
          //                         //   child: Container(
          //                         //     width: 160,
          //                         //     padding: const EdgeInsets.symmetric(vertical: 12),
          //                         //     decoration: BoxDecoration(
          //                         //       borderRadius: BorderRadius.circular(30),
          //                         //       color: Colors.white,
          //                         //       border: Border.all(color: Colors.grey),
          //                         //     ),
          //                         //     child: Row(
          //                         //       mainAxisAlignment: MainAxisAlignment.center,
          //                         //       children: [
          //                         //         const Icon(
          //                         //           Icons.calendar_month,
          //                         //           color: grey5454,
          //                         //           size: 24,
          //                         //         ),
          //                         //         const SizedBox(width: 5),
          //                         //         Text(
          //                         //           homeProvider.formattedSelectedMonth,
          //                         //           style: const TextStyle(
          //                         //             fontSize: 15,
          //                         //           ),
          //                         //           overflow: TextOverflow.ellipsis,
          //                         //         ),
          //                         //       ],
          //                         //     ),
          //                         //   ),
          //                         // ),
          //                         // const SizedBox(width: 16.0),
          //                         // SizedBox(
          //                         //   width: 160,
          //                         //   child: DropdownButtonExample(
          //                         //     options: const [
          //                         //       'Selected Region',
          //                         //       'All',
          //                         //       'Dubai',
          //                         //       'Sharjah',
          //                         //       'Al Ain',
          //                         //       'Ajman',
          //                         //       'Abu Dhabi'
          //                         //     ],
          //                         //     initialValue: newProvider.selectedRegion ??
          //                         //         'Selected Region',
          //                         //     onChanged: (value) {
          //                         //       newProvider.setSelectedRegion(value);
          //                         //     },
          //                         //   ),
          //                         // ),
          //                         // SizedBox(width: 16.0),
          //                         // SizedBox(
          //                         //   width: 160,
          //                         //   child: DropdownButtonExample(
          //                         //     options: const [
          //                         //       'Selected Rout',
          //                         //       'All',
          //                         //       'Rout 1',
          //                         //       'Rout 2',
          //                         //       'Rout 3'
          //                         //     ],
          //                         //     initialValue: newProvider.selectedRoute ??
          //                         //         'Selected Rout',
          //                         //     onChanged: (value) {
          //                         //       newProvider.setSelectedRoute(value);
          //                         //     },
          //                         //   ),
          //                         // ),
          //                       ],
          //                     ),
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           ),
          //           SizedBox(width: 16.0),
          //           Consumer<ServiceAgreementProvider>(
          //               builder: (context888,value100,child) {
          //                 return Row(
          //                   children: [
          //                     InkWell(
          //                       onTap: () => value100.fetchInitalPendingTasks("RETURN",fromWhere,context),
          //                       child: Container(
          //                         width: 160,
          //                         padding: EdgeInsets.symmetric(vertical: 12),
          //                         decoration: BoxDecoration(
          //                             color: blue3F9D,
          //                             borderRadius: BorderRadius.circular(27)),
          //                         child: Row(
          //                           mainAxisAlignment: MainAxisAlignment.center,
          //                           children: [
          //                             Icon(
          //                               Icons.search,
          //                               color: whiteFFFF,
          //                             ),
          //                             sizedBoxWT5,
          //                             Text_Widget(
          //                               text: 'Search',
          //                               fontSize: 15,
          //                               fontweight: FontWeight.w500,
          //                               color: whiteF4F4,
          //                             )
          //                           ],
          //                         ),
          //                       ),
          //                     ),
          //                     const SizedBox(width: 16.0),
          //                     Consumer<ServiceAgreementProvider>(
          //                         builder: (context,value100,child) {
          //                           return InkWell(
          //                             onTap: () {
          //                               value100.resetAndFetchPendingTaskProvider("RETURN",fromWhere,context);
          //                             },
          //                             child: Container(
          //                               width: 50,
          //                               padding: EdgeInsets.all(10),
          //                               decoration: BoxDecoration(
          //                                 shape: BoxShape.circle,
          //                                 color: blue3F9D,
          //                               ),
          //                               child: Icon(
          //                                 Icons.replay,
          //                                 size: 30,
          //                                 color: whiteFFFF,
          //                               ),
          //                             ),
          //                           );
          //                         }
          //                     ),
          //                   ],
          //                 );
          //               }
          //           ),
          //         ],
          //       );
          //     }
          // ),
          // const SizedBox(
          //   height: 30,
          // ),
          Flexible(
            fit: FlexFit.tight,
            child: !_isLayoutReady
                ? Center(child: CircularProgressIndicator())
                : _buildContent(servicePro),
          ),
          PaginationForServiceAgreemenetTaskWidget(callType: "RETURN",fromWhere: widget.fromWhere,)
        ],
      ),
    );
  }

  Widget _buildContent(ServiceAgreementProvider servicePro) {
    // Show loading indicator only if we're actively loading and have no data
    if (servicePro.isLoadingFetchpendingTask &&
        servicePro.pendingTaskList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text("Loading return agreements..."),
          ],
        ),
      );
    }

    // Show empty state if no data
    if (servicePro.pendingTaskList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              "No return agreements found",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    // Show data with loading overlay if still loading
    return Stack(
      children: [
        _buildAgreementsTable(servicePro.pendingTaskList, context: context),
        if (servicePro.isLoadingFetchpendingTask)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 4,
              child: LinearProgressIndicator(),
            ),
          ),
      ],
    );
  }

  Widget _buildAgreementsTable(
    List<ServiceAgreementModel> agreements, {
    required BuildContext context,
  }) {
    try {
      final homeProvider =
          Provider.of<HomeScreenProviderForCC>(context, listen: false);
      final newProvider = Provider.of<CustomerCareWebProvider>(context);
      final servicePro = Provider.of<ServiceAgreementProvider>(context);

      // -----------------------------
      // Apply filters
      // -----------------------------
      var filteredAgreements = agreements.where((agreement) {
        final agreementDate =
            DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
        return homeProvider.isDateInRange(agreementDate);
      }).toList();

      if (newProvider.searchQuery?.isNotEmpty ?? false) {
        final query = newProvider.searchQuery!.toLowerCase();
        filteredAgreements = filteredAgreements.where((agreement) {
          return agreement.customerName.toLowerCase().contains(query) ||
              agreement.customerId.toLowerCase().contains(query) ||
              agreement.customerPhone.toLowerCase().contains(query) ||
              agreement.addedByName.toLowerCase().contains(query) ||
              agreement.customerType.toLowerCase().contains(query) ||
              agreement.region.toLowerCase().contains(query) ||
              agreement.route.toLowerCase().contains(query);
        }).toList();
      }

      // Update total items for pagination
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          Provider.of<CustomerCareWebProvider>(context, listen: false)
              .setExtraTotalItems(filteredAgreements.length);
        }
      });

      // -----------------------------
      // Pagination
      // -----------------------------
      final startIndex = newProvider.extraStartIndex;
      final endIndex = newProvider.extraEndIndex > filteredAgreements.length
          ? filteredAgreements.length
          : newProvider.extraEndIndex;

      final pagedAgreements = filteredAgreements.sublist(startIndex, endIndex);

      // -----------------------------
      // headings
      // -----------------------------
      final headings = [
        "SL.No",
        "Customer Name",
        "Customer ID",
        "Mobile Number",
        "Route",
        "Region",
        "DSR",
        "Product",
        "Return",
        "Staff",
        "Sale Type",
        "Return Amount",
        'Agreement Type',
        "Date of Agreement",
        "Time of Agreement",
        "Pdf"
      ];

      // -----------------------------
      // BUILD TABLE
      // -----------------------------
      return WillPopScope(
        onWillPop: () async => false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Table(
                    border: const TableBorder.symmetric(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      inside: BorderSide(color: Colors.transparent, width: 1),
                    ),
                    columnWidths: const {
                      0: FixedColumnWidth(80), // SL.No
                      1: FixedColumnWidth(80), // DSR
                      2: FixedColumnWidth(160), // Product (wider, like flex: 2)
                      3: FixedColumnWidth(80), // Return
                      4: FixedColumnWidth(120),
                      // SalesMan
                      5: FixedColumnWidth(120), // SalesMan
                      6: FixedColumnWidth(120),
                      7: FixedColumnWidth(120),
                      8: FixedColumnWidth(120),
                      9: FixedColumnWidth(120),

                      // SalesMan
                      10: FixedColumnWidth(120), // Sale Type
                      11: FixedColumnWidth(120), // Return Amount
                      12: FixedColumnWidth(120), // Return Amount
                      13: FixedColumnWidth(120), // Date of Agreement
                      14: FixedColumnWidth(120), // Time of Agreement
                      15: FixedColumnWidth(100), // Pdf
                    },
                    children: [
                      _buildTableRow(headings, isHeading: true),
                      ...List.generate(pagedAgreements.length, (index) {
                        final agreement = pagedAgreements[index];

                        final DateTime dateTime =
                            DateTime.fromMillisecondsSinceEpoch(
                                agreement.addedByDateMillis);

                        final String formattedDate =
                            "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
                        final String formattedTime = _formatTime(dateTime);

                        final saleType = agreement.derivedSaleType.isNotEmpty
                            ? agreement.derivedSaleType
                            : "";

                        // Collect Products + Quantities
                        final productNames = <String>[];
                        final productQuantities = <String>[];
                        final productSaleType = <String>[];

                        if(saleType.isNotEmpty) {
                          productSaleType.addAll(saleType.split(','));


                        }

                        if (agreement.fiveGallonBottle != null &&
                            agreement.fiveGallonBottle!.isNotEmpty) {
                          productNames.add("5 Gallon Bottle");
                          productQuantities.add(agreement
                                  .fiveGallonBottle!['TOTAL_COUNT']
                                  ?.toString() ??
                              "0");
                        }

                        if (agreement.products != null &&
                            agreement.products!.isNotEmpty) {
                          agreement.products!.forEach((_, product) {
                            productNames.add(product['NAME'] ?? '');
                            productQuantities.add(product['QUANTITY']?.toString() ?? '0');
                            final plan = product['PLAN']?.toString().toUpperCase() ?? '';
                            if (plan.isNotEmpty) {
                              productSaleType.addAll(plan.split(','));
                            }
                          });
                        }

                        final productType = productNames.join("\n\n");
                        final productQty = productQuantities.join("\n\n");
                        final prodSaleType = productSaleType.join("\n\n");

                        // Serial Number continues across pages
                        final serialNumber =
                            (newProvider.extraStartIndex + index + 1)
                                .toString();

                        // final slno = "${(servicePro.pendingTaskCurrentPageIndex - 1) * servicePro.pendingTaskPageSize + index + 1}";
                        final slno = "${servicePro.pendingTaskCurrentPageIndex * servicePro.pendingTaskPageSize + index + 1}";


                        final rowData = [
                          // serialNumber,
                          slno,
                          agreement.customerName,
                          agreement.customerId,
                          agreement.customerPhone,
                          agreement.route,
                          agreement.region,
                          agreement.dsrBottle.toString(),
                          productType,
                          productQty,
                          agreement.addedByName,
                          prodSaleType,//saleType,
                          "${agreement.totalPrice.abs()} AED",
                          agreement.agreementType,
                          formattedDate,
                          formattedTime,
                          "Download",
                        ];

                        return _buildTableRow(
                          rowData,
                          isHeading: false,
                          isOddRow: index % 2 == 1,
                          agreement: agreement,
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } catch (e) {
      print("Error in _buildAgreementsTable: $e");
      return Center(
        child: Text(
          "Error loading data: $e",
          style: TextStyle(color: Colors.red),
        ),
      );
    }
  }

  String _formatTime(DateTime dateTime) {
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

  TableRow _buildTableRow(
    List<String> cells, {
    required bool isHeading,
    bool isOddRow = false,
    ServiceAgreementModel? agreement,
  }) {
    return TableRow(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: isHeading ? const Radius.circular(10) : Radius.zero,
          topRight: isHeading ? const Radius.circular(10) : Radius.zero,
        ),
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: cell == "Download" && agreement != null
              ? _buildDownloadCell(agreement)
              : Text(
                  cell,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: isHeading ? Colors.black : black1111,
                  ),
                ),
        );
      }).toList(),
    );
  }

  Widget _buildDownloadCell(ServiceAgreementModel agreement) {
    return Consumer<ServiceAgreementProvider>(
      builder: (context, servicePro, child) {
        try {
          final isLoading = servicePro.isDownloading(agreement.agreementId);

          return Align(
            alignment: Alignment.center,
            child: InkWell(
              onTap: () async {
                servicePro.setDownloading(agreement.agreementId, true);
                try {
                  await ServiceAgreementServiceAgreementPDF
                      .createAndDownloadServiceAgreementPdf(
                          agreement: agreement);

                  // if (kIsWeb) {
                  //   final jsArray = pdfBytes.toJS;
                  //   final blob = web.Blob([jsArray].toJS, web.BlobPropertyBag(type: 'application/pdf'));
                  //   final url = web.URL.createObjectURL(blob);
                  //
                  //   final viewType = 'pdf-view-${agreement.agreementId}';
                  //   // ignore: undefined_prefixed_name
                  //   ///friday asif commented
                  //
                  //   // ui.platformViewRegistry.registerViewFactory(
                  //   //   viewType,
                  //   //       (int viewId) => web.HTMLIFrameElement()
                  //   //     ..src = url
                  //   //     ..style.border = 'none'
                  //   //     ..style.width = '100%'
                  //   //     ..style.height = '100%',
                  //   // );
                  //
                  //   showDialog(
                  //     context: context,
                  //     builder: (_) => AlertDialog(
                  //       contentPadding: EdgeInsets.zero,
                  //       content: SizedBox(
                  //         width: 600,
                  //         height: 800,
                  //         child: HtmlElementView(viewType: viewType),
                  //       ),
                  //     ),
                  //   );
                  // }
                } catch (e) {
                  print("Error generating PDF: $e");
                } finally {
                  servicePro.setDownloading(agreement.agreementId, false);
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: blue8ED0,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: isLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(
                        'Download',
                        style: GoogleFonts.poppins(
                          fontWeight: wt500,
                          fontSize: font10,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          );
        } catch (e) {
          print("Error in _buildDownloadCell: $e");
          return Center(
            child: Text(
              "Error",
              style: TextStyle(color: Colors.red),
            ),
          );
        }
      },
    );
  }
}

// TableRow _buildTableRow(
//     List<String> cells, {
//       required bool isHeading,
//       bool isOddRow = false,
//       ServiceAgreementModel? agreement,
//     }) {
//   return TableRow(
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.only(
//           topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
//           topRight: isHeading ? Radius.circular(10) : Radius.circular(0)),
//       color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
//     ),
//     children: cells.map((cell) {
//       Widget content;
//       if (cell == 'Download' && agreement != null) {
//         content =Consumer<ServiceAgreementProvider>(
//             builder: (context, servicePro, child) {
//               final isLoading = servicePro.isDownloading(agreement.agreementId);
//             return Align(
//               alignment: Alignment.centerLeft,
//               child:  InkWell(
//                 onTap: () async {
//                   servicePro.setDownloading(agreement.agreementId, true);
//                   try {
//                     await ServiceAgreementServiceAgreementPDF
//                         .createAndDownloadServiceAgreementPdf(
//                       agreement: agreement,
//                     );
//                   } catch (e) {
//                     print('Error generating PDF: $e');
//                   } finally {
//                     servicePro.setDownloading(agreement.agreementId, false);
//                   }
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: blue8ED0,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   alignment: Alignment.center,
//                   padding:
//                   const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//                   child: isLoading
//                       ? SizedBox(
//                     width: 16,
//                     height: 16,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2,
//                       color: whiteFFFF,
//                     ),
//                   )
//                       : Text(
//                     'Download',
//                     textAlign: TextAlign.center,
//                     softWrap: false,
//                     overflow: TextOverflow.ellipsis,
//                     style: GoogleFonts.poppins(
//                       fontWeight: wt500,
//                       fontSize: font12,
//                       color: whiteFFFF,
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }
//         );
//       }
//
//
//       else {
//         content = Container(
//           alignment: Alignment.center,
//           padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//           child: Text(
//             cell,
//             textAlign: TextAlign.center,
//             softWrap: false,
//             overflow: TextOverflow.ellipsis,
//             style: GoogleFonts.poppins(
//               fontWeight: wt500,
//               fontSize: font12,
//               color: black1111,
//             ),
//           ),
//         );
//       }
//       return Padding(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//         child: content,
//       );
//     }).toList(),
//   );
// }
// class ReturnServiceAgreementScreen extends StatelessWidget {
//   const ReturnServiceAgreementScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final homeProvider = Provider.of<HomeScreenProviderForCC>(context);
//     final provider = Provider.of<CustomerCareWebProvider>(context);
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//     double baseFontSize = (screenWidth / 1920) * 15;
//     double baseIconSize = (screenWidth / 1920) * 20;
//     double basePadding = (screenWidth / 1920) * 10;
//     var height=MediaQuery.of(context).size.height;
//     var width=MediaQuery.of(context).size.width;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Expanded(
//               flex: 14,
//               child: Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(26.0),
//                         color: whiteFFFF,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 10,
//                             spreadRadius: 2,
//                             offset: Offset(0, 1),
//                           ),
//                         ],
//                       ),
//                       child: TextField(
//                         controller: provider.activitySearchController,
//                         onChanged: (value) {
//                           provider.setSearchQuery(value);
//                         },
//                         decoration: InputDecoration(
//                           contentPadding: EdgeInsets.symmetric(
//                               horizontal: 27, vertical: 12),
//                           prefixIcon: const Icon(
//                             Icons.search,
//                             color: grey9B9B,
//                           ),
//                           hintText: 'Search by name, ID, phone or salesman',
//                           hintStyle: TextStyle(
//                               color: grey9B9B,
//                               fontSize: 15,
//                               fontWeight: FontWeight.w400),
//                           focusedBorder: OutlineInputBorder(
//                             borderSide: BorderSide(color: grey9B9B),
//                             borderRadius: BorderRadius.circular(26.0),
//                           ),
//                           enabledBorder: OutlineInputBorder(
//                             borderSide: BorderSide(color: grey9B9B),
//                             borderRadius: BorderRadius.circular(26.0),
//                           ),
//                           border: OutlineInputBorder(
//                             borderSide: BorderSide(color: grey9B9B),
//                             borderRadius: BorderRadius.circular(26.0),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 16.0),
//                   Expanded(
//                     flex: 6,
//                     child: SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child:
//                       Row(
//                         children: [
//
//                           Consumer<CustomerCareWebMainProvider>(
//                             builder: (context, value, child) {
//                               return ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   elevation: 0,
//                                   padding: EdgeInsets.zero,
//                                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                                 ),
//                                 onPressed: () => value.selectCusFromDate(context),
//                                 child: Container(
//                                   width: width / 9.3,
//                                   height: height / 17,
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(30),
//                                     border: Border.all(color: Colors.grey),
//                                     // boxShadow: [
//                                     //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                     //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                                     // ],
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
//                                       SizedBox(width: 8),
//                                       Text(  provider.formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                           SizedBox(width: 5),
//                           Consumer<CustomerCareWebMainProvider>(
//                             builder: (context, value, child) {
//                               return ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   elevation: 0,
//                                   padding: EdgeInsets.zero,
//                                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                                 ),
//                                 onPressed: () => value.selectCusToDate(context),
//                                 child: Container(
//                                   width: width / 9.3,
//                                   height: height / 17,
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(30),
//                                     border: Border.all(color: Colors.grey),
//                                     // boxShadow: [
//                                     //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                     //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                                     // ],
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
//                                       SizedBox(width: 8),
//                                       Text( provider.formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                           SizedBox(width: 5),
//
//                           Consumer<CustomerCareWebMainProvider>(
//                               builder: (context, cu, _) {
//                                 return Consumer<CustomerCareWebMainProvider>(
//                                     builder: (context, val, child) {
//                                       return Container(
//                                         width: width / 9.3,
//                                         height: height / 17,
//                                         decoration: BoxDecoration(
//                                           color: Colors.white,
//                                           borderRadius: BorderRadius.circular(30),
//                                           border: Border.all(color: Colors.grey),
//                                           // boxShadow: [
//                                           //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                           //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                                           // ],
//                                         ),
//                                         child:  Padding(
//                                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                                           child: Center(
//                                             child: Consumer<CustomerCareWebMainProvider>(
//                                               builder:
//                                                   (context, dropdownState, child) {
//                                                 if (dropdownState
//                                                     .dateRanges.isNotEmpty &&
//                                                     !dropdownState.dateRanges
//                                                         .contains(dropdownState
//                                                         .selectedWeek)) {
//                                                   dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
//                                                 }
//                                                 return DropdownButtonHideUnderline(
//                                                   child: DropdownButton2<dynamic>(
//                                                     iconStyleData: IconStyleData(
//                                                       icon: Icon(
//                                                         Icons
//                                                             .keyboard_arrow_down_outlined,
//                                                         color: cl000000,
//                                                         size: width / 123.42857,
//                                                       ),
//                                                     ),
//                                                     isExpanded: true,
//                                                     items: dropdownState.dateRanges
//                                                         .map((item) {
//                                                       return DropdownMenuItem(
//                                                         value: item,
//                                                         child: Column(
//                                                           mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .spaceBetween,
//                                                           crossAxisAlignment:
//                                                           CrossAxisAlignment
//                                                               .start,
//                                                           children: [
//                                                             Text(
//                                                               item,
//                                                               style: TextStyle(
//                                                                 fontSize: width / 125,
//                                                                 color: cl000000,
//                                                               ),
//                                                             ),
//                                                             const Divider(
//                                                               color: clF2F2F2,
//                                                               thickness: 1,
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       );
//                                                     }).toList(),
//                                                     value: dropdownState.selectedWeek,
//                                                     onChanged: (value) {
//                                                       dropdownState.selectCusWeekDate(value);
//                                                       dropdownState.weekClear();
//                                                     },
//                                                     buttonStyleData: ButtonStyleData(
//                                                       // height: height / 18,
//                                                       width: width / 8,
//                                                     ),
//                                                     dropdownStyleData:
//                                                     DropdownStyleData(
//                                                       maxHeight: height / 3,
//                                                     ),
//                                                     menuItemStyleData:
//                                                     MenuItemStyleData(
//                                                       height: height / 12,
//                                                     ),
//                                                     selectedItemBuilder:
//                                                         (BuildContext context) {
//                                                       return dropdownState.dateRanges
//                                                           .map((item) {
//                                                         return Container(
//                                                           // height: height /
//                                                           //     18,
//                                                           // Ensuring the selected item text height matches
//                                                           alignment:
//                                                           Alignment.centerLeft,
//                                                           child: Text(
//                                                             item,
//                                                             style:
//                                                             GoogleFonts.poppins(
//                                                               color: dropdownState
//                                                                   .selectedWeek ==
//                                                                   "Select Week"
//                                                                   ? clB4B4B4
//                                                                   : cl000000,
//                                                               fontWeight:
//                                                               FontWeight.w500,
//                                                               fontSize: width / 125,
//                                                             ),
//                                                           ),
//                                                         );
//                                                       }).toList();
//                                                     },
//                                                     onMenuStateChange: (isOpen) {
//                                                       if (!isOpen) {}
//                                                     },
//                                                   ),
//                                                 );
//                                               },
//                                             ),
//                                           ),
//                                         ),
//                                       );
//                                     });
//                               }),
//
//                           SizedBox(width: 5),
//
//                           Consumer<CustomerCareWebMainProvider>(
//                               builder: (context, cu, _) {
//                                 return Consumer<CustomerCareWebMainProvider>(
//                                     builder: (context, val, child) {
//                                       return  Container(
//                                           width: width / 9.3,
//                                           height: height / 17,
//                                           decoration: BoxDecoration(
//                                             color: Colors.white,
//                                             borderRadius: BorderRadius.circular(30),
//                                             border: Border.all(color: Colors.grey),
//                                             // boxShadow: [
//                                             //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                             //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                                             // ],
//                                           ),
//                                           child:  Padding(
//                                             padding: const EdgeInsets.symmetric(horizontal: 10),
//                                             child: Center(
//                                               child:Consumer<CustomerCareWebMainProvider>(
//                                                 builder:
//                                                     (context, dropdownState, child) {
//                                                   List<String> months = [
//                                                     "Select Month",
//                                                     "January",
//                                                     "February",
//                                                     "March",
//                                                     "April",
//                                                     "May",
//                                                     "June",
//                                                     "July",
//                                                     "August",
//                                                     "September",
//                                                     "October",
//                                                     "November",
//                                                     "December"
//                                                   ];
//                                                   if (months.isNotEmpty &&
//                                                       !months.contains(dropdownState
//                                                           .selectedActivityMonth)) {
//                                                     dropdownState
//                                                         .selectMonth(months.first);
//                                                   }
//                                                   return DropdownButtonHideUnderline(
//                                                     child: DropdownButton2<dynamic>(
//                                                       iconStyleData: IconStyleData(
//                                                         icon: Icon(
//                                                           Icons
//                                                               .keyboard_arrow_down_outlined,
//                                                           color: cl000000,
//                                                           size: width / 120,
//                                                         ),
//                                                       ),
//                                                       isExpanded: true,
//                                                       items: months.map((item) {
//                                                         return DropdownMenuItem(
//                                                           value: item,
//                                                           child: Column(
//                                                             mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                             crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                             children: [
//                                                               Text(
//                                                                 item,
//                                                                 style: TextStyle(
//                                                                   fontSize: width / 125,
//                                                                   color: cl000000,
//                                                                 ),
//                                                               ),
//                                                               const Divider(
//                                                                 color: clF2F2F2,
//                                                                 thickness: 1,
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         );
//                                                       }).toList(),
//                                                       value:
//                                                       dropdownState.selectedActivityMonth,
//                                                       onChanged: (value) {
//                                                         dropdownState
//                                                             .selectMonth(value);
//                                                         dropdownState.monthClear();
//                                                       },
//                                                       buttonStyleData: ButtonStyleData(
//                                                         height: height / 5,
//                                                         width: width / 8,
//                                                       ),
//                                                       dropdownStyleData:
//                                                       DropdownStyleData(
//                                                         maxHeight: height / 3,
//                                                       ),
//                                                       menuItemStyleData:
//                                                       const MenuItemStyleData(
//                                                         // height: height / 18,
//                                                       ),
//                                                       selectedItemBuilder:
//                                                           (BuildContext context) {
//                                                         return months.map((item) {
//                                                           return Container(
//                                                             height: height /
//                                                                 18, // Ensuring the selected item text height matches
//                                                             alignment:
//                                                             Alignment.centerLeft,
//                                                             child: Text(
//                                                               item,
//                                                               style:
//                                                               GoogleFonts.poppins(
//                                                                 color: dropdownState
//                                                                     .selectedActivityMonth == "Select Month"
//                                                                     ? clB4B4B4
//                                                                     : cl000000,
//                                                                 fontWeight: FontWeight.w500,
//                                                                 fontSize: width / 125,
//                                                               ),
//                                                             ),
//                                                           );
//                                                         }).toList();
//                                                       },
//                                                       onMenuStateChange: (isOpen) {
//                                                         if (!isOpen) {}
//                                                       },
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             ),
//                                           ));
//                                     });
//                               }),
//                           sizedBoxWT5,
//                           buildDropdownFieldService( 'Select region',
//                               provider.activityRegionList.map((e) => e.regionName,).toList(),
//                               provider.selectedActivityRegion,
//                                   (value) {
//                                 provider.selectedActivityRegionn=value;
//                                 provider.fetchRoutesByRegion(value!);
//                                 print("Selected status: $value");
//                               }, width/9.3,height/17,baseIconSize,baseFontSize),
//                           sizedBoxWT5,
//                           buildDropdownFieldService( 'Select Route',
//                               provider.routeList,
//                               provider.selectedActivityRoute,
//
//                                   (value) {
//                                 provider.selectedActivityRoutee= value;
//                                 print("Selected status: $value");
//                               },width/9.3,height/17,baseIconSize,baseFontSize),
//
//                         ],
//                       ),
//                     ),
//                   ),
//
//                 ],
//               ),
//             ),
//
//             SizedBox(width: 16.0),
//             // Expanded(flex: 2, child: SizedBox()),
//             Row(
//               children: [
//                 InkWell(
//                   onTap: () {
//                     print("Tapped serch return button");
//                     provider.fetchInitalServiceSearch("RETURN");
//                   },
//                   child: Container(
//                     width: 160,
//                     padding: EdgeInsets.symmetric(vertical: 12),
//                     decoration: BoxDecoration(
//                         color: blue3F9D, borderRadius: BorderRadius.circular(27)),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.search,
//                           color: whiteFFFF,
//                         ),
//                         sizedBoxWT5,
//                         Text_Widget(
//                           text: 'Search',
//                           fontSize: 15,
//                           fontweight: FontWeight.w500,
//                           color: whiteF4F4,
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16.0),
//                 InkWell(
//                   onTap: () {
//                     // provider.resetFilters();
//                     // homeProvider.clearDateFilters();
//                     provider.resetAndFetchService("RETURN");
//                   },
//                   child: Container(
//                       width: 50,
//                       padding: EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: blue3F9D,
//                       ),
//                       child: Icon(
//                         Icons.replay,
//                         size: 30,
//                         color: whiteFFFF,
//                       )),
//                 ),
//               ],
//             ),
//           ],
//         ),
//
//         const SizedBox(
//           height: 30,
//         ),
//
//         // Flexible(
//         //   fit: FlexFit.tight,
//         //   child: _buildAgreementsTable(, context: context)
//         // ),
//
//         //pagination
//         // Container(
//         //   padding: EdgeInsets.symmetric(vertical: 8.0),
//         //   color: Colors.blueGrey[50],
//         //   child: Row(
//         //     mainAxisAlignment: MainAxisAlignment.center,
//         //     children: [
//         //       IconButton(
//         //         onPressed: provider.returnCurrentPage > 1
//         //             ? () => provider.previousReturnPage()
//         //             : null,
//         //         icon: Icon(Icons.keyboard_arrow_left),
//         //       ),
//         //       Text(
//         //         "Page ${provider.returnCurrentPage} / ${provider.returnTotalPages}",
//         //         style: TextStyle(fontSize: 16),
//         //       ),
//         //       IconButton(
//         //         onPressed: provider.returnCurrentPage <
//         //                 provider.returnTotalPages
//         //             ? () => provider.nextReturnPage()
//         //             : null,
//         //         icon: Icon(Icons.keyboard_arrow_right),
//         //       ),
//         //     ],
//         //   ),
//         // ),
//
//         Flexible(
//           fit: FlexFit.tight,
//           child: Container(
//             height: height / 1.2,
//             // width: width,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               color: Colors.white,
//             ),
//             child: Column(
//               children: [
//                 Flexible(
//                   fit: FlexFit.tight,
//                   child: Consumer<MainProvider>(
//                       builder: (context, val, child) {
//                         return SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Container(
//                                 decoration: BoxDecoration(
//                                     color: tableblue,
//                                     borderRadius: BorderRadius.circular(8)
//                                 ),
//                                 height: 54,
//                                 // width: width,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     SizedBox(
//                                       width: width / 19,
//                                       child: Text(
//                                         "SL.No",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     // SizedBox(
//                                     //   width: width / 9,
//                                     //   child: Center(
//                                     //     child: Text(
//                                     //       "Customer ID",
//                                     //       style: GoogleFonts.poppins(
//                                     //         color: primary,
//                                     //         fontWeight: FontWeight.w500,
//                                     //         fontSize: width / 100,
//                                     //       ),
//                                     //     ),
//                                     //   ),
//                                     // ),
//                                     SizedBox(
//                                       width: width / 8,
//                                       child: Text(
//                                         "Emirates",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 9,
//                                       child: Text(
//                                         "Route",
//                                         style: GoogleFonts.poppins(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),),
//                                     SizedBox(
//                                       width: width / 9,
//                                       child:  Text(
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                           "Date"),
//                                     ),
//                                     SizedBox(
//                                       width: width / 7,
//                                       child: Text(
//                                           style: GoogleFonts.poppins(
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: width/ 120,
//                                           ),
//                                           "Customer type"),
//                                     ),
//
//
//                                     SizedBox(
//                                       width: width / 10,
//                                       child: Text(
//                                         "Time",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width/ 9,
//                                       child: Text(
//                                         "Customer Type",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//
//
//                                     SizedBox(
//                                       width: width / 9,
//                                       child: Text(
//                                         "Customer Name",
//                                         style: GoogleFonts.poppins(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 9.5,
//                                       child: Text(
//                                         "Customer ID",
//                                         style: GoogleFonts.poppins(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 9.5,
//                                       child: Text(
//                                         "Mobile Number",
//                                         style: GoogleFonts.poppins(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 9,
//                                       child: Text(
//                                         "DSR",
//                                         style: GoogleFonts.poppins(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 8,
//                                       child: Text(
//                                         "Product Type",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 9,
//                                       child: Text(
//                                         "Return",
//                                         style: GoogleFonts.poppins(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 7,
//                                       child: Text(
//                                         "SalesMan",
//                                         style: GoogleFonts.poppins(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 9,
//                                       child: Text(
//                                         "Sale Type",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 8.5,
//                                       child: Text(
//                                         "Amount",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     // SizedBox(
//                                     //   width: width / 9,
//                                     //   child: Text(
//                                     //     "Remark",
//                                     //     style: GoogleFonts.poppins(
//                                     //       color:Colors.black,
//                                     //       fontWeight: FontWeight.w500,
//                                     //       fontSize: width/ 120,
//                                     //     ),
//                                     //   ),
//                                     // ),
//                                     SizedBox(
//                                       width: width / 10,
//                                       child: Text(
//                                         "Remarks",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 10,
//                                       child: Text(
//                                         "Pdf",
//                                         style: GoogleFonts.poppins(
//                                           color:Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width/ 120,
//                                         ),
//                                       ),
//                                     ),
//
//                                     Scrollbar(
//                                       // controller: verticalScrollCT,
//                                       scrollbarOrientation:
//                                       ScrollbarOrientation.right,
//                                       thumbVisibility: true,
//                                       thickness: 8,
//                                       child: SingleChildScrollView(
//                                         // controller: verticalScrollCT,
//                                         physics:
//                                         const BouncingScrollPhysics(),
//                                         padding:
//                                         const EdgeInsets.only(left: 8),
//                                         scrollDirection: Axis.vertical,
//                                         child: child,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Flexible(
//                                 fit: FlexFit.tight,
//                                 child: SingleChildScrollView(
//                                     scrollDirection: Axis.vertical,
//                                     child: Consumer<CustomerCareWebProvider>(
//                                         builder: (context, tValue, _) {
//                                           if (tValue.filterServiceAgreementList.isEmpty) {
//                                             return Container(
//                                               height: height / 2,
//                                               width: width,
//                                               alignment: Alignment.center,
//                                               child: Column(
//                                                 mainAxisAlignment: MainAxisAlignment.center,
//                                                 children: [
//                                                   Text(
//                                                     "No records found",
//                                                     style: GoogleFonts.poppins(
//                                                       color: Colors.black54,
//                                                       fontWeight: FontWeight.w500,
//                                                       fontSize: width / 80,
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           }
//                                           return Table(
//                                             columnWidths: {
//                                               0: FixedColumnWidth(width / 19),
//                                               1: FixedColumnWidth(width / 8),
//                                               2: FixedColumnWidth(width / 9),
//                                               3: FixedColumnWidth(width / 9),
//                                               4: FixedColumnWidth(width / 7),
//                                               5: FixedColumnWidth(width / 10),
//                                               6: FixedColumnWidth(width / 9),
//                                               7: FixedColumnWidth(width / 9),
//                                               8: FixedColumnWidth(width / 9.5),
//                                               9:FixedColumnWidth(width/9.5),
//                                               10:FixedColumnWidth(width/9),
//                                               11:FixedColumnWidth(width/8),
//                                               12:FixedColumnWidth(width/9),
//                                               13:FixedColumnWidth(width/7),
//                                               14:FixedColumnWidth(width/9),
//                                               15:FixedColumnWidth(width/8.5),
//                                               // 16:FixedColumnWidth(width/9),
//                                               16:FixedColumnWidth(width/10),
//                                             },
//                                             children:List.generate(tValue.filterServiceAgreementList.length, (index) {
//                                               var activity=tValue.filterServiceAgreementList[index];
//                                               Color colorRow = index.isEven ? Colors.white : whiteF4F4;
//
//
//                                               final DateTime dateTime = DateTime.fromMicrosecondsSinceEpoch(
//                                                   activity.addedByDateMillis);
//
//                                               final String formattedDate =
//                                                   "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
//                                               String formattedTime = "";
//                                               int hour = dateTime.hour;
//                                               String period = hour >= 12 ? "PM" : "AM";
//                                               hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
//                                               formattedTime =
//                                               "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";
//
//                                               String productType = "";
//                                               String extraQuantity = "";
//
//                                               if (activity.fiveGallonBottle != null) {
//                                                 productType = "5 Gallon Bottle";
//                                                 extraQuantity =
//                                                     activity.fiveGallonBottle!["QUANTITY"]?.toString() ?? "";
//                                               } else if (activity.products != null &&
//                                                   activity.products!.isNotEmpty) {
//                                                 final firstProductKey = activity.products!.keys.first;
//                                                 productType = firstProductKey;
//                                                 extraQuantity = activity.products![firstProductKey]
//                                                 ["QUANTITY"]
//                                                     ?.toString() ??
//                                                     "";
//                                               }
//
//                                               String saleType = "";
//                                               if (activity.fiveGallonBottle != null) {
//                                                 final int deposit =
//                                                     activity.fiveGallonBottle!["DEPOSIT"] ?? 0;
//                                                 final int facility =
//                                                     activity.fiveGallonBottle!["FACILITY"] ?? 0;
//
//                                                 if (deposit > 0 && facility > 0) {
//                                                   saleType = "DEPOSIT, FACILITY";
//                                                 } else if (deposit > 0) {
//                                                   saleType = "DEPOSIT";
//                                                 } else if (facility > 0) {
//                                                   saleType = "FACILITY";
//                                                 }
//                                               }
//                                               return TableRow(
//                                                 decoration: BoxDecoration(
//                                                   color: colorRow,
//                                                 ),
//                                                 children: [
//
//                                                   tableCellText(("activity.sl").toString(), width, height, customHeight: height / 20),
//                                                   tableCellText(activity.region, width, height),
//                                                   tableCellText(activity.route, width, height),
//                                                   tableCellText(formattedDate, width, height),
//                                                   tableCellText(formattedTime, width, height),
//                                                   tableCellText(activity.customerType, width, height),
//                                                   tableCellText(activity.customerName, width, height),
//                                                   tableCellText("+ ${activity.customerId}", width, height),
//                                                   tableCellText(activity.customerPhone, width, height),
//                                                   tableCellText(activity.dsrBottle.toString(), width, height),
//                                                   tableCellText(productType, width, height),
//                                                   tableCellText(extraQuantity, width, height),
//                                                   tableCellText(activity.addedByName, width, height),
//                                                   tableCellText(saleType, width, height),
//                                                   tableCellText("${activity.totalPrice} AED", width, height),
//                                                   tableCellText("---", width, height),
//                                                   tableCellText("---", width, height),
//                                                   tableCellText("download", width, height),
//
//                                                   ///edit
//                                                   TableCell(
//                                                     child: InkWell(
//                                                       onTap: () {
//
//                                                       },
//                                                       child: Container(
//                                                         alignment: Alignment.centerLeft,
//                                                         height: height / 15,
//                                                         child: Container(
//                                                           width: width/18,
//                                                           height: height/26,
//                                                           decoration: BoxDecoration(
//                                                             color: Colors.blueAccent,
//                                                             borderRadius: BorderRadius.circular(8),
//                                                           ),
//                                                           child: Center(
//                                                               child: Text_Widget(text: "Edit", fontSize: width/ 135,color: Colors.white,)
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//
//                                                 ],
//                                               );
//                                             }),
//
//                                           );
//
//                                         })),
//                               ),
//                             ],
//                           ),
//                         );
//                       }
//                   ),
//                 ),
//
//                 ///pagination
//
//                 // PaginationWidget(callType: "TICKET")
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//   Widget tableCellText(String text, double width, double height, {double? customHeight}) {
//     return TableCell(
//       child: Container(
//         alignment: Alignment.centerLeft,
//         height: customHeight ?? height / 15, // Default height if not provided
//         child: Text(
//           text,
//           style: GoogleFonts.poppins(
//             color: Colors.black,
//             fontWeight: FontWeight.w500,
//             fontSize: width / 135,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildAgreementsTable(List<ServiceAgreementModel> agreements,
//       {required BuildContext context}) {
//     final extraProvider = Provider.of<CustomerCareWebProvider>(context);
//
//
//     final headings = [
//       "SL.No",
//       "Emirates",
//       "Route",
//       "Date",
//       "Time",
//       "Customer Type",
//       "Customer Name",
//       "Customer ID",
//       "Mobile Number",
//       "DSR",
//       "Product Type",
//       "Return",
//       "SalesMan",
//       "Sale Type",
//       "Amount",
//       "Remarks",
//       "Pdf"
//     ];
//
//     return WillPopScope(
//       onWillPop: () async => false,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: SingleChildScrollView(
//           scrollDirection: Axis.vertical,
//           child: Table(
//             border: const TableBorder.symmetric(
//               borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(10), topRight: Radius.circular(10)),
//               inside: BorderSide(color: Colors.transparent, width: 1),
//             ),
//             columnWidths: {
//               for (int i = 0; i < headings.length; i++)
//                 i: const FixedColumnWidth(150),
//             },
//             children: [
//               _buildTableRow(headings, isHeading: true),
//               ...List.generate(agreements.length, (index) {
//                 final agreement = agreements[index];
//
//                 final DateTime dateTime = DateTime.fromMicrosecondsSinceEpoch(
//                     agreement.addedByDateMillis);
//
//                 final String formattedDate =
//                     "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
//                 String formattedTime = "";
//                 int hour = dateTime.hour;
//                 String period = hour >= 12 ? "PM" : "AM";
//                 hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
//                 formattedTime =
//                     "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";
//
//                 String productType = "";
//                 String extraQuantity = "";
//
//                 if (agreement.fiveGallonBottle != null) {
//                   productType = "5 Gallon Bottle";
//                   extraQuantity =
//                       agreement.fiveGallonBottle!["QUANTITY"]?.toString() ?? "";
//                 } else if (agreement.products != null &&
//                     agreement.products!.isNotEmpty) {
//                   final firstProductKey = agreement.products!.keys.first;
//                   productType = firstProductKey;
//                   extraQuantity = agreement.products![firstProductKey]
//                               ["QUANTITY"]
//                           ?.toString() ??
//                       "";
//                 }
//
//                 String saleType = "";
//                 if (agreement.fiveGallonBottle != null) {
//                   final int deposit =
//                       agreement.fiveGallonBottle!["DEPOSIT"] ?? 0;
//                   final int facility =
//                       agreement.fiveGallonBottle!["FACILITY"] ?? 0;
//
//                   if (deposit > 0 && facility > 0) {
//                     saleType = "DEPOSIT, FACILITY";
//                   } else if (deposit > 0) {
//                     saleType = "DEPOSIT";
//                   } else if (facility > 0) {
//                     saleType = "FACILITY";
//                   }
//                 }
//
//                 final List<String> rowData = [
//                   // Calculate serial number based on current page
//                   // ((extraProvider.returnCurrentPage - 1) *
//                   //             CustomerCareWebProvider.itemsPerPage +
//                   //         index +
//                   //         1)
//                   //     .toString(),
//
//                   (index + 1).toString(),
//                   agreement.region,
//                   agreement.route,
//                   formattedDate,
//                   formattedTime,
//                   agreement.customerType,
//                   agreement.customerName,
//                   agreement.customerId,
//                   agreement.customerPhone,
//                   agreement.dsrBottle.toString(), // DSR field
//                   productType,
//                   extraQuantity,
//                   agreement.addedByName,
//                   saleType, // Sale Type
//                   "${agreement.totalPrice} AED",
//                   "", // Remarks field
//                   "Download"
//                 ];
//
//                 return _buildTableRow(rowData,
//                     isHeading: false, isOddRow: index % 2 == 1);
//               }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//   // Widget _buildAgreementsTable(List<ServiceAgreementModel> agreements,
//   //     {required BuildContext context}) {
//   //   final homeProvider = Provider.of<HomeScreenProviderForCC>(context, listen: false);
//   //   final extraProvider = Provider.of<CustomerCareWebProvider>(context);
//   //
//   //   // First filter by date
//   //   var filteredAgreements = agreements.where((agreement) {
//   //     final agreementDate =  DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
//   //     return homeProvider.isDateInRange(agreementDate);
//   //   }).toList();
//   //
//   //   // Then apply search filters
//   //   if (extraProvider.searchQuery?.isNotEmpty ?? false) {
//   //     final query = extraProvider.searchQuery!.toLowerCase();
//   //     filteredAgreements = filteredAgreements.where((agreement) {
//   //       return agreement.customerName.toLowerCase().contains(query) ||
//   //           agreement.customerId.toLowerCase().contains(query) ||
//   //           agreement.customerPhone.toLowerCase().contains(query) ||
//   //           agreement.addedByName.toLowerCase().contains(query) ||
//   //           agreement.customerType.toLowerCase().contains(query) ||
//   //           agreement.region.toLowerCase().contains(query) ||
//   //           agreement.route.toLowerCase().contains(query);
//   //     }).toList();
//   //   }
//   //
//   //   // Apply filters
//   //   if (extraProvider.selectedRegion != null &&
//   //       extraProvider.selectedRegion != 'Selected Region' &&
//   //       extraProvider.selectedRegion != 'All') {
//   //     filteredAgreements = filteredAgreements
//   //         .where(
//   //             (agreement) => agreement.region == extraProvider.selectedRegion)
//   //         .toList();
//   //   }
//   //
//   //   if (extraProvider.selectedRoute != null &&
//   //       extraProvider.selectedRoute != 'Selected Rout' &&
//   //       extraProvider.selectedRoute != 'All') {
//   //     filteredAgreements = filteredAgreements
//   //         .where((agreement) => agreement.route == extraProvider.selectedRoute)
//   //         .toList();
//   //   }
//   //
//   //   // Update total items for pagination
//   //   extraProvider.setReturnTotalItems(filteredAgreements.length);
//   //
//   //   // Apply pagination
//   //   filteredAgreements = filteredAgreements.sublist(
//   //       extraProvider.returnStartIndex,
//   //       extraProvider.returnEndIndex > filteredAgreements.length
//   //           ? filteredAgreements.length
//   //           : extraProvider.returnEndIndex);
//   //
//   //   final headings = [
//   //     "SL.No",
//   //     "Emirates",
//   //     "Route",
//   //     "Date",
//   //     "Time",
//   //     "Customer Type",
//   //     "Customer Name",
//   //     "Customer ID",
//   //     "Mobile Number",
//   //     "DSR",
//   //     "Product Type",
//   //     "Return",
//   //     "SalesMan",
//   //     "Sale Type",
//   //     "Amount",
//   //     "Remarks",
//   //     "Pdf"
//   //   ];
//   //
//   //   return WillPopScope(
//   //     onWillPop: () async => false,
//   //     child: SingleChildScrollView(
//   //       scrollDirection: Axis.horizontal,
//   //       child: SingleChildScrollView(
//   //         scrollDirection: Axis.vertical,
//   //         child: Table(
//   //           border: const TableBorder.symmetric(
//   //             borderRadius: BorderRadius.only(
//   //                 topLeft: Radius.circular(10), topRight: Radius.circular(10)),
//   //             inside: BorderSide(color: Colors.transparent, width: 1),
//   //           ),
//   //           columnWidths: {
//   //             for (int i = 0; i < headings.length; i++)
//   //               i: const FixedColumnWidth(150),
//   //           },
//   //           children: [
//   //             _buildTableRow(headings, isHeading: true),
//   //             ...List.generate(filteredAgreements.length, (index) {
//   //               final agreement = filteredAgreements[index];
//   //
//   //               final DateTime dateTime = DateTime.fromMicrosecondsSinceEpoch(
//   //                   agreement.addedByDateMillis);
//   //
//   //               final String formattedDate =
//   //                   "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
//   //               String formattedTime = "";
//   //               int hour = dateTime.hour;
//   //               String period = hour >= 12 ? "PM" : "AM";
//   //               hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
//   //               formattedTime =
//   //                   "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";
//   //
//   //               String productType = "";
//   //               String extraQuantity = "";
//   //
//   //               if (agreement.fiveGallonBottle != null) {
//   //                 productType = "5 Gallon Bottle";
//   //                 extraQuantity =
//   //                     agreement.fiveGallonBottle!["QUANTITY"]?.toString() ?? "";
//   //               } else if (agreement.products != null &&
//   //                   agreement.products!.isNotEmpty) {
//   //                 final firstProductKey = agreement.products!.keys.first;
//   //                 productType = firstProductKey;
//   //                 extraQuantity = agreement.products![firstProductKey]
//   //                             ["QUANTITY"]
//   //                         ?.toString() ??
//   //                     "";
//   //               }
//   //
//   //               String saleType = "";
//   //               if (agreement.fiveGallonBottle != null) {
//   //                 final int deposit =
//   //                     agreement.fiveGallonBottle!["DEPOSIT"] ?? 0;
//   //                 final int facility =
//   //                     agreement.fiveGallonBottle!["FACILITY"] ?? 0;
//   //
//   //                 if (deposit > 0 && facility > 0) {
//   //                   saleType = "DEPOSIT, FACILITY";
//   //                 } else if (deposit > 0) {
//   //                   saleType = "DEPOSIT";
//   //                 } else if (facility > 0) {
//   //                   saleType = "FACILITY";
//   //                 }
//   //               }
//   //
//   //               final List<String> rowData = [
//   //                 // Calculate serial number based on current page
//   //                 ((extraProvider.returnCurrentPage - 1) *
//   //                             CustomerCareWebProvider.itemsPerPage +
//   //                         index +
//   //                         1)
//   //                     .toString(),
//   //                 agreement.region,
//   //                 agreement.route,
//   //                 formattedDate,
//   //                 formattedTime,
//   //                 agreement.customerType,
//   //                 agreement.customerName,
//   //                 agreement.customerId,
//   //                 agreement.customerPhone,
//   //                 agreement.dsrBottle.toString(), // DSR field
//   //                 productType,
//   //                 extraQuantity,
//   //                 agreement.addedByName,
//   //                 saleType, // Sale Type
//   //                 "${agreement.totalPrice} AED",
//   //                 "", // Remarks field
//   //                 "Download"
//   //               ];
//   //
//   //               return _buildTableRow(rowData,
//   //                   isHeading: false, isOddRow: index % 2 == 1);
//   //             }),
//   //           ],
//   //         ),
//   //       ),
//   //     ),
//   //   );
//   // }
// }
//
// TableRow _buildTableRow(
//   List<String> cells, {
//   required bool isHeading,
//   bool isOddRow = false,
// }) {
//   return TableRow(
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.only(
//           topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
//           topRight: isHeading ? Radius.circular(10) : Radius.circular(0)),
//       color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
//     ),
//     children: cells.map((cell) {
//       Widget content;
//       cell == 'Download'
//           ? content = Align(
//               alignment: Alignment.centerLeft,
//               child: Container(
//                 decoration: BoxDecoration(
//                     color: blue8ED0, borderRadius: BorderRadius.circular(10)),
//                 alignment: Alignment.center,
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//                 child: Text(
//                   'Download',
//                   textAlign: TextAlign.center,
//                   softWrap: false,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.poppins(
//                     fontWeight: wt500,
//                     fontSize: font12,
//                     color: whiteFFFF,
//                   ),
//                 ),
//               ),
//             )
//           : content = Container(
//               alignment: Alignment.center,
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//               child: Text(
//                 cell,
//                 textAlign: TextAlign.center,
//                 softWrap: false,
//                 overflow: TextOverflow.ellipsis,
//                 style: GoogleFonts.poppins(
//                   fontWeight: wt500,
//                   fontSize: font12,
//                   color: black1111,
//                 ),
//               ),
//             );
//
//       return Padding(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//         child: content,
//       );
//     }).toList(),
//   );
// }
