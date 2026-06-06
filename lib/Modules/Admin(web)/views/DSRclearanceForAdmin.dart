import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/subscriptionPrizeScreen/allContentForDSRClearance.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/report_section_widgets.dart';
import '../../../Widgets/firestore_pagination_widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../controllers/admin_controllers.dart';
import '../widgets/custom_dropdown_widget.dart';
import '../widgets/filter_buttons_for_admin.dart';

class Dsrclearanceforadmin extends StatelessWidget {
  Dsrclearanceforadmin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final adminController = Provider.of<AdminProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.1),
              offset: const Offset(0, 10),
              blurRadius: 10,
              spreadRadius: -10,
            ),
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.2),
              offset: const Offset(0, 20),
              blurRadius: 20,
              spreadRadius: -20,
            ),
          ],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // Header with search
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'DSR Clearance',
                    fontSize: 22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                  Row(
                    children: [
                      Consumer<AdminProvider>(builder: (ctx, v, child) {
                        return Container(
                          width: width / 8,
                          height: 44,
                          padding: const EdgeInsets.fromLTRB(15, 10, 18, 10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            border: Border.all(color: grey9B9B),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1A000000),
                                offset: Offset(0, 4),
                                blurRadius: 10,
                                spreadRadius: -2,
                              ),
                              BoxShadow(
                                color: Color(0x33000000),
                                offset: Offset(0, 4),
                                blurRadius: 10,
                                spreadRadius: -2,
                              ),
                            ],
                          ),
                          child: TextField(
                            textAlign: TextAlign.start,
                            controller: v.dsrClearanceSearchQuery,
                            textAlignVertical: TextAlignVertical.center,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 10),
                              hintText: "Search here",
                              hintStyle: TextStyle(color: grey5454),
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.search, color: black1111),
                            ),
                          ),
                        );
                      }),
                      SizedBox(width: 10,),
                      Consumer<AdminProvider>(builder: (ctx, admin, child) {
                        return SearchButton(onTap: () async {
                          await admin.fetchInitialDsrClearance(
                            queryText: admin.dsrClearanceSearchQuery.text,
                            regionQuery: admin.selectedRegionForDSR == "All"
                                ? null
                                : admin.selectedRegionForDSR,
                            statusQuery: admin.selectedDsrStatus,
                            fromDate: admin.fromDate,
                            toDate: admin.toDate,
                          );
                        });
                      }),
                      SizedBox(width: 10,),
                      Consumer<AdminProvider>(builder: (ctx, admin, child) {
                        return RefreshButton(onTap: () async {
                          admin.clearDsrClearanceFilters();
                          await admin.fetchInitialDsrClearance(
                            queryText: admin.dsrClearanceSearchQuery.text,
                            regionQuery: admin.selectedRegionForDSR == "All"
                                ? null
                                : admin.selectedRegionForDSR,
                            statusQuery: admin.selectedDsrStatus,
                            fromDate: admin.fromDate,
                            toDate: admin.toDate,
                          );
                        });
                      })
                    ],
                  ),

                ],
              ),
              sizedBoxHT10,
              // Filters container
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(1, 4),
                      blurRadius: 15,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        // Container(
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.start,
                        //     children: [
                        //       Align(
                        //         alignment: Alignment.centerLeft,
                        //         child: Container(
                        //           // color: Colors.red,
                        //           height: 80,
                        //           padding: const EdgeInsets.all(16),
                        //           child: Consumer<AdminProvider>(
                        //             builder: (context, value, child) {
                        //               var width =
                        //                   MediaQuery.of(context).size.width;
                        //
                        //               return Row(
                        //                 children: [
                        //                   /// ✅ Manually added "All" button
                        //                   Padding(
                        //                     padding: EdgeInsets.only(
                        //                         right: width / 80),
                        //                     child: InkWell(
                        //                       onTap: () async {
                        //                         value.setSelectedRegionForDSR(
                        //                             "All"); // ✅ Update selected region
                        //                       },
                        //                       child: Container(
                        //                         height: 41,
                        //                         padding: EdgeInsets.symmetric(
                        //                             horizontal: width / 80),
                        //                         decoration: BoxDecoration(
                        //                           borderRadius:
                        //                               BorderRadius.circular(30),
                        //                           boxShadow: const [
                        //                             BoxShadow(
                        //                               color: Color(0x1A000000),
                        //                               offset: Offset(0, 4),
                        //                               blurRadius: 10,
                        //                               spreadRadius: -2,
                        //                             ),
                        //                             BoxShadow(
                        //                               color: Color(0x33000000),
                        //                               offset: Offset(0, 4),
                        //                               blurRadius: 10,
                        //                               spreadRadius: -2,
                        //                             ),
                        //                           ],
                        //                           border: Border.all(
                        //                             color:
                        //                                 value.selectedRegionForDSR ==
                        //                                         "All"
                        //                                     ? blue3F9D
                        //                                     : grey9B9B,
                        //                             // color: selectedRegion == "All" ? blue3F9D : grey9B9B,
                        //                             width: 1,
                        //                           ),
                        //                           color:
                        //                               value.selectedRegionForDSR ==
                        //                                       "All"
                        //                                   ? blue3F9D
                        //                                   : whiteFFFF,
                        //                         ),
                        //                         child: Center(
                        //                           child: Row(
                        //                             mainAxisAlignment:
                        //                                 MainAxisAlignment.start,
                        //                             children: [
                        //                               Text(
                        //                                 "All",
                        //                                 style:
                        //                                     GoogleFonts.poppins(
                        //                                   textStyle: TextStyle(
                        //                                     fontSize: 14,
                        //                                     color:
                        //                                         value.selectedRegionForDSR ==
                        //                                                 "All"
                        //                                             ? whiteFFFF
                        //                                             : grey5454,
                        //                                     fontWeight: wt400,
                        //                                   ),
                        //                                 ),
                        //                               ),
                        //                               // const SizedBox(width: 8),
                        //                               // Visibility(
                        //                               //   visible: value
                        //                               //           .selectedRegionForDSR ==
                        //                               //       "All",
                        //                               //   child: Container(
                        //                               //     width: width / 41.23,
                        //                               //     height: 22,
                        //                               //     padding:
                        //                               //         const EdgeInsets
                        //                               //             .symmetric(
                        //                               //             horizontal:
                        //                               //                 2),
                        //                               //     decoration:
                        //                               //         BoxDecoration(
                        //                               //       borderRadius:
                        //                               //           BorderRadius
                        //                               //               .circular(
                        //                               //                   18),
                        //                               //       color: const Color(
                        //                               //           0x26FFFFFF),
                        //                               //     ),
                        //                               //     child: Center(
                        //                               //       child: Text(
                        //                               //         '${value.totalDsrCount}',
                        //                               //         // '${value.routeDocCount}',
                        //                               //
                        //                               //         style: GoogleFonts
                        //                               //             .poppins(
                        //                               //           textStyle:
                        //                               //               TextStyle(
                        //                               //             color:
                        //                               //                 whiteFFFF,
                        //                               //             fontSize: 15,
                        //                               //             fontWeight:
                        //                               //                 wt400,
                        //                               //           ),
                        //                               //         ),
                        //                               //       ),
                        //                               //     ),
                        //                               //   ),
                        //                               // )
                        //                             ],
                        //                           ),
                        //                         ),
                        //                       ),
                        //                     ),
                        //                   ),
                        //
                        //                   /// ✅ List of dynamic region buttons
                        //                   Container(
                        //                     width: 600,
                        //                     child: ListView.separated(
                        //                       separatorBuilder: (context, index) => SizedBox(width: 10,),
                        //                       shrinkWrap: true,
                        //                       scrollDirection: Axis.horizontal,
                        //
                        //                       itemCount:
                        //                           value.allRegionsList.length,
                        //                       itemBuilder: (context, index) {
                        //                         final item =
                        //                             value.allRegionsList[index];
                        //                         final bool isSelected = value
                        //                                 .selectedRegionForDSR ==
                        //                             item.regionID;
                        //
                        //                         return InkWell(
                        //                           onTap: () async {
                        //                             value
                        //                                 .setSelectedRegionForDSR(
                        //                                     item.regionID);
                        //                           },
                        //                           child: Container(
                        //                             height: 35,
                        //                             padding:
                        //                                 EdgeInsets.symmetric(
                        //                                     horizontal:
                        //                                         width / 150),
                        //
                        //                             decoration: BoxDecoration(
                        //                               borderRadius:
                        //                                   BorderRadius.circular(
                        //                                       30),
                        //                               boxShadow: const [
                        //                                 BoxShadow(
                        //                                   color:
                        //                                       Color(0x1A000000),
                        //                                   offset: Offset(0, 4),
                        //                                   blurRadius: 10,
                        //                                   spreadRadius: -2,
                        //                                 ),
                        //                                 BoxShadow(
                        //                                   color:
                        //                                       Color(0x33000000),
                        //                                   offset: Offset(0, 4),
                        //                                   blurRadius: 10,
                        //                                   spreadRadius: -2,
                        //                                 ),
                        //                               ],
                        //                               border: Border.all(
                        //                                 color: isSelected
                        //                                     ? blue3F9D
                        //                                     : grey9B9B,
                        //                                 width: 1,
                        //                               ),
                        //                               color: isSelected
                        //                                   ? blue3F9D
                        //                                   : whiteFFFF,
                        //                             ),
                        //                             child: Center(
                        //                               child: Row(
                        //                                 children: [
                        //                                   Text(
                        //                                     item.regionName,
                        //                                     style: GoogleFonts
                        //                                         .poppins(
                        //                                       textStyle:
                        //                                           TextStyle(
                        //                                         fontSize: 14,
                        //                                         color: isSelected
                        //                                             ? whiteFFFF
                        //                                             : grey5454,
                        //                                         fontWeight:
                        //                                             wt400,
                        //                                       ),
                        //                                     ),
                        //                                   ),
                        //                                   // const SizedBox(
                        //                                   //     width: 8),
                        //                                   // if (isSelected)
                        //                                   //   Container(
                        //                                   //     width:
                        //                                   //         width / 41.23,
                        //                                   //     height: 22,
                        //                                   //     padding:
                        //                                   //         const EdgeInsets
                        //                                   //             .symmetric(
                        //                                   //             horizontal:
                        //                                   //                 2),
                        //                                   //     decoration:
                        //                                   //         BoxDecoration(
                        //                                   //       borderRadius:
                        //                                   //           BorderRadius
                        //                                   //               .circular(
                        //                                   //                   18),
                        //                                   //       color: const Color(
                        //                                   //           0x26FFFFFF),
                        //                                   //     ),
                        //                                   //     child: Center(
                        //                                   //       child: Text(
                        //                                   //         '${value.totalDsrCount}',
                        //                                   //         style: GoogleFonts
                        //                                   //             .poppins(
                        //                                   //           textStyle:
                        //                                   //               TextStyle(
                        //                                   //             color:
                        //                                   //                 whiteFFFF,
                        //                                   //             fontSize:
                        //                                   //                 15,
                        //                                   //             fontWeight:
                        //                                   //                 wt400,
                        //                                   //           ),
                        //                                   //         ),
                        //                                   //       ),
                        //                                   //     ),
                        //                                   //   ),
                        //                                 ],
                        //                               ),
                        //                             ),
                        //                           ),
                        //                         );
                        //                       },
                        //                     ),
                        //                   ),
                        //                 ],
                        //               );
                        //             },
                        //           ),
                        //         ),
                        //       ),
                        //       sizedBoxWT5,
                        //     ],
                        //   ),
                        // ),
                        Consumer<AdminProvider>(
                          builder: (context,value,child) {
                            return SizedBox(
                              width: 250,
                              height: 45,
                              child: CustomDropdownWidget(
                                title: '',
                                height: 45,
                                showTitle: false,
                                borderColor: grey9B9B,
                                borderRadius: 30,
                                width: 250,
                                label: 'Select Region',
                                textColor: grey5454,
                                fontSize: 16,
                                fontWeight: wt400,
                                selectedValue:
                                value.selectedRegionNameForDSR,
                                onChanged: (val) async {
                                  if (val == null) return;
                                  final selectedRegion = value.allRegionsList.firstWhere(
                                        (e) => e.regionName == val,
                                  );
                                  value.setSelectedRegionForDSR(selectedRegion.regionID);
                                  value.setSelectedRegionNameForDSR(val);
                                  await value.fetchInitialDsrClearance(
                                    queryText: value.dsrClearanceSearchQuery.text,
                                    regionQuery: dateProvider.selectedRegionForDSR == "All"
                                        ? null
                                        : dateProvider.selectedRegionForDSR,
                                    statusQuery:value.selectedDsrStatus,
                                    fromDate: value.fromDate,
                                    toDate: value.toDate,
                                  );
                                },
                                items:value.allRegionsList
                                    .map((e) => e.regionName ?? '')
                                    .toList(),
                                showShadow: true,
                              ),
                            );
                          }
                        ),
                        sizedBoxWT20,
                        Expanded(flex: 2,
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () async{
                                    await dateProvider.selectFromDate(context);
                                    if(dateProvider.fromDate!=null&&dateProvider.toDate!=null) {
                                      dateProvider.fetchInitialDsrClearance(
                                        queryText: dateProvider.dsrClearanceSearchQuery.text,
                                        regionQuery: dateProvider.selectedRegionForDSR == "All"
                                            ? null
                                            : dateProvider.selectedRegionForDSR,
                                        statusQuery: dateProvider.selectedDsrStatus,
                                        fromDate: dateProvider.fromDate,
                                        toDate: dateProvider.toDate,
                                      );
                                    }
                                  },
                                  child: Container(
                                    height: 44,
                                    padding: EdgeInsets.only(
                                      left: width / 80,
                                      right: width / 80,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: grey9B9B,
                                        width: 1,
                                      ),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x1A000000),
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -2,
                                        ),
                                        BoxShadow(
                                          color: Color(0x33000000),
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -2,
                                        ),
                                      ],
                                      color: Colors.white,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text_Widget(
                                            text: dateProvider.fromDate != null
                                                ? DateFormat('dd/MM/yyyy')
                                                    .format(
                                                        dateProvider.fromDate!)
                                                : 'From Date',
                                            fontSize: width / 91.83,
                                            fontweight: wt400,
                                            color: grey5454,
                                            textOverflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Icon(
                                          Icons.calendar_month,
                                          size: width / 53.33,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              sizedBoxWT10,
                              // To date picker
                              Expanded(
                                child: GestureDetector(
                                  onTap: () async{
                                    await dateProvider.selectToDate(context);
                                    if(dateProvider.fromDate!=null&&dateProvider.toDate!=null) {
                                      dateProvider.fetchInitialDsrClearance(
                                        queryText: dateProvider.dsrClearanceSearchQuery.text,
                                        regionQuery: dateProvider.selectedRegionForDSR == "All"
                                            ? null
                                            : dateProvider.selectedRegionForDSR,
                                        statusQuery: dateProvider.selectedDsrStatus,
                                        fromDate: dateProvider.fromDate,
                                        toDate: dateProvider.toDate,
                                      );
                                    }
                                  },
                                  child: Container(
                                    height: 44,
                                    padding: EdgeInsets.only(
                                      left: width / 80,
                                      right: width / 80,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: grey9B9B,
                                        width: 1,
                                      ),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x1A000000),
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -2,
                                        ),
                                        BoxShadow(
                                          color: Color(0x33000000),
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -2,
                                        ),
                                      ],
                                      color: Colors.white,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: Text_Widget(
                                            text: dateProvider.toDate != null
                                                ? DateFormat('dd/MM/yyyy')
                                                    .format(
                                                        dateProvider.toDate!)
                                                : 'To Date',
                                            fontSize: width / 91.83,
                                            fontweight: wt400,
                                            color: grey5454,
                                            textOverflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Icon(
                                          Icons.calendar_month,
                                          size: width / 53.33,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    // Status filters and download button row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Consumer<AdminProvider>(
                                builder: (context, admin, _) {
                                  return FilterButtonsForAdmin2(
                                    unSelectedTextColor: black0000,
                                    unSelectedColor: whiteF3F3,
                                    borderColor: Colors.transparent,
                                    borderRadius: 8,
                                    items: admin.statusItems,
                                    onItemSelected: (item) async {
                                      await admin.fetchInitialDsrClearance(
                                        queryText: admin.dsrClearanceSearchQuery.text,
                                        regionQuery: admin.selectedRegionForDSR == "All"
                                            ? null
                                            : admin.selectedRegionForDSR,
                                        statusQuery: item.name,
                                        fromDate: admin.fromDate,
                                        toDate: admin.toDate,
                                      );
                                    },
                                  );
                                },
                              )
                            ],
                          ),
                        ),

                        // Download button
                        Consumer<AdminProvider>(
                          builder: (ctx,v,child) {
                            return ExcelDownloadButton(
                              onTap: (){
                                v.exportAllDsrClearanceExcel(
                                  queryText: v.dsrClearanceSearchQuery.text,
                                  regionQuery: v.selectedRegionForDSR == "All"
                                      ? null
                                      : v.selectedRegionForDSR,
                                  statusQuery: v.selectedDsrStatus,
                                  fromDate: v.fromDate,
                                  toDate: v.toDate,
                                );

                              },

                            );
                          }
                        ),
                        // SizedBox(width: 8,),
                        // Consumer<AdminProvider>(
                        //   builder: (ctx,v,child) {
                        //     return InkWell(
                        //       onTap: () async {
                        //        await  v.generateDsrClearancePdf(v.filterDsrClearanceRequestsListAdmin);
                        //
                        //
                        //       },
                        //       child: Container(
                        //         height: 50,
                        //         width: 50,
                        //         decoration: BoxDecoration(
                        //           shape: BoxShape.circle,
                        //           color: whiteFFFF,
                        //           border: Border.all(color: Color(0xFF2C3F9D),),
                        //
                        //           boxShadow: [
                        //             BoxShadow(
                        //               color: const Color(0xFF000000).withOpacity(0.2),
                        //               offset: const Offset(0, 4),
                        //               blurRadius: 4,
                        //               spreadRadius: -1,
                        //             ),
                        //           ],
                        //         ),
                        //         child: Image.asset(
                        //           color: Color(0xFF2C3F9D),
                        //           "assets/icons/pdf.png",
                        //           scale: 4,
                        //         ),
                        //       ),
                        //     );
                        //   }
                        // ),
                      ],
                    ),
                    const SizedBox(height: 8,),
                    Consumer<AdminProvider>(
                      builder: (context,adminPro,child) {
                        var isAllSelected=adminPro.selectedDsrListIndex.length==adminPro.dsrClearanceDocCount;
                        if(adminPro.selectedDsrStatus=="REQUESTED"&&adminPro.filterDsrClearanceRequestsListAdmin.isNotEmpty) {
                          return Row(
                            children: [
                              adminPro.isEnableSelection?InkWell(
                                  onTap:isAllSelected?null: () {
                                    adminPro.selectAllIndex();
                                  },
                                  child: Container(
                                    height: 30,
                                    alignment: Alignment.center,
                                    // width: width / 9.14,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width / 106.6,
                                    ),
                                    decoration: BoxDecoration(
                                      color:isAllSelected?blue3F9D: whiteF3F3,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text_Widget(
                                      text: "Select all",
                                      fontSize: width / 100,
                                      fontweight: wt500,
                                      color:isAllSelected?Colors.white: black5454,
                                    ),
                                  )):InkWell(
                        onTap: () {
                        adminPro.enableSelectionDsr();
                        },
                        child: Container(
                          height: 30,
                          alignment: Alignment.center,
                          // width: width / 9.14,
                          padding: EdgeInsets.symmetric(
                            horizontal: width / 106.6,
                          ),
                          decoration: BoxDecoration(
                            color: whiteF3F3,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: "Select",
                            fontSize: width / 100,
                            fontweight: wt500,
                            color: black5454,
                          ),
                        )),
                              const SizedBox(width: 8,),
                             adminPro.selectedDsrListIndex.isNotEmpty? InkWell(
                                  onTap:() {
                                    adminPro.removeAllIndex();
                                  },
                                  child: Container(
                                    height: 30,
                                    alignment: Alignment.center,
                                    // width: width / 9.14,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width / 106.6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: whiteF3F3,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text_Widget(
                                      text: "Unselect all",
                                      fontSize: width / 100,
                                      fontweight: wt500,
                                      color: black5454,
                                    ),
                                  )):const SizedBox.shrink(),
                              Spacer(),
                              adminPro.selectedDsrListIndex.isNotEmpty?InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: const Text("Confirm Clearance"),
                                          content: Text("Are you sure you want to clear ${adminPro.selectedDsrListIndex.length} DSR?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context); // close dialog
                                              },
                                              child: const Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                                adminPro.clearAllClearence(context);

                                              },
                                              child: const Text(
                                                "Yes, Clear",
                                                style: TextStyle(color: Colors.red),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: 40,
                                    alignment: Alignment.center,
                                    width: width / 9.14,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width / 106.6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0xFF333333),
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -2,
                                        ),
                                      ],
                                    ),
                                    child: Text_Widget(
                                      text: "Clear DSR",
                                      fontSize: width / 90,
                                      fontweight: wt500,
                                      color: whiteFFFF,
                                    ),
                                  )):const SizedBox.shrink(),
                            ],
                          );
                        }else{
                          return const SizedBox.shrink();
                        }
                      }
                    )
                  ],
                ),
              ),
              sizedBoxHT10,
              // Content area
              Expanded(
                child: SingleChildScrollView(
                  child: Center(
                    child: getContentForSelectedCategory(
                      context,
                      adminController.selectedCity,
                      adminController.selectedIndex,
                      width,
                    ),
                  ),
                ),
              ),
              Consumer<AdminProvider>(builder: (context, va, child) {
                return Padding(
                    padding: const EdgeInsets.all(16),
                    child: va.isLoadingDsrClearance
                        ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: blue0DED,
                        // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                      ),
                    )
                        : PaginationCustomerWidgetForDsr());
              }),
            ],
          ),
        ),
      ),
    );
  }
}

