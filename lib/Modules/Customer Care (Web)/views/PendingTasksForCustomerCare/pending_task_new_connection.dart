import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../newConnectionScreen.dart';
import 'editPendingTasks.dart';
import 'loadMoreForPendingTask.dart';



class PendingTaskNewConnection extends StatefulWidget {
  PendingTaskNewConnection({super.key});

  @override
  State<PendingTaskNewConnection> createState() => _PendingTaskNewConnectionState();
}

class _PendingTaskNewConnectionState extends State<PendingTaskNewConnection> {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT= ScrollController();


  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("NEW_CONNECTION",context);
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
      child: Consumer<PendingTasksProvider>(
            builder: (context,provider,child) {
              return Expanded(
                child: Column(
                  children: [
                    // Row(
                    //   children: [
                    //
                    //     Container(
                    //       width: width/5.5,
                    //       height: height/17,
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(30),
                    //         border: Border.all(color: grey9B9B),
                    //         boxShadow: [
                    //           BoxShadow(
                    //             color: Colors.black.withOpacity(0.1),
                    //             blurRadius: 4,
                    //             offset: const Offset(0, 2),
                    //           ),
                    //           BoxShadow(
                    //             color: Colors.black.withOpacity(0.2),
                    //             blurRadius: 6,
                    //             spreadRadius: -0.25,
                    //             offset: const Offset(0, 4),
                    //           ),
                    //         ],
                    //       ),
                    //       child: TextField(
                    //         controller: provider.activitySearchController,
                    //         decoration: InputDecoration(
                    //           prefixIcon:  Icon(Icons.search, color: grey9B9B,size: width/70,),
                    //           hintText: "Search Customer Name, ID",
                    //           hintStyle:  TextStyle(color: grey9B9B,fontSize: width/125),
                    //           filled: true,
                    //           fillColor: Colors.white,
                    //           border: OutlineInputBorder(
                    //             borderRadius: BorderRadius.circular(30),
                    //             borderSide: BorderSide.none,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT5,
                    //     // ElevatedButton(
                    //     //   style: ElevatedButton.styleFrom(
                    //     //     elevation: 0,
                    //     //     padding: EdgeInsets.zero,
                    //     //     shape: RoundedRectangleBorder(
                    //     //       borderRadius: BorderRadius.circular(30),
                    //     //     ),
                    //     //   ),
                    //     //   onPressed: () {},
                    //     //   child: Container(
                    //     //     width: width/9.3,
                    //     //     height: height/17,
                    //     //     decoration: BoxDecoration(
                    //     //       color: Colors.white,
                    //     //       borderRadius: BorderRadius.circular(30),
                    //     //       border: Border.all(color: Color(0xFF9B9B9B)),
                    //     //       boxShadow: [
                    //     //         BoxShadow(
                    //     //           color: Colors.black.withOpacity(0.1),
                    //     //           blurRadius: 4,
                    //     //           offset: const Offset(0, 2),
                    //     //         ),
                    //     //         BoxShadow(
                    //     //           color: Colors.black.withOpacity(0.2),
                    //     //           blurRadius: 6,
                    //     //           spreadRadius: -0.25,
                    //     //           offset: const Offset(0, 4),
                    //     //         ),
                    //     //       ],
                    //     //     ),
                    //     //     child: Row(
                    //     //       mainAxisAlignment: MainAxisAlignment.center,
                    //     //       children:  [
                    //     //         Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
                    //     //         SizedBox(width: 8),
                    //     //         Text_Widget(text: "Enquiry Date", fontSize: width/118,fontweight: FontWeight.w500,)
                    //     //       ],
                    //     //     ),
                    //     //   ),
                    //     // ),
                    //     // sizedBoxWT5,
                    //     // ElevatedButton(
                    //     //   style: ElevatedButton.styleFrom(
                    //     //     elevation: 0,
                    //     //     padding: EdgeInsets.zero,
                    //     //     shape: RoundedRectangleBorder(
                    //     //       borderRadius: BorderRadius.circular(30),
                    //     //     ),
                    //     //   ),
                    //     //   onPressed: () {},
                    //     //   child: Container(
                    //     //     width: width/9.3,
                    //     //     height: height/17,
                    //     //     decoration: BoxDecoration(
                    //     //       color: Colors.white,
                    //     //       borderRadius: BorderRadius.circular(30),
                    //     //       border: Border.all(color: Color(0xFF9B9B9B)),
                    //     //       boxShadow: [
                    //     //         BoxShadow(
                    //     //           color: Colors.black.withOpacity(0.1),
                    //     //           blurRadius: 4,
                    //     //           offset: const Offset(0, 2),
                    //     //         ),
                    //     //         BoxShadow(
                    //     //           color: Colors.black.withOpacity(0.2),
                    //     //           blurRadius: 6,
                    //     //           spreadRadius: -0.25,
                    //     //           offset: const Offset(0, 4),
                    //     //         ),
                    //     //       ],
                    //     //     ),
                    //     //     child: Row(
                    //     //       mainAxisAlignment: MainAxisAlignment.center,
                    //     //       children:  [
                    //     //         Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
                    //     //         SizedBox(width: 8),
                    //     //         Text_Widget(text: "Follow Up Date", fontSize: width/118,fontweight: FontWeight.w500,)
                    //     //       ],
                    //     //     ),
                    //     //   ),
                    //     // ),
                    //     Consumer<CustomerCareWebMainProvider>(
                    //       builder: (context, value, child) {
                    //         return ElevatedButton(
                    //           style: ElevatedButton.styleFrom(
                    //             elevation: 0,
                    //             padding: EdgeInsets.zero,
                    //             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    //           ),
                    //           onPressed: () => value.selectCusFromDate(context),
                    //           child: Container(
                    //             width: width / 9.3,
                    //             height: height / 17,
                    //             decoration: BoxDecoration(
                    //               color: Colors.white,
                    //               borderRadius: BorderRadius.circular(30),
                    //               border: Border.all(color: Colors.grey),
                    //               boxShadow: [
                    //                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //               ],
                    //             ),
                    //             child: Row(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               children: [
                    //                 Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                    //                 SizedBox(width: 8),
                    //                 Text(  formatDate(value.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                    //               ],
                    //             ),
                    //           ),
                    //         );
                    //       },
                    //     ),
                    //     sizedBoxWT5,
                    //     Consumer<CustomerCareWebMainProvider>(
                    //       builder: (context, value, child) {
                    //         return ElevatedButton(
                    //           style: ElevatedButton.styleFrom(
                    //             elevation: 0,
                    //             padding: EdgeInsets.zero,
                    //             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    //           ),
                    //           onPressed: () => value.selectCusToDate(context),
                    //           child: Container(
                    //             width: width / 9.3,
                    //             height: height / 17,
                    //             decoration: BoxDecoration(
                    //               color: Colors.white,
                    //               borderRadius: BorderRadius.circular(30),
                    //               border: Border.all(color: Colors.grey),
                    //               boxShadow: [
                    //                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //               ],
                    //             ),
                    //             child: Row(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               children: [
                    //                 Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
                    //                 SizedBox(width: 8),
                    //                 Text( formatDate(value.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
                    //               ],
                    //             ),
                    //           ),
                    //         );
                    //       },
                    //     ),
                    //     sizedBoxWT5,
                    //     Container(
                    //       width: width / 9.3,
                    //       height: height / 17,
                    //       decoration: BoxDecoration(
                    //         color: Colors.white,
                    //         borderRadius: BorderRadius.circular(30),
                    //         border: Border.all(color: Colors.grey),
                    //         boxShadow: [
                    //           BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //           BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //         ],
                    //       ),
                    //       child: Padding(
                    //         padding: const EdgeInsets.symmetric(horizontal: 10),
                    //         child: Center(
                    //           child: DropdownButtonHideUnderline(
                    //             child: DropdownButton2<dynamic>(
                    //               iconStyleData: IconStyleData(
                    //                 icon: Icon(
                    //                   Icons.keyboard_arrow_down_outlined,
                    //                   color: cl000000,
                    //                   size: width / 123.42857,
                    //                 ),
                    //               ),
                    //               isExpanded: true,
                    //               items: provider.dateRanges.map((item) {
                    //                 return DropdownMenuItem(
                    //                   value: item,
                    //                   child: Column(
                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                     crossAxisAlignment: CrossAxisAlignment.start,
                    //                     children: [
                    //                       Text(
                    //                         item,
                    //                         style: TextStyle(
                    //                           fontSize: width / 125,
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
                    //               value: provider.selectedWeek,
                    //               onChanged: (value) {
                    //                 provider.selectCusWeekDate(value);
                    //                 provider.weekClear();
                    //               },
                    //               buttonStyleData: ButtonStyleData(
                    //                 width: width / 8,
                    //               ),
                    //               dropdownStyleData: DropdownStyleData(
                    //                 maxHeight: height / 3,
                    //               ),
                    //               menuItemStyleData: MenuItemStyleData(
                    //                 height: height / 12,
                    //               ),
                    //               selectedItemBuilder: (BuildContext context) {
                    //                 return provider.dateRanges.map((item) {
                    //                   return Container(
                    //                     alignment: Alignment.centerLeft,
                    //                     child: Text(
                    //                       item,
                    //                       style: GoogleFonts.poppins(
                    //                         color: provider.selectedWeek == "Select Week" ? clB4B4B4 : cl000000,
                    //                         fontWeight: FontWeight.w500,
                    //                         fontSize: width / 125,
                    //                       ),
                    //                     ),
                    //                   );
                    //                 }).toList();
                    //               },
                    //               onMenuStateChange: (isOpen) {
                    //                 if (!isOpen) {}
                    //               },
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT5,
                    //     Container(
                    //       width: width / 9.3,
                    //       height: height / 17,
                    //       decoration: BoxDecoration(
                    //         color: Colors.white,
                    //         borderRadius: BorderRadius.circular(30),
                    //         border: Border.all(color: Colors.grey),
                    //         boxShadow: [
                    //           BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //           BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    //         ],
                    //       ),
                    //       child: Padding(
                    //         padding: const EdgeInsets.symmetric(horizontal: 10),
                    //         child: Center(
                    //           child: DropdownButtonHideUnderline(
                    //             child: DropdownButton2<dynamic>(
                    //               iconStyleData: IconStyleData(
                    //                 icon: Icon(
                    //                   Icons.keyboard_arrow_down_outlined,
                    //                   color: cl000000,
                    //                   size: width / 120,
                    //                 ),
                    //               ),
                    //               isExpanded: true,
                    //               items: [
                    //                 "Select Month",
                    //                 "January",
                    //                 "February",
                    //                 "March",
                    //                 "April",
                    //                 "May",
                    //                 "June",
                    //                 "July",
                    //                 "August",
                    //                 "September",
                    //                 "October",
                    //                 "November",
                    //                 "December"
                    //               ].map((item) {
                    //                 return DropdownMenuItem(
                    //                   value: item,
                    //                   child: Column(
                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                     crossAxisAlignment: CrossAxisAlignment.start,
                    //                     children: [
                    //                       Text(
                    //                         item,
                    //                         style: TextStyle(
                    //                           fontSize: width / 125,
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
                    //               value: provider.selectedActivityMonth,
                    //               onChanged: (value) {
                    //                 provider.selectMonth(value);
                    //                 provider.monthClear();
                    //               },
                    //               buttonStyleData: ButtonStyleData(
                    //                 width: width / 8,
                    //               ),
                    //               dropdownStyleData: DropdownStyleData(
                    //                 maxHeight: height / 3,
                    //               ),
                    //               menuItemStyleData: MenuItemStyleData(
                    //                 height: height / 12,
                    //               ),
                    //               selectedItemBuilder: (BuildContext context) {
                    //                 return [
                    //                   "Select Month",
                    //                   "January",
                    //                   "February",
                    //                   "March",
                    //                   "April",
                    //                   "May",
                    //                   "June",
                    //                   "July",
                    //                   "August",
                    //                   "September",
                    //                   "October",
                    //                   "November",
                    //                   "December"
                    //                 ].map((item) {
                    //                   return Container(
                    //                     alignment: Alignment.centerLeft,
                    //                     child: Text(
                    //                       item,
                    //                       style: GoogleFonts.poppins(
                    //                         color: provider.selectedActivityMonth == "Select Month" ? clB4B4B4 : cl000000,
                    //                         fontWeight: FontWeight.w500,
                    //                         fontSize: width / 125,
                    //                       ),
                    //                     ),
                    //                   );
                    //                 }).toList();
                    //               },
                    //               onMenuStateChange: (isOpen) {
                    //                 if (!isOpen) {}
                    //               },
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT5,
                    //
                    //     buildDropdownField( 'Select Region',
                    //         provider.activityRegionList.map((e) => e.regionName,).toList(),
                    //         provider.selectedActivityRegion,
                    //             (value) {
                    //           provider.selectedActivityRegionn=value;
                    //           provider.fetchRoutesByRegion(value!);
                    //           print("Selected status: $value");
                    //         }, width/9.3,height/17,baseIconSize,baseFontSize),
                    //     sizedBoxWT5,
                    //
                    //     buildDropdownField(
                    //       'Select Route',
                    //       provider.routeList,
                    //       provider.selectedActivityRoute,
                    //           (value) {
                    //         provider.selectedActivityRoutee = value;
                    //         print("Selected route: $value");
                    //       },
                    //       width / 9.3,
                    //       height / 17,
                    //       baseIconSize,
                    //       baseFontSize,
                    //     ),
                    //     sizedBoxWT5,
                    //     ElevatedButton(
                    //       style: ElevatedButton.styleFrom(
                    //         elevation: 0,
                    //         padding: EdgeInsets.zero,
                    //         shape: RoundedRectangleBorder(
                    //           borderRadius: BorderRadius.circular(30),
                    //         ),
                    //       ),
                    //       onPressed: () {
                    //         print("Newcustomer search clicked");
                    //         provider.fetchInitalActivitySearch("NEW_CONNECTION");
                    //       },
                    //
                    //       child: Container(
                    //         width: width/10.5,
                    //         height: height/17,
                    //         decoration: BoxDecoration(
                    //           color: blue3F9D,
                    //           borderRadius: BorderRadius.circular(28),
                    //           boxShadow: [
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.1),
                    //               blurRadius: 4,
                    //               offset: const Offset(0, 2),
                    //             ),
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.2),
                    //               blurRadius: 6,
                    //               spreadRadius: -0.25,
                    //               offset: const Offset(0, 4),
                    //             ),
                    //           ],
                    //         ),
                    //         child: Row(
                    //           mainAxisAlignment: MainAxisAlignment.center,
                    //           children: [
                    //             Icon(Icons.search, color: whiteFFFF,size: width/50,),
                    //             sizedBoxWT5,
                    //             Text_Widget(
                    //               text: "Search",
                    //               fontSize: width/118,
                    //               fontweight: wt500,
                    //               color: Colors.white,
                    //             )
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT5,
                    //     // Replay button
                    //     ElevatedButton(
                    //       style: ElevatedButton.styleFrom(
                    //         elevation: 0,
                    //         padding: EdgeInsets.zero,
                    //         shape: RoundedRectangleBorder(
                    //           borderRadius: BorderRadius.circular(30),
                    //         ),
                    //       ),
                    //       onPressed: () {
                    //         provider.resetAndFetchActivities("NEW_CONNECTION");
                    //       },
                    //       child: Container(
                    //         width: width/38,
                    //         height: height/17,
                    //         decoration: BoxDecoration(
                    //           shape: BoxShape.circle,
                    //           color: blue3F9D,
                    //           boxShadow: [
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.1),
                    //               blurRadius: 4,
                    //               offset: const Offset(0, 2),
                    //             ),
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.2),
                    //               blurRadius: 6,
                    //               spreadRadius: -0.25,
                    //               offset: const Offset(0, 4),
                    //             ),
                    //           ],
                    //         ),
                    //         child: Icon(Icons.replay, color: whiteFFFF,size: width/50,),
                    //       ),
                    //     )
                    //   ],
                    // ),
                    sizedBoxHT8,
                    Consumer<PendingTasksProvider>(
                        builder: (context,val,child) {

                          return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: height / 16.5,
                                width: width /2.3,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text_Widget(text: "Total", fontSize: width/138,fontweight: FontWeight.w500,),
                                      sizedBoxWT30,
                                      Text_Widget(text: val.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              // Container(
                              //   height: height/12.5,
                              //   width: width/3.8,
                              //   decoration: BoxDecoration(
                              //       color: blueF3FF,
                              //       borderRadius: BorderRadius.circular(8)
                              //   ),
                              //   child: Padding(
                              //     padding: const EdgeInsets.all(5),
                              //     child: Column(mainAxisAlignment: MainAxisAlignment.center,
                              //       crossAxisAlignment: CrossAxisAlignment.start,
                              //       children: [
                              //         Text_Widget(text: "Active", fontSize: width/138,fontweight: FontWeight.w500,),
                              //         sizedBoxHT5,
                              //         Text_Widget(text:verifiedCustomerCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              // sizedBoxWT5,
                              // Container(
                              //   height: height/12.5,
                              //   width: width/3.8,
                              //   decoration: BoxDecoration(
                              //       color: blueF3FF,
                              //       borderRadius: BorderRadius.circular(8)
                              //   ),
                              //   child: Padding(
                              //     padding: const EdgeInsets.all(5),
                              //     child: Column(mainAxisAlignment: MainAxisAlignment.center,
                              //       crossAxisAlignment: CrossAxisAlignment.start,
                              //       children: [
                              //         Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
                              //         sizedBoxHT5,
                              //         Text_Widget(text: pendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              // sizedBoxWT5,
                              InkWell(
                                onTap: () {
                                  val.exportActivityReportToExcel("NEW_CONNECTION",);
                                },
                                child: Container(
                                  height: height / 16.5,
                                  width: width / 7.5,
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
                        // width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Container(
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
                                                  //header row
                                                  Container(
                                                    decoration: BoxDecoration(
                                                        color: tableblue,
                                                        borderRadius: BorderRadius.circular(8)
                                                    ),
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
                                                            "New Region",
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
                                                            "New Route",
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
                                                            "New CustomerType",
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
                                                            "New CustomerName",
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
                                                            "Service Day",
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
                                                            "New BuildingName",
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
                                                              color:Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width: width / 8.5,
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
                                                            "Date",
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
                                                            "Time",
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
                                                            "Assigned To",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width/ 120,
                                                            ),
                                                          ),
                                                        ),
                                                        // SizedBox(
                                                        //   width: width / 9,
                                                        //   child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                        //     children: [
                                                        //       Text(
                                                        //         "Status",
                                                        //         style: GoogleFonts.poppins(
                                                        //           color: Colors.black,
                                                        //           fontWeight: FontWeight.w500,
                                                        //           fontSize:  width/ 120,
                                                        //         ),
                                                        //       ),
                                                        //       SizedBox(
                                                        //         width:8,
                                                        //       ),
                                                        //       Image.asset("assets/images/sort icon.png",scale: height/125,)
                                                        //     ],
                                                        //   ),
                                                        // ),
                                                        SizedBox(
                                                          width: width / 9,
                                                          child: Row(mainAxisAlignment: MainAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "",
                                                                style: GoogleFonts.poppins(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize:  width/ 120,
                                                                ),
                                                              ),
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
                                                        // if (tValue.isLoadingFetchActivity) {
                                                        //   return Container(
                                                        //     height: height / 2,
                                                        //     width: width,
                                                        //     alignment: Alignment.center,
                                                        //     child: const Column(
                                                        //       mainAxisAlignment: MainAxisAlignment.center,
                                                        //       children: [
                                                        //         Center(
                                                        //           child: CircularProgressIndicator(color: Colors.blue,),
                                                        //         ),
                                                        //       ],
                                                        //     ),
                                                        //   );
                                                        // }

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
                                                        } else {
                                                          return Table(
                                                            columnWidths: {
                                                              0: FixedColumnWidth(width / 19),
                                                              1: FixedColumnWidth(width / 8),
                                                              2: FixedColumnWidth(width / 9),
                                                              3: FixedColumnWidth(width / 9),
                                                              4: FixedColumnWidth(width / 7),
                                                              5: FixedColumnWidth(width / 10),
                                                              6: FixedColumnWidth(width / 9),
                                                              7: FixedColumnWidth(width / 9),
                                                              8: FixedColumnWidth(width / 9.5),
                                                              9:FixedColumnWidth(width/9.5),
                                                              10:FixedColumnWidth(width/9),
                                                              11:FixedColumnWidth(width/8),
                                                              12:FixedColumnWidth(width/9),
                                                              13:FixedColumnWidth(width/7),
                                                              14:FixedColumnWidth(width/9),
                                                              15:FixedColumnWidth(width/8.5),
                                                              16:FixedColumnWidth(width/9),
                                                              17:FixedColumnWidth(width/10),
                                                              18:FixedColumnWidth(width/10),
                                                              19:FixedColumnWidth(width/9),
                                                              // 20:FixedColumnWidth(width/9),
                                                            },
                                                            children:List.generate(tValue.pendingTaskList.length, (index) {
                                                              var activity=tValue.pendingTaskList[index];
                                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                              return TableRow(
                                                                decoration: BoxDecoration(
                                                                  color: colorRow,
                                                                ),
                                                                children: [
                                                                  tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),
                                                                  tableCellText(activity.customerRegion, width, height),
                                                                  tableCellText(activity.customerRoute, width, height),
                                                                  tableCellText(activity.agentName, width, height),
                                                                  tableCellText(activity.customerCategory, width, height),
                                                                  tableCellText(activity.customerName, width, height),
                                                                  tableCellText(activity.customerId, width, height),
                                                                  tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                                                  tableCellText(activity.addedByRegion, width, height),
                                                                  tableCellText(activity.addedByRoute, width, height),
                                                                  tableCellText(activity.addedByCustomerType, width, height),
                                                                  tableCellText(activity.addedByCustomerName, width, height),
                                                                  tableCellText(activity.deliveryDay, width, height),
                                                                  tableCellText(activity.addedByBuildingName, width, height),
                                                                  tableCellText(activity.customerFloorNo, width, height),
                                                                  tableCellText(activity.customerRoomNo, width, height),
                                                                  tableCellText(activity.date, width, height),

                                                                  tableCellText(activity.time, width, height),
                                                                  tableCellText(activity.assignedTo, width, height),

                                                                  ///status
                                                                  // TableCell(
                                                                  //   child: Container(
                                                                  //     alignment: Alignment.centerLeft,
                                                                  //     height: height / 15,
                                                                  //     child: InkWell(
                                                                  //       onTap: () {
                                                                  //         callNext(
                                                                  //             const NewConnectionScreen(), context);
                                                                  //       },
                                                                  //       child: Container(
                                                                  //         width: width/18,
                                                                  //         height: height/26,
                                                                  //         decoration: BoxDecoration(
                                                                  //           color:activity.customerStatus.trim().toLowerCase() == "resolved" ?   webFC7:webBC8,
                                                                  //           borderRadius: BorderRadius.circular(12),
                                                                  //         ),
                                                                  //         child: Center(
                                                                  //             child: Text_Widget(text: activity.customerStatus, fontSize:  width/ 135,color: Colors.black,fontweight: FontWeight.w500,)
                                                                  //         ),
                                                                  //       ),
                                                                  //     ),
                                                                  //   ),
                                                                  // ),
                                                                  TableCell(
                                                                    child: Container(
                                                                      alignment: Alignment.centerLeft,
                                                                      height: height / 15,
                                                                      child: InkWell(
                                                                        onTap: () {
                                                                          value.fetchDataForEdit(context,activity.id);
                                                                          print(activity.id+"trestttttttttt");
                                                                          value.fetchBottlePriceCalculation(value.bottlePriceController.text);


                                                                          Navigator.push(
                                                                            context,
                                                                            MaterialPageRoute(
                                                                              builder: (context) =>  CustomerFormScreen(id: activity.id,from: "New Connection",isEditing: true,
                                                                                  existingMobileNumbers: value.fetchedMobileNumbers,
                                                                                  existingWhatsAppIndexes: {}, // First mobile number is WhatsApp
                                                                                  existingManualWhatsApp:value.fetchedWhatsAppNumbers),
                                                                            ),
                                                                          );
                                                                        },
                                                                        child: Container(
                                                                          width: width/18,
                                                                          height: height/26,
                                                                          decoration: BoxDecoration(
                                                                            color:activity.customerStatus.trim().toLowerCase() == "resolved" ?   webFC7:webBC8,
                                                                            borderRadius: BorderRadius.circular(12),
                                                                          ),
                                                                          child: Center(
                                                                              child: Text_Widget(text: "Edit", fontSize:  width/ 135,color: Colors.black,fontweight: FontWeight.w500,)
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              );
                                                            }),

                                                          );
                                                        }




                                                      }),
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
                                                  alignment: Alignment.center,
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
                                                        "assets/images/sort icon.png",
                                                        scale: height / 125,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                // Status Data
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
                                                        return SizedBox(
                                                          // height: height/2,
                                                          child: Column(
                                                            children: List.generate(tValue.pendingTaskList.length, (index) {
                                                              var activity = tValue.pendingTaskList[index];
                                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                                              return Container(
                                                                decoration: BoxDecoration(color: colorRow),
                                                                width: width / 9,
                                                                // height: productsList.isNotEmpty ? null : height / 15,
                                                                height: height / 15,
                                                                alignment: Alignment.center,
                                                                padding: EdgeInsets.symmetric(horizontal: 8),
                                                                child: InkWell(
                                                                  onTap: () {
                                                                    callNext(
                                                                        const NewConnectionScreen(), context);
                                                                  },
                                                                  child: Container(
                                                                    width: width / 18,
                                                                    height: height / 26,
                                                                    decoration: BoxDecoration(
                                                                      color: activity.customerStatus.trim().toLowerCase() == "completed"
                                                                          ? webFC7
                                                                          :activity.customerStatus.trim().toLowerCase() == "pending"
                                                                          ?tableblue
                                                                          : webBC8,
                                                                      borderRadius: BorderRadius.circular(12),
                                                                    ),
                                                                    child: Center(
                                                                      child: Text_Widget(
                                                                        text: activity.customerStatus,
                                                                        fontSize: width / 135,
                                                                        color: Colors.black,
                                                                        fontweight: FontWeight.w500,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            }),
                                                          ),
                                                        );
                                                      }
                                                    }
                                                ),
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
                            PaginationForPendingTaskWidget(callType: "NEW_CONNECTION")

                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
        // ),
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
