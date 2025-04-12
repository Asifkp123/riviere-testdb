import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../Constants/pdfGenerate.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../../Salesman/views/homeScreen/views/InvoiceScreen.dart';
import '../../../../../Salesman/views/navBarScreen/navBarScreen.dart';
import '../../../../controller/serviceAgreementControllerForSE.dart';
import '../../../../models/customerDetailsModel.dart';

class AgreementReceiptScreenSE extends StatelessWidget {
  String userId,
      userName,
      userPhone,
      region,
      regionId,
      route,
      loginUserType,
      docId;
  final CustomerDetailsModel customerData;
  final List<Map<String, dynamic>> items;
  final List<Map<String, dynamic>> agreementItems;
  final double totalAmount;

  AgreementReceiptScreenSE(
      {super.key,
      required this.customerData,
      required this.items,
      required this.totalAmount,
      required this.userId,
      required this.userName,
      required this.userPhone,
      required this.region,
      required this.regionId,
      required this.route,
      required this.loginUserType,
      required this.docId,
      required this.agreementItems
      });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title:provider.selectedIndex == 1?
          "Invoice":'Service Agreement',
          backgroundColor: whiteFFFF,
          fontSize: 15,
          fontWeight: wt500,
          onBackPressed: () {
            if (loginUserType == "SALES_EXECUTIVE") {
              pushAndRemoveUntil(
                  BottomNavigation(
                    userId: userId,
                    userName: userName,
                    userPhone: userPhone,
                    region: region,
                    regionId: regionId,
                  ),
                  context);
            } else {
              pushAndRemoveUntil(
                  NavBarScreenForSaleMan(
                    userId: userId,
                    userName: userName,
                    userPhone: userPhone,
                    region: region,
                    regionId: regionId,
                    route: route, userDesignation: '',
                  ),
                  context);
            }
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 50,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: AssetImage("assets/tickgif.gif"))),
                ),
                sizedBoxHT10,
                Text_Widget(
                  text: "Successfully Delivered",
                  fontSize: 13,
                  fontweight: wt500,
                ),
                sizedBoxHT5,
                Text_Widget(
                  text: "Please Confirm Payment Received",
                  fontSize: 11,
                  fontweight: wt400,
                  color: grey5454,
                ),
                sizedBoxHT10,
                Consumer<ServiceAgreementProviderForSE>(
                    builder: (context56, provider, child) {
                  return Column(
                    children: [
                      provider.isAccessoryGenerated
                          ? Column(
                              children: [
                                provider.selectedIndex == 1
                                    ? AspectRatio(
                                        aspectRatio: 1 / 1.3,
                                        child: Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 20),
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            // Background color of the container
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(0x1A000000),
                                                // Matches #0000001A
                                                offset: Offset(0, 0),
                                                // No horizontal or vertical offset
                                                blurRadius: 6,
                                                // Creates a 6px blur
                                                spreadRadius: 0, // No spread
                                              ),
                                            ],
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Invoice",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 14,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                        ),
                                                      ),
                                                      sizedBoxHT3,
                                                      Text(
                                                        "TRN: ${customerData.route}_$docId",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 11,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Image.asset(
                                                        "assets/images/Logo.png",
                                                        scale: 4,
                                                      ),
                                                      const SizedBox(
                                                        height: 2,
                                                      ),
                                                      Text(
                                                        "Riviere-Mineral-Water",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                      Text(
                                                        "Desalination & Filling Factory ",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                      Text(
                                                        "Toll Free 800 50005",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                      Text(
                                                        "E-mail: info@rivierewater.com",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              Divider(
                                                color:
                                                    grey9B9B.withOpacity(0.5),
                                              ),
                                              sizedBoxHT5,
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Consumer<
                                                            SalesExecutiveProvider>(
                                                        builder: (context34,
                                                            salesExPro, child) {
                                                      return Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            customerData
                                                                .customerName,
                                                            style: GoogleFonts
                                                                .inter(
                                                              fontSize: 10,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                            ),
                                                          ),
                                                          Text(
                                                            "${customerData.region},${customerData.route},${customerData.buildingName},${customerData.buildingNumber},",
                                                            style: GoogleFonts
                                                                .inter(
                                                              fontSize: 8,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                            maxLines: 1,
                                                          ),
                                                          Text(
                                                            customerData
                                                                .customerPhone,
                                                            style: GoogleFonts
                                                                .inter(
                                                              fontSize: 8,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                          ),
                                                          Text(
                                                            customerData.email,
                                                            style: GoogleFonts
                                                                .inter(
                                                              fontSize: 8,
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                          ),
                                                          sizedBoxHT5,
                                                          Text(
                                                            'Invoice No          :  ${customerData.route}_$docId',
                                                            style: const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 10),
                                                          ),
                                                          Consumer<
                                                                  SalesExecutiveProvider>(
                                                              builder:
                                                                  (context34,
                                                                      salesExPro,
                                                                      child) {
                                                            return Text(
                                                              'Payment Mode  : ${salesExPro.salesPaymentType.join(", ")}',
                                                              style: const TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 10),
                                                            );
                                                          }),
                                                          Text(
                                                            'Date & Time       : ${outputDateTimeInvoiceFormat.format(DateTime.now())}',
                                                            style: const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 10),
                                                          ),
                                                        ],
                                                      );
                                                    }),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                              Container(
                                                padding:
                                                    const EdgeInsets.all(1),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    border: Border.all(
                                                        color: grey.shade300)),
                                                child: Consumer<
                                                        SalesExecutiveProvider>(
                                                    builder: (context34,
                                                        salesmanPro, child) {
                                                  return Column(
                                                    children: [
                                                      SizedBox(
                                                        width: double.infinity,
                                                        child: Consumer<
                                                                SalesExecutiveProvider>(
                                                            builder: (context,
                                                                salesManPro,
                                                                child) {
                                                          return DataTable(
                                                            columnSpacing: 20,
                                                            horizontalMargin: 3,
                                                            dataRowMinHeight: 7,
                                                            dataRowMaxHeight:
                                                                18,
                                                            headingRowColor:
                                                                MaterialStateColor
                                                                    .resolveWith(
                                                              (states) =>
                                                                  whiteFFFF,
                                                            ),
                                                            dividerThickness:
                                                                1.01,
                                                            showBottomBorder:
                                                                true,
                                                            headingRowHeight:
                                                                20,
                                                            columns: <DataColumn>[
                                                              DataColumn(
                                                                label: Text(
                                                                  "ITEM",
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 8,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ),
                                                              DataColumn(
                                                                label: Text(
                                                                  "SALE TYPE",
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 8,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                  maxLines: 1,
                                                                ),
                                                              ),
                                                              DataColumn(
                                                                label: Text(
                                                                  "PRICE",
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 8,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                  maxLines: 1,
                                                                ),
                                                              ),
                                                              DataColumn(
                                                                label: Text(
                                                                  "QTY",
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 8,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                  maxLines: 1,
                                                                ),
                                                              ),
                                                              DataColumn(
                                                                label: Text(
                                                                  "TOTAL",
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 8,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                            rows: items
                                                                .map(
                                                                    (item) =>
                                                                        DataRow(
                                                                          cells: [
                                                                            DataCell(
                                                                              Text(
                                                                                item['name'],
                                                                                textAlign: TextAlign.center,
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 7.45,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w500,
                                                                                ),
                                                                                maxLines: 1,
                                                                              ),
                                                                            ),
                                                                            DataCell(
                                                                              Text(
                                                                                item['type'],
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
                                                                                '${item['rate']} AED',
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
                                                                                '${item['quantity']}',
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
                                                                                '${item['amount']} AED',
                                                                                textAlign: TextAlign.center,
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 7,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w800,
                                                                                ),
                                                                                maxLines: 1,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ))
                                                                .toList(),
                                                          );
                                                        }),
                                                      ),
                                                      sizedBoxHT10,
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
                                                                        ":     ",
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
                                                                        "AED ${totalAmount.toStringAsFixed(2)}",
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
                                                }),
                                              ),
                                              const Spacer(),
                                              Center(
                                                child: Text(
                                                  "Thank you",
                                                  style: GoogleFonts.inter(
                                                    fontSize: 7,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    : ServiceAgreementContainer(
                                        customerData: customerData,
                                        totalAmount: totalAmount,
                                        userPhone: userPhone,
                                        items: agreementItems,
                                        docId: docId,
                                      ),
                              ],
                            )
                          : AspectRatio(
                              aspectRatio: 1 / 1.3,
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 20),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  // Background color of the container
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x1A000000),
                                      // Matches #0000001A
                                      offset: Offset(0, 0),
                                      // No horizontal or vertical offset
                                      blurRadius: 6,
                                      // Creates a 6px blur
                                      spreadRadius: 0, // No spread
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Invoice",
                                              style: GoogleFonts.inter(
                                                fontSize: 14,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                            sizedBoxHT3,
                                            Text(
                                              "TRN: ${customerData.route}_$docId",
                                              style: GoogleFonts.inter(
                                                fontSize: 11,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Image.asset(
                                              "assets/images/Logo.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              height: 2,
                                            ),
                                            Text(
                                              "Riviere-Mineral-Water",
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              "Desalination & Filling Factory ",
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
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
                                              "E-mail: info@rivierewater.com",
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Divider(
                                      color: grey9B9B.withOpacity(0.5),
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child:
                                              Consumer<SalesExecutiveProvider>(
                                                  builder: (context34,
                                                      salesExPro, child) {
                                            return Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  customerData.customerName,
                                                  style: GoogleFonts.inter(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                Text(
                                                  "${customerData.region},${customerData.route},${customerData.buildingName},${customerData.buildingNumber},",
                                                  style: GoogleFonts.inter(
                                                    fontSize: 8,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  maxLines: 1,
                                                ),
                                                Text(
                                                  customerData.customerPhone,
                                                  style: GoogleFonts.inter(
                                                    fontSize: 8,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Text(
                                                  customerData.email,
                                                  style: GoogleFonts.inter(
                                                    fontSize: 8,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                sizedBoxHT5,
                                                Text(
                                                  'Invoice No          :  ${customerData.route}_$docId',
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 10),
                                                ),
                                                Consumer<
                                                        SalesExecutiveProvider>(
                                                    builder: (context34,
                                                        salesExPro, child) {
                                                  return Text(
                                                    'Payment Mode  : ${salesExPro.salesPaymentType.join(", ")}',
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 10),
                                                  );
                                                }),
                                                Text(
                                                  'Date & Time       : ${outputDateTimeInvoiceFormat.format(DateTime.now())}',
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 10),
                                                ),
                                              ],
                                            );
                                          }),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Container(
                                      padding: const EdgeInsets.all(1),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          border:
                                              Border.all(color: grey.shade300)),
                                      child: Consumer<SalesExecutiveProvider>(
                                          builder:
                                              (context34, salesmanPro, child) {
                                        return Column(
                                          children: [
                                            SizedBox(
                                              width: double.infinity,
                                              child: Consumer<
                                                      SalesExecutiveProvider>(
                                                  builder: (context,
                                                      salesManPro, child) {
                                                return DataTable(
                                                  columnSpacing: 20,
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
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                    DataColumn(
                                                      label: Text(
                                                        "SALE TYPE",
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                        maxLines: 1,
                                                      ),
                                                    ),
                                                    DataColumn(
                                                      label: Text(
                                                        "PRICE",
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                        maxLines: 1,
                                                      ),
                                                    ),
                                                    DataColumn(
                                                      label: Text(
                                                        "QTY",
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                        maxLines: 1,
                                                      ),
                                                    ),
                                                    DataColumn(
                                                      label: Text(
                                                        "TOTAL",
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 8,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                  rows: items
                                                      .map((item) => DataRow(
                                                            cells: [
                                                              DataCell(
                                                                Text(
                                                                  item['name'],
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize:
                                                                        7.45,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                  maxLines: 1,
                                                                ),
                                                              ),
                                                              DataCell(
                                                                Text(
                                                                  item['type'],
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 7,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                  maxLines: 1,
                                                                ),
                                                              ),
                                                              DataCell(
                                                                Text(
                                                                  '${item['rate']} AED',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 7,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                  maxLines: 1,
                                                                ),
                                                              ),
                                                              DataCell(
                                                                Text(
                                                                  '${item['quantity']}',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 7,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                  maxLines: 1,
                                                                ),
                                                              ),
                                                              DataCell(
                                                                Text(
                                                                  '${item['amount']} AED',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 7,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                  maxLines: 1,
                                                                ),
                                                              ),
                                                            ],
                                                          ))
                                                      .toList(),
                                                );
                                              }),
                                            ),
                                            sizedBoxHT10,
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "Total Amount",
                                                          style:
                                                              GoogleFonts.inter(
                                                            fontSize: 9,
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ":     ",
                                                          style:
                                                              GoogleFonts.inter(
                                                            fontSize: 9,
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              "AED ${totalAmount.toStringAsFixed(2)}",
                                                          style:
                                                              GoogleFonts.inter(
                                                            fontSize: 9,
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.w800,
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
                                      }),
                                    ),
                                    const Spacer(),
                                    Center(
                                      child: Text(
                                        "Thank you",
                                        style: GoogleFonts.inter(
                                          fontSize: 7,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      provider.isAccessoryGenerated
                          ? Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 15.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomIconButton(
                                    index: 1,
                                    onTap: () {
                                      provider.updateIndex(1);
                                    },
                                    icon: Icons.keyboard_arrow_left,
                                  ),
                                  sizedBoxWT15,
                                  CustomIconButton(
                                    index: 0,
                                    onTap: () {
                                      provider.updateIndex(0);
                                    },
                                    icon: Icons.keyboard_arrow_right,
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox.shrink()
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Expanded(
                child: Consumer<SalesExecutiveProvider>(
                    builder: (context12, provider, child) {
                   return Consumer<ServiceAgreementProviderForSE>(
                      builder: (context, seProvider, child) {
                      return provider.isDownloading
                          ? Container(
                              height: 30,
                              alignment: Alignment.center,
                              child: const Padding(
                                padding: EdgeInsets.only(right: 15),
                                child: SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: blue0DED,
                                    )),
                              ),
                            )
                          : SecondaryButton_Widget(
                              text: "Share Invoice",
                              onPressed: () async {
                                print("sharebutton pressed");
                                provider.downloadLoaderOn();
                                if (provider.isDownloading) {
                                  List<Map<String, dynamic>> items = [];

                                  final totalCount = provider.depositQuantity + provider.facilityQuantity;
                                  final totalWaterPrice =  provider.waterPrice*(provider.facilityQuantity+provider.depositQuantity);
                                  items.add({
                                    'name': 'Water Price',
                                    'type': 'Sale',
                                    'quantity': totalCount,
                                    'rate': '6.5',
                                    'amount':totalWaterPrice.toString(),
                                  });

                                  final bottle = customerData.fiveGallonBottle;
                                  if (bottle.deposit != 0) {
                                    final depositRate = provider.fiveGallonBottlePrice;
                                    final depositAmount = bottle.deposit * depositRate;
                                    print("Deposit Amount: $depositAmount");
                                    items.add({
                                      'name': 'Five Gallon Bottle',
                                      'type': 'Deposit',
                                      'quantity':
                                          customerData.fiveGallonBottle.deposit,
                                      'rate':
                                          provider.fiveGallonBottlePrice.toString(),
                                      'amount': depositAmount.toString(),
                                    });
                                  }

                                  if (bottle.facility != 0) {
                                    final facilityAmount = 0.0;
                                    items.add({
                                      'name': 'Five Gallon Bottle',
                                      'type': 'Facility',
                                      'quantity':
                                          customerData.fiveGallonBottle.facility,
                                          'rate': '0.0',
                                      'amount': facilityAmount.toString(),
                                    });
                                  }
                                  if (customerData.products.isNotEmpty) {
                                    customerData.products.forEach((key, value) {
                                      final planType = (value.plans == 'Sale' || value.plans == 'Facility')
                                          ? value.plans
                                          : 'Sale';
                                      final amount = value.plans == 'Facility'?'0.0':value.price * value.quantity;
                                      final rate =value.plans == 'Facility'?'0.0' : value.price?.toString() ;

                                      items.add({
                                        'name': value.productName,
                                        'type': planType,
                                        'quantity': value.quantity,
                                        'rate': rate,
                                        'amount': amount.toString(),
                                      });
                                    });
                                  }
                                  if (customerData.coupons.isNotEmpty) {
                                    customerData.coupons.forEach((key, value) {
                                      items.add({
                                        'name': value.customerName,
                                        'type': 'Sale',
                                        'quantity': 1,
                                        'rate': value.price?.toString() ?? '0.00',
                                        'amount': value.price.toString(),
                                      });
                                    });
                                  }
                                  double totalAmount = items.fold(0.0, (price, item) => price + double.parse(item['amount']) ?? 0.0);
                                  final bool isInvoice = seProvider.selectedIndex == 0;
                                  final pdfBytes = await (isInvoice!
                                    ?  AgreementPDFGenerator.generateAgreementPDF
                                     (  // Static call
                                    customerName: customerData.customerName,
                                    address: '${customerData.region}, Route ${customerData.route}, ${customerData.buildingName}',
                                    buildingName: customerData.buildingName,
                                    buildingNumber: customerData.buildingNumber,
                                    floorNumber: customerData.floor,
                                    roomNumber: customerData.roomNumber,
                                    phone: customerData.customerPhone,
                                    email: customerData.email,
                                    refNo: customerData.customerId.substring(customerData.customerId.length - 3),
                                    date: provider.outputDateFormat.format(customerData.createdAt!),
                                    serviceDay: customerData.serviceDay,
                                    salesExecutive: customerData.serviceDay,
                                    paymentType: customerData.paymentType.join(','),
                                    items: items,
                                    totalAmount: totalAmount,
                                    route: customerData.route,
                                    billid: docId,
                                    region: customerData.region,
                                  )
                                      :  InvoicePDFGenerator.generateInvoicePDF(  // Static call
                                    customerName: customerData.customerName,
                                    address: '${customerData.region}, Route ${customerData.route}, ${customerData.buildingName}',
                                    buildingName: customerData.buildingName,
                                    buildingNumber: customerData.buildingNumber,
                                    floorNumber: customerData.floor,
                                    roomNumber: customerData.roomNumber,
                                    phone: customerData.customerPhone,
                                    email: customerData.email,
                                    refNo: customerData.customerId.substring(customerData.customerId.length - 3),
                                    date: provider.outputDateFormat.format(customerData.createdAt!),
                                    serviceDay: customerData.serviceDay,
                                    salesExecutive: customerData.serviceDay,
                                    paymentType: customerData.paymentType.join(','),
                                    items: items,
                                    totalAmount: totalAmount,
                                    route: customerData.route,
                                    billid: docId,
                                    region: customerData.region,
                                  ));

                                  var random = Random();
                                  int randomNumber = random.nextInt(99);
                                  String filename = isInvoice!
                                ? 'agreement_$randomNumber.pdf'
                                      :'invoice_$randomNumber.pdf';


                                  await Printing.sharePdf(
                                    bytes: pdfBytes,
                                    filename: filename,
                                  );

                                  provider.downloadLoaderOff();
                                }
                              },
                            );
                    }
                  );
                }),
              ),
              sizedBoxWT10,
              Expanded(
                child: PrimaryButton_Widget(
                  text: "Submit",
                  onPressed: () {
                    if (loginUserType == "SALES_EXECUTIVE") {
                      pushAndRemoveUntil(
                          BottomNavigation(
                            userId: userId,
                            userName: userName,
                            userPhone: userPhone,
                            region: region,
                            regionId: regionId,
                          ),
                          context);
                    } else {
                      pushAndRemoveUntil(
                          NavBarScreenForSaleMan(
                            userId: userId,
                            userName: userName,
                            userPhone: userPhone,
                            region: region,
                            regionId: regionId,
                            route: route, userDesignation: 'Salesman',
                          ),
                          context);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ServiceAgreementContainer extends StatelessWidget {
  final CustomerDetailsModel customerData;
  final double totalAmount;
  final List<Map<String, dynamic>> items;

  String userPhone;
  String docId;

  ServiceAgreementContainer(
      {super.key,
      required this.customerData,
      required this.totalAmount,
      required this.userPhone,
      required this.items,
      required this.docId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return AspectRatio(
      aspectRatio: 1 / 1.3,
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
                      "Riviere-Mineral-Water",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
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
                        builder: (context32, agreementPro, child) {
                      return Text(
                        "New Agreement",
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: Colors.black,
                          fontWeight: FontWeight.w800,
                        ),
                      );
                    }),
                    Text(
                      "${customerData.region}-${customerData.route}",
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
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
                          fontSize: 10,
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        customerData.customerId,
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                      ),
                      Text(
                        customerData.customerPhone,
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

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
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          width: width * .2,
                          child: Text(
                            customerData.buildingName,
                            style: GoogleFonts.inter(
                              fontSize: 8,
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
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Floor Number    : ${customerData.floor}",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Room Number   : ${customerData.roomNumber}",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                )
              ],
            ),
            sizedBoxHT10,
            SizedBox(
              width: double.infinity,
              child:Consumer<SalesManProvider>(
                  builder: (context, salesManPro, child) {
                    List<SalesTableItem> tableItems = [];
                    if (salesManPro.extraFiveGallonDepositQty != 0) {
                      tableItems.add(
                        SalesTableItem(
                          itemName: 'Five Gallon',
                          saleType: 'Deposit',
                          price: salesManPro.extraFiveGallonTotalPrice / salesManPro.extraFiveGallonDepositQty,
                          quantity: salesManPro.extraFiveGallonDepositQty,
                          amount: salesManPro.extraFiveGallonTotalPrice,
                        ),
                      );
                    }
                    if (salesManPro.extraFiveGallonFacilityQty != 0) {
                      tableItems.add(
                        SalesTableItem(
                          itemName: 'Five Gallon',
                          saleType: 'Facility',
                          price: 0,
                          quantity: salesManPro.extraFiveGallonFacilityQty,
                          amount: 0,
                        ),
                      );
                    }

                    for (var item in salesManPro.getSelectedExtraAgreementItems()) {
                      tableItems.add(
                        SalesTableItem(
                          itemName: item.productName,
                          saleType: item.plans,
                          price: item.plans == "Sale" ? item.price : 0,
                          quantity: item.salesCount,
                          amount: item.plans == "Sale" ? item.price * item.salesCount : 0,
                        ),
                      );
                    }
                    if (salesManPro.fiveGallonReturnDeposit != 0) {
                      tableItems.add(
                        SalesTableItem(
                          itemName: 'Five Gallon',
                          saleType: 'Deposit',
                          price: customerData.fiveGallonBottle.depositPrice,
                          quantity: salesManPro.fiveGallonReturnDeposit,
                          amount: salesManPro.fiveGallonReturnDeposit * customerData.fiveGallonBottle.depositPrice,
                        ),
                      );
                    }
                    if (salesManPro.fiveGallonReturnFacility != 0) {
                      tableItems.add(
                        SalesTableItem(
                          itemName: 'Five Gallon',
                          saleType: 'Facility',
                          price: 0,
                          quantity: salesManPro.fiveGallonReturnFacility,
                          amount: 0,
                        ),
                      );
                    }
                    // Add return agreement items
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
                    if (salesManPro.fiveGallonLostDeposit != 0) {
                      tableItems.add(
                        SalesTableItem(
                          itemName: 'Five Gallon',
                          saleType: 'Deposit',
                          price: customerData.fiveGallonBottle.depositPrice,
                          quantity: salesManPro.fiveGallonLostDeposit,
                          amount: 0,
                        ),
                      );
                    }
                    if (salesManPro.fiveGallonLostFacility != 0) {
                      tableItems.add(
                        SalesTableItem(
                          itemName: 'Five Gallon',
                          saleType: 'Facility',
                          price: 0,
                          quantity: salesManPro.fiveGallonLostFacility,
                          amount: salesManPro.fiveGallonLostFacility*customerData.fiveGallonBottle.depositPrice,
                        ),
                      );
                    }
                    for (var item in salesManPro.getSelectedLostAgreementItems()) {
                      tableItems.add(
                        SalesTableItem(
                          itemName: item.productName,
                          saleType: 'Facility',
                          price: item.price,
                          quantity: item.salesCount,
                          amount: item.price*item.salesCount,
                        ),
                      );
                    }
                    if( salesManPro.isCancelAgreement=="YES"){
                      if (customerData.fiveGallonBottle.deposit != 0) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: 'Five Gallon',
                            saleType: 'Deposit',
                            price: customerData.fiveGallonBottle.depositPrice,
                            quantity: customerData.fiveGallonBottle.deposit,
                            amount: customerData.fiveGallonBottle.deposit*customerData.fiveGallonBottle.depositPrice,
                          ),
                        );
                      }
                      if (customerData.fiveGallonBottle.facility != 0) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: 'Five Gallon',
                            saleType: 'Facility',
                            price: 0,
                            quantity: customerData.fiveGallonBottle.facility,
                            amount: 0,
                          ),
                        );
                      }
                      for (var item in salesManPro.getSelectedCancelAgreementItems(customerData)) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: '${item.productName}',
                            saleType: 'Facility',
                            price: item.price,
                            quantity: item.quantity,
                            amount:0,
                          ),
                        );
                      }
                    }
                    if (tableItems.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return DataTable(
                      columnSpacing: 20,
                      horizontalMargin: 3,
                      dataRowMinHeight: 7,
                      dataRowMaxHeight: 18,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.grey.shade200)
                      ),
                      headingRowColor: MaterialStateColor.resolveWith(
                            (states) => whiteFFFF,
                      ),
                      dividerThickness: 0.7,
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
                        DataColumn(
                          label: Text(
                            "SERIAL NUMBER",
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
                          DataCell(
                            Text(
                              '--',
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
                        ],
                      )).toList(),
                    );
                  }
              ),
            ),
            // SizedBox(
            //   width: double.infinity,
            //   child:Consumer<
            //       SalesExecutiveProvider>(
            //       builder: (context,
            //           salesManPro, child) {
            //         return DataTable(
            //           columnSpacing: 20,
            //           horizontalMargin: 3,
            //           dataRowMinHeight: 7,
            //           dataRowMaxHeight: 18,
            //           decoration: BoxDecoration(
            //               borderRadius: BorderRadius.circular(5),
            //               border: Border.all(color: Colors.grey.shade200)
            //           ),
            //           headingRowColor: MaterialStateColor.resolveWith(
            //                 (states) => whiteFFFF,
            //           ),
            //           dividerThickness: 0.7,
            //           showBottomBorder: true,
            //           headingRowHeight: 20,
            //           columns: <DataColumn>[
            //             DataColumn(
            //               label: Text(
            //                 "ITEM",
            //                 textAlign: TextAlign.center,
            //                 style: GoogleFonts.inter(
            //                   fontSize: 8,
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //               ),
            //             ),
            //             DataColumn(
            //               label: Text(
            //                 "SERIAL NUMBER",
            //                 textAlign: TextAlign.center,
            //                 style: GoogleFonts.inter(
            //                   fontSize: 8,
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //                 maxLines: 1,
            //               ),
            //             ),
            //             DataColumn(
            //               label: Text(
            //                 "SALE TYPE",
            //                 textAlign: TextAlign.center,
            //                 style: GoogleFonts.inter(
            //                   fontSize: 8,
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //                 maxLines: 1,
            //               ),
            //             ),
            //             DataColumn(
            //               label: Text(
            //                 "QTY",
            //                 textAlign: TextAlign.center,
            //                 style: GoogleFonts.inter(
            //                   fontSize: 8,
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //                 maxLines: 1,
            //               ),
            //             ),
            //           ],
            //           rows: items
            //               .map((item) => DataRow(
            //             cells: [
            //               DataCell(
            //                 Text(
            //                   item['name'],
            //                   textAlign:
            //                   TextAlign
            //                       .center,
            //                   style:
            //                   GoogleFonts
            //                       .inter(
            //                     fontSize:
            //                     7.45,
            //                     color: Colors
            //                         .black,
            //                     fontWeight:
            //                     FontWeight
            //                         .w500,
            //                   ),
            //                   maxLines: 1,
            //                 ),
            //               ),
            //               DataCell(
            //                 Text(
            //                   item['type'],
            //                   textAlign:
            //                   TextAlign
            //                       .center,
            //                   style:
            //                   GoogleFonts
            //                       .inter(
            //                     fontSize: 7,
            //                     color: Colors
            //                         .black,
            //                     fontWeight:
            //                     FontWeight
            //                         .w500,
            //                   ),
            //                   maxLines: 1,
            //                 ),
            //               ),
            //               DataCell(
            //                 Text(
            //                   '--',
            //                   textAlign:
            //                   TextAlign
            //                       .center,
            //                   style:
            //                   GoogleFonts
            //                       .inter(
            //                     fontSize: 7,
            //                     color: Colors
            //                         .black,
            //                     fontWeight:
            //                     FontWeight
            //                         .w500,
            //                   ),
            //                   maxLines: 1,
            //                 ),
            //               ),
            //               DataCell(
            //                 Text(
            //                   '${item['quantity']}',
            //                   textAlign:
            //                   TextAlign
            //                       .center,
            //                   style:
            //                   GoogleFonts
            //                       .inter(
            //                     fontSize: 7,
            //                     color: Colors
            //                         .black,
            //                     fontWeight:
            //                     FontWeight
            //                         .w500,
            //                   ),
            //                   maxLines: 1,
            //                 ),
            //               ),
            //
            //             ],
            //           ))
            //               .toList(),
            //
            //         );
            //       }
            //   ),
            // ),
            sizedBoxHT10,
            Row(
              children: [
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context12, provider, child) {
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
                            text:
                                "This agreed between both parties mentioned here under on the ",
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                              fontSize: 8,
                            ),
                          ),
                          TextSpan(
                            text:
                                "Date of ${outputDateFormat.format(DateTime.now())}",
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
                            text: customerData.customerName,
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 8,
                            ),
                          ),
                          TextSpan(
                            text: " Shall be called as second party.",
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
                  }),
                ),
              ],
            ),
            sizedBoxHT15,
            Container(
              width: double.infinity,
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
    );
  }
}

class AgreementBackContainer extends StatelessWidget {
  const AgreementBackContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1 / 1.41,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/invoice_backside.png'),
              fit: BoxFit.cover),
          color: Colors.white, // Background color of the container
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000), // Matches #0000001A
              offset: Offset(0, 0), // No horizontal or vertical offset
              blurRadius: 6, // Creates a 6px blur
              spreadRadius: 0, // No spread
            ),
          ],
        ),
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final double? size;
  final int index;
  final IconData icon;
  final VoidCallback onTap;

  const CustomIconButton(
      {super.key,
      this.size,
      required this.icon,
      required this.onTap,
      required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    final selectedIndex = provider.selectedIndex;
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size ?? 50,
        width: size ?? 50,
        decoration: BoxDecoration(
          border: Border.all(
              color: !isSelected
                  ? grey
                  : const Color.fromARGB(122, 158, 158, 158)),
          borderRadius: BorderRadius.circular(100),
          color: !isSelected ? whiteFFFF : whiteF4F4,
          boxShadow: [
            !isSelected
                ? const BoxShadow(
                    color: Colors.grey,
                    offset: Offset(0, 0),
                    blurRadius: 4,
                    spreadRadius: 0,
                  )
                : const BoxShadow(
                    color: whiteF4F4,
                    offset: Offset(0, 0),
                    blurRadius: 4,
                    spreadRadius: 0,
                  ),
          ],
        ),
        child: Icon(
          icon,
          color: !isSelected ? black0000 : const Color.fromARGB(104, 0, 0, 0),
        ),
      ),
    );
  }
}
