import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/serviceAgreementService.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Providers/ServiceAgrementProvider.dart';
import '../../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../../../Controllers/CustomerCareWebMainProvider.dart';
import '../../../Controllers/backup.dart';
import '../../../Controllers/home_screen_provider.dart';
import '../../../modalClass/modals.dart';
import '../../PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import 'PaginationForServiceAgrement.dart';
// import 'dart:html' as html;
import 'dart:ui' as ui;
// import 'package:web/web.dart' as web;
import 'dart:typed_data';
// import 'dart:js_interop'; // needed for .toJS



class NewServiceAgreementScreen extends StatefulWidget {
  String fromWhere;
  NewServiceAgreementScreen({super.key,required this.fromWhere});

  @override
  State<NewServiceAgreementScreen> createState() => _NewServiceAgreementScreenState();
}

class _NewServiceAgreementScreenState extends State<NewServiceAgreementScreen> {
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeScreenProviderForCC>(context);
    final newProvider = Provider.of<CustomerCareWebProvider>(context);
    final servicePro = Provider.of<ServiceAgreementProvider>(context);

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 15;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;

    return  Padding(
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
          //                           offset: const Offset(0, 1),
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
          //                                         const SizedBox(width: 8),
          //                                         Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
          //                                       ],
          //                                     ),
          //                                   ),
          //                                 );
          //                               },
          //                             ),
          //                             const SizedBox(width: 5),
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
          //                                         const SizedBox(width: 8),
          //                                         Text( ToDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
          //                                       ],
          //                                     ),
          //                                   ),
          //                                 );
          //                               },
          //                             ),
          //                             const SizedBox(width: 5),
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
          //                             const SizedBox(width: 5),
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
          //
          //                       ],
          //                     ),
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           ),
          //           const SizedBox(width: 16.0),
          //           Consumer<ServiceAgreementProvider>(
          //               builder: (context44,value100,child) {
          //                 return Row(
          //                   children: [
          //                     InkWell(
          //                       onTap: () => value100.fetchInitalPendingTasks("NEW",fromWhere,context),
          //                       child: Container(
          //                         width: 160,
          //                         padding: const EdgeInsets.symmetric(vertical: 12),
          //                         decoration: BoxDecoration(
          //                             color: blue3F9D,
          //                             borderRadius: BorderRadius.circular(27)),
          //                         child: Row(
          //                           mainAxisAlignment: MainAxisAlignment.center,
          //                           children: [
          //                             const Icon(
          //                               Icons.search,
          //                               color: whiteFFFF,
          //                             ),
          //                             sizedBoxWT5,
          //                             const Text_Widget(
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
          //                               value100.resetAndFetchPendingTaskProvider("NEW",fromWhere,context);
          //                             },
          //                             child: Container(
          //                               width: 50,
          //                               padding: const EdgeInsets.all(10),
          //                               decoration: const BoxDecoration(
          //                                 shape: BoxShape.circle,
          //                                 color: blue3F9D,
          //                               ),
          //                               child: const Icon(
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
          const SizedBox(height: 5),
          Flexible(
            fit: FlexFit.tight,
            child:
            servicePro.isLoadingFetchpendingTask
                ? const Center(child: CircularProgressIndicator())
                :
            servicePro.pendingTaskList.isEmpty
                ? const Center(child: Text("No service agreements found"))
                : _buildAgreementsTable(servicePro.pendingTaskList,
                context: context),
          ),
          // Container(
          //   padding: EdgeInsets.symmetric(vertical: 8.0),
          //   color: Colors.blueGrey[50],
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       IconButton(
          //         onPressed: newProvider.extraCurrentPage > 1
          //             ? () => newProvider.previousExtraPage()
          //             : null,
          //         icon: Icon(Icons.keyboard_arrow_left),
          //       ),
          //       Text(
          //         "Page ${newProvider.extraCurrentPage} / ${newProvider.extraTotalPages}",
          //         style: TextStyle(fontSize: 16),
          //       ),
          //       IconButton(
          //         onPressed: newProvider.extraCurrentPage <
          //             newProvider.extraTotalPages
          //             ? () => newProvider.nextExtraPage()
          //             : null,
          //         icon: Icon(Icons.keyboard_arrow_right),
          //       ),
          //     ],
          //   ),
          // ),
          PaginationForServiceAgreemenetTaskWidget(callType: "NEW")
        ],
      ),
    );
  }

  Widget _buildAgreementsTable(
      List<ServiceAgreementModel> agreements, {
        required BuildContext context,
      }) {
    final homeProvider = Provider.of<HomeScreenProviderForCC>(context, listen: false);
    final newProvider = Provider.of<CustomerCareWebProvider>(context);

    // -----------------------------
    // Apply filters
    // -----------------------------
    var filteredAgreements = agreements.where((agreement) {
      final agreementDate = DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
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
      "DSR",
      "Product",
      "NEW",
      "SalesMan",
      "Sale Type",
      "Amount",
      "Date of Agreement",
      "Time of Agreement",
      "Remarks",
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
                    0: FixedColumnWidth(100),
                    1: FixedColumnWidth(100),
                    2: FixedColumnWidth(200),
                    3: FixedColumnWidth(100),
                    4: FixedColumnWidth(150),
                    5: FixedColumnWidth(150),
                    6: FixedColumnWidth(150),
                    7: FixedColumnWidth(150),
                    8: FixedColumnWidth(150),
                    9: FixedColumnWidth(150),
                    10: FixedColumnWidth(150),

                    // for (int i = 1; i < headings.length; i++)
                    //   i: i == 2? const FixedColumnWidth(200) :const FixedColumnWidth(150),
                  },
                  children: [
                    _buildTableRow(headings, isHeading: true),

                    ...List.generate(pagedAgreements.length, (index) {
                      final agreement = pagedAgreements[index];

                      final DateTime dateTime =
                      DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis);

                      final String formattedDate =
                          "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
                      final String formattedTime = _formatTime(dateTime);

                      final saleType = agreement.derivedSaleType.isNotEmpty
                          ? agreement.derivedSaleType
                          : "";

                      // Collect Products + Quantities
                      final productNames = <String>[];
                      final productQuantities = <String>[];

                      if (agreement.fiveGallonBottle != null &&
                          agreement.fiveGallonBottle!.isNotEmpty) {
                        productNames.add("5 Gallon Bottle");
                        productQuantities.add(agreement.fiveGallonBottle!['QUANTITY']?.toString() ?? "0");
                      }

                      if (agreement.products != null && agreement.products!.isNotEmpty) {
                        agreement.products!.forEach((_, product) {
                          productNames.add(product['NAME'] ?? '');
                          productQuantities.add(product['QUANTITY']?.toString() ?? '0');
                        });
                      }

                      final productType = productNames.join("\n");
                      final productQty = productQuantities.join("\n");

                      // Serial Number continues across pages
                      final serialNumber =
                      (newProvider.extraStartIndex + index + 1).toString();

                      final rowData = [
                        serialNumber,
                        agreement.dsrBottle.toString(),
                        productType,
                        productQty,
                        agreement.addedByName,
                        saleType,
                        "${agreement.totalPrice} AED",
                        formattedDate,
                        formattedTime,
                        agreement.remark,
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
  }

// -----------------------------
// HELPERS
// -----------------------------

  String _formatTime(DateTime dateTime) {
    int hour = dateTime.hour;
    final String period = hour >= 12 ? "PM" : "AM";
    hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";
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
        if (cell == "Download" && agreement != null) {
          return _buildDownloadCell(agreement);
        }

        return Container(
          // alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: Text(
            cell,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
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
        final isLoading = servicePro.isDownloading(agreement.agreementId);

        return Align(
          alignment: Alignment.center,
          child: InkWell(
            onTap: () async {
              servicePro.setDownloading(agreement.agreementId, true);
              try {
                final Uint8List pdfBytes = await ServiceAgreementServiceAgreementPDF
                    .createAndDownloadServiceAgreementPdf(agreement: agreement);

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
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              child: isLoading
                  ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
                  : Text(
                'Download',
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        );
      },
    );
  }


// Widget _buildAgreementsTable(List<ServiceAgreementModel> agreements,
  //     {required BuildContext context}) {
  //   final homeProvider =
  //   Provider.of<HomeScreenProviderForCC>(context, listen: false);
  //   final newProvider = Provider.of<CustomerCareWebProvider>(context);
  //
  //   // First filter by date
  //   var filteredAgreements = agreements.where((agreement) {
  //     final agreementDate =
  //     DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
  //     return homeProvider.isDateInRange(agreementDate);
  //   }).toList();
  //
  //   // Then apply search filters
  //   if (newProvider.searchQuery?.isNotEmpty ?? false) {
  //     final query = newProvider.searchQuery!.toLowerCase();
  //     filteredAgreements = filteredAgreements.where((agreement) {
  //       return agreement.customerName.toLowerCase().contains(query) ||
  //           agreement.customerId.toLowerCase().contains(query) ||
  //           agreement.customerPhone.toLowerCase().contains(query) ||
  //           agreement.addedByName.toLowerCase().contains(query) ||
  //           agreement.customerType
  //               .toLowerCase()
  //               .contains(query) || // Added customer type search
  //           agreement.region
  //               .toLowerCase()
  //               .contains(query) || // Added emirates search
  //           agreement.route.toLowerCase().contains(query);
  //     }).toList();
  //   }
  //
  //   // // Apply region filter
  //   // if (newProvider.selectedRegion != null &&
  //   //     newProvider.selectedRegion != 'Selected Region' &&
  //   //     newProvider.selectedRegion != 'All') {
  //   //   filteredAgreements = filteredAgreements
  //   //       .where(
  //   //           (agreement) => agreement.region == newProvider.selectedRegion)
  //   //       .toList();
  //   // }
  //   //
  //   // // Apply route filter
  //   // if (newProvider.selectedRoute != null &&
  //   //     newProvider.selectedRoute != 'Selected Rout' &&
  //   //     newProvider.selectedRoute != 'All') {
  //   //   filteredAgreements = filteredAgreements
  //   //       .where((agreement) => agreement.route == newProvider.selectedRoute)
  //   //       .toList();
  //   // }
  //
  //   // Update total items for pagination
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (context.mounted) {
  //       Provider.of<CustomerCareWebProvider>(context, listen: false).setExtraTotalItems(filteredAgreements.length);
  //     }
  //   });
  //   // newProvider.setExtraTotalItems(filteredAgreements.length);
  //
  //   // Apply pagination
  //   filteredAgreements = filteredAgreements.sublist(
  //       newProvider.extraStartIndex,
  //       newProvider.extraEndIndex > filteredAgreements.length
  //           ? filteredAgreements.length
  //           : newProvider.extraEndIndex);
  //
  //   final headings = [
  //     "SL.No",
  //     // "Customer Name",
  //     // "Customer ID",
  //     // "Mobile Number",
  //     // "Route",
  //     // "Customer Type",
  //     "DSR",
  //
  //     // "Emirates",
  //     "Product",
  //     "New"
  //     "SalesMan",
  //     "Sale Type",
  //     "Amount",
  //     "Date of Agreement",
  //     "Time of Agreement",
  //     "Remarks",
  //     "Pdf"
  //   ];
  //
  //   return WillPopScope(
  //     onWillPop: () async => false,
  //     child: Column(
  //       children: [
  //         // Show result count
  //         // Padding(
  //         //   padding: const EdgeInsets.symmetric(vertical: 0),
  //         //   child: Text(
  //         //     'Found ${filteredAgreements.length} results',
  //         //     style: const TextStyle(color: grey5454),
  //         //   ),
  //         // ),
  //         Expanded(
  //           child: SingleChildScrollView(
  //             scrollDirection: Axis.horizontal,
  //             child: SingleChildScrollView(
  //               scrollDirection: Axis.vertical,
  //               child: Table(
  //                 border: const TableBorder.symmetric(
  //                   borderRadius: BorderRadius.only(
  //                       topLeft: Radius.circular(10),
  //                       topRight: Radius.circular(10)),
  //                   inside: BorderSide(color: Colors.transparent, width: 1),
  //                 ),
  //                 columnWidths: {
  //                   for (int i = 0; i < headings.length; i++)
  //                     i: const FixedColumnWidth(150),
  //                 },
  //                 children: [
  //                   _buildTableRow(headings, isHeading: true),
  //
  //                   ...List.generate(filteredAgreements.length, (index) {
  //                     final agreement = filteredAgreements[index];
  //
  //                     final DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis);
  //
  //
  //                     final String formattedDate =
  //                         "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
  //                     String formattedTime = "";
  //                     int hour = dateTime.hour;
  //                     String period = hour >= 12 ? "PM" : "AM";
  //                     hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
  //                     formattedTime =
  //                     "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";
  //
  //                     final saleType = agreement.derivedSaleType.isNotEmpty
  //                         ? agreement.derivedSaleType
  //                         : "";
  //
  //                     // String productType = "";
  //                     // String extraQuantity = "";
  //                     //
  //                     // if (agreement.fiveGallonBottle != null) {
  //                     //   productType = "5 Gallon Bottle";
  //                     //   extraQuantity = agreement.fiveGallonBottle!["QUANTITY"]
  //                     //       ?.toString() ??
  //                     //       "";
  //                     // }
  //                     // else if (agreement.products != null &&
  //                     //     agreement.products!.isNotEmpty) {
  //                     //   final firstProductKey = agreement.products!.keys.first;
  //                     //   productType = firstProductKey;
  //                     //   extraQuantity = agreement.products![firstProductKey]
  //                     //   ["QUANTITY"]
  //                     //       ?.toString() ??
  //                     //       "";
  //                     // }
  //
  //                     // Prepare product names and quantities
  //                     List<String> productNames = [];
  //                     List<String> productQuantities = [];
  //
  //                     // add Five Gallon Bottle details if available
  //                     if (agreement.fiveGallonBottle != null && agreement.fiveGallonBottle!.isNotEmpty) {
  //                       final fg = agreement.fiveGallonBottle!;
  //                       productNames.add("5 Gallon Bottle");
  //                       productQuantities.add(fg['QUANTITY']?.toString() ?? '0');
  //                     }
  //
  //                     // add products if available
  //                     if (agreement.products != null && agreement.products!.isNotEmpty) {
  //                       agreement.products!.forEach((key, product) {
  //                         productNames.add(product['NAME'] ?? '');
  //                         productQuantities.add(product['QUANTITY']?.toString() ?? '0');
  //                       });
  //                     }
  //
  //
  //                     final productType = productNames.join("\n");
  //                     final extraQuantity = productQuantities.join("\n");
  //
  //
  //                     final List<String> rowData = [
  //                       agreement.serialNumber.toString(),     // SL.No
  //                       agreement.dsrBottle.toString(),        // DSR
  //                       productType,                           // Product
  //                       extraQuantity,                         // NEW (quantities)
  //                       agreement.addedByName,                 // SalesMan
  //                       saleType,                              // Sale Type
  //                       "${agreement.totalPrice} AED",         // Amount
  //                       formattedDate,                         // Date of Agreement
  //                       formattedTime,                         // Time of Agreement
  //                       agreement.remark,                      // Remarks
  //                       "Download"                             // Pdf
  //                     ];
  //
  //
  //
  //
  //                     // final List<String> rowData = [
  //                     //   // Calculate serial number based on current page
  //                     //   // ((newProvider.extraCurrentPage - 1) *
  //                     //   //     CustomerCareWebProvider.itemsPerPage +
  //                     //   //     index +
  //                     //   //     1)
  //                     //   //     .toString(),
  //                     //   agreement.serialNumber.toString(),
  //                     //   // agreement.customerName,
  //                     //   // agreement.customerId,
  //                     //   // agreement.customerPhone,
  //                     //   // agreement.route,
  //                     //   // agreement.customerType,
  //                     //   agreement.dsrBottle.toString(), // DSR field
  //                     //
  //                     //   agreement.region,
  //                     //   productType,
  //                     //   // extraQuantity,
  //                     //   agreement.addedByName,
  //                     //   saleType, // Sale Type
  //                     //   "${agreement.totalPrice} AED",
  //                     //   formattedDate,
  //                     //   formattedTime,
  //                     //   agreement.remark, // Remarks field
  //                     //   "Download"
  //                     // ];
  //
  //                     return _buildTableRow(rowData,
  //                         isHeading: false,
  //                         isOddRow: index % 2 == 1,
  //                         agreement: agreement);
  //                   }),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  //
  // TableRow _buildTableRow(
  //     List<String> cells, {
  //       required bool isHeading,
  //       bool isOddRow = false,
  //       ServiceAgreementModel? agreement,
  //     }) {
  //   var height = MediaQuery.of(context).size.height;
  //   var width = MediaQuery.of(context).size.width;
  //   return TableRow(
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.only(
  //         topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
  //         topRight: isHeading ? Radius.circular(10) : Radius.circular(0),
  //       ),
  //       color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
  //     ),
  //     children: cells.map((cell) {
  //       Widget content;
  //
  //       if(cell == 'Product' && agreement != null && agreement.products!.isNotEmpty){
  //         content = Container(
  //           width: width / 6,
  //           alignment: Alignment.centerLeft,
  //           height: (agreement.fiveGallonBottle != null && agreement.fiveGallonBottle!.isNotEmpty) ||
  //               (agreement.products != null && agreement.products!.isNotEmpty)
  //               ? null
  //               : height / 15,
  //           padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //           child: (agreement.fiveGallonBottle != null && agreement.fiveGallonBottle!.isNotEmpty) ||
  //               (agreement.products != null && agreement.products!.isNotEmpty)
  //               ? Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               // --- First show Five Gallon Bottle entries ---
  //               if (agreement.fiveGallonBottle != null && agreement.fiveGallonBottle!.isNotEmpty)
  //                 ...agreement.fiveGallonBottle!.entries.map((entry) {
  //                   final bottle = entry.value;
  //                   return Padding(
  //                     padding: const EdgeInsets.symmetric(vertical: 2),
  //                     child: Text(
  //                       bottle['NAME'] ?? '',
  //                       style: GoogleFonts.poppins(
  //                         color: Colors.black,
  //                         fontWeight: FontWeight.w400,
  //                         fontSize: width / 140,
  //                       ),
  //                       overflow: TextOverflow.ellipsis,
  //                     ),
  //                   );
  //                 }),
  //
  //               // --- Then show Products entries ---
  //               if (agreement.products != null && agreement.products!.isNotEmpty)
  //                 ...agreement.products!.entries.map((entry) {
  //                   final product = entry.value;
  //                   return Padding(
  //                     padding: const EdgeInsets.symmetric(vertical: 2),
  //                     child: Text(
  //                       product['NAME'] ?? '',
  //                       style: GoogleFonts.poppins(
  //                         color: Colors.black,
  //                         fontWeight: FontWeight.w400,
  //                         fontSize: width / 140,
  //                       ),
  //                       overflow: TextOverflow.ellipsis,
  //                     ),
  //                   );
  //                 }),
  //             ],
  //           )
  //               : Text(
  //             "No Products",
  //             style: GoogleFonts.poppins(
  //               color: Colors.grey,
  //               fontWeight: FontWeight.w400,
  //               fontSize: width / 140,
  //             ),
  //           ),
  //         );
  //       }
  //
  //       if (cell == 'Download' && agreement != null) {
  //         content = Consumer<ServiceAgreementProvider>(
  //           builder: (context, servicePro, child) {
  //             final isLoading = servicePro.isDownloading(agreement.agreementId);
  //
  //             return Align(
  //               alignment: Alignment.centerLeft,
  //               child: InkWell(
  //                 // onTap: () async {
  //                 //   servicePro.setDownloading(agreement.agreementId, true);
  //                 //   try {
  //                 //     await ServiceAgreementServiceAgreementPDF
  //                 //         .createAndDownloadServiceAgreementPdf(
  //                 //       agreement: agreement,
  //                 //     );
  //                 //   } catch (e) {
  //                 //     print('Error generating PDF: $e');
  //                 //   } finally {
  //                 //     servicePro.setDownloading(agreement.agreementId, false);
  //                 //   }
  //                 // },
  //                 ///
  //                 // onTap: () async {
  //                 //   servicePro.setDownloading(agreement.agreementId, true);
  //                 //   try {
  //                 //     final pdfBytes = await ServiceAgreementServiceAgreementPDF
  //                 //         .createAndDownloadServiceAgreementPdf(agreement: agreement);
  //                 //
  //                 //     // For Web: show in dialog
  //                 //     if (kIsWeb) {
  //                 //       // final blob = html.Blob([pdfBytes], 'application/pdf');
  //                 //       // final url = html.Url.createObjectUrlFromBlob(blob);
  //                 //
  //                 //       // ignore: undefined_prefixed_name
  //                 //       // ui.platformViewRegistry.registerViewFactory(
  //                 //       //   'pdf-view-${agreement.agreementId}',
  //                 //       //       // (int viewId) => html.IFrameElement()
  //                 //       //     // ..src = url
  //                 //       //     // ..style.border = 'none',
  //                 //       // );
  //                 //
  //                 //       // Convert PDF bytes to Blob and create a URL
  //                 //       final blob = html.Blob([pdfBytes], 'application/pdf');
  //                 //       final url = html.Url.createObjectUrlFromBlob(blob);
  //                 //
  //                 //       final viewType = 'pdf-view-${agreement.agreementId}';
  //                 //
  //                 //       // 🔑 Register the view factory before showing HtmlElementView
  //                 //       // ignore: undefined_prefixed_name
  //                 //       ui.platformViewRegistry.registerViewFactory(
  //                 //         viewType,
  //                 //             (int viewId) => html.IFrameElement()
  //                 //           ..src = url
  //                 //           ..style.border = 'none'
  //                 //           ..style.width = '100%'
  //                 //           ..style.height = '100%',
  //                 //       );
  //                 //
  //                 //       showDialog(
  //                 //         context: context,
  //                 //         builder: (_) => AlertDialog(
  //                 //           contentPadding: EdgeInsets.zero,
  //                 //           content: SizedBox(
  //                 //             width: 600,
  //                 //             height: 800,
  //                 //             child: HtmlElementView(viewType: 'pdf-view-${agreement.agreementId}'),
  //                 //           ),
  //                 //         ),
  //                 //       );
  //                 //     }
  //                 //   } catch (e) {
  //                 //     print('Error generating PDF: $e');
  //                 //   } finally {
  //                 //     servicePro.setDownloading(agreement.agreementId, false);
  //                 //   }
  //                 // },
  //                 onTap: () async {
  //                   servicePro.setDownloading(agreement.agreementId, true);
  //                   try {
  //                     final Uint8List pdfBytes = await ServiceAgreementServiceAgreementPDF
  //                         .createAndDownloadServiceAgreementPdf(agreement: agreement);
  //
  //                     if (kIsWeb) {
  //                       // 🔑 Convert Dart Uint8List -> JS Uint8Array
  //                       final jsArray = pdfBytes.toJS; // from dart:js_interop
  //
  //                       // Wrap into a Blob
  //                       final blob = web.Blob([jsArray].toJS, web.BlobPropertyBag(type: 'application/pdf'));
  //                       final url = web.URL.createObjectURL(blob);
  //
  //                       final viewType = 'pdf-view-${agreement.agreementId}';
  //
  //                       // Register the iframe
  //                       // ignore: undefined_prefixed_name
  //                       ui.platformViewRegistry.registerViewFactory(
  //                         viewType,
  //                             (int viewId) => web.HTMLIFrameElement()
  //                           ..src = url
  //                           ..style.border = 'none'
  //                           ..style.width = '100%'
  //                           ..style.height = '100%',
  //                       );
  //
  //                       // Show dialog
  //                       showDialog(
  //                         context: context,
  //                         builder: (_) => AlertDialog(
  //                           contentPadding: EdgeInsets.zero,
  //                           content: SizedBox(
  //                             width: 600,
  //                             height: 800,
  //                             child: HtmlElementView(viewType: viewType),
  //                           ),
  //                         ),
  //                       );
  //                     }
  //                   } catch (e) {
  //                     print('Error generating PDF: $e');
  //                   } finally {
  //                     servicePro.setDownloading(agreement.agreementId, false);
  //                   }
  //                 },
  //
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
  //           },
  //         );
  //       } else {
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
  //
  //       return Padding(
  //         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
  //         child: content,
  //       );
  //     }).toList(),
  //   );
  // }

}