Widget getContentForSelectedCategory(
  BuildContext context,
  String city,
  int index,
  double width,
) {
  return otherContentForPhoneOrders(context, index);
}

Widget otherContentForPhoneOrders(BuildContext context, int index) {
  return Consumer<AdminProvider>(
    builder: (context, provider, _) {
      final list = provider.filterDsrClearanceRequestsListAdmin;
      final isLoading = provider.isLoadingDsrClearance;

      if (isLoading) {
        return  Center(
            child: Image.asset(
              'assets/loading.gif',
              scale: 6,
            ));
      }

      if (list.isEmpty) {
        return const Center(child: Text("No DSRs found."));
      }

      return index == 0
          ? allPendingContentForDSRRequest(context)
          : allClearedForDSRRequest(context);
    },
  );
}

class PaginationCustomerWidgetForDsr extends StatelessWidget {
  const PaginationCustomerWidgetForDsr({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.dsrClearanceDocCount,
          pageSize: provider.dsrClearancePageSize,
          currentPageIndex: provider.dsrClearanceCurrentPageIndex,
          isLoading: provider.isLoadingDsrClearance,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchDsrClearanceAtPage(
              pageIndex,
              queryText: provider.dsrClearanceSearchQuery.text,
              regionQuery: provider.selectedRegionForDSR == "All"
                  ? null
                  : provider.selectedRegionForDSR,
              statusQuery: provider.selectedDsrStatus,
              fromDate: provider.fromDate,
              toDate: provider.toDate,
            );
          },
          onPreviousPage: () {
            provider.fetchDsrClearanceAtPage(
              provider.dsrClearanceCurrentPageIndex - 1,
              queryText: provider.dsrClearanceSearchQuery.text,
              regionQuery: provider.selectedRegionForDSR == "All"
                  ? null
                  : provider.selectedRegionForDSR,
              statusQuery: provider.selectedDsrStatus,
              fromDate: provider.fromDate,
              toDate: provider.toDate,
            );
          },
          onNextPage: (callType) {
            provider.fetchDsrClearanceAtPage(
              provider.dsrClearanceCurrentPageIndex + 1,
              queryText: provider.dsrClearanceSearchQuery.text,
              regionQuery: provider.selectedRegionForDSR == "All"
                  ? null
                  : provider.selectedRegionForDSR,
              statusQuery: provider.selectedDsrStatus,
              fromDate: provider.fromDate,
              toDate: provider.toDate,
            );
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}
