import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/views/product_wise_sale_screen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/Dialogs/calenderDialogue.dart';
import '../../../SalesManager/controllers/salesExecutiveScreenController.dart';

class SalesReportForSalesMan extends StatelessWidget {
  String userId;
   SalesReportForSalesMan({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Consumer<SaleReportScreenProvider>(
                    builder: (context23,provider,child) {
                      return SearchBar_Widget_SalseReport(
                        label: "Search ",
                        onChanged: (String query){
                          provider.searchSaleReport(query);
                        },
                      );
                    }
                ),
              ),
              sizedBoxWT5,
              Consumer<SaleReportScreenProvider>(
                  builder: (context57,provider,child) {
                    return CalenderBoxWithDateSalesReport(
                      iconColor: blue3F9D,
                      onDateSelected: (DateTime selectedDate) {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        provider.fetchSalesReportForSalesman(userId,firstDate,endDate);
                      },
                      controller: provider.dateController,);
                  }
              ),
            ],
          ),
        ),

        sizedBoxHT16,
        Consumer<SaleReportScreenProvider>(
            builder: (context56, provider, child) {
              return
                provider.isLoadSalesReport?
                Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
                provider.filterSalesReportListForSalesman.isEmpty?SizedBox(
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
                    itemCount:provider.filterSalesReportListForSalesman.where((e)=>e.agreementType!="CANCEL").length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context59, index) {
                      var item=provider.filterSalesReportListForSalesman.where((e)=>e.agreementType!="CANCEL").toList()[index];
                      return InkWell(
                        onTap: () {
                          provider.salesReportListExpand(index);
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
                                      text:  item.couponCount == 0?  "${item.totalBillAmount.toStringAsFixed(2)} AED":"${item.couponCount} ",
                                      // (item.agreements.contains("CANCELLED") && !item.agreements.contains("LOST"))
                                      //     ?
                      // "${formatAmount(item.totalBillAmount)} AED",
                      //                 "${item.totalBillAmount.toStringAsFixed(2)} AED",
                                          // : "${item.totalAmount} AED",

                                      fontSize: font12,fontweight: FontWeight.w600,),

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

                                            text:  item.couponCount == 0?  "${item.totalBillAmount.toStringAsFixed(2)} AED":"${item.couponCount} ",
                                            // text:  "${item.totalBillAmount.toStringAsFixed(2)} AED",
                                            // (item.agreements.contains("CANCELLED") && !item.agreements.contains("LOST"))
                                            //     ? "${formatAmount(item.totalBillAmount)} AED"
                                            //     : "${item.totalAmount} AED",


                                            fontSize: font14,fontweight: FontWeight.w600,),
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
                                    if (item.focBottles > 0)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Row(
                                          children: [
                                            Text_Widget(
                                                text: "Foc", fontSize: font11),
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
                                                text: "Foc bottles - ${item.focBottles}",
                                                fontSize: font11,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (item.mfocBottles > 0)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Row(
                                          children: [
                                            Text_Widget(
                                                text: "M-Foc", fontSize: font11),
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
                                                text: "M-Foc bottles - ${item.mfocBottles}",
                                                fontSize: font11,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                    item.productsList
                                        .where((e) => (e['category'] == "Pet Bottles" || e['category'] == "Others"))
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

                                    item.productsList
                                        .where((e) => (e['category'] == "Pet Bottles" || e['category'] == "Others"))
                                        .toList()
                                        .isNotEmpty
                                        ? Padding(
                                      padding: const EdgeInsets.only(top: 3),
                                      child: ListView.builder(
                                          itemCount: item.productsList
                                              .where((e) => (e['category'] == "Pet Bottles" || e['category'] == "Others"))
                                              .length,
                                          physics: const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemBuilder: (BuildContext context5, int index) {
                                            var productMap = item.productsList
                                                .where((e) => (e['category'] == "Pet Bottles" || e['category'] == "Others"))
                                                .toList()[index];
                                            var productName = productMap['productName'] ?? "";
                                            var qty = (productMap['qty'] ?? 0).toDouble();
                                            var foc = (productMap['foc'] ?? 0).toInt();

                                            var productVatTotal = productMap['productVatTotal'];
                                            var amount = 0.0;
                                            if (productVatTotal != null && productVatTotal != "" && productVatTotal != 0) {
                                              amount = (productVatTotal is String) 
                                                  ? (double.tryParse(productVatTotal) ?? 0.0)
                                                  : (productVatTotal is num ? productVatTotal.toDouble() : 0.0);
                                            } else {
                                              var price = (productMap['price'] ?? 0).toDouble();
                                              amount = price * qty;
                                            }
                                            return Padding(
                                              padding: const EdgeInsets.only(top: 3),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Text_Widget(
                                                        text: '$productName(${qty.toInt()})',
                                                        fontSize: font11,
                                                      ),
                                                      Text_Widget(
                                                        text: '${amount.toStringAsFixed(2)} AED',
                                                        fontSize: font13,
                                                      )
                                                    ],
                                                  ),
                                                  if (foc > 0)
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Text_Widget(
                                                          text: '$productName(foc ${foc.toInt()})',
                                                          fontSize: font11,
                                                        ),
                                                        Text_Widget(
                                                          text: '0.0 AED',
                                                          fontSize: font13,
                                                        )
                                                      ],
                                                    ),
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
                                                Text_Widget(
                                                  text: '${items.couponVatAmountTotal.toStringAsFixed(2)} AED',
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
                                      padding: const EdgeInsets.only(top: 8),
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
                                    ) : const SizedBox.shrink(),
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
                                          Text_Widget(
                                            text: '${item.fiveGallonBottle.deposit * item.fiveGallonBottle.depositPrice} AED',
                                            fontSize: font13,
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
                                          Text_Widget(
                                            text: item.agreementType=="LOST"?
                                            '${(item.fiveGallonBottle.facility*item.fiveGallonBottle.depositPrice).toStringAsFixed(0)} AED':
                                            '0 AED',
                                            fontSize: font13,
                                          ),
                                        ],
                                      ),
                                    )
                                        : const SizedBox.shrink(),

                                    item.productsList
                                        .where((e) => e['category'] == "Accessories")
                                        .toList()
                                        .isNotEmpty
                                        ? ListView.builder(
                                        itemCount: item.productsList
                                            .where((e) => e['category'] == "Accessories")
                                            .length,
                                        padding: const EdgeInsets.only(top: 3),
                                        physics: const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemBuilder: (BuildContext context5, int index) {
                                          var productMap = item.productsList
                                              .where((e) => e['category'] == "Accessories")
                                              .toList()[index];
                                          var productName = productMap['productName'] ?? "";
                                          var qty = (productMap['qty'] ?? 0).toDouble();
                                          var plan = productMap['plan'] ?? "";
                                          var productVatTotal = productMap['productVatTotal'];
                                          var amount = 0.0;
                                          
                                          if (plan == "Facility") {
                                            amount = 0.0;
                                          } else {
                                            if (productVatTotal != null && productVatTotal != "" && productVatTotal != 0) {
                                              amount = (productVatTotal is String) 
                                                  ? (double.tryParse(productVatTotal) ?? 0.0)
                                                  : (productVatTotal is num ? productVatTotal.toDouble() : 0.0);
                                            } else {
                                              var price = (productMap['price'] ?? 0).toDouble();
                                              amount = price * qty;
                                            }
                                          }
                                          
                                          return qty != 0?
                                            Padding(
                                            padding: const EdgeInsets.only(top: 3),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: '$productName(${qty.toInt()})',
                                                  fontSize: font11,
                                                ),
                                                Text_Widget(
                                                  text: '${amount.toStringAsFixed(2)} AED',
                                                  fontSize: font13,
                                                ),
                                              ],
                                            ),
                                          ):const SizedBox.shrink();
                                        }): const SizedBox.shrink(),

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

class CalenderBox_WidgetVacation extends StatelessWidget {
  final Color? iconColor;
  const CalenderBox_WidgetVacation({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    bool _isDateVisible =
        Provider.of<SalesmenHomescreenProvider>(context).isDateVisible;

    TextEditingController datePickerController = TextEditingController(
      text:
          _isDateVisible ? DateFormat('dd-MM-yyyy').format(DateTime.now()) : "",
    );

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime(2100),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
      );

      if (pickedDate != null && _isDateVisible) {
        datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      }
    }

    return Container(
      height: 47,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: datePickerController,
              textAlign: TextAlign.center,
              readOnly: true,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 4),
              ),
              style: TextStyle(fontSize: 13),
            ),
          ),
          SizedBox(
            width: width / 8.67,
            child: IconButton(
              icon: Icon(Icons.calendar_month_outlined, color: Colors.black),
              onPressed: () {
                onTapFunction(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class SearchBar_WidgetVacation extends StatelessWidget {
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final String? label;
  final String? hintText;
  final Color? textColor;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final Widget? suffixIcon;
  final String? selectedContainer; // New parameter
  final Widget? containerWidget;
  final Color? borderColor;
  final double? borderRadius;
  final double? iconSize;
  final double? fontSize;

  const SearchBar_WidgetVacation(
      {super.key,
      this.length,
      this.boxHeight,
      this.iconColor,
      this.label,
      this.textColor,
      this.hintText,
      this.suffixIcon,
      this.controller,
      this.onChanged,
      this.selectedContainer,
      this.containerWidget,
      this.borderRadius,
      this.borderColor,
      this.iconSize,
      this.fontSize});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveScreenProvider>(
        builder: (context1, value1, child) {
      return SizedBox(
          height: boxHeight ?? 50,
          child: Focus(
            onFocusChange: (hasFocus) {
              Provider.of<SalesmenHomescreenProvider>(context, listen: false)
                  .toggleDateVisibility(!hasFocus);
            },
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.only(bottom: 11),
                filled: true,
                fillColor: whiteFFFF,
                hintText: label,
                hintStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: fontSize ?? font14,
                    fontWeight: wt400,
                    color: textColor ?? grey5454,
                  ),
                ),
                prefixIcon: containerWidget ??
                    Icon(
                      Icons.search,
                      color: iconColor ?? black0000,
                      size: iconSize,
                    ),
                suffixIcon: suffixIcon,
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(
                    (borderRadius ?? 12),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(
                    (borderRadius ?? 12),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(borderRadius ?? 12),
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1,
                  ),
                ),
              ),
            ),
          ));
    });
  }
}
String formatAmount(num amount) {
  if (amount == 0) return "0";
  return amount.isNegative ? "$amount" : "-$amount";
}
