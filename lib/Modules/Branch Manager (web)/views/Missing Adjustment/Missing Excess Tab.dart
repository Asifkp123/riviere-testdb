import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../Providers/branch_manager_provider.dart';
import '../../Widgets/Route DropDown.dart';
import 'Widgets/ExcessList.dart';
import 'Widgets/MissingList.dart';

class MissingAdjustmentAndExcessTabBar extends StatelessWidget {
  String routeId;
  MissingAdjustmentAndExcessTabBar({super.key,required this.routeId});



  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    MainProvider mainPro = MainProvider();
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer<MainProvider>(
              builder: (context58,value,child) {
                String selectedCategory = value.selectedRouteCategoryForMissingOrExcessAdjust;

                return Column(
                  children: [
                    Consumer<BranchManagerProvider>(
                        builder: (context58,salesManagerPro,child) {
                          return CustomToggleSwitchForRoute(
                            categories: const ['Missing','Excess'],
                            selectedCategory: selectedCategory,
                            onCategorySelected: (category) {
                              if (salesManagerPro.isLoadingMissing) {
                                print("Still loading... ignoring duplicate click");
                                return;
                              }
                              if (category == "Missing") {
                                value.resetShortageToDefault();
                              }
                              value.setRouteCategoryForMissingOrExcessAdjust(category);
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              if(category=="Excess"){
                                salesManagerPro.fetchExcessProducts(firstDate,endDate,routeId,'All');
                                salesManagerPro.clearExcessControllers();
                              }else{
                                salesManagerPro.clearMissingControllers();
                                salesManagerPro.fetchMissingProducts(firstDate,endDate,routeId,'All',"Pending");
                              }
                            },
                            onToggleIndexChanged: (index) {
                              value.setPageIndex;
                            },
                          );
                        }
                    ),

                    sizedBoxHT15,
                    Consumer<BranchManagerProvider>(
                      builder: (context32, salesManagerPro, child) {
                        return Container(
                          width: width,
                          height: 40,
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: TypeAheadField<RoutesForSalesManagerModel>(
                            builder: (context, controller, focusNode) {
                              // Initialize controller with the selected route
                              controller.text = salesManagerPro.selectedRouteForMiss.isNotEmpty ? salesManagerPro.selectedRouteForMiss : '';
                              return TextField(
                                controller: controller,
                                focusNode: focusNode,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                decoration: InputDecoration(
                                  hintText: "Route",
                                  hintStyle: GoogleFonts.poppins(
                                    height: 1.4,
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                                  suffixIcon: const Icon(Icons.keyboard_arrow_down), // Dropdown icon
                                ),
                                // Prevent re-selection of the same route
                                onTap: () {
                                  // Clear the controller text to allow fresh suggestions
                                  if (controller.text == salesManagerPro.selectedRoute) {
                                    controller.clear();
                                  }
                                },
                              );
                            },
                            constraints: const BoxConstraints(maxHeight: 200), // Scrollable suggestion height
                            decorationBuilder: (context, child) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      spreadRadius: 1,
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: child,
                              );
                            },
                            suggestionsCallback: (pattern) async {
                              // Return Future<List> for compatibility
                              return salesManagerPro.salesManagerRoutes
                                  .where((route) => route.routeName.toLowerCase().contains(pattern.toLowerCase()))
                                  .toList();
                            },
                            itemBuilder: (context, RoutesForSalesManagerModel suggestion) {
                              return ListTile(
                                title: Text(
                                  suggestion.routeName,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Poppins",
                                    color: Colors.black,
                                  ),
                                ),
                              );
                            },
                            onSelected: (RoutesForSalesManagerModel suggestion) {
                              // Update the selected route
                              salesManagerPro.selectRouteNumber(suggestion.routeName);
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                              if (value.selectedRouteCategoryForMissingOrExcessAdjust == "Missing") {
                                salesManagerPro.fetchMissingProducts(firstDate, endDate, routeId, suggestion.routeName,"Pending");
                              } else {
                                salesManagerPro.fetchExcessProducts(firstDate, endDate, routeId, suggestion.routeName);
                              }
                              // Close the suggestions after selection to prevent re-selection
                              FocusScope.of(context).unfocus();
                            },
                            emptyBuilder: (context) => const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'No routes found',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: "Poppins",
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            // Disable multiple selections explicitly
                            hideOnEmpty: true,
                            hideOnError: true,
                            hideOnLoading: true,
                            // Ensure suggestions are shown only when typing
                            // suggestionsController: (controller) {
                            //   controller.close(); // Close suggestions after selection
                            // },
                          ),
                        );
                      },
                    ),
                    _getContentForSelectedCategoryForMissingOrExcess(value.selectedRouteCategoryForMissingOrExcessAdjust,routeId,context)

                  ],
                );
              }
          ),
        ));
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcess(String category,String routeId,BuildContext context) {
  switch (category) {
    case "Missing":
      return missingViewScreen(context,routeId);
    case "Excess":
      return excessViewScreen(context,routeId);
    default:
      return const Center(child: Text("No Data Available"));
  }
}





