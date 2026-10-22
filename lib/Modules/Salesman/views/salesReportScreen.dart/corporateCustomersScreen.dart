import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/Dialogs/calenderDialogue.dart';
import '../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../../widgets/corporateCustomerDatePicker.dart';

class CorporateCustomersScreenSM extends StatelessWidget {
  String userId;
   CorporateCustomersScreenSM({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Corporate Customers',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 13),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child:Consumer<SaleReportScreenProvider>(
                          builder: (context22,reportPro,child) {
                            return SearchBar_Widget(
                              length: width,
                              label: "Search",
                              onChanged: (text){
                                reportPro.searchCorporateReport(text);
                              },
                            );
                          }
                      ),
                    ),
                    sizedBoxWT8,
                    Consumer<SaleReportScreenProvider>(
                        builder: (context22,reportPro,child) {
                          return CalenderBoxWithDateSalesReport(
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) {
                              DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              reportPro.setSalesCorporateDateDefault(selectedDate);
                              reportPro.fetchCorporateReportForSalesman(userId,firstDate,endDate);
        
                            },
                            controller:reportPro.salesCorporateDateCt,);
                        }
                    ),
                  ],
                ),
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     Container(
              //       height: height / 18.7,
              //       width: width / 1.3,
              //       padding: const EdgeInsets.symmetric(horizontal: 12),
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(14),
              //         color: whiteFFFF,
              //       ),
              //       child: TextField(
              //         keyboardType: const TextInputType.numberWithOptions(),
              //         style: GoogleFonts.poppins(
              //           textStyle: TextStyle(
              //             fontSize: font14,
              //             color: black0000,
              //           ),
              //         ),
              //         //readOnly: true,
              //         decoration: const InputDecoration(
              //           focusedBorder: InputBorder.none,
              //           enabledBorder: InputBorder.none,
              //           errorBorder: InputBorder.none,
              //           disabledBorder: InputBorder.none,
              //         ),
              //       ),
              //     ),
              //     Container(
              //       height: height / 18,
              //       width: width / 7.7,
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(14),
              //         color: whiteFFFF,
              //       ),
              //       child: IconButton(
              //         color: black0000,
              //         icon: Icon(
              //           Icons.calendar_month_outlined,
              //           color: CupertinoColors.black,
              //         ),
              //         onPressed: () {
              //           value.toggleCorporateCustomerContainerVisibility();
              //         },
              //       ),
              //     ),
              //   ],
              // ),
              // sizedBoxHT5,
              // if (value.isCorporateCustomerContainerVisible)
              //   CorporateCustomer_DatePicker(),
              Consumer<SaleReportScreenProvider>(
                  builder: (context88, provider, child) {
                   return Container_Widget(
                      backgroundColor: violetCCF0,
                      title: 'Corporate Customers',
                      paymentData: '${provider.totalCorporatePayments} AED',
                      countData: '${provider.totalTotalCorporatePaymentsCount}',
                      textColor: violet2E9E);
                 }
               ),
              sizedBoxHT10,
              Consumer<SaleReportScreenProvider>(
                  builder: (context88, provider, child) {
                    final filteredList = provider.filterCorporateReportList.where((row) {
                      final double totalAmount = (row.totalAmount?? 0).toDouble();
                      if ( totalAmount == 0) {
                        return false;
                      }
                      return true;
                    }).toList();
        
                    return provider.isLoadingCorporatePayments?
                    Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
                    filteredList.isEmpty?SizedBox(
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
                        itemCount:filteredList.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context5, index) {
                          var item=filteredList[index];
                          return InkWell(
                            onTap: () {
                              provider.paymentCorporateExpand(index);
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
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Left side: Wrap to allow name to go multiline
                                      Expanded(
                                        child: Wrap(
                                          crossAxisAlignment: WrapCrossAlignment.center,
                                          spacing: 5,
                                          children: [
                                            Text_Widget(text: "Customer Name", fontSize: font11),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: greyF3F3,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Text(
                                                item.customerName,
                                                // "gufgirgunrtgu rjgjrgoj jreigjer rejgierjg",
                                                maxLines: 1,
                                                softWrap: true,
                                                style: const TextStyle(fontSize: 11, color: blue3F9D),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
        
                                      // Right side: Amount
                                      if (!item.isExpandedList)
                                        Text_Widget(
                                          text: "${item.totalAmount} AED",
                                          fontSize: font14,
                                          fontweight: FontWeight.w600,
                                        ),
                                    ],
                                  ),
        
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Row(
                                      children: [
                                        Text_Widget(
                                            text: "Water", fontSize: font11),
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
                                              text:item.waterQuantity.toString(),
                                              fontSize: font14,fontweight: FontWeight.w600
                                          ),
                                        )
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
                                                  text: "Customer Code/ID",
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
                                                  text: item.customerCode.trim().isNotEmpty
                                                      ? item.customerCode
                                                      : (item.customerId.trim().isNotEmpty
                                                          ? item.customerId
                                                          : "-"),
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
                                                  text: item.approvedCreditCustomer=="YES"?
                                                  "${item.customerType} - Credit":
                                                  item.customerType,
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
        
                                      ],
                                    ),
        
                                ],
                              ),
                            ),
                          );
                        });
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
