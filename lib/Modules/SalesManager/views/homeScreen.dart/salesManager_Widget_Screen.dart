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
import '../../controllers/Route_Controllers.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../modalClass/MissingAndExcessModel.dart';

Widget missingViewScreen(BuildContext context,String regionId) {

  final provider = Provider.of<SalesManagerHomeScreenProvider>(
    context,
  );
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

                              salesManagerPro.setMissingFromDate(selectedDate);
                                salesManagerPro.fetchMissingProducts(firstDate,endDate,regionId,salesManagerPro.selectedRoute);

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

                          if(salesManagerPro.missingFromDateTime!=null){
                            if (!selectedDate.isBefore(salesManagerPro.missingFromDateTime!)) {
                              DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                              salesManagerPro.setMissingTodDate(selectedDate);
                              salesManagerPro.fetchMissingProducts(salesManagerPro.missingFromDateTime!,endDate,regionId,salesManagerPro.selectedRoute);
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
        sizedBoxHT15,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: width / 2.25,
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 15),
              decoration: BoxDecoration(
                  color: blueDAEE, borderRadius: BorderRadius.circular(10)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/playlist.png",
                    scale: 4,
                    color: blue008E,
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Consumer<SalesManagerMainProvider>(builder:
                          (context58, salesManagerPro, child) {
                          return Text(salesManagerPro.totalMissingRequestsCount.toString(),
                              style: GoogleFonts.inter(
                                color: black1111,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ));
                        }
                      ),
                      Text("Total Missing Requests",
                          style: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: 9,
                          )),
                    ],
                  )
                ],
              ),
            ),
            Container(
              width: width / 2.25,
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 15),
              decoration: BoxDecoration(
                  color: blueDAEE, borderRadius: BorderRadius.circular(10)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/playlist_add_check.png",
                    scale: 4,
                    color: blue008E,
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Consumer<SalesManagerMainProvider>(builder:
                          (context58, salesManagerPro, child) {
                        return Text(salesManagerPro.totalCompanyAdjustedCount.toString(),
                              style: GoogleFonts.inter(
                                color: black1111,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ));
                        }
                      ),
                      Text("Company Adjusted",
                          style: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: 9,
                          )),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Expanded(
          child: Consumer<SalesManagerMainProvider>(builder:
              (context58, salesManagerPro, child) {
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
                      item.orderStatus=="APPROVED"
                            ? Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(
                                    color: clr34c759.withOpacity(0.10),
                                    borderRadius: BorderRadius.circular(28)),
                                child: Center(
                                  child: Text(
                                    "Request Approved",
                                    style: GoogleFonts.poppins(
                                      color: clr34c759,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ):
                      item.orderStatus=="IN_REVIEW"
                            ? Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(28)),
                                child: Center(
                                  child: Text(
                                    "In Review",
                                    style: GoogleFonts.poppins(
                                      color: blue2C3F,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              )
                            : InkWell(
                                onTap: () {
                                  salesManagerPro.sendMissingApprovalRequest(item.docId);
                                },
                                child: Container(
                                  width: width,
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                      color: blue008E,
                                      borderRadius: BorderRadius.circular(28)),
                                  child: Center(
                                    child: Text(
                                      "Send Approval Request",
                                      style: GoogleFonts.poppins(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              )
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
                            salesManagerPro.fetchExcessProducts(firstDate,endDate,regionId,salesManagerPro.selectedRoute);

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

                              if(salesManagerPro.excessFromDateTime!=null){
                                if (!selectedDate.isBefore(salesManagerPro.excessFromDateTime!)) {
                                DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                salesManagerPro.setExcessTodDate(selectedDate);
                                salesManagerPro.fetchExcessProducts(salesManagerPro.excessFromDateTime!,endDate,regionId,salesManagerPro.selectedRoute);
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