Widget missingViewScreen(BuildContext context,String routeId) {

  final value = Provider.of<MainProvider>(context, listen: false);
  final sales = Provider.of<BranchManagerProvider>(context, listen: false);
  String selectedCategory = value.selectedRouteCategoryForMissingOrExcessAdjust;
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Column(
      children: [
        Padding(
          padding:const EdgeInsets.symmetric(vertical: 9,),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Consumer<BranchManagerProvider>(
                    builder: (context44, salesManagerPro, child) {
                      return InkWell(
                        onTap: (){
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate:DateTime.now() ,
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);

                              salesManagerPro.setMissingFromDate(selectedDate);
                              salesManagerPro.fetchMissingProducts(firstDate,endDate,routeId,salesManagerPro.selectedRouteForMiss,"Pending");

                            },
                          );
                        },
                        child: Container(
                          height:height/17.5,
                          // width: width/2.2,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color:whiteFFFF,
                          ),

                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(text:salesManagerPro.missingFromDate.isNotEmpty?salesManagerPro.missingFromDate:"From Date", fontSize: font13),
                              const SizedBox(width: 7,),
                              const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                            ],
                          ),

                        ),
                      );
                    }
                ),
              ),
              const SizedBox(width: 20,),
              Expanded(
                flex: 1,
                child: Consumer<BranchManagerProvider>(
                    builder: (context44, salesManagerPro, child) {
                      return InkWell(
                        onTap: (){
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate:DateTime.now() ,
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {

                              if(salesManagerPro.missingFromDateTime!=null){
                                if (!selectedDate.isBefore(salesManagerPro.missingFromDateTime!)) {
                                  DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                  salesManagerPro.setMissingTodDate(selectedDate);
                                  salesManagerPro.fetchMissingProducts(salesManagerPro.missingFromDateTime!,endDate,routeId,salesManagerPro.selectedRouteForMiss,"Pending");
                                }else{
                                  showSnackbar(context,"Please select a To Date that is after the From Date");
                                }
                              }else{
                                showSnackbar(context,"Please select from Date");
                              }
                            },
                          );
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height:height/17.5,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color:whiteFFFF,
                          ),

                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(text:salesManagerPro.missingToDate.isNotEmpty?salesManagerPro.missingToDate:"To Date", fontSize: font13),
                              const SizedBox(width: 7,),
                              const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                            ],
                          ),

                        ),
                      );
                    }
                ),
              ),
            ],
          ),
        ),
        if (selectedCategory == "Missing") ...[
          const SizedBox(height: 5),
          Consumer<BranchManagerProvider>(
              builder: (context59,sales,child) {
                return CustomToggleSwitchWithCountForNew(
                  categories: const ['Pending', 'Approved', 'Reject'],
                  counts: [sales.totalPendingCount, sales.totalApprovedCount, sales.totalRejectCount],
                  selectedCategory: value.selectedShortageSubTab,
                  onCategorySelected: (subTab) {
                    if (sales.isLoadingMissing) {
                      print("Still loading... ignoring duplicate click");
                      return;
                    }
                    sales.clearMissingControllers();
                    value.setShortageSubTab(subTab);

                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    sales.fetchMissingCounts(firstDate,endDate,routeId,"All");

                    String routeNumber = sales.selectedRouteForMiss.isNotEmpty
                        ? sales.selectedRouteForMiss
                        : 'All';

                    sales.fetchMissingProducts(
                        firstDate,
                        endDate,
                        routeId,
                        routeNumber,
                        subTab
                    );
                  },
                  onToggleIndexChanged: (index) {},
                );
              }
          ),
          const SizedBox(height: 5),
        ],
        const SizedBox(
          height: 10,
        ),
        Expanded(
          child: Consumer<BranchManagerProvider>(builder:
              (context58, salesManagerPro, child) {
            if (salesManagerPro.isLoadingMissing) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF008ED0)),
                  strokeWidth: 2.0,
                ),
              );
            }
            return salesManagerPro.missingProductsList.isNotEmpty?
            ListView.separated(
                separatorBuilder: (BuildContext context58, int index) {
                  return const SizedBox(
                    height: 16,
                  );
                },
                itemCount: salesManagerPro.missingProductsList.length,
                itemBuilder: (BuildContext context58, int index) {
                  var item = salesManagerPro.missingProductsList[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: whiteFFFF,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(
                                    "assets/images/routeimg.png",
                                    scale: 3.3,
                                    color: black0000,
                                  ),
                                  const SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    item.routeNumber,
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            // Consumer<BranchManagerProvider>(
                            //     builder: (context1, value1, child) {
                            //       return Text(
                            //         "${item.productsList.fold(0.0, (innerSum, p) =>
                            //         innerSum + (p.quantity != 0 ? p.quantity * p.price : 0.0)
                            //         )} AED",
                            //         style: GoogleFonts.poppins(
                            //           color: redFF3B30,
                            //           fontWeight: FontWeight.w500,
                            //           fontSize: 13,
                            //         ),
                            //       );
                            //     }
                            // )
                          ],
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Text(outputDateFormat.format(item.addedDate),
                            style: GoogleFonts.poppins(
                              color: grey5454,
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            )),
                        const SizedBox(
                          height: 8,
                        ),
                        Divider(
                          height: 0.04,
                          color: grey9B9B.withOpacity(0.4),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        ListView.builder(
                            shrinkWrap: true,
                            itemCount: item.productsList.length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (BuildContext context58, int index2) {
                              bool hideIcons = item.approvalStatus == "APPROVED" || item.approvalStatus == "REJECT";
                              ProductsForSalesManagerModel item2=item.productsList[index2];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(item2.productName,
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        )),
                                    // SizedBox(
                                    //   width: width / 3.8,
                                    //   child: Consumer<BranchManagerProvider>(
                                    //       builder: (context1, value1, child) {
                                    //         return Row(
                                    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //           children: [
                                    //             if (!hideIcons)
                                    //               InkWell(
                                    //                 onTap: () {
                                    //                   value1.decrementMissing(item2,context58);
                                    //                 },
                                    //                 child: const CircleAvatar(
                                    //                   radius: 14,
                                    //                   backgroundColor: blueF3FF,
                                    //                   child: Icon(
                                    //                     CupertinoIcons.minus,
                                    //                     color: blue2C3F,
                                    //                     size: 17,
                                    //                   ),
                                    //                 ),
                                    //               ),
                                    //             Text_Widget(
                                    //               text: item2.quantity.toString(),
                                    //               // text: value1.valuesMissingCount[index].toString(),
                                    //               fontSize: 17,
                                    //               fontweight: wt500,
                                    //             ),
                                    //             if (!hideIcons)
                                    //               InkWell(
                                    //                 onTap: () {
                                    //                   value1.incrementMissing(item2,context58);
                                    //                 },
                                    //                 child: const CircleAvatar(
                                    //                   radius: 14,
                                    //                   backgroundColor: blueF3FF,
                                    //                   child: Icon(
                                    //                     CupertinoIcons.plus,
                                    //                     color: blue2C3F,
                                    //                     size: 17,
                                    //                   ),
                                    //                 ),
                                    //               ),
                                    //           ],
                                    //         );
                                    //       }),
                                    // ),
                                  ],
                                ),
                              );
                            }
                        ),
                        // const SizedBox(
                        //   height: 20,
                        // ),
                        // if (!(item.approvalStatus == "APPROVED" || item.approvalStatus == "REJECT"))
                        //   sales.approvingDocId == item.docId || sales.rejectingDocId == item.docId
                        //       ? Center(
                        //     child: CircularProgressIndicator(
                        //       strokeWidth: 2,
                        //       color: Colors.blue,
                        //     ),
                        //   )
                        //       :
                        //   Row(
                        //     children: [
                        //       // Reject Button
                        //       Expanded(
                        //         child: InkWell(
                        //           onTap: () async {
                        //             await salesManagerPro.sendMissingRejectRequest(item.docId);
                        //             // clicked item remove from list
                        //             salesManagerPro.missingProductsList.removeWhere((e) => e.docId == item.docId);
                        //             salesManagerPro.notifyListeners();
                        //           },
                        //           child: Container(
                        //             padding: const EdgeInsets.symmetric(vertical: 8),
                        //             decoration: BoxDecoration(
                        //               color: Colors.red,
                        //               borderRadius: BorderRadius.circular(28),
                        //
                        //             ),
                        //             child: Center(
                        //               child:  Text(
                        //                 "Reject",
                        //                 style: GoogleFonts.poppins(
                        //                   color: Colors.white,
                        //                   fontWeight: FontWeight.w500,
                        //                   fontSize: 13,
                        //                 ),
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //       const SizedBox(width: 8),
                        //       // Approve Button
                        //       Expanded(
                        //         child: InkWell(
                        //           onTap: () async {
                        //             await salesManagerPro.sendMissingApprovalRequest(item.docId);
                        //             // clicked item remove from list
                        //             salesManagerPro.missingProductsList.removeWhere((e) => e.docId == item.docId);
                        //             salesManagerPro.notifyListeners();
                        //           },
                        //           child: Container(
                        //             padding: const EdgeInsets.symmetric(vertical: 8),
                        //             decoration: BoxDecoration(
                        //               color: const Color(0xFF008ED0),
                        //               borderRadius: BorderRadius.circular(28),
                        //             ),
                        //             child: Center(
                        //               child:Text(
                        //                 "Approve",
                        //                 style: GoogleFonts.poppins(
                        //                   color: Colors.white,
                        //                   fontWeight: FontWeight.w500,
                        //                   fontSize: 13,
                        //                 ),
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //
                        //     ],
                        //   ),


                      ],
                    ),
                  );
                }):Container(
              height: height/2,
              alignment: Alignment.center,
              child: Text_Widget(
                text: "No Data found",
                fontSize: font14,
                fontweight: wt500,
                color: Colors.black,
              ),
            );
          }),
        ),
      ],
    ),
  );
}

