import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesByCashReportProductListScreen.dart';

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
import '../../widgets/salseByCardDatePicker.dart';

class SalesByCardScreenForSalesman extends StatelessWidget {
  String userId;
   SalesByCardScreenForSalesman({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<SalesExecutiveHomeScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales By Card',
        fontSize: 16,
        fontWeight: wt600,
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
                      child: Consumer<SaleReportScreenProvider>(
                          builder: (context22,reportPro,child) {
                          return SearchBar_Widget(
                            length: width,
                            label: "Search",
                            onChanged: (text){
                              reportPro.searchByCardReport(text);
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
                            reportPro.setSalesByCardDefault(selectedDate);
                            reportPro.fetchSalesByCardForSalesman(userId,firstDate,endDate);

                          },
                          controller:reportPro.salesByCardDateCt ,);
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
              //         controller: value.datePickerSalesByCardController,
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
              //           value.toggleContainerVisibility();
              //         },
              //       ),
              //     ),
              //   ],
              // ),


              // if (value.isContainerVisible) SalesByCardDatePicker(),
              Consumer<SaleReportScreenProvider>(
                builder: (context21,reportPro,child) {
                  return  Container_Widget(
                      backgroundColor: greenF0CC,
                      title: 'Sales By Card',
                      paymentData: '${reportPro.totalCardPayments}AED',
                      countData: '${reportPro.totalCardPaymentsCount}',
                      textColor: green7100);
                }
              ),
              sizedBoxHT10,
              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     Consumer<SaleReportScreenProvider>(
              //       builder: (context, provider, _) {
              //         return Padding(
              //           padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
              //           child: Row(
              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //             children: [
              //               if (!provider.showSalesByCashProductList)
              //                 InkWell(
              //                   onTap: () {
              //                     provider.toggleSalesByCashProductsList();
              //                   },
              //                   child: Container(
              //                     width:width/1.1,
              //                     padding:const EdgeInsets.symmetric(horizontal: 15,vertical: 6),
              //                     decoration:BoxDecoration(
              //                         color: blueF1F5,
              //                         boxShadow:[
              //                           BoxShadow(
              //                             color: Colors.black.withOpacity(0.05),
              //                             blurRadius: 1,
              //                             spreadRadius: 2,
              //                           )
              //                         ],
              //                         borderRadius: BorderRadius.circular(30)
              //                     ),
              //                     child:  Row(
              //                       mainAxisAlignment:MainAxisAlignment.spaceBetween,
              //                       children: [
              //                         Text('Products',
              //                           style: GoogleFonts.poppins(
              //                             fontSize: 15,
              //                             fontWeight: FontWeight.w500,
              //                             color: grey5454,
              //                           ),),
              //                         const SizedBox(width: 10,),
              //                         const Icon(Icons.keyboard_arrow_down_outlined,color: grey5454,),
              //                       ],
              //                     ),
              //                   ),
              //                 ),
              //               if (provider.showSalesByCashProductList)
              //                 InkWell(
              //                   onTap: () {
              //                     provider.toggleSalesByCashProductsList();
              //                   },
              //                   child: Container(
              //                     width:width/1.1,
              //                     padding:const EdgeInsets.symmetric(horizontal: 15,vertical: 6),
              //                     decoration:BoxDecoration(
              //                         color: blueF1F5,
              //                         boxShadow:[
              //                           BoxShadow(
              //                             color: Colors.black.withOpacity(0.05),
              //                             blurRadius: 1,
              //                             spreadRadius: 2,
              //                           )
              //                         ],
              //                         borderRadius: BorderRadius.circular(30)
              //                     ),
              //                     child:  Row(
              //                       mainAxisAlignment:MainAxisAlignment.spaceBetween,
              //                       children: [
              //                         Text('Products',
              //                           style: GoogleFonts.poppins(
              //                             fontSize: 15,
              //                             fontWeight: FontWeight.w500,
              //                             color: grey5454,
              //                           ),),
              //                         const SizedBox(width: 10,),
              //                         const Icon(Icons.keyboard_arrow_up_outlined,color: grey5454,),
              //                       ],
              //                     ),
              //                   ),
              //                 ),
              //             ],
              //           ),
              //         );
              //       },
              //     ),
              //
              //     Consumer<SaleReportScreenProvider>(
              //       builder: (context, provider, _) {
              //         if (!provider.showSalesByCashProductList) {
              //           return const SizedBox.shrink();
              //         }
              //
              //         return Padding(
              //           padding: const EdgeInsets.only(left: 17.0, top: 8.0),
              //           child: ListView.separated(
              //             separatorBuilder: (context, int index) {
              //               return const SizedBox(height: 7);
              //             },
              //             itemCount: provider.aggregatedProductsList.length,
              //             shrinkWrap: true,
              //             physics: const NeverScrollableScrollPhysics(),
              //             itemBuilder: (context, index) {
              //               final product = provider.aggregatedProductsList[index];
              //
              //               return Row(
              //                 children: [
              //                   Expanded(
              //                     child: Text(
              //                       '${product['productName'] == "Water"?'Five Gallon Bottle':product['productName']} : ${product['qty'].toStringAsFixed(0)}',
              //                     ),
              //                   )
              //                 ],
              //               );
              //             },
              //           ),
              //         );
              //       },
              //     ),
              //   ],
              // ),
              Consumer<SaleReportScreenProvider>(
                builder: (context1, provider, _) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
                    child: InkWell(
                      onTap: () {
                        provider.clearExpandedReports();
                        callNext(CashProductsTableScreen(), context);
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                        decoration: BoxDecoration(
                          color: blueF1F5,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 1,
                              spreadRadius: 2,
                            ),
                          ],
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Products',
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: cl000000,
                              ),
                            ),
                            const Icon(Icons.keyboard_arrow_right_outlined, color: cl000000),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              sizedBoxHT10,
              Consumer<SaleReportScreenProvider>(
                  builder: (context88, provider, child) {
                return provider.isLoadingCardPayments?
                Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
                provider.filterSalesByCardList.isEmpty?SizedBox(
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
                    itemCount:provider.filterSalesByCardList.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context5, index) {
                      var item=provider.filterSalesByCardList[index];
                      return InkWell(
                        onTap: () {
                          provider.paymentByCardListExpand(index);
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
                                      text: "${item.card} AED", fontSize: font12,fontweight: FontWeight.w600,),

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
                                    if (!item.isExpandedList)
                                      Text_Widget(
                                        text: outputDateTimeFormat.format(item.saleDate),
                                        fontSize: font11,fontweight: FontWeight.w500,color: Colors.grey,),

                                  ],
                                ),
                              ),

                              // Expanded content
                              if (item.isExpandedList)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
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
                                            text: "${item.card} AED", fontSize: font14,fontweight: FontWeight.w600,),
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
                                    if (item.cardType.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Row(
                                          children: [
                                            Text_Widget(
                                                text: "Payment Method",
                                                fontSize: font11),
                                            Container(
                                              padding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 6),
                                              margin:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              constraints: BoxConstraints(
                                                  maxWidth: width / 1.6),
                                              decoration: BoxDecoration(
                                                color: greyF3F3,
                                                borderRadius:
                                                BorderRadius.circular(16),
                                              ),
                                              child: Text_Widget(
                                                text: item.cardType,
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


class SalesByOnlineScreenForSalesman extends StatelessWidget {
  String userId;
  SalesByOnlineScreenForSalesman({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Online Payments',
        fontSize: 16,
        fontWeight: wt600,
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
                      child: Consumer<SaleReportScreenProvider>(
                          builder: (context22, reportPro, child) {
                            return SearchBar_Widget(
                              length: width,
                              label: "Search",
                              onChanged: (text) {
                                // Note: reuse a similar search method, or add searchByOnlineReport if not existing
                              },
                            );
                          }),
                    ),
                    sizedBoxWT8,
                    Consumer<SaleReportScreenProvider>(
                        builder: (context22, reportPro, child) {
                          return CalenderBoxWithDateSalesReport(
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) {
                              DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              reportPro.setSalesByOnlineDefault(selectedDate);
                              reportPro.fetchSalesByOnlineForSalesman(userId, firstDate, endDate);
                            },
                            controller: reportPro.salesByOnlineDateCt,
                          );
                        }),
                  ],
                ),
              ),
              Consumer<SaleReportScreenProvider>(
                  builder: (context21, reportPro, child) {
                    return Container_Widget(
                        backgroundColor: greenF0CC,
                        title: 'Online Payments',
                        paymentData: '${reportPro.totalOnlinePayments}AED',
                        countData: '${reportPro.totalOnlinePaymentsCount}',
                        textColor: green7100);
                  }),
              sizedBoxHT10,
              Consumer<SaleReportScreenProvider>(
                  builder: (context88, provider, child) {
                    return provider.isLoadingOnlinePayments
                        ? Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5)
                        : provider.filterSalesByOnlineList.isEmpty
                        ? SizedBox(
                      height: height / 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/saleExecutive/emptyEnquiryList.png", scale: 1.1),
                          Text_Widget(
                            text: "No Data found",
                            fontSize: font14,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    )
                        : ListView.builder(
                        itemCount: provider.filterSalesByOnlineList.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context5, index) {
                          var item = provider.filterSalesByOnlineList[index];
                          return InkWell(
                            onTap: () {
                              item.isExpandedList = !item.isExpandedList;
                              provider.notifyListeners();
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
                              child: Column(                                          // ★ NEW — outer wrapping Column
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                Row(                                                 // ★ Customer Name — ippo restore aayi
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(text: "Customer Name", fontSize: font11),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6),
                                        margin: const EdgeInsets.symmetric(horizontal: 5),
                                        constraints: BoxConstraints(maxWidth: width / 2.9),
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
                                ],
                              ),
                              Padding(                                             // ★ Water — ippo restore aayi
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text_Widget(text: "Water", fontSize: font11),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8),
                                          margin: const EdgeInsets.symmetric(horizontal: 5),
                                          constraints: BoxConstraints(maxWidth: width / 1.6),
                                          decoration: BoxDecoration(
                                            color: greyF3F3,
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: Text_Widget(
                                            text: item.waterQuantity.toString(),
                                            fontSize: font12,
                                            fontweight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              item.isExpandedList
                                  ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(text: "Building Name", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      margin: const EdgeInsets.only(left: 5),
                                      constraints: BoxConstraints(maxWidth: width / 1.75),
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
                                    Text_Widget(text: "Mobile Number", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      margin: const EdgeInsets.symmetric(horizontal: 5),
                                      constraints: BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: item.phone,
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
                                    Text_Widget(text: "Customer Code/ID", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      margin: const EdgeInsets.symmetric(horizontal: 5),
                                      constraints: BoxConstraints(maxWidth: width / 1.6),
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
                                    Text_Widget(text: "Customer Type", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      margin: const EdgeInsets.symmetric(horizontal: 5),
                                      constraints: BoxConstraints(maxWidth: width / 1.6),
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
                                padding: const EdgeInsets.only(top: 6, right: 1),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text_Widget(text: "Floor Number", fontSize: font11),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6),
                                          margin: const EdgeInsets.symmetric(horizontal: 5),
                                          constraints: BoxConstraints(maxWidth: width / 1.6),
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
                                        Text_Widget(text: "Room Number", fontSize: font11),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6),
                                          margin: const EdgeInsets.symmetric(horizontal: 5),
                                          constraints: BoxConstraints(maxWidth: width / 1.6),
                                          decoration: BoxDecoration(
                                            color: greyF3F3,
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: Text_Widget(
                                            text: item.roomNumber.isNotEmpty ? item.roomNumber : "-",
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text_Widget(
                                      text: "${item.bankAmount} AED",
                                      fontSize: font14,
                                      fontweight: FontWeight.w600,
                                    ),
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
                                        Text_Widget(text: "Payment Method", fontSize: font11),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6),
                                          margin: const EdgeInsets.symmetric(horizontal: 5),
                                          constraints: BoxConstraints(maxWidth: width / 1.6),
                                          decoration: BoxDecoration(
                                            color: greyF3F3,
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: Text_Widget(
                                            text: item.bankType,
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text_Widget(
                                      text: outputDateTimeFormat.format(item.saleDate),
                                      fontSize: font11,
                                      fontweight: FontWeight.w500,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            ) : const SizedBox.shrink(), ])));

                        });
                  }),
            ],
          ),
        ),
      ),
    );
  }
}

