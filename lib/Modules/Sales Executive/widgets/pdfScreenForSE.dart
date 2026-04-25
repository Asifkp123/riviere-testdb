import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
// import 'dart:html' as html;

import '../../../Constants/my_functions.dart';
import '../../Salesman/models/salesDetailsModel.dart';
import '../controller/serviceAgreementControllerForSE.dart';
import '../models/ServiceAgreementforSE.dart';
import '../models/customerDetailsModel.dart';


class ServiceAgreementsPdfExportInDbforSE {

  static Future<void> shareServiceAgreementForCompletedSale({
    required ServiceAgreementProviderForSE serviceProvider,
    required ServiceAgreementModelForSE customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
    required BuildContext context,
    required SummaryDetailsModel summaryData,
  }) async {
    // Create a PDF document
    try{

      final ByteData backImageBytes = await rootBundle.load('assets/invoice_backside.png');
      final Uint8List backImage = backImageBytes.buffer.asUint8List();
      final pdf = pw.Document();
      final logoImage = await _loadLogoImage();
      // Add a page to the PDF
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.AspectRatio(
              aspectRatio: 1 / 1.41,
              child: pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                  boxShadow: [
                    pw.BoxShadow(
                      color: PdfColors.grey300,
                      blurRadius: 6,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: pw.Column(
                  children: [
                    // Header with Logo and Details
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            logoImage != null
                                ? pw.Image(logoImage, width: 50)
                                : pw.Container(),
                            pw.SizedBox(height: 2),
                            pw.Text(
                              "Mineral-Water",
                              style: pw.TextStyle(
                                fontSize: 12,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                              style: pw.TextStyle(
                                fontSize: 7,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "Toll Free 800 50005",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "email: info@rivierawater.com",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "$agreementType Agreement",
                              style: pw.TextStyle(
                                fontSize: 13,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.Text(
                              "${customerData.region}-${customerData.route}",
                              style: pw.TextStyle(
                                fontSize: 11,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              customerData.landMark,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    pw.SizedBox(height: 5),
                    pw.Divider(color: PdfColors.grey300),
                    pw.SizedBox(height: 5),

                    // Customer Information
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                customerData.customerName,
                                style: pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                              ),
                              pw.Text(
                                customerData.customerId,
                                style: pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.normal,
                                ),
                                maxLines: 1,
                              ),
                              pw.Text(
                                customerData.customerPhone,
                                style: pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.normal,
                                ),
                              ),
                              pw.Text(
                                customerData.email,
                                style: pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // pw.Column(
                        //   crossAxisAlignment: pw.CrossAxisAlignment.start,
                        //   children: [
                        //     pw.Text(
                        //       "Building Name  : ${customerData.buildingName}",
                        //       style: pw.TextStyle(
                        //         fontSize: 8,
                        //         color: PdfColors.black,
                        //         fontWeight: pw.FontWeight.normal,
                        //       ),
                        //     ),
                        //     pw.Text(
                        //       "Building Number: ${customerData.buildingNumber}",
                        //       style: pw.TextStyle(
                        //         fontSize: 8,
                        //         color: PdfColors.black,
                        //         fontWeight: pw.FontWeight.normal,
                        //       ),
                        //     ),
                        //     pw.Text(
                        //       "Floor Number    : ${customerData.floor}",
                        //       style: pw.TextStyle(
                        //         fontSize: 8,
                        //         color: PdfColors.black,
                        //         fontWeight: pw.FontWeight.normal,
                        //       ),
                        //     ),
                        //     pw.Text(
                        //       "Room Number   : ${customerData.roomNumber}",
                        //       style: pw.TextStyle(
                        //         fontSize: 8,
                        //         color: PdfColors.black,
                        //         fontWeight: pw.FontWeight.normal,
                        //       ),
                        //     ),
                        //     if(customerData.tr.isNotEmpty)
                        //
                        //       pw.Text(
                        //         "TRN    : ${customerData.trnNumber}",
                        //         style: pw.TextStyle(
                        //           fontSize: 8,
                        //           color: PdfColors.black,
                        //           fontWeight: pw.FontWeight.normal,
                        //         ),
                        //       ),
                        //   ],
                        // ),
                      ],
                    ),

                    pw.SizedBox(height: 10),

                    // Items Table
                    pw.Container(
                      padding: const pw.EdgeInsets.all(1),
                      decoration: pw.BoxDecoration(
                        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Column(
                        children: [
                          _buildItemsTableCompletedSale(summaryData, totalAmount,agreementType),
                          pw.SizedBox(height: 10),
                        ],
                      ),
                    ),

                    pw.SizedBox(height: 10),

                    // Agreement Text
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text: "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.TextSpan(
                            text: "Date of ${DateTime.now().toString()}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.TextSpan(
                            text:
                            " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.TextSpan(
                              text:
                              customerData.customerName,
                              style:pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              )
                          ),
                          pw.TextSpan(
                            text:
                            " Shall be called as second party.",
                            style:pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),

                    pw.SizedBox(height: 15),

                    // Customer Signed Verification
                    pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Customer signed and verified details through OTP",
                            style: pw.TextStyle(
                              fontSize: 9,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    pw.Spacer(),

                    // Footer
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "Area Salesman Mob No : $userPhone",
                              style: pw.TextStyle(
                                fontSize: 7,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.end,
                          children: [
                            pw.Text(
                              "Service Day : ${customerData.serviceDay.join(', ')}",
                              style: pw.TextStyle(
                                fontSize: 7,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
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
          },
        ),
      );
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              decoration: pw.BoxDecoration(
                image: pw.DecorationImage(
                  image: pw.MemoryImage(backImage),
                  fit: pw.BoxFit.cover,
                ),
              ),
              child: pw.Container(),
            );
          },
        ),
      );
      var random = Random();
      int randomNumber = random.nextInt(99);
      final pdfBytes = await pdf.save();
      await Printing.sharePdf(bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
      SalesExecutiveProvider salesexeProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
      serviceProvider.isLoadingPdf(false);
      salesexeProvider.agreementLoader(false);
    }catch(e){
      SalesExecutiveProvider salesexeProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
      salesexeProvider.agreementLoader(false);
      serviceProvider.isLoadingPdf(false);
    }
  }

  // Helper method to build the items table
  static pw.Widget _buildItemsTableCompletedSale(SummaryDetailsModel agreementData, double totalAmount,String agreementType) {

    List<List<String>> tableData = [];
    // Add table headers
    tableData.add(["ITEM", "SERIAL NUMBER", "SALE TYPE", "QTY"]);
    if (agreementData.fiveGallonBottle.deposit != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Deposit',
        agreementData.fiveGallonBottle.deposit.toString(),
      ]);
    }
    if (agreementData.fiveGallonBottle.facility != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Facility',
        agreementData.fiveGallonBottle.facility.toString(),
      ]);
    }

    for (var item in agreementData.products.values) {
      if (item.productCategory == "Accessories") {
        tableData.add([
          item.productName,
          // item.plans,
          "--",
          // "Sale",
          item.plans,
          item.quantity.toString(),
        ]);
      }
    }

    return pw.Table.fromTextArray(
      border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
      headerDecoration: const pw.BoxDecoration(
        color: PdfColors.white,
      ),
      headerHeight: 20,
      cellHeight: 18,
      cellAlignments: {
        0: pw.Alignment.centerLeft,
        1: pw.Alignment.center,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
      },
      headerStyle: pw.TextStyle(
        color: PdfColors.black,
        fontSize: 8,
        fontWeight: pw.FontWeight.bold,
      ),
      cellStyle: const pw.TextStyle(
        color: PdfColors.black,
        fontSize: 7,
      ),
      data: tableData,
    );
  }




  // static Future<void> shareServiceAgreementPdf({
  //   required ServiceAgreementProviderForSE serviceProvider,
  //   required ServiceAgreementModelForSE customerData,
  //   required double totalAmount,
  //   required String userPhone,
  //   required String agreementType,
  //   required String agreementID,
  //   required BuildContext context,
  // }) async {
  //   // Create a PDF document
  //   try{
  //
  //     final ByteData backImageBytes = await rootBundle.load('assets/invoice_backside.png');
  //     final Uint8List backImage = backImageBytes.buffer.asUint8List();
  //     final pdf = pw.Document();
  //     final logoImage = await _loadLogoImage();
  //     // Add a page to the PDF
  //     pdf.addPage(
  //       pw.Page(
  //         pageFormat: PdfPageFormat.a4,
  //         build: (pw.Context context) {
  //           return pw.AspectRatio(
  //             aspectRatio: 1 / 1.41,
  //             child: pw.Container(
  //               width: double.infinity,
  //               padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
  //               decoration: const pw.BoxDecoration(
  //                 color: PdfColors.white,
  //                 boxShadow: [
  //                   pw.BoxShadow(
  //                     color: PdfColors.grey300,
  //                     blurRadius: 6,
  //                     spreadRadius: 0,
  //                   ),
  //                 ],
  //               ),
  //               child: pw.Column(
  //                 children: [
  //                   // Header with Logo and Details
  //                   pw.Row(
  //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                         children: [
  //                           logoImage != null
  //                               ? pw.Image(logoImage, width: 50)
  //                               : pw.Container(),
  //                           pw.SizedBox(height: 2),
  //                           pw.Text(
  //                             "Mineral-Water",
  //                             style: pw.TextStyle(
  //                               fontSize: 12,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.SizedBox(height: 3),
  //                           pw.Text(
  //                             "Inside (ICAD - Building #504 - Al Jazair St - 1)",
  //                             style: pw.TextStyle(
  //                               fontSize: 7,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             "Toll Free 800 50005",
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             "email: info@rivierawater.com",
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                       pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                         children: [
  //                           pw.Text(
  //                             "$agreementType Agreement",
  //                             style: pw.TextStyle(
  //                               fontSize: 13,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             agreementID,
  //                             style: pw.TextStyle(
  //                               fontSize: 11,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             "${customerData.region}-${customerData.route}",
  //                             style: pw.TextStyle(
  //                               fontSize: 11,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             customerData.landMark,
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //
  //                   pw.SizedBox(height: 5),
  //                   pw.Divider(color: PdfColors.grey300),
  //                   pw.SizedBox(height: 5),
  //
  //                   // Customer Information
  //                   pw.Row(
  //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       pw.Expanded(
  //                         child: pw.Column(
  //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                           children: [
  //                             pw.Text(
  //                               customerData.customerName,
  //                               style: pw.TextStyle(
  //                                 fontSize: 10,
  //                                 color: PdfColors.black,
  //                                 fontWeight: pw.FontWeight.bold,
  //                               ),
  //                             ),
  //                             pw.Text(
  //                               customerData.customerId,
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 color: PdfColors.black,
  //                                 fontWeight: pw.FontWeight.normal,
  //                               ),
  //                               maxLines: 1,
  //                             ),
  //                             pw.Text(
  //                               customerData.customerPhone,
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 color: PdfColors.black,
  //                                 fontWeight: pw.FontWeight.normal,
  //                               ),
  //                             ),
  //                             pw.Text(
  //                               customerData.email,
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 color: PdfColors.black,
  //                                 fontWeight: pw.FontWeight.normal,
  //                               ),
  //                             ),
  //                             if(customerData.trnNumber.isNotEmpty)
  //
  //                               pw.Text(
  //                                 "TRN    : ${customerData.trnNumber}",
  //                                 style: pw.TextStyle(
  //                                   fontSize: 8,
  //                                   color: PdfColors.black,
  //                                   fontWeight: pw.FontWeight.normal,
  //                                 ),
  //                               ),
  //                           ],
  //                         ),
  //                       ),
  //                       pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                         children: [
  //                           pw.Text(
  //                             "Building Name  : ${customerData.buildingName}",
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             "Building Number: ${customerData.buildingNumber}",
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             "Floor Number    : ${customerData.floor}",
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             "Room Number   : ${customerData.roomNumber}",
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //
  //                   pw.SizedBox(height: 10),
  //
  //                   // Items Table
  //                   pw.Container(
  //                     padding: const pw.EdgeInsets.all(1),
  //                     decoration: pw.BoxDecoration(
  //                       borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
  //                       border: pw.Border.all(color: PdfColors.grey300),
  //                     ),
  //                     child: pw.Column(
  //                       children: [
  //                         _buildItemsTable(customerData, totalAmount,agreementType),
  //                         pw.SizedBox(height: 10),
  //                       ],
  //                     ),
  //                   ),
  //
  //                   pw.SizedBox(height: 10),
  //
  //                   // Agreement Text
  //                   pw.RichText(
  //                     text: pw.TextSpan(
  //                       children: [
  //                         pw.TextSpan(
  //                           text: "This is agreed between both parties mentioned here under on the ",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.TextSpan(
  //                           text: "Date of ${DateTime.now().toString()}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                         pw.TextSpan(
  //                           text:
  //                           " Riviere Mineral Water desalination & filling factory shall be called first party and ",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.TextSpan(
  //                             text:
  //                             customerData.customerName,
  //                             style:pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
  //                             )
  //                         ),
  //                         pw.TextSpan(
  //                           text:
  //                           " Shall be called as second party.",
  //                           style:pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //
  //                   pw.SizedBox(height: 15),
  //
  //                   // Customer Signed Verification
  //                   pw.Container(
  //                     width: double.infinity,
  //                     padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
  //                     decoration: pw.BoxDecoration(
  //                       borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
  //                       border: pw.Border.all(color: PdfColors.grey300),
  //                     ),
  //                     child: pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         pw.Text(
  //                           "Customer signed and verified details through OTP",
  //                           style: pw.TextStyle(
  //                             fontSize: 9,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //
  //                   pw.Spacer(),
  //
  //                   // Footer
  //                   pw.Row(
  //                     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                         children: [
  //                           pw.Text(
  //                             "Area Salesman Mob No : $userPhone",
  //                             style: pw.TextStyle(
  //                               fontSize: 7,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                       pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.end,
  //                         children: [
  //                           pw.Text(
  //                             "Service Day : ${customerData.serviceDay}",
  //                             style: pw.TextStyle(
  //                               fontSize: 7,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           );
  //         },
  //       ),
  //     );
  //     pdf.addPage(
  //       pw.Page(
  //         pageFormat: PdfPageFormat.a4,
  //         build: (pw.Context context) {
  //           return pw.Container(
  //             width: double.infinity,
  //             padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
  //             decoration: pw.BoxDecoration(
  //               image: pw.DecorationImage(
  //                 image: pw.MemoryImage(backImage),
  //                 fit: pw.BoxFit.cover,
  //               ),
  //             ),
  //             child: pw.Container(),
  //           );
  //         },
  //       ),
  //     );
  //     var random = Random();
  //     int randomNumber = random.nextInt(99);
  //     final pdfBytes = await pdf.save();
  //     await Printing.sharePdf(bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
  //     SalesExecutiveProvider salesexeProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
  //     serviceProvider.isLoadingPdf(false);
  //     salesexeProvider.agreementLoader(false);
  //   }catch(e){
  //     SalesExecutiveProvider salesexeProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
  //     salesexeProvider.agreementLoader(false);
  //     serviceProvider.isLoadingPdf(false);
  //   }
  // }

  static Future<void> shareServiceAgreementPdf({
    required ServiceAgreementProviderForSE serviceProvider,
    required ServiceAgreementModelForSE customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
    required String agreementID,
    required BuildContext context,
  }) async {
    // Create a PDF document
    try{

      final ByteData backImageBytes = await rootBundle.load('assets/invoice_backside.png');
      final Uint8List backImage = backImageBytes.buffer.asUint8List();
      final pdf = pw.Document();
      final logoImage = await _loadLogoImage();
      // Add a page to the PDF
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.AspectRatio(
              aspectRatio: 1 / 1.41,
              child: pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                  boxShadow: [
                    pw.BoxShadow(
                      color: PdfColors.grey300,
                      blurRadius: 6,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: pw.Column(
                  children: [
                    // Header with Logo and Details
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            logoImage != null
                                ? pw.Image(logoImage, width: 50)
                                : pw.Container(),
                            pw.SizedBox(height: 2),
                            pw.Text(
                              "Mineral-Water",
                              style: pw.TextStyle(
                                fontSize: 12,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                              style: pw.TextStyle(
                                fontSize: 7,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "Toll Free 800 50005",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "email: info@rivierawater.com",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.end,
                          children: [
                            pw.Text(
                              "$agreementType Agreement",
                              style: pw.TextStyle(
                                fontSize: 13,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.Text(
                              agreementID,
                              style: pw.TextStyle(
                                fontSize: 11,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "${customerData.region}-${customerData.route}",
                              style: pw.TextStyle(
                                fontSize: 11,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              customerData.landMark,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    pw.SizedBox(height: 5),
                    pw.Divider(color: PdfColors.grey300),
                    pw.SizedBox(height: 5),

                    // Customer Information
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                customerData.customerName,
                                style: pw.TextStyle(
                                  fontSize: 10,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                              ),
                              pw.Text(
                                customerData.customerId,
                                style: pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.normal,
                                ),
                                maxLines: 1,
                              ),
                              pw.Text(
                                customerData.customerPhone,
                                style: pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.normal,
                                ),
                              ),
                              pw.Text(
                                customerData.email,
                                style: pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.normal,
                                ),
                              ),
                              if(customerData.trnNumber.isNotEmpty)

                                pw.Text(
                                  "TRN    : ${customerData.trnNumber}",
                                  style: pw.TextStyle(
                                    fontSize: 8,
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.normal,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "Building Name  : ${customerData.buildingName}",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "Building Number: ${customerData.buildingNumber}",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "Floor Number    : ${customerData.floor}",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "Room Number   : ${customerData.roomNumber}",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    pw.SizedBox(height: 10),

                    // Items Table
                    pw.Container(
                      padding: const pw.EdgeInsets.all(1),
                      decoration: pw.BoxDecoration(
                        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Column(
                        children: [
                          _buildItemsTable(customerData, totalAmount,agreementType),
                          pw.SizedBox(height: 10),
                        ],
                      ),
                    ),

                    pw.SizedBox(height: 10),

                    // Agreement Text
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text: "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.TextSpan(
                            text: "Date of ${DateTime.now().toString()}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.TextSpan(
                            text:
                            " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.TextSpan(
                              text:
                              customerData.customerName,
                              style:pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              )
                          ),
                          pw.TextSpan(
                            text:
                            " Shall be called as second party.",
                            style:pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),

                    pw.SizedBox(height: 15),

                    // Customer Signed Verification
                    pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Customer signed and verified details through OTP",
                            style: pw.TextStyle(
                              fontSize: 9,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    pw.Spacer(),

                    // Footer
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "Area Salesman Mob No : $userPhone",
                              style: pw.TextStyle(
                                fontSize: 7,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.end,
                          children: [
                            pw.Text(
                              "Service Day : ${customerData.serviceDay.join(', ')}",
                              style: pw.TextStyle(
                                fontSize: 7,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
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
          },
        ),
      );
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              decoration: pw.BoxDecoration(
                image: pw.DecorationImage(
                  image: pw.MemoryImage(backImage),
                  fit: pw.BoxFit.cover,
                ),
              ),
              child: pw.Container(),
            );
          },
        ),
      );
      var random = Random();
      int randomNumber = random.nextInt(99);
      final pdfBytes = await pdf.save();
      await Printing.sharePdf(bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
      SalesExecutiveProvider salesexeProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
      serviceProvider.isLoadingPdf(false);
      salesexeProvider.agreementLoader(false);
    }catch(e){
      SalesExecutiveProvider salesexeProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
      salesexeProvider.agreementLoader(false);
      serviceProvider.isLoadingPdf(false);
    }
  }

  // Helper method to build the items table
  // static pw.Widget _buildItemsTable(ServiceAgreementModelForSE agreementData, double totalAmount,String agreementType) {
  //
  //   List<List<String>> tableData = [];
  //   // Add table headers
  //   tableData.add(["ITEM", "SERIAL NUMBER", "SALE TYPE", "QTY"]);
  //   if (agreementData.fiveGallonBottle.deposit != 0) {
  //     tableData.add([
  //       'Five Gallon',
  //       '--',
  //       'Deposit',
  //       agreementData.fiveGallonBottle.deposit.toString(),
  //     ]);
  //   }
  //   if (agreementData.fiveGallonBottle.facility != 0) {
  //     tableData.add([
  //       'Five Gallon',
  //       '--',
  //       'Facility',
  //       agreementData.fiveGallonBottle.facility.toString(),
  //     ]);
  //   }
  //
  //   for (var item in agreementData.products.values) {
  //     if (item.productCategory == "Accessories") {
  //       tableData.add([
  //         item.productName,
  //         // item.plans,
  //         "--",
  //         // "Sale",
  //         item.plans,
  //         item.quantity.toString(),
  //       ]);
  //     }
  //   }
  //
  //   return pw.Table.fromTextArray(
  //     border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
  //     headerDecoration: const pw.BoxDecoration(
  //       color: PdfColors.white,
  //     ),
  //     headerHeight: 20,
  //     cellHeight: 18,
  //     cellAlignments: {
  //       0: pw.Alignment.centerLeft,
  //       1: pw.Alignment.center,
  //       2: pw.Alignment.center,
  //       3: pw.Alignment.center,
  //     },
  //     headerStyle: pw.TextStyle(
  //       color: PdfColors.black,
  //       fontSize: 8,
  //       fontWeight: pw.FontWeight.bold,
  //     ),
  //     cellStyle: const pw.TextStyle(
  //       color: PdfColors.black,
  //       fontSize: 7,
  //     ),
  //     data: tableData,
  //   );
  // }

  static pw.Widget _buildItemsTable(
      ServiceAgreementModelForSE agreementData,
      double totalAmount,
      String agreementType,
      ) {
    final List<List<String>> tableData = [];

    if (agreementData.fiveGallonBottle.deposit != 0) {
      tableData.add([
        'Five Gallon',
        'Deposit',
        agreementType != "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        agreementData.fiveGallonBottle.deposit.toString(),
        agreementType != "Lost"
            ? (agreementData.fiveGallonBottle.deposit *
            agreementData.fiveGallonBottle.depositPrice)
            .toStringAsFixed(2)
            : '0.00',
      ]);
    }

    if (agreementData.fiveGallonBottle.facility != 0) {
      double facilityAmount = 0.0;
      int actualQuantity = agreementData.fiveGallonBottle.facility;

      if (agreementType == "Lost") {
        if (agreementData.fiveGallonBottle.lostFiveGallon ==
            agreementData.fiveGallonBottle.facility) {
          facilityAmount = 0.0;
          actualQuantity = 0;
        } else {
          int remainingBottles = agreementData.fiveGallonBottle.facility -
              agreementData.fiveGallonBottle.lostFiveGallon;
          facilityAmount = remainingBottles *
              agreementData.fiveGallonBottle.depositPrice;
          actualQuantity = remainingBottles;
        }
      }

      tableData.add([
        'Five Gallon',
        'Facility',
        agreementType == "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        agreementData.fiveGallonBottle.facility.toString(),
        agreementType == "Lost"
            ? facilityAmount.toStringAsFixed(2)
            : '0.00',
      ]);
    }



    // if (agreementData.focBottles != 0) {
    //   tableData.add([
    //     'Foc bottle',
    //     'Facility',
    //     '0',
    //     agreementData.focBottles.toString(),
    //     '0.00',
    //   ]);
    // }

    for (var item in agreementData.products.values) {
      if (item.productCategory == "Accessories") {
        tableData.add([
          item.productName,
          item.plans,
          item.customerPrice,
          item.quantity.toString(),
          item.amount.toString(),
        ]);
      }
    }

    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        left: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        right: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.5),
      ),
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            _headerCell('ITEM'),
            _headerCell('SALE TYPE'),
            _headerCell('RATE'),
            _headerCell('QUANTITY'),
            _headerCell('AMOUNT'),
          ],
        ),

        ...tableData.map(
              (row) => pw.TableRow(
            children: [
              _bodyCell(row[0], align: pw.Alignment.centerLeft),
              _bodyCell(row[1], align: pw.Alignment.centerLeft),
              _bodyCell(row[2], align: pw.Alignment.centerLeft),
              _bodyCell(row[3], align: pw.Alignment.centerLeft),
              _bodyCell(row[4], align: pw.Alignment.centerLeft),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _headerCell(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  static pw.Widget _bodyCell(
      String text, {
        pw.Alignment align = pw.Alignment.center,
      }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Align(
        alignment: align,
        child: pw.Text(
          text,
          style: const pw.TextStyle(fontSize: 7),
        ),
      ),
    );
  }


  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/Logo.png');
      final Uint8List bytes = data.buffer.asUint8List();
      return pw.MemoryImage(bytes);
    } catch (e) {
      print('Error loading logo image: $e');
      return null;
    }
  }




  static Future<void> downloadInvoice({
    required BuildContext context,
    required CustomerDetailsModel customerData,
    required String billId,
    required double totalAmount,
    required SummaryDetailsModel summaryData,
    required String agreementType,
  }) async {
    // Create a PDF document
    final pdf = pw.Document();
    final logoImage = await _loadLogoImage();
    // Add a page to the PDF
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              decoration: const pw.BoxDecoration(
                color: PdfColors.white,
                boxShadow: [
                  pw.BoxShadow(
                    color: PdfColors.grey300,
                    offset: PdfPoint(0, 0),
                    blurRadius: 6,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: pw.Column(
                children: [
                  // Header with Invoice and Logo
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Invoice",
                            style: pw.TextStyle(
                              fontSize: 14,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 3),
                          pw.Text(
                            "TRN: $billId",
                            style: pw.TextStyle(
                              fontSize: 11,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          logoImage != null
                              ? pw.Image(logoImage, width: 80)
                              : pw.Container(),
                          pw.SizedBox(height: 2),
                          pw.Text(
                            "Mineral-Water",
                            style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "Desalination & Filling Factory ",
                            style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "Toll Free 800 50005",
                            style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "E-mail: info@rivierewater.com",
                            style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                          )
                        ],
                      ),
                    ],
                  ),

                  pw.SizedBox(height: 3),
                  pw.Divider(color: PdfColors.grey300),
                  pw.SizedBox(height: 5),

                  // Customer Information
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    children: [
                      pw.Expanded(
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              customerData.customerName,
                              style: pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.Text(
                              "${customerData.region},${customerData.route},${customerData.buildingName},${customerData.buildingNumber},",
                              style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                              maxLines: 1,
                            ),
                            pw.Text(
                              customerData.customerPhone,
                              style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                            ),
                            pw.Text(
                              customerData.email,
                              style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                            ),
                            pw.SizedBox(height: 5),
                            pw.Text(
                              'Invoice No          : $billId',
                              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                            ),
                            pw.Text(
                              // 'Payment Mode  : ${salesmanPro.selectedSalePaymentType}',
                              'Payment Mode  : ${summaryData.paymentsTypes.join(", ")}',
                              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                            ),
                            pw.Text(
                              'Date & Time       : ${outputDateTimeInvoiceFormat.format(summaryData.addedDate)}',
                              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  pw.SizedBox(height: 10),

                  // Items Table
                  pw.Container(
                    padding: const pw.EdgeInsets.all(1),
                    decoration: pw.BoxDecoration(
                      borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      children: [
                        invoiceItemsTable(summaryData,customerData,agreementType),
                        pw.SizedBox(height: 10),
                        pw.Padding(
                          padding: const pw.EdgeInsets.only(right: 8),
                          child: pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.end,
                            children: [
                              pw.RichText(
                                text: pw.TextSpan(
                                  children: [
                                    pw.TextSpan(
                                      text: "Total Amount",
                                      style: pw.TextStyle(
                                        fontSize: 9,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                    pw.TextSpan(
                                      text: ":     ",
                                      style: pw.TextStyle(
                                        fontSize: 9,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                    pw.TextSpan(
                                      text: "AED $totalAmount",
                                      style: pw.TextStyle(
                                        fontSize: 9,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 5),
                      ],
                    ),
                  ),

                  pw.Spacer(),

                  // Thank you message
                  pw.Center(
                    child: pw.Text(
                      "Thank you",
                      style: pw.TextStyle(
                        fontSize: 7,
                        color: PdfColors.black,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    // Generate random number for the filename
    var random = Random();
    int randomNumber = random.nextInt(99);

    // Get the PDF as bytes
    final pdfBytes = await pdf.save();

    // Share the PDF using Printing package
    await Printing.sharePdf(bytes: pdfBytes, filename: 'invoice$randomNumber.pdf');
    SalesExecutiveProvider salesexeProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
    salesexeProvider.invoiceLoader(false);
  }

  static pw.Widget invoiceItemsTable(SummaryDetailsModel summaryData,CustomerDetailsModel customerData,String agreementType) {
    List<List<String>> tableData = [];
    // Add table headers
    tableData.add(["ITEM", "SALE TYPE", "PRICE", "QTY", "TOTAL"]);
    // Add sales items
    if (summaryData.dsrBottles > 0&&(agreementType=="NEW"||agreementType=="EXTRA")) {
      tableData.add([
        'Water',
        'Sale',
        customerData.customerPrice.toStringAsFixed(2),
        summaryData.dsrBottles.toString(),
        (customerData.customerPrice *summaryData.dsrBottles).toStringAsFixed(2)
      ]);
    }
    // Add five gallon deposit items
    if (summaryData.fiveGallonBottle.deposit != 0) {
      tableData.add([
        'Five Gallon ',
        'Deposit',
        (customerData.fiveGallonBottle.depositPrice).toStringAsFixed(2),
        customerData.fiveGallonBottle.deposit.toString(),
        (customerData.fiveGallonBottle.depositPrice*customerData.fiveGallonBottle.deposit).toStringAsFixed(2)
      ]);
    }
    // Add facility items
    if (summaryData.fiveGallonBottle.facility != 0) {
      tableData.add([
        'Five Gallon',
        'Facility',
        agreementType=="LOST"?customerData.fiveGallonBottle.depositPrice.toString():'0',
        customerData.fiveGallonBottle.facility.toString(),
        agreementType=="LOST"?(customerData.fiveGallonBottle.depositPrice*customerData.fiveGallonBottle.facility).toString():'0'
      ]);
    }
    // Add products items
    for (var item in summaryData.products.values) {
      tableData.add([
        item.productName,
        item.productCategory=="Accessories"? item.plans:"Sale",
        item.customerPrice.toStringAsFixed(2),
        item.quantity.toString(),
        (item.customerPrice * item.quantity).toStringAsFixed(2)
      ]);
    }

    // Create the table
    return pw.Table.fromTextArray(
      border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
      headerDecoration: const pw.BoxDecoration(
        color: PdfColors.white,
      ),
      headerHeight: 20,
      cellHeight: 18,
      cellAlignments: {
        0: pw.Alignment.centerLeft,
        1: pw.Alignment.center,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
        4: pw.Alignment.center,
      },
      headerStyle: pw.TextStyle(
        color: PdfColors.black,
        fontSize: 8,
        fontWeight: pw.FontWeight.bold,
      ),
      cellStyle: const pw.TextStyle(
        color: PdfColors.black,
        fontSize: 7,
      ),
      data: tableData,
    );
  }


  static Future<void> downloadInvoiceForCompleteSale({
    required BuildContext context,
    required CustomerDetailsModel customerData,
    required String billId,
    required double totalAmount,
    required SummaryDetailsModel summaryData,
    required String agreementType,
  }) async {
    // Create a PDF document
    print("cnfeufnurcnunu : "+agreementType);
    final pdf = pw.Document();
    final logoImage = await _loadLogoImage();
    // Add a page to the PDF
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              decoration: const pw.BoxDecoration(
                color: PdfColors.white,
                boxShadow: [
                  pw.BoxShadow(
                    color: PdfColors.grey300,
                    offset: PdfPoint(0, 0),
                    blurRadius: 6,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: pw.Column(
                children: [
                  // Header with Invoice and Logo
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Invoice",
                            style: pw.TextStyle(
                              fontSize: 14,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 3),
                          pw.Text(
                            "TRN: $billId",
                            style: pw.TextStyle(
                              fontSize: 11,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          logoImage != null
                              ? pw.Image(logoImage, width: 80)
                              : pw.Container(),
                          pw.SizedBox(height: 2),
                          pw.Text(
                            "Mineral-Water",
                            style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "Desalination & Filling Factory ",
                            style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "Toll Free 800 50005",
                            style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "E-mail: info@rivierewater.com",
                            style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                          )
                        ],
                      ),
                    ],
                  ),

                  pw.SizedBox(height: 3),
                  pw.Divider(color: PdfColors.grey300),
                  pw.SizedBox(height: 5),

                  // Customer Information
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.start,
                    children: [
                      pw.Expanded(
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              customerData.customerName,
                              style: pw.TextStyle(
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.Text(
                              "${customerData.region},${customerData.route},${customerData.buildingName},${customerData.buildingNumber},",
                              style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                              maxLines: 1,
                            ),
                            pw.Text(
                              customerData.customerPhone,
                              style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                            ),
                            pw.Text(
                              customerData.email,
                              style: const pw.TextStyle(fontSize: 8, color: PdfColors.black),
                            ),
                            pw.SizedBox(height: 5),
                            pw.Text(
                              'Invoice No          : $billId',
                              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                            ),
                            pw.Text(
                              // 'Payment Mode  : ${salesmanPro.selectedSalePaymentType}',
                              'Payment Mode  : ${summaryData.paymentsTypes.join(", ")}',
                              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                            ),
                            pw.Text(
                              'Date & Time       : ${outputDateTimeInvoiceFormat.format(summaryData.addedDate)}',
                              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  pw.SizedBox(height: 10),

                  // Items Table
                  pw.Container(
                    padding: const pw.EdgeInsets.all(1),
                    decoration: pw.BoxDecoration(
                      borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      children: [
                        invoiceItemsTableCompleteSale(summaryData,customerData,agreementType),
                        pw.SizedBox(height: 10),
                        pw.Padding(
                          padding: const pw.EdgeInsets.only(right: 8),
                          child: pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.end,
                            children: [
                              pw.RichText(
                                text: pw.TextSpan(
                                  children: [
                                    pw.TextSpan(
                                      text: "Total Amount",
                                      style: pw.TextStyle(
                                        fontSize: 9,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                    pw.TextSpan(
                                      text: ":     ",
                                      style: pw.TextStyle(
                                        fontSize: 9,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                    pw.TextSpan(
                                      text: "AED $totalAmount",
                                      style: pw.TextStyle(
                                        fontSize: 9,
                                        color: PdfColors.black,
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 5),
                      ],
                    ),
                  ),

                  pw.Spacer(),

                  // Thank you message
                  pw.Center(
                    child: pw.Text(
                      "Thank you",
                      style: pw.TextStyle(
                        fontSize: 7,
                        color: PdfColors.black,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    // Generate random number for the filename
    var random = Random();
    int randomNumber = random.nextInt(99);

    // Get the PDF as bytes
    final pdfBytes = await pdf.save();

    // Share the PDF using Printing package
    await Printing.sharePdf(bytes: pdfBytes, filename: 'invoice$randomNumber.pdf');
    SalesExecutiveProvider salesexeProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
    salesexeProvider.invoiceLoader(false);
  }

  static pw.Widget invoiceItemsTableCompleteSale(SummaryDetailsModel summaryData,CustomerDetailsModel customerData,String agreementType) {
    List<List<String>> tableData = [];
    // Add table headers
    tableData.add(["ITEM", "SALE TYPE", "PRICE", "QTY", "TOTAL"]);
    // Add sales items
    if (summaryData.dsrBottles > 0) {
      tableData.add([
        'Water',
        'Sale',
        customerData.customerPrice.toStringAsFixed(2),
        summaryData.dsrBottles.toString(),
        (customerData.customerPrice *summaryData.dsrBottles).toStringAsFixed(2)
      ]);
    }
    // Add five gallon deposit items
    if (summaryData.fiveGallonBottle.deposit != 0) {
      tableData.add([
        'Five Gallon ',
        'Deposit',
        (customerData.fiveGallonBottle.depositPrice).toStringAsFixed(2),
        summaryData.fiveGallonBottle.deposit.toString(),
        (customerData.fiveGallonBottle.depositPrice*summaryData.fiveGallonBottle.deposit).toStringAsFixed(2)
      ]);
    }
    // Add facility items
    if (summaryData.fiveGallonBottle.facility != 0) {
      tableData.add([
        'Five Gallon',
        'Facility',
        agreementType=="Lost"?customerData.fiveGallonBottle.depositPrice.toString():'0',
        summaryData.fiveGallonBottle.facility.toString(),
        agreementType=="Lost"?(customerData.fiveGallonBottle.depositPrice*summaryData.fiveGallonBottle.facility).toString():'0'
      ]);
    }
    // Add products items
    for (var item in summaryData.products.values) {
      tableData.add([
        item.productName,
        item.productCategory=="Accessories"? item.plans:"Sale",
        item.customerPrice.toStringAsFixed(2),
        item.quantityController.toString(),
        (item.customerPrice * item.quantity).toStringAsFixed(2)
      ]);
    }

    // Create the table
    return pw.Table.fromTextArray(
      border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
      headerDecoration: const pw.BoxDecoration(
        color: PdfColors.white,
      ),
      headerHeight: 20,
      cellHeight: 18,
      cellAlignments: {
        0: pw.Alignment.centerLeft,
        1: pw.Alignment.center,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
        4: pw.Alignment.center,
      },
      headerStyle: pw.TextStyle(
        color: PdfColors.black,
        fontSize: 8,
        fontWeight: pw.FontWeight.bold,
      ),
      cellStyle: const pw.TextStyle(
        color: PdfColors.black,
        fontSize: 7,
      ),
      data: tableData,
    );
  }

}
