

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../controllers/salesManProvider.dart';
import '../../controllers/serviceAgreementController.dart';
import '../homeScreen/views/InvoiceScreen.dart';

class ProductServiceReturnAgreementScreen extends StatelessWidget {
  final CustomerDetailsModel customerData;
  String userPhone;
   ProductServiceReturnAgreementScreen({super.key,required this.customerData,required this.userPhone,});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Service Agreement',
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),

        body: Column(
      children: [
        AspectRatio(
          aspectRatio: 1 / 1.41,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            decoration: const BoxDecoration(
              color: Colors.white, // Background color of the container
              gradient: LinearGradient(
                colors: [Colors.white, Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x1A000000), // Matches #0000001A
                  offset: Offset(0, 0), // No horizontal or vertical offset
                  blurRadius: 6, // Creates a 6px blur
                  spreadRadius: 0, // No spread
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/images/Logo.png",
                          scale: 4,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Text(
                          "Mineral-Water",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(
                          height: 3,
                        ),
                        Text(
                          "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                          style: GoogleFonts.inter(
                            fontSize: 7,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          "Toll Free 800 50005",
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          "email: info@rivierawater.com",
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Consumer<ServiceAgreementProviderForSalesMan>(
                            builder: (context32,agreementPro,child) {
                              return Text(
                                "${agreementPro.serviceAgreementCategory} Agreement",
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w800,
                                ),
                              );
                            }
                        ),
                        Text(
                          "${customerData.region}-${customerData.route}",
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          customerData.landMark,
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),

                  ],
                ),
                sizedBoxHT5,
                Divider(
                  color: grey9B9B.withOpacity(0.5),
                ),
                sizedBoxHT5,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            customerData.customerName,
                            style: GoogleFonts.inter(
                              fontSize: 10.2,
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            customerData.customerId,
                            style: GoogleFonts.inter(
                              fontSize: 8.5,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 1,
                          ),
                          Text(
                            customerData.customerPhone,
                            style: GoogleFonts.inter(
                              fontSize: 8.5,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            customerData.email,
                            style: GoogleFonts.inter(
                              fontSize: 8.5,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          )
                        ],
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Building Name  :",
                              style: GoogleFonts.inter(
                                fontSize: 8.5,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(
                              width: width*.2,
                              child: Text(
                                customerData.buildingName,
                                style: GoogleFonts.inter(
                                  fontSize: 8.5,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "Building Number:${customerData.buildingNumber}",
                          style: GoogleFonts.inter(
                            fontSize: 8.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          "Floor Number    : ${customerData.floor}",
                          style: GoogleFonts.inter(
                            fontSize: 8.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          "Room Number   : ${customerData.roomNumber}",
                          style: GoogleFonts.inter(
                            fontSize: 8.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                sizedBoxHT10,
                Container(
                  width: double.infinity,
                  // padding: const EdgeInsets.all(1),
                  decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(5),
                      border:
                      Border.all(color: grey.shade300)),
                  child:Consumer<SalesManProvider>(
                      builder: (context11, salesManPro, child) {
                        List<SalesTableItem> tableItems = [];

                        for (var item in salesManPro.getSelectedReturnAgreementItems()) {
                          tableItems.add(
                            SalesTableItem(
                              itemName: item.productName,
                              saleType: 'Facility',
                              price: 0,
                              quantity: item.salesCount,
                              amount: 0,
                            ),
                          );
                        }
                        //lost agreement container

                        if (tableItems.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        return Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: DataTable(
                                columnSpacing: 18,
                                horizontalMargin: 3,
                                dataRowMinHeight: 7,
                                dataRowMaxHeight: 18,
                                headingRowColor:
                                MaterialStateColor
                                    .resolveWith(
                                      (states) => whiteFFFF,
                                ),
                                dividerThickness: 1.01,
                                showBottomBorder: true,
                                headingRowHeight: 20,
                                columns: <DataColumn>[
                                  DataColumn(
                                    label: Text(
                                      "ITEM",
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  // DataColumn(
                                  //   label: Text(
                                  //     "SERIAL NUMBER",
                                  //     textAlign: TextAlign.center,
                                  //     style: GoogleFonts.inter(
                                  //       fontSize: 8,
                                  //       color: Colors.black,
                                  //       fontWeight: FontWeight.w600,
                                  //     ),
                                  //     maxLines: 1,
                                  //   ),
                                  // ),
                                  DataColumn(
                                    label: Text(
                                      "SALE TYPE",
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "PRICE",
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "QTY",
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "TOTAL",
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                                rows: tableItems.map((item) => DataRow(
                                  cells: [
                                    DataCell(
                                      Text(
                                        item.itemName,
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 7.45,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    // DataCell(
                                    //   Text(
                                    //    '--',
                                    //     textAlign: TextAlign.center,
                                    //     style: GoogleFonts.inter(
                                    //       fontSize: 7,
                                    //       color: Colors.black,
                                    //       fontWeight: FontWeight.w500,
                                    //     ),
                                    //     maxLines: 1,
                                    //   ),
                                    // ),
                                    DataCell(
                                      Text(
                                        item.saleType,
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 7,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        item.price.toString(),
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 7,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        item.quantity.toString(),
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 7,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        item.amount.toString(),
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 7,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                )).toList(),
                              ),
                            ),
                            sizedBoxHT5,
                            Padding(
                              padding:
                              const EdgeInsets
                                  .only(right: 8),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment
                                    .end,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                          "Total Amount",
                                          style: GoogleFonts
                                              .inter(
                                            fontSize:
                                            9,
                                            color: Colors
                                                .black,
                                            fontWeight:
                                            FontWeight
                                                .w600,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                          ": ",
                                          style: GoogleFonts
                                              .inter(
                                            fontSize:
                                            9,
                                            color: Colors
                                                .black,
                                            fontWeight:
                                            FontWeight
                                                .w600,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                          "${tableItems.fold(0.0, (price, item) => price +item.amount).toStringAsFixed(2)} AED",
                                          style: GoogleFonts
                                              .inter(
                                            fontSize:
                                            9,
                                            color: Colors
                                                .black,
                                            fontWeight:
                                            FontWeight
                                                .w800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                          ],
                        );
                      }
                  ),
                ),


                sizedBoxHT10,
                Row(
                  children: [
                    Expanded(
                      child: Consumer<SalesExecutiveProvider>(
                          builder: (context12,provider,child) {
                            return RichText(
                              textAlign: TextAlign.start,
                              text: TextSpan(
                                style: GoogleFonts.inter(
                                  fontSize: 7,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                                children: [
                                  TextSpan(
                                    text: "This is agreed between both parties mentioned here under on the ",
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "Date of ${outputDateFormat.format(DateTime.now())}",
                                    // text: "Date of ${provider.outputDateFormat.format(customerData.createdAt!)}",
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                    " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                    customerData.customerName,
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                    " Shall be called as second party.",
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                      fontSize: 8,
                                    ),
                                  ),

                                ],
                              ),
                              softWrap: true,
                              overflow: TextOverflow.visible,
                            );
                          }
                      ),
                    ),
                  ],
                ),
                sizedBoxHT15,
                Container(
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.white, // Background color of the container
                      border: Border.all(color: grey9B9B.withOpacity(0.3))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Customer signed and verified details through  OTP",
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          // "Sales Executive Name   : ${customerData.addedByName}",
                          "Area Salesman Mob No : $userPhone  ",
                          style: GoogleFonts.inter(
                            fontSize: 6.69,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Service Day : ${customerData.serviceDay} ",
                          style: GoogleFonts.inter(
                            fontSize: 6,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    ));
  }
}