Widget excessViewScreen(BuildContext context,String regionId) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Consumer<BranchManagerProvider>(
        builder: (context88, salesManagerPro, child) {
          return Column(
            children: [
              Padding(
                padding:const EdgeInsets.symmetric(vertical: 9,),
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Consumer<BranchManagerProvider>(
                          builder: (context44, salesManagerPro, child) {
                            return InkWell(
                              onTap: (){
                                selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime.now(),
                                  firstDate: DateTime(2015),
                                  initialDate:DateTime.now() ,
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {

                                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                    DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                    salesManagerPro.setExcessFromDate(selectedDate);
                                    salesManagerPro.fetchExcessProducts(firstDate,endDate,regionId,salesManagerPro.selectedRouteForMiss);

                                  },
                                );
                              },
                              child: Container(
                                height:height/17.5,
                                // width: width/2.2,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color:whiteFFFF,
                                ),

                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(text:salesManagerPro.excessFromDate.isNotEmpty?salesManagerPro.excessFromDate:"From Date", fontSize: font13),
                                    const SizedBox(width: 7,),
                                    const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                                  ],
                                ),

                              ),
                            );
                          }
                      ),
                    ),
                    const SizedBox(width: 20,),
                    Expanded(
                      flex: 1,
                      child: Consumer<BranchManagerProvider>(builder: (context44, salesManagerPro, child) {
                        return InkWell(
                          onTap: (){
                            selectDateDialogue(
                              context: context,
                              lastDate: DateTime.now(),
                              firstDate: DateTime(2015),
                              initialDate:DateTime.now() ,
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) async {

                                if(salesManagerPro.excessFromDateTime!=null){
                                  if (!selectedDate.isBefore(salesManagerPro.excessFromDateTime!)) {
                                    DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                    salesManagerPro.setExcessTodDate(selectedDate);
                                    salesManagerPro.fetchExcessProducts(salesManagerPro.excessFromDateTime!,endDate,regionId,salesManagerPro.selectedRouteForMiss);
                                  }else{
                                    showSnackbar(context,"Please select a To Date that is after the From Date");
                                  }
                                }else{
                                  showSnackbar(context,"Please select from Date");
                                }
                              },
                            );
                          },
                          child: Container(
                            alignment: Alignment.center,
                            height:height/17.5,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color:whiteFFFF,
                            ),

                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(text:salesManagerPro.excessToDate.isNotEmpty?salesManagerPro.excessToDate:"To Date", fontSize: font13),
                                const SizedBox(width: 7,),
                                const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                              ],
                            ),

                          ),
                        );
                      }
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT5,
              Expanded(
                child: salesManagerPro.excessProductsList.isNotEmpty?
                ListView.separated(
                    separatorBuilder: (BuildContext context54, int index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount:salesManagerPro.excessProductsList.length,
                    itemBuilder: (BuildContext context, int index) {
                      var item = salesManagerPro.excessProductsList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset(
                                  "assets/images/routeimg.png",
                                  scale: 3.3,
                                  color: black0000,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  item.routeNumber,
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(outputDateFormat.format(item.addedDate),
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                )),
                            const SizedBox(
                              height: 8,
                            ),
                            Divider(
                              height: 0.04,
                              color: grey9B9B.withOpacity(0.4),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.productsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context58, int index2) {
                                  ProductsForSalesManagerModel item2=item.productsList[index2];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 7.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(item2.productName,
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            )),
                                        Padding(
                                          padding: const EdgeInsets.only(right: 10),
                                          child: Text(item2.quantity.toString(),
                                              style: GoogleFonts.poppins(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 13,
                                              )),
                                        )
                                      ],
                                    ),
                                  );
                                }
                            ),
                          ],
                        ),
                      );
                    }):Container(
                  height: height/2,
                  alignment: Alignment.center,
                  child: Text_Widget(
                    text: "No Data found",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          );
        }),
  );
}

class DropDownButton_Widget extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final Color? textColor;
  final String? title;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;

  const DropDownButton_Widget({
    super.key,
    required this.items,
    this.fontSize,
    this.label,
    this.title,
    this.textColor,
    this.fontWeight,
    this.initialValue,
    this.onChanged,
    this.titleAlignment,
    this.itemStyle,
    this.showPrefixIcon = false,
    this.width,
    this.borderColor,
    this.borderRadius,
    this.height
  });

  @override
  State<DropDownButton_Widget> createState() => _DropDownButton_WidgetState();
}

class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height:widget.height?? 45,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Image.asset('assets/icons/coupan.png', scale: 4)
                  : null,
              hintStyle: TextStyle(
                color: grey9B9B,
                fontSize: font14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.label ?? "",
                style: TextStyle(
                  color: widget.textColor ?? grey9B9B,
                  fontSize: widget.fontSize ?? font14,
                  fontWeight: widget.fontWeight ?? FontWeight.w400,
                ),
              ),
            ),

            value: selectedBuilding,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              setState(() {
                selectedBuilding = newValue;
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value,style: TextStyle(fontSize: font12),),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}