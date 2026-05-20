import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesManager_Alert_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/approvedFOCRequestsScreen.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Widgets/CustomTabBar_ForRoute.dart';
import '../../controllers/Route_Controllers.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../modalClass/MissingAndExcessModel.dart';

Widget missingViewScreen(BuildContext context,String regionId) {

  final value = Provider.of<MainProvider>(context, listen: false);
  final sales = Provider.of<SalesManagerMainProvider>(context, listen: false);
  String selectedCategory = value.selectedRouteCategoryForMissingOrExcessAdjust;
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  var isWeb=width>600;

  return Expanded(
    child: Column(
      children: [
        Padding(
          padding:const EdgeInsets.symmetric(vertical: 9,),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Consumer2<SalesManagerMainProvider,MainProvider>(
                    builder: (context44, salesManagerPro,mainPro, child) {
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
                                salesManagerPro.fetchMissingProducts(firstDate,endDate,regionId,salesManagerPro.selectedRoute,salesManagerPro.selectedType,mainPro.selectedShortageSubTab);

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
                              Text_Widget(text:salesManagerPro.missingFromDate.isNotEmpty?salesManagerPro.missingFromDate:"From Date", fontSize: isWeb?font15:font13),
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
                child: Consumer2<SalesManagerMainProvider,MainProvider>(
                    builder: (context44, salesManagerPro,mainPro, child) {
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
                              salesManagerPro.fetchMissingProducts(salesManagerPro.missingFromDateTime!,endDate,regionId,salesManagerPro.selectedRoute,salesManagerPro.selectedType,mainPro.selectedShortageSubTab);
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
                          Text_Widget(text:salesManagerPro.missingToDate.isNotEmpty?salesManagerPro.missingToDate:"To Date", fontSize: isWeb?font15:font13),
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
          Consumer<SalesManagerMainProvider>(
              builder: (context59,sales,child) {
                return CustomToggleSwitchWithCountForNew(
                  categories: const ['Pending', 'Approved', 'Reject'],
                  counts: [sales.totalPendingCount, sales.totalApprovedCount, sales.totalRejectCount],
                  selectedCategory: value.selectedShortageSubTab,
                  onCategorySelected: (subTab) {
                    if (sales.isLoadingMissing) {
                      // print("Still loading... ignoring duplicate click");
                      return;
                    }
                    sales.clearMissingControllers();
                    value.setShortageSubTab(subTab);

                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    sales.fetchMissingCounts(firstDate,endDate,regionId,"All",'route',);

                    String routeNumber = sales.selectedRoute.isNotEmpty
                        ? sales.selectedRoute
                        : 'All';

                    sales.fetchMissingProducts(
                        firstDate,
                        endDate,
                        regionId,
                        routeNumber,
                        sales.selectedType,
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
          child: Consumer<SalesManagerMainProvider>(builder:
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
                            Consumer<SalesManagerMainProvider>(
                                builder: (context1, value1, child) {
                               return Text(
                                   "${item.productsList.fold(0.0, (innerSum, p) =>
                                   innerSum + (p.quantity != 0 ? p.quantity * p.price : 0.0)
                                   )} AED",
                                        style: GoogleFonts.poppins(
                                          color: redFF3B30,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        ),
                                      );
                             }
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
                                  SizedBox(
                                    width: width / 3.8,
                                    child: Consumer<SalesManagerMainProvider>(
                                        builder: (context1, value1, child) {
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          if (!hideIcons)
                                          InkWell(
                                            onTap: () {
                                              value1.decrementMissing(item2,context58);
                                            },
                                            child: const CircleAvatar(
                                              radius: 14,
                                              backgroundColor: blueF3FF,
                                              child: Icon(
                                                CupertinoIcons.minus,
                                                color: blue2C3F,
                                                size: 17,
                                              ),
                                            ),
                                          ),
                                          Text_Widget(
                                            text: item2.quantity.toString(),
                                            // text: value1.valuesMissingCount[index].toString(),
                                            fontSize: 17,
                                            fontweight: wt500,
                                          ),
                                          if (!hideIcons)
                                          InkWell(
                                            onTap: () {
                                              value1.incrementMissing(item2,context58);
                                            },
                                            child: const CircleAvatar(
                                              radius: 14,
                                              backgroundColor: blueF3FF,
                                              child: Icon(
                                                CupertinoIcons.plus,
                                                color: blue2C3F,
                                                size: 17,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            );
                          }
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        if (!(item.approvalStatus == "APPROVED" || item.approvalStatus == "REJECT"))
                          sales.approvingDocId == item.docId || sales.rejectingDocId == item.docId
                              ? Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.blue,
                                ),
                              )
                              :
                        Row(
                          children: [
                            // Reject Button
                            Expanded(
                              child: InkWell(
                                onTap: () async {
                                  await salesManagerPro.sendMissingRejectRequest(item.docId);
                                  // clicked item remove from list
                                  salesManagerPro.missingProductsList.removeWhere((e) => e.docId == item.docId);
                                  salesManagerPro.notifyListeners();
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(28),

                                  ),
                                  child: Center(
                                    child:  Text(
                                      "Reject",
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            // Approve Button
                            Expanded(
                              child: InkWell(
                                onTap: () async {
                                  await salesManagerPro.sendMissingApprovalRequest(item.docId);
                                  // clicked item remove from list
                                  salesManagerPro.missingProductsList.removeWhere((e) => e.docId == item.docId);
                                  salesManagerPro.notifyListeners();
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF008ED0),
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                  child: Center(
                                    child:Text(
                                      "Approve",
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          ],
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
  var isWeb=width>600;

  return Expanded(
    child: Consumer<SalesManagerMainProvider>(
        builder: (context88, salesManagerPro, child) {
      return Column(
        children: [
        Padding(
          padding:const EdgeInsets.symmetric(vertical: 9,),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Consumer<SalesManagerMainProvider>(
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
                            salesManagerPro.fetchExcessProducts(firstDate,endDate,regionId,salesManagerPro.selectedRoute,salesManagerPro.selectedType);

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
                            Text_Widget(text:salesManagerPro.excessFromDate.isNotEmpty?salesManagerPro.excessFromDate:"From Date", fontSize: isWeb?font15:font13),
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
                child: Consumer<SalesManagerMainProvider>(builder: (context44, salesManagerPro, child) {
                    return InkWell(
                      onTap: (){
                        selectDateDialogue(
                          context: context,
                          lastDate: DateTime.now(),
                          firstDate: DateTime(2015),
                          initialDate:DateTime.now() ,
                          iconColor: blue3F9D,
                          onDateSelected: (DateTime selectedDate) async {

                            print(salesManagerPro.excessFromDateTime!);
                              if(salesManagerPro.excessFromDateTime!=null){
                                if (!selectedDate.isBefore(salesManagerPro.excessFromDateTime!)) {
                                DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                salesManagerPro.setExcessTodDate(selectedDate);
                                salesManagerPro.fetchExcessProducts(salesManagerPro.excessFromDateTime!,endDate,regionId,salesManagerPro.selectedRoute,salesManagerPro.selectedType);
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
                            Text_Widget(text:salesManagerPro.excessToDate.isNotEmpty?salesManagerPro.excessToDate:"To Date", fontSize: isWeb?font15:font13),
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
