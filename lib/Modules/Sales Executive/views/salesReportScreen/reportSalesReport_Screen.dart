import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/containerWidgets/salseReportDatePicker.dart';
import '../../Dialogs/calenderDialogue.dart';
import '../../controller/salesExecutiveHomeScreenProvider.dart';

class ReportSalesReport_Screen extends StatelessWidget {
  String userId;
   ReportSalesReport_Screen({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 13, left: 13),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Expanded(
                flex: 2,
                child: Consumer<SalesExecutiveProvider>(
                  builder: (context23,salesExPro,child) {
                    return SearchBar_Widget_SalseReport(
                      label: "Search ",
                      onChanged: (String query){
                        salesExPro.searchSaleReport(query,);
                      },

                    );
                  }
                ),
              ),
              sizedBoxWT8,
              Consumer<SalesExecutiveProvider>(
                builder: (context57,saleExPro,child) {
                  return CalenderBoxWithDateSalesReport(
                  iconColor: blue3F9D,
                  onDateSelected: (DateTime selectedDate) {
                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    saleExPro.fetchSalesReportForSe(userId,firstDate,endDate);
                  },
                    controller: saleExPro.dateController,);
                }
              ),

            ],
          ),
        ),
        sizedBoxHT5,
        Consumer2<SaleReportScreenProvider,SalesExecutiveProvider>(
            builder: (context56, provider,salesExPro, child) {
          return
            salesExPro.isLoadSalesReport?
          Image.asset('assets/loading.gif', scale: 4.5,):
            salesExPro.filterSalesReportListForSe.isEmpty?SizedBox(
            height: height/2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/saleExecutive/emptyEnquiryList.png",scale: 1.1,),
                Text_Widget(
                  text: "No Data found",
                  fontSize: font14,
                  fontweight: wt500,
                  color: Colors.black,
                ),
              ],
            ),
          ):
            ListView.builder(
              itemCount:salesExPro.filterSalesReportListForSe.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context59, index) {
                var item=salesExPro.filterSalesReportListForSe[index];
                return InkWell(
                  onTap: () {
                    // provider.salesReportListExpand(index);
                    salesExPro.salesReportListExpand(index,salesExPro.filterSalesReportListForSe);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Customer Name", fontSize: font11),
                                Container(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 6),
                                  margin: const EdgeInsets.symmetric(horizontal: 5),
                                  constraints:
                                  BoxConstraints(maxWidth: width /2.9),
                                  decoration: BoxDecoration(
                                    color: greyF3F3,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text_Widget(
                                    text: item.customerName,
                                    fontSize: font11,
                                    color: blue3F9D,
                                  ),
                                )
                              ],
                            ),
                            if (!item.isExpandedList)
                              Text_Widget(
                                text: "${item.totalAmount} AED", fontSize: font12,fontweight: FontWeight.w600,),

                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text_Widget(
                                    // text: "Bottle count", fontSize: font11),
                                      text: "Water", fontSize: font11),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 5),
                                    constraints:
                                    BoxConstraints(maxWidth: width / 1.6),
                                    decoration: BoxDecoration(
                                      color: greyF3F3,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text_Widget(
                                      text:item.waterQuantity.toString(),
                                      fontSize: font12,fontweight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              // if (!item.isExpandedList)
                              //   Text_Widget(
                              //     text: outputDateTimeFormat.format(item.saleDate),
                              //     fontSize: font11,fontweight: FontWeight.w500,color: Colors.grey,),

                            ],
                          ),
                        ),

                        // Expanded content
                        if (item.isExpandedList)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Padding(
                              //   padding: const EdgeInsets.only(top: 6),
                              //   child: Row(
                              //     children: [
                              //       Text_Widget(
                              //           text: "Invoice ID", fontSize: font11),
                              //       Container(
                              //         padding: const EdgeInsets.symmetric(
                              //             horizontal: 6),
                              //         margin: const EdgeInsets.symmetric(
                              //             horizontal: 5),
                              //         constraints:
                              //             BoxConstraints(maxWidth: width / 1.6),
                              //         decoration: BoxDecoration(
                              //           color: greyF3F3,
                              //           borderRadius: BorderRadius.circular(16),
                              //         ),
                              //         child: Text_Widget(
                              //           text: '042023001',
                              //           fontSize: font11,
                              //           color: blue3F9D,
                              //         ),
                              //       )
                              //     ],
                              //   ),
                              // ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Building Name", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      margin: const EdgeInsets.only(left: 5),
                                      constraints:
                                      BoxConstraints(maxWidth: width / 1.75),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: item.buildingName,
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Mobile Number",
                                        fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      constraints:
                                      BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text:item.phone,
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Customer Type",
                                        fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      constraints:
                                      BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: item.customerType,
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6,right: 1),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text_Widget(
                                            text: "Floor Number", fontSize: font11),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 5),
                                          constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                          decoration: BoxDecoration(
                                            color: greyF3F3,
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: Text_Widget(
                                            text: item.floorNumber,
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text_Widget(
                                      text: "${item.totalAmount} AED", fontSize: font14,fontweight: FontWeight.w600,),
                                  ],
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text_Widget(
                                            text: "Room Number", fontSize: font11),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 5),
                                          constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                          decoration: BoxDecoration(
                                            color: greyF3F3,
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: Text_Widget(
                                            text:item.roomNumber.isNotEmpty? item.roomNumber:"-",
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text_Widget(
                                      text: outputDateTimeFormat.format(item.saleDate), fontSize: font11,fontweight: FontWeight.w500,color: Colors.grey,),
                                  ],
                                ),
                              ),
                              item.products.values
                                  .where((e) => e.productCategory == "Pet Bottles")
                                  .toList()
                                  .isNotEmpty|| item.couponDataList.values.toList()
                                  .isNotEmpty
                                  ? Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                          color: blueF3FF,
                                          borderRadius: BorderRadius.circular(26)),
                                      child: Text_Widget(
                                        text: 'Other Items',
                                        fontSize: font10,
                                        color: blue3F9D,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                                  : const SizedBox.shrink(),

                              item.products.values
                                  .where((e) => e.productCategory == "Pet Bottles")
                                  .toList()
                                  .isNotEmpty
                                  ? Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: ListView.builder(
                                    itemCount: item.products.values
                                        .where((e) => e.productCategory == "Pet Bottles")
                                        .length,
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context5, int index) {
                                      var items = item.products.values
                                          .where((e) => e.productCategory == "Pet Bottles")
                                          .toSet()
                                          .toList()[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 3),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: '${items.productName}(${items.quantity})',
                                              fontSize: font11,
                                            ),
                                            // Text_Widget(
                                            //   text: '${items.price * items.quantity} AED',
                                            //   fontSize: font13,
                                            // )
                                          ],
                                        ),
                                      );
                                    }),
                              )
                                  : const SizedBox.shrink(),
                              item.couponDataList.values.toList()
                                  .isNotEmpty
                                  ? ListView.builder(
                                  itemCount: item.couponDataList.values.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context5, int index) {
                                    var items = item.couponDataList.values.toList()[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: '${items.name}',
                                            fontSize: font11,
                                          ),

                                        ],
                                      ),
                                    );
                                  })
                                  : const SizedBox.shrink(),
                              // Agreement Type Section
                              item.agreementType.isNotEmpty
                                  ? Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                          color: blueF3FF,
                                          borderRadius: BorderRadius.circular(26)),
                                      child: Text_Widget(
                                        text: '${capitalizeFirstLetter(item.agreementType)} Agreement',
                                        fontSize: font10,
                                        color: blue3F9D,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                                  : const SizedBox.shrink(),

                              item.fiveGallonBottle.deposit != 0
                                  ? Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Five Gallon - Deposit (${item.fiveGallonBottle.deposit})',
                                      fontSize: font11,
                                    ),
                                  ],
                                ),
                              ) : const SizedBox.shrink(),

                              // Five Gallon Facility
                              item.fiveGallonBottle.facility != 0
                                  ? Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Five Gallon - Facility (${item.fiveGallonBottle.facility})',
                                      fontSize: font11,
                                    ),
                                  ],
                                ),
                              )
                                  : const SizedBox.shrink(),
                              item.products.values
                                  .where((e) => e.productCategory == "Accessories")
                                  .toList()
                                  .isNotEmpty
                                  ? ListView.builder(
                                  itemCount: item.products.values
                                      .where((e) => e.productCategory == "Accessories")
                                      .length,
                                  padding: const EdgeInsets.only(top: 3),
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context5, int index) {
                                    var items = item.products.values
                                        .where((e) => e.productCategory == "Accessories")
                                        .toSet()
                                        .toList()[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(top: 3),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: '${items.productName}(${items.quantity})',
                                            fontSize: font11,
                                          ),
                                          // item.agreementType=="LOST"?
                                          // Text_Widget(
                                          //   text: item.agreementType=="LOST"&&items.plans=="Facility"?
                                          //   '${items.price * items.quantity} AED':"0 AED",
                                          //   fontSize: font13,
                                          // ):
                                          // Text_Widget(
                                          //   text: items.plans=="Sale"?
                                          //   '${items.price * items.quantity} AED':"0 AED",
                                          //   fontSize: font13,
                                          // )
                                        ],
                                      ),
                                    );
                                  })
                                  : const SizedBox.shrink(),

                            ],
                          ),

                      ],
                    ),
                  ),
                );
              });
        }),
      ],
    );
  }
}


