import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'dart:async' show unawaited;
import '../../../Constants/my_functions.dart';
import '../../Customer App/Models/myOrdersModel.dart';
import '../../Customer Care (Web)/modalClass/Ticket.dart';
import '../../Customer Care (Web)/modalClass/modals.dart';
import '../../Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../SalesManager/modalClass/coupenModel.dart';
import '../../SalesManager/modalClass/serviceAgreementModelForSalesManager.dart';
import '../controllers/salesManProvider.dart';
import '../controllers/serviceAgreementController.dart';
import '../models/salesDetailsModel.dart';
import '../models/serviceAgreement_model.dart';
import '../models/serviceRequestSalesman.dart';

import 'package:path_provider/path_provider.dart';
// class InvoicePdfExport {
//   // Method to generate and share PDF
//   static Future<void> generateAndSharePdf({
//     required BuildContext context,
//     required CustomerDetailsModel customerData,
//     required String billId,
//     required SalesManProvider salesmanPro,
//     required double totalAmount,
//   }) async {
//     // Create a PDF document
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
//               padding:
//                   const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
//               decoration: const pw.BoxDecoration(
//                 color: PdfColors.white,
//                 boxShadow: [
//                   pw.BoxShadow(
//                     color: PdfColors.grey300,
//                     offset: PdfPoint(0, 0),
//                     blurRadius: 6,
//                     spreadRadius: 0,
//                   ),
//                 ],
//               ),
//               child: pw.Column(
//                 children: [
//                   // Header with Invoice and Logo
//                   pw.Row(
//                     crossAxisAlignment: pw.CrossAxisAlignment.start,
//                     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                     children: [
//                       pw.Column(
//                         crossAxisAlignment: pw.CrossAxisAlignment.start,
//                         children: [
//                           pw.Text(
//                             "Tax Invoice",
//                             style: pw.TextStyle(
//                               fontSize: 14,
//                               color: PdfColors.black,
//                               fontWeight: pw.FontWeight.bold,
//                             ),
//                           ),
//                           pw.SizedBox(height: 3),
//                           pw.Text(
//                             "TRN: $billId",
//                             style: pw.TextStyle(
//                               fontSize: 11,
//                               color: PdfColors.black,
//                               fontWeight: pw.FontWeight.normal,
//                             ),
//                           ),
//                         ],
//                       ),
//                       pw.Column(
//                         crossAxisAlignment: pw.CrossAxisAlignment.end,
//                         children: [
//                           logoImage != null
//                               ? pw.Image(logoImage, width: 80)
//                               : pw.Container(),
//                           pw.SizedBox(height: 2),
//                           pw.Text(
//                             "Mineral-Water",
//                             style: const pw.TextStyle(
//                                 fontSize: 8, color: PdfColors.black),
//                           ),
//                           pw.Text(
//                             "Desalination & Filling Factory ",
//                             style: const pw.TextStyle(
//                                 fontSize: 8, color: PdfColors.black),
//                           ),
//                           pw.Text(
//                             "Toll Free 800 50005",
//                             style: const pw.TextStyle(
//                                 fontSize: 8, color: PdfColors.black),
//                           ),
//                           pw.Text(
//                             "E-mail: info@rivierewater.com",
//                             style: const pw.TextStyle(
//                                 fontSize: 8, color: PdfColors.black),
//                           )
//                         ],
//                       ),
//                     ],
//                   ),
//
//                   pw.SizedBox(height: 3),
//                   pw.Divider(color: PdfColors.grey300),
//                   pw.SizedBox(height: 5),
//
//                   // Customer Information
//                   pw.Row(
//                     crossAxisAlignment: pw.CrossAxisAlignment.start,
//                     mainAxisAlignment: pw.MainAxisAlignment.start,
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
//                               "${customerData.region},${customerData.route},${customerData.buildingName},${customerData.buildingNumber},${customerData.floor},${customerData.roomNumber},",
//                               style: const pw.TextStyle(
//                                   fontSize: 8, color: PdfColors.black),
//                               maxLines: 1,
//                             ),
//                             pw.Text(
//                               customerData.customerPhone,
//                               style: const pw.TextStyle(
//                                   fontSize: 8, color: PdfColors.black),
//                             ),
//                             pw.Text(
//                               customerData.email,
//                               style: const pw.TextStyle(
//                                   fontSize: 8, color: PdfColors.black),
//                             ),
//                             pw.SizedBox(height: 5),
//                             pw.Text(
//                               'Invoice No          : $billId',
//                               style: pw.TextStyle(
//                                   fontSize: 10.2,
//                                   fontWeight: pw.FontWeight.normal),
//                             ),
//                             pw.Text(
//                               'Payment Mode  : ${salesmanPro.selectedPaymentTypes.join(", ")}',
//                               style: pw.TextStyle(
//                                   fontSize: 10.2,
//                                   fontWeight: pw.FontWeight.normal),
//                             ),
//                             pw.Text(
//                               'Date & Time       : ${outputDateTimeInvoiceFormat.format(DateTime.now())}',
//                               style: pw.TextStyle(
//                                   fontSize: 10.2,
//                                   fontWeight: pw.FontWeight.normal),
//                             ),
//                           ],
//                         ),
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
//                       borderRadius:
//                           const pw.BorderRadius.all(pw.Radius.circular(5)),
//                       border: pw.Border.all(color: PdfColors.grey300),
//                     ),
//                     child: pw.Column(
//                       children: [
//                         _buildItemsTable(salesmanPro, customerData),
//                         pw.SizedBox(height: 10),
//                         pw.Padding(
//                           padding: const pw.EdgeInsets.only(right: 8),
//                           child: pw.Row(
//                             mainAxisAlignment: pw.MainAxisAlignment.end,
//                             children: [
//                               pw.RichText(
//                                 text: pw.TextSpan(
//                                   children: [
//                                     pw.TextSpan(
//                                       text: "Total Amount",
//                                       style: pw.TextStyle(
//                                         fontSize: 9,
//                                         color: PdfColors.black,
//                                         fontWeight: pw.FontWeight.bold,
//                                       ),
//                                     ),
//                                     pw.TextSpan(
//                                       text: ":     ",
//                                       style: pw.TextStyle(
//                                         fontSize: 9,
//                                         color: PdfColors.black,
//                                         fontWeight: pw.FontWeight.bold,
//                                       ),
//                                     ),
//                                     pw.TextSpan(
//                                       text: "AED $totalAmount",
//                                       style: pw.TextStyle(
//                                         fontSize: 9,
//                                         color: PdfColors.black,
//                                         fontWeight: pw.FontWeight.bold,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                         pw.SizedBox(height: 5),
//                       ],
//                     ),
//                   ),
//
//                   pw.Spacer(),
//
//                   // Thank you message
//                   pw.Center(
//                     child: pw.Text(
//                       "Thank you",
//                       style: pw.TextStyle(
//                         fontSize: 7,
//                         color: PdfColors.black,
//                         fontWeight: pw.FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//
//     // Generate random number for the filename
//     final randomNumber = Random().nextInt(99);
//     final pdfBytes = await pdf.save();
//     ServiceAgreementProviderForSE serviceProvider =
//         Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
//     serviceProvider.isLoadingPdf(false);
//     unawaited(Printing.sharePdf(
//       bytes: pdfBytes,
//       filename: 'invoice$randomNumber.pdf',
//     ));
//   }
//
//   // Helper method to build the items table
//   static pw.Widget _buildItemsTable(
//       SalesManProvider salesmanPro, CustomerDetailsModel customerData) {
//     List<List<String>> tableData = [];
//
//     // Add table headers
//     tableData.add(["ITEM", "SALE TYPE", "PRICE", "QTY", "TOTAL"]);
//     // Add sales items
//     if (salesmanPro.dsrSaleCount > 0) {
//       tableData.add([
//         'Water',
//         'Sale',
//         customerData.customerPrice.toStringAsFixed(2),
//         salesmanPro.dsrSaleCount.toString(),
//         (customerData.customerPrice * salesmanPro.dsrSaleCount)
//             .toStringAsFixed(2)
//       ]);
//     }
//     if (salesmanPro.soldFocBottles > 0) {
//       tableData.add([
//         'FOC Water',
//         'Facility',
//         '0.0',
//         salesmanPro.soldFocBottles.toString(),
//         '0.0',
//       ]);
//     }
//
//     // Add five gallon deposit items
//     // if (salesmanPro.extraFiveGallonDepositQty != 0) {
//     //   tableData.add([
//     //     'Five Gallon',
//     //     'Deposit',
//     //     (salesmanPro.extraFiveGallonTotalPrice / salesmanPro.extraFiveGallonDepositQty).toStringAsFixed(2),
//     //     salesmanPro.extraFiveGallonDepositQty.toString(),
//     //     salesmanPro.extraFiveGallonTotalPrice.toStringAsFixed(2)
//     //   ]);
//     // }
//     // // Add facility items
//     // if (salesmanPro.extraFiveGallonFacilityQty != 0) {
//     //   tableData.add([
//     //     'Five Gallon',
//     //     'Facility',
//     //     '0',
//     //     salesmanPro.extraFiveGallonFacilityQty.toString(),
//     //     '0'
//     //   ]);
//     // }
//     // Add products items
//     for (var item in salesmanPro.getSelectedProductsItems()) {
//       tableData.add([
//         item.productName,
//         // item.plans,
//         "Sale",
//         item.price.toStringAsFixed(2),
//         item.salesCount.toString(),
//         (item.price * item.salesCount).toStringAsFixed(2)
//       ]);
//     }
//     for (var item in salesmanPro.getSelectedExtraAgreementItems()) {
//       if (item.plans == "Sale") {
//         tableData.add([
//           item.productName,
//           item.plans,
//           item.plans == "Sale" ? item.price.toStringAsFixed(2) : '0',
//           item.salesCount.toString(),
//           item.plans == "Sale"
//               ? (item.price * item.salesCount).toStringAsFixed(2)
//               : '0'
//         ]);
//       }
//     }
//     // if (salesmanPro.fiveGallonReturnDeposit != 0) {
//     //   tableData.add([
//     //     'Five Gallon',
//     //     'Deposit',
//     //     customerData.fiveGallonBottle.depositPrice.toStringAsFixed(2),
//     //     salesmanPro.fiveGallonReturnDeposit.toString(),
//     //     (salesmanPro.fiveGallonReturnDeposit * customerData.fiveGallonBottle.depositPrice).toStringAsFixed(2)
//     //   ]);
//     // }
//     // if (salesmanPro.fiveGallonReturnFacility != 0) {
//     //   tableData.add([
//     //     'Five Gallon',
//     //     'Facility',
//     //     '0',
//     //     salesmanPro.fiveGallonReturnFacility.toString(),
//     //     '0'
//     //   ]);
//     // }
//
//     for (var item
//         in salesmanPro.couponsDataList.where((item) => item.isSelected)) {
//       tableData.add([
//         item.couponName,
//         // item.plans,
//         "Sale",
//         item.couponPrice.toStringAsFixed(2),
//         '1',
//         item.couponPrice.toStringAsFixed(2),
//       ]);
//     }
//
//     // Create the table
//     return pw.Table.fromTextArray(
//       border: const pw.TableBorder(
//           horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
//       headerDecoration: const pw.BoxDecoration(
//         color: PdfColors.white,
//       ),
//       headerHeight: 20,
//       cellHeight: 18,
//       cellAlignments: {
//         0: pw.Alignment.centerLeft,
//         1: pw.Alignment.center,
//         2: pw.Alignment.center,
//         3: pw.Alignment.center,
//         4: pw.Alignment.center,
//       },
//       headerStyle: pw.TextStyle(
//         color: PdfColors.black,
//         fontSize: 8,
//         fontWeight: pw.FontWeight.bold,
//       ),
//       cellStyle: const pw.TextStyle(
//         color: PdfColors.black,
//         fontSize: 7,
//       ),
//       data: tableData,
//     );
//   }
//
//   // Helper method to load the logo image
//   static Future<pw.ImageProvider?> _loadLogoImage() async {
//     try {
//       final ByteData data = await rootBundle.load('assets/images/agitha.png');
//       final Uint8List bytes = data.buffer.asUint8List();
//       return pw.MemoryImage(bytes);
//     } catch (e) {
//       print('Error loading logo image: $e');
//       return null;
//     }
//   }
// }
import 'dart:io';

///"For web PDF import: On mobile builds, there can sometimes be issues caused by the HTML import.
/// If you face such issues, comment out the HTML import and try building again — do not remove it permanently."

import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
// import 'dart:html' as html;
import 'package:flutter/foundation.dart' show kIsWeb;

class InvoicePdfNewExport {
  static Future<void> generateInvoicePdf({
    required CustomerDetailsModel customerData,
    required String billId,
    required List<SummaryDetailsModel> summaryData,
  }) async {
    final pdf = pw.Document();
    final boldFont = await PdfGoogleFonts.interBold();
    final regularFont = await PdfGoogleFonts.interRegular();
    final logoImage = await _loadLogoImage();

    final tableItems = _processSummaryData(summaryData, customerData);

    pdf.addPage(
      pw.MultiPage(
        pageTheme: await _buildPageTheme(),
        header: (context) {
          if (context.pageNumber == 1) {
            return _buildHeader(logoImage, boldFont);
          }
          return pw.Container();
        },
        footer: (context) => pw.Container(),
        build: (context) => [
          pw.SizedBox(height: 8),
          pw.Divider(color: PdfColors.grey400, thickness: 0.5),
          pw.SizedBox(height: 10),
          _buildBillToAndInvoiceInfo(
              customerData, billId, regularFont, boldFont),
          pw.SizedBox(height: 16),
          pw.Container(
            padding: const pw.EdgeInsets.all(1),
            decoration: pw.BoxDecoration(
              borderRadius: const pw.BorderRadius.only(
                  topLeft: pw.Radius.circular(5),
                  topRight: pw.Radius.circular(5)),
              border: pw.Border.all(color: PdfColors.grey300),
            ),
            child: pw.Partition(
              child: _buildInvoicePdfTable(tableItems, regularFont, boldFont),
            ),
          ),
          pw.Container(
            height: 30,
            padding: const pw.EdgeInsets.only(right: 8),
            decoration: pw.BoxDecoration(
              borderRadius: const pw.BorderRadius.only(
                  bottomRight: pw.Radius.circular(5),
                  bottomLeft: pw.Radius.circular(5)),
              border: pw.Border.all(color: PdfColors.grey300),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.end,
              children: [
                pw.RichText(
                  text: pw.TextSpan(
                    children: [
                      pw.TextSpan(
                        text: "Total Amount: ",
                        style: pw.TextStyle(
                            font: boldFont,
                            fontSize: 9,
                            fontWeight: pw.FontWeight.bold),
                      ),
                      pw.TextSpan(
                        text:
                            "${tableItems.fold(0.0, (sum, r) => sum + double.parse(r.net)).toStringAsFixed(2)} AED",
                        style: pw.TextStyle(
                            font: boldFont,
                            fontSize: 9,
                            fontWeight: pw.FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 40),
          pw.Center(
            child: pw.Text(
              "Thank you",
              style: pw.TextStyle(font: boldFont, fontSize: 12),
            ),
          ),
        ],
      ),
    );

    final Uint8List pdfBytes = await pdf.save();

    if (kIsWeb) {
      _downloadOnWeb(pdfBytes, billId);
    } else {
      await _saveOnMobile(pdfBytes, billId);
    }
  }

  // === PAGE THEME ===
  static Future<pw.PageTheme> _buildPageTheme() async {
    return pw.PageTheme(
      margin: const pw.EdgeInsets.symmetric(horizontal: 30, vertical: 40),
      theme: pw.ThemeData.withFont(
        base: await PdfGoogleFonts.interRegular(),
        bold: await PdfGoogleFonts.interBold(),
      ),
    );
  }

  // === HEADER (ONLY ON PAGE 1) ===
  static pw.Widget _buildHeader(pw.ImageProvider? logoImage, pw.Font boldFont) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Expanded(
          child: pw.Text(
            "Tax Invoice",
            style: pw.TextStyle(
                font: boldFont, fontSize: 18, color: PdfColors.black),
          ),
        ),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            if (logoImage != null) pw.Image(logoImage, width: 70, height: 70),
            pw.SizedBox(height: 4),
            pw.Text("Mineral-Water",
                style: pw.TextStyle(font: boldFont, fontSize: 10)),
            pw.Text("Desalination & Filling Factory",
                style: pw.TextStyle(fontSize: 10)),
            pw.Text("Toll Free 800 50005", style: pw.TextStyle(fontSize: 10)),
            pw.Text("E-mail: info@rivierewater.com",
                style: pw.TextStyle(fontSize: 10)),
            pw.Text("TRN: 100264623800003", style: pw.TextStyle(fontSize: 10)),
          ],
        ),
      ],
    );
  }

  // === BILL TO + INVOICE INFO ===
  static pw.Widget _buildBillToAndInvoiceInfo(CustomerDetailsModel customerData,
      String billId, pw.Font font, pw.Font boldFont) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          flex: 4,
          child: pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text("Bill to:",
                    style: pw.TextStyle(font: boldFont, fontSize: 11)),
                pw.SizedBox(height: 4),
                pw.Text(customerData.customerName,
                    style: pw.TextStyle(font: font, fontSize: 11)),
                pw.Text(
                    "${customerData.buildingName}, ${customerData.buildingNumber}",
                    style: pw.TextStyle(font: font, fontSize: 11)),
                pw.Text("TEL: ${customerData.customerPhone}",
                    style: pw.TextStyle(font: font, fontSize: 11)),
                pw.Text("${customerData.region}, ${customerData.route}",
                    style: pw.TextStyle(font: font, fontSize: 11)),
                pw.Text("${customerData.location}, ${customerData.mainRoad}",
                    style: pw.TextStyle(font: font, fontSize: 11)),
                if (customerData.trnNumber.isNotEmpty)
                  pw.Text("TRN : ${customerData.trnNumber}",
                      style: pw.TextStyle(font: font, fontSize: 11)),
              ],
            ),
          ),
        ),
        pw.SizedBox(width: 10),
        pw.Expanded(
          flex: 2,
          child: pw.Column(
            children: [
              _buildInfoBox(
                titleLeft: "Date",
                titleRight: "Invoice Number",
                valueLeft: DateFormat('dd/MM/yyyy').format(DateTime.now()),
                valueRight: '${customerData.route}_$billId',
                font: font,
                boldFont: boldFont,
              ),
              pw.SizedBox(height: 8),
              _buildInfoBox(
                titleLeft: "P.O Number",
                titleRight: "Term",
                valueLeft: '${customerData.poNumber}',
                valueRight: 'Credit',
                font: font,
                boldFont: boldFont,
              ),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildInfoBox({
    required String titleLeft,
    required String titleRight,
    required String valueLeft,
    required String valueRight,
    required pw.Font font,
    required pw.Font boldFont,
  }) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Column(
        children: [
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey300,
              borderRadius: const pw.BorderRadius.only(
                topLeft: pw.Radius.circular(5),
                topRight: pw.Radius.circular(5),
              ),
            ),
            child: pw.Row(
              children: [
                pw.Expanded(
                    child: pw.Text(titleLeft,
                        style: pw.TextStyle(font: boldFont, fontSize: 10))),
                pw.Expanded(
                  child: pw.Text(titleRight,
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(font: boldFont, fontSize: 10)),
                ),
              ],
            ),
          ),
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: pw.Row(
              children: [
                pw.Expanded(
                    child: pw.Text(valueLeft,
                        style: pw.TextStyle(font: font, fontSize: 10))),
                pw.Expanded(
                  child: pw.Text(valueRight,
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(font: font, fontSize: 10)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // === SERIAL NUMBER + DATA PROCESSING ===
  static List<_PdfTableRow> _processSummaryData(
      List<SummaryDetailsModel> summaryData,
      CustomerDetailsModel customerData) {
    final List<_PdfTableRow> rows = [];
    final isTaxInclusive = customerData.customerTaxCategory == "INCLUDING";
    int documentSerial = 1;

    for (var data in summaryData) {
      if (data.agreementType == "RETURN" || data.agreementType == "LOST")
        continue;

      final dateStr = data.addedDate != null
          ? DateFormat("dd/MM/yyyy").format(data.addedDate!)
          : DateFormat("dd/MM/yyyy").format(DateTime.now());

      bool firstItemInDocument = true;

      if (data.filledfivegallonbottle != 0) {
        final rate = data.customerPrice;
        final qty = data.filledfivegallonbottle.toDouble();
        final unitExcl = isTaxInclusive ? rate / 1.05 : rate;
        final gross = qty * unitExcl;
        final vat = gross * 0.05;
        final net = gross + vat;

        rows.add(_PdfTableRow(
          firstItemInDocument ? "$documentSerial" : "",
          dateStr,
          "Water",
          qty.toStringAsFixed(0),
          rate.toStringAsFixed(2),
          gross.toStringAsFixed(2),
          "5%",
          vat.toStringAsFixed(2),
          net.toStringAsFixed(2),
        ));
        firstItemInDocument = false;
      }

      if (data.products != null && data.products.isNotEmpty) {
        data.products.forEach((_, val) {
          final productStatus = val is Map<String, dynamic>
              ? val['productStatus'] ?? val['PRODUCT_STATUS']
              : (val is ProductsModel ? val.productStatus : null);

          if (productStatus == "COUPON_PRODUCT") {
            print("SKIPPING COUPON_PRODUCT in _processSummaryData: $val");
            return; // skip this iteration
          }
          try {
            String name = '';
            double price = 0;
            int qty = 0;
            int focQty = 0;
            String plan = '';

            if (val is Map<String, dynamic>) {
              name = val['NAME']?.toString() ?? val['name']?.toString() ?? '';
              plan = val['PLAN']?.toString() ?? val['plans']?.toString() ?? '';
              price = (val['PRICE'] ?? val['price'] ?? 0).toDouble();
              qty = (val['QUANTITY'] ?? val['quantity'] ?? 1).toInt();
              focQty =
                  (val['FOC_QUANTITY'] ?? val['foc_quantity'] ?? 0).toInt();
            } else if (val is ProductsModel) {
              name = val.productName;
              price = val.price;
              qty = val.quantity;
              plan = val.plans;
              focQty = val.focCount ?? 0;
            } else {
              try {
                final map = val.toMap();
                name = map['NAME']?.toString() ?? map['name']?.toString() ?? '';
                price = (map['PRICE'] ?? map['price'] ?? 0).toDouble();
                qty = (map['QUANTITY'] ?? map['quantity'] ?? 1).toInt();
                focQty =
                    (map['FOC_QUANTITY'] ?? map['foc_quantity'] ?? 0).toInt();

                plan =
                    map['PLAN']?.toString() ?? map['plans']?.toString() ?? '';
              } catch (_) {
                name = '';
                price = 0;
                qty = 1;
                focQty = 0;

                plan = '';
              }
            }

            if (name.isEmpty) return;

            final isFacility =
                data.agreementType != "LOST" && plan == "Facility";
            final displayPrice = isFacility ? 0.0 : price;
            final gross = isFacility ? 0.0 : (qty * displayPrice);
            final isTaxable = !isFacility && data.agreementType != "LOST";
            final unitExcl = isTaxInclusive && isTaxable
                ? displayPrice / 1.05
                : displayPrice;
            final grossExcl = qty * unitExcl;
            final vatAmt = isTaxable ? grossExcl * 0.05 : 0.0;
            final net = grossExcl + vatAmt;

            rows.add(_PdfTableRow(
              firstItemInDocument ? "$documentSerial" : "",
              dateStr,
              name,
              qty.toString(),
              displayPrice.toStringAsFixed(2),
              grossExcl.toStringAsFixed(2),
              isTaxable ? "5%" : "0%",
              vatAmt.toStringAsFixed(2),
              net.toStringAsFixed(2),
            ));
            if (firstItemInDocument) firstItemInDocument = false;
            if (focQty > 0) {
              rows.add(_PdfTableRow(
                firstItemInDocument ? "$documentSerial" : "",
                dateStr,
                "$name (FOC)",
                focQty.toString(),
                "0.0",
                "0.0",
                isTaxable ? "5%" : "0%",
                "0.0",
                "0.0",
              ));
              if (firstItemInDocument) firstItemInDocument = false;
            }
          } catch (e) {
            debugPrint('Error processing product: $e');
          }
        });
      }
      if (data.focBottles != null && data.focBottles > 0) {
        rows.add(_PdfTableRow(
          firstItemInDocument ? "$documentSerial" : "",
          dateStr,
          "Water (FOC)",
          data.focBottles.toStringAsFixed(0),
          "0.0",
          "0.0",
          "5%",
          "0.0",
          "0.0",
        ));
        firstItemInDocument = false;
      }
      if (data.mFocBottles != null && data.mFocBottles > 0) {
        rows.add(_PdfTableRow(
          firstItemInDocument ? "$documentSerial" : "",
          dateStr,
          "Water (M-FOC)",
          data.mFocBottles.toStringAsFixed(0),
          "0.0",
          "0.0",
          "5%",
          "0.0",
          "0.0",
        ));
        firstItemInDocument = false;
      }
      if (data.couponDataList.isNotEmpty) {
        data.couponDataList.forEach((key, val) {
          try {
            String name = key.toString();
            double price = 0.0;
            int qty = 1;

            if (val is Map<String, dynamic>) {
              name = val['NAME']?.toString() ?? name;
              price = (val['PRICE'] ?? 0).toDouble();
              qty = (val['QUANTITY'] ?? 1).toInt();
            } else if (val is CouponModel) {
              name = val.name;
              price = (val.toJson()['PRICE'] ?? 0).toDouble();
              qty = (val.toJson()['QUANTITY'] ?? 1).toInt();
            }

            final grossExcl = qty * price;
            final vatAmt = grossExcl * 0.05;
            final net = grossExcl + vatAmt;

            rows.add(_PdfTableRow(
              firstItemInDocument ? "$documentSerial" : "",
              dateStr,
              name,
              qty.toString(),
              price.toStringAsFixed(2),
              grossExcl.toStringAsFixed(2),
              "5%",
              vatAmt.toStringAsFixed(2),
              net.toStringAsFixed(2),
            ));
            if (firstItemInDocument) firstItemInDocument = false;
          } catch (e) {
            debugPrint('Error processing coupon $key: $e');
          }
        });
      }

      documentSerial++;
    }

    return rows;
  }

  // === INVOICE TABLE (Inside Container with radius 30) ===
  static pw.Table _buildInvoicePdfTable(
      List<_PdfTableRow> items, pw.Font font, pw.Font boldFont) {
    final double totalGross =
        items.fold(0.0, (sum, r) => sum + double.parse(r.gross));
    final double totalQty =
        items.fold(0.0, (sum, r) => sum + double.parse(r.qty));
    final double totalVat = items.fold(0.0,
        (sum, r) => sum + (r.vatPercent == "5%" ? double.parse(r.vatAmt) : 0));
    final double totalNet = totalGross + totalVat;

    final List<pw.TableRow> tableRows = [];

    // Header
    tableRows.add(pw.TableRow(
      children: [
        _text("Sl No", boldFont, 9, bold: true),
        _text("D.O Date", boldFont, 9, bold: true, align: pw.TextAlign.center),
        _text("Description", boldFont, 9, bold: true),
        _text("Qty", boldFont, 9, bold: true, align: pw.TextAlign.center),
        _text("Unit Price", boldFont, 9,
            bold: true, align: pw.TextAlign.center),
        _text("Gross Amt.", boldFont, 9,
            bold: true, align: pw.TextAlign.center),
        _text("VAT", boldFont, 9, bold: true, align: pw.TextAlign.center),
        _text("VAT Amt.", boldFont, 9, bold: true, align: pw.TextAlign.center),
        _text("Net Amount", boldFont, 9,
            bold: true, align: pw.TextAlign.center),
      ]
          .map((cell) => pw.Padding(
              padding:
                  const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 2),
              child: cell))
          .toList(),
    ));

    // Items
    for (final item in items) {
      tableRows.add(pw.TableRow(
        children: [
          _text(item.slNo, font, 8, align: pw.TextAlign.center),
          _text(item.date, font, 8, align: pw.TextAlign.center),
          _text(item.description, font, 8),
          _text(item.qty, font, 8, align: pw.TextAlign.center),
          _text(item.unitPrice, font, 8, align: pw.TextAlign.center),
          _text(item.gross, font, 8, align: pw.TextAlign.center),
          _text(item.vatPercent, font, 8, align: pw.TextAlign.center),
          _text(item.vatAmt, font, 8, align: pw.TextAlign.center),
          _text(item.net, font, 8, align: pw.TextAlign.center),
        ]
            .map((cell) => pw.Padding(
                padding:
                    const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                child: cell))
            .toList(),
      ));
    }

    // Subtotal
    tableRows.add(pw.TableRow(
      children: [
        pw.Text(''),
        _text('Subtotal', boldFont, 9, bold: true, align: pw.TextAlign.center),
        pw.Text(''),
        _text(totalQty.toStringAsFixed(0), boldFont, 9,
            bold: true, align: pw.TextAlign.center),
        pw.Text(''),
        _text(totalGross.toStringAsFixed(2), boldFont, 9,
            bold: true, align: pw.TextAlign.center),
        pw.Text(''),
        _text(totalVat.toStringAsFixed(2), boldFont, 9,
            bold: true, align: pw.TextAlign.center),
        _text(totalNet.toStringAsFixed(2), boldFont, 9,
            bold: true, align: pw.TextAlign.center),
      ]
          .map((cell) => pw.Padding(
              padding:
                  const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 2),
              child: cell))
          .toList(),
    ));

    return pw.Table(
      border: pw.TableBorder(
        horizontalInside: const pw.BorderSide(color: PdfColors.grey300),
        bottom: const pw.BorderSide(color: PdfColors.grey300),
        left: pw.BorderSide.none,
        right: pw.BorderSide.none,
        top: pw.BorderSide.none,
        verticalInside: pw.BorderSide.none,
      ),
      columnWidths: {
        0: const pw.FixedColumnWidth(35),
        1: pw.FixedColumnWidth(60),
        2: pw.FixedColumnWidth(130),
        3: pw.FixedColumnWidth(40),
        4: pw.FixedColumnWidth(60),
        5: pw.FixedColumnWidth(65),
        6: pw.FixedColumnWidth(40),
        7: pw.FixedColumnWidth(55),
        8: pw.FixedColumnWidth(70),
      },
      children: tableRows,
    );
  }

  // === TEXT HELPER ===
  static pw.Widget _text(
    String text,
    pw.Font font,
    double fontSize, {
    bool bold = false,
    pw.TextAlign? align,
  }) {
    return pw.Text(
      text,
      style: pw.TextStyle(
        font: bold ? font : font,
        fontSize: fontSize,
        fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
        color: PdfColors.black,
      ),
      textAlign: align,
    );
  }

  // === LOGO ===
  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final data = await rootBundle.load('assets/images/agitha.png');
      return pw.MemoryImage(data.buffer.asUint8List());
    } catch (e) {
      print('Logo load error: $e');
      return null;
    }
  }

  // === WEB DOWNLOAD ===
  static void _downloadOnWeb(Uint8List bytes, String billId) {
    // final blob = html.Blob([bytes]);
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute('download', 'Invoice_$billId.pdf')
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  // === MOBILE SAVE ===
  static Future<void> _saveOnMobile(Uint8List bytes, String billId) async {
    final output = await getApplicationDocumentsDirectory();
    final file = File("${output.path}/Invoice_$billId.pdf");
    await file.writeAsBytes(bytes);
  }
}

// Dummy model to prevent compile errors (replace with real ones)
class _PdfTableRow {
  final String slNo,
      date,
      description,
      qty,
      unitPrice,
      gross,
      vatPercent,
      vatAmt,
      net;
  _PdfTableRow(this.slNo, this.date, this.description, this.qty, this.unitPrice,
      this.gross, this.vatPercent, this.vatAmt, this.net);
}

class InvoicePdfExport {
  // static Future<void> generateAndSharePdf({
  //   required BuildContext context,
  //   required CustomerDetailsModel customerData,
  //   required String billId,
  //   required SalesManProvider salesmanPro,
  //   required double totalAmount,
  //   bool showDeliveryNote = false,
  // }) async {
  //   final pdf = pw.Document();
  //   final logoImage = await _loadLogoImage();
  //   final fontBold   = await PdfGoogleFonts.interBold();
  //   final font       = await PdfGoogleFonts.interRegular();
  //   final fontMedium = await PdfGoogleFonts.interMedium();
  //
  //   pdf.addPage(
  //     pw.Page(
  //       pageFormat: PdfPageFormat.a4,
  //       build: (pw.Context context) {
  //         return pw.AspectRatio(
  //           aspectRatio: 1 / 1.41,
  //           child: pw.Container(
  //             width: double.infinity,
  //             padding:
  //                 const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
  //             decoration: pw.BoxDecoration(
  //               color: PdfColors.white,
  //               border: pw.Border.all(color: PdfColors.grey100, width: 2),
  //               boxShadow: [
  //                 pw.BoxShadow(
  //                   color: PdfColors.grey200,
  //                   offset: PdfPoint(0, 0),
  //                   blurRadius: 6,
  //                   spreadRadius: 0,
  //                 ),
  //               ],
  //             ),
  //             child: pw.Column(
  //               children: [
  //                 pw.Row(
  //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         pw.Text(
  //                           showDeliveryNote ? 'Delivery Note' : "Tax Invoice",
  //                           style: pw.TextStyle(
  //                             fontSize: 11,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.end,
  //                       children: [
  //                         logoImage != null
  //                             ? pw.Image(logoImage, width: 80)
  //                             : pw.Container(),
  //                         pw.SizedBox(height: 2),
  //                         pw.Text(
  //                           "Mineral-Water",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Desalination & Filling Factory ",
  //                           style: const pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Toll Free 800 50005",
  //                           style: const pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "E-mail: info@rivierewater.com",
  //                           style: const pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "TRN: 100264623800003",
  //                           style: const pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //
  //                 pw.SizedBox(height: 3),
  //                 pw.Divider(color: PdfColors.grey300),
  //                 pw.SizedBox(height: 5),
  //
  //                 // Bill to and Invoice details row
  //                 pw.Row(
  //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                   children: [
  //                     // Bill to container
  //                     pw.Expanded(
  //                       flex: 3,
  //                       child: pw.Container(
  //                         padding: const pw.EdgeInsets.all(10),
  //                         decoration: pw.BoxDecoration(
  //                           color: PdfColors.white,
  //                           borderRadius: const pw.BorderRadius.all(
  //                               pw.Radius.circular(6)),
  //                           border: pw.Border.all(
  //                             color: PdfColors.grey300,
  //                             width: 1,
  //                           ),
  //                         ),
  //                         child: pw.Column(
  //                           crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                           children: [
  //                             pw.Text(
  //                               "Bill to:",
  //                               style: pw.TextStyle(
  //                                 fontSize: 9,
  //                                 color: PdfColors.black,
  //                                 fontWeight: pw.FontWeight.bold,
  //                               ),
  //                             ),
  //                             pw.SizedBox(height: 3),
  //                             pw.Text(
  //                               customerData.customerName,
  //                               style: pw.TextStyle(
  //                                 fontSize: 9,
  //                                 color: PdfColors.black,
  //                                 fontWeight: pw.FontWeight.normal,
  //                               ),
  //                             ),
  //                             pw.Text(
  //                               "${customerData.buildingName}, ${customerData.buildingNumber}",
  //                               style: const pw.TextStyle(
  //                                 fontSize: 9,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                             pw.Text(
  //                               "TEL: ${customerData.customerPhone}",
  //                               style: const pw.TextStyle(
  //                                 fontSize: 9,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                             pw.Text(
  //                               "${customerData.region}, ${customerData.route}",
  //                               style: const pw.TextStyle(
  //                                 fontSize: 9,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                             pw.Text(
  //                               "${customerData.location}, ${customerData.mainRoad}",
  //                               style: const pw.TextStyle(
  //                                 fontSize: 9,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                             pw.Text(
  //                               "TRN : ${customerData.trnNumber}",
  //                               style: const pw.TextStyle(
  //                                 fontSize: 9,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ),
  //                     pw.SizedBox(width: 10),
  //                     // Date and Invoice Number table
  //                     pw.Column(children: [
  //                       pw.Expanded(
  //                         flex: 2,
  //                         child: pw.Container(
  //                           decoration: pw.BoxDecoration(
  //                             borderRadius: const pw.BorderRadius.all(
  //                                 pw.Radius.circular(6)),
  //                             border: pw.Border.all(
  //                               color: PdfColors.grey300,
  //                               width: 1,
  //                             ),
  //                           ),
  //                           child: pw.Column(
  //                             children: [
  //                               // Header row
  //                               pw.Container(
  //                                 padding: const pw.EdgeInsets.symmetric(
  //                                     vertical: 6, horizontal: 8),
  //                                 decoration: pw.BoxDecoration(
  //                                   color: PdfColors.grey200,
  //                                   borderRadius: const pw.BorderRadius.only(
  //                                     topLeft: pw.Radius.circular(5),
  //                                     topRight: pw.Radius.circular(5),
  //                                   ),
  //                                 ),
  //                                 child: pw.Row(
  //                                   children: [
  //                                     pw.Expanded(
  //                                       child: pw.Text(
  //                                         "Date",
  //                                         style: pw.TextStyle(
  //                                           fontSize: 8,
  //                                           color: PdfColors.black,
  //                                           fontWeight: pw.FontWeight.bold,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                     pw.Expanded(
  //                                       child: pw.Text(
  //                                         "Invoice Number",
  //                                         textAlign: pw.TextAlign.right,
  //                                         style: pw.TextStyle(
  //                                           fontSize: 8,
  //                                           color: PdfColors.black,
  //                                           fontWeight: pw.FontWeight.bold,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ],
  //                                 ),
  //                               ),
  //                               // Value row
  //                               pw.Container(
  //                                 padding: const pw.EdgeInsets.symmetric(
  //                                     vertical: 6, horizontal: 8),
  //                                 child: pw.Row(
  //                                   children: [
  //                                     pw.Expanded(
  //                                       child: pw.Text(
  //                                         outputDateFormat
  //                                             .format(DateTime.now()),
  //                                         style: const pw.TextStyle(
  //                                           fontSize: 8,
  //                                           color: PdfColors.black,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                     pw.Expanded(
  //                                       child: pw.Text(
  //                                         '${customerData.route}_$billId',
  //                                         textAlign: pw.TextAlign.right,
  //                                         style: const pw.TextStyle(
  //                                           fontSize: 8,
  //                                           color: PdfColors.black,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ],
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                       ),
  //                       pw.SizedBox(height: 7),
  //                       showDeliveryNote
  //                           ? pw.Container(
  //                               decoration: pw.BoxDecoration(
  //                                 borderRadius: pw.BorderRadius.circular(6),
  //                                 border: pw.Border.all(
  //                                   color: PdfColors.grey400,
  //                                   width: 1,
  //                                 ),
  //                               ),
  //                               child: pw.Column(
  //                                 children: [
  //                                   // Header row
  //                                   pw.Container(
  //                                     padding: const pw.EdgeInsets.symmetric(
  //                                         vertical: 6, horizontal: 8),
  //                                     decoration: pw.BoxDecoration(
  //                                       color: PdfColors.grey300,
  //                                       borderRadius:
  //                                           const pw.BorderRadius.only(
  //                                         topLeft: pw.Radius.circular(5),
  //                                         topRight: pw.Radius.circular(5),
  //                                       ),
  //                                     ),
  //                                     child: pw.Row(
  //                                       children: [
  //                                         pw.Expanded(
  //                                           child: pw.Text(
  //                                             'P.O Number',
  //                                             style: pw.TextStyle(
  //                                               fontSize: 8,
  //                                               font: fontBold,
  //                                               color: PdfColors.black,
  //                                             ),
  //                                           ),
  //                                         ),
  //                                         pw.Expanded(
  //                                           child: pw.Text(
  //                                             'Terms',
  //                                             textAlign: pw.TextAlign.right,
  //                                             style: pw.TextStyle(
  //                                               fontSize: 8,
  //                                               font: fontBold,
  //                                               color: PdfColors.black,
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),
  //                                   // Value row
  //                                   pw.Container(
  //                                     padding: const pw.EdgeInsets.symmetric(
  //                                         vertical: 6, horizontal: 8),
  //                                     child: pw.Row(
  //                                       children: [
  //                                         pw.Expanded(
  //                                           child: pw.Text(
  //                                             customerData.poNumber ?? '',
  //                                             style: pw.TextStyle(
  //                                               fontSize: 8,
  //                                               font: font,
  //                                               color: PdfColors.black,
  //                                             ),
  //                                           ),
  //                                         ),
  //                                         pw.Expanded(
  //                                           child: pw.Text(
  //                                             'Credit',
  //                                             textAlign: pw.TextAlign.right,
  //                                             style: pw.TextStyle(
  //                                               fontSize: 8,
  //                                               font: font,
  //                                               color: PdfColors.black,
  //                                             ),
  //                                           ),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             )
  //                           : pw.SizedBox(),
  //                     ]),
  //                   ],
  //                 ),
  //
  //                 pw.SizedBox(height: 10),
  //
  //                 // Items Table with VAT
  //                 pw.Container(
  //                   padding: const pw.EdgeInsets.all(1),
  //                   decoration: pw.BoxDecoration(
  //                     borderRadius:
  //                         const pw.BorderRadius.all(pw.Radius.circular(5)),
  //                     border: pw.Border.all(color: PdfColors.grey300),
  //                   ),
  //                   child: pw.Column(
  //                     children: [
  //                       showDeliveryNote
  //                           ?_deliveryNoteTable(
  //                           customerData: customerData,salesmanPro: salesmanPro, font: font, fontMedium: fontBold)
  //                           : _buildItemsTableWithVAT(salesmanPro, customerData),
  //                       pw.SizedBox(height: 10),
  //                       pw.Padding(
  //                         padding: const pw.EdgeInsets.only(right: 8),
  //                         child: pw.Row(
  //                           mainAxisAlignment: pw.MainAxisAlignment.end,
  //                           children: [
  //                             pw.RichText(
  //                               text: pw.TextSpan(
  //                                 children: [
  //                                   pw.TextSpan(
  //                                     text: "Total Amount: ",
  //                                     style: pw.TextStyle(
  //                                       fontSize: 9,
  //                                       color: PdfColors.black,
  //                                       fontWeight: pw.FontWeight.bold,
  //                                     ),
  //                                   ),
  //                                   pw.TextSpan(
  //                                     text:
  //                                         "${totalAmount.toStringAsFixed(2)} AED",
  //                                     style: pw.TextStyle(
  //                                       fontSize: 9,
  //                                       color: PdfColors.black,
  //                                       fontWeight: pw.FontWeight.bold,
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             )
  //                           ],
  //                         ),
  //                       ),
  //                       pw.SizedBox(height: 5),
  //                     ],
  //                   ),
  //                 ),
  //
  //                 pw.Spacer(),
  //
  //                 // Thank you message
  //                 pw.Center(
  //                   child: pw.Text(
  //                     "Thank you",
  //                     style: pw.TextStyle(
  //                       fontSize: 7,
  //                       color: PdfColors.black,
  //                       fontWeight: pw.FontWeight.bold,
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  //
  //   // Generate random number for the filename
  //   final randomNumber = Random().nextInt(99);
  //   final pdfBytes = await pdf.save();
  //   ServiceAgreementProviderForSE serviceProvider =
  //       Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
  //   serviceProvider.isLoadingPdf(false);
  //   unawaited(Printing.sharePdf(
  //     bytes: pdfBytes,
  //     filename: 'invoice$randomNumber.pdf',
  //   ));
  // }

  static Future<void> generateAndSharePdfForCA({
    required BuildContext context,
    required CustomerDetailsModel customerData,
    required String billId,
    required SalesManProvider salesmanPro,
    required String totalAmount,
    // required List<OrderedProductModel> orderedProducts,
    required List<BillProductModel> billedProduct,
    bool showDeliveryNote = false,
  }) async {
    final pdf = pw.Document();
    final logoImage = await _loadLogoImage();
    final fontBold = await PdfGoogleFonts.interBold();
    final font = await PdfGoogleFonts.interRegular();
    final fontMedium = await PdfGoogleFonts.interMedium();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Container(
            width: double.infinity,
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            decoration: pw.BoxDecoration(
              color: PdfColors.white,
              border: pw.Border.all(color: PdfColors.grey100, width: 2),
              boxShadow: const [
                pw.BoxShadow(
                  color: PdfColors.grey200,
                  offset: PdfPoint(0, 0),
                  blurRadius: 6,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: pw.Column(
              children: [
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          showDeliveryNote ? 'Delivery Note' : "Tax Invoice",
                          style: pw.TextStyle(
                            fontSize: 11,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.bold,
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
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.normal,
                          ),
                        ),
                        pw.Text(
                          "Desalination & Filling Factory ",
                          style: const pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                          ),
                        ),
                        pw.Text(
                          "Toll Free 800 50005",
                          style: const pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                          ),
                        ),
                        pw.Text(
                          "E-mail: info@rivierewater.com",
                          style: const pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                          ),
                        ),
                        pw.Text(
                          "TRN: 100264623800003",
                          style: const pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                pw.SizedBox(height: 3),
                pw.Divider(color: PdfColors.grey300),
                pw.SizedBox(height: 5),

                // Bill to and Invoice details row
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Bill to container
                    pw.Expanded(
                      flex: 3,
                      child: pw.Container(
                        padding: const pw.EdgeInsets.all(10),
                        decoration: pw.BoxDecoration(
                          color: PdfColors.white,
                          borderRadius:
                              const pw.BorderRadius.all(pw.Radius.circular(6)),
                          border: pw.Border.all(
                            color: PdfColors.grey300,
                            width: 1,
                          ),
                        ),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "Bill to:",
                              style: pw.TextStyle(
                                fontSize: 9,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              customerData.customerName,
                              style: pw.TextStyle(
                                fontSize: 9,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.Text(
                              "${customerData.buildingName}, ${customerData.buildingNumber}",
                              style: const pw.TextStyle(
                                fontSize: 9,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "TEL: ${customerData.customerPhone}",
                              style: const pw.TextStyle(
                                fontSize: 9,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "${customerData.region}, ${customerData.route}",
                              style: const pw.TextStyle(
                                fontSize: 9,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "${customerData.location}, ${customerData.mainRoad}",
                              style: const pw.TextStyle(
                                fontSize: 9,
                                color: PdfColors.black,
                              ),
                            ),
                            if (customerData.trnNumber.isNotEmpty)
                              pw.Text(
                                "TRN : ${customerData.trnNumber}",
                                style: const pw.TextStyle(
                                  fontSize: 9,
                                  color: PdfColors.black,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    pw.SizedBox(width: 10),
                    // Date and Invoice Number table - FIXED: Removed Expanded wrapper
                    pw.Column(
                      children: [
                        pw.Container(
                          width: 200, // Added fixed width
                          decoration: pw.BoxDecoration(
                            borderRadius: const pw.BorderRadius.all(
                                pw.Radius.circular(6)),
                            border: pw.Border.all(
                              color: PdfColors.grey300,
                              width: 1,
                            ),
                          ),
                          child: pw.Column(
                            children: [
                              // Header row
                              pw.Container(
                                padding: const pw.EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 8),
                                decoration: pw.BoxDecoration(
                                  color: PdfColors.grey200,
                                  borderRadius: const pw.BorderRadius.only(
                                    topLeft: pw.Radius.circular(5),
                                    topRight: pw.Radius.circular(5),
                                  ),
                                ),
                                child: pw.Row(
                                  children: [
                                    pw.Expanded(
                                      child: pw.Text(
                                        "Date",
                                        style: pw.TextStyle(
                                          fontSize: 8,
                                          color: PdfColors.black,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    pw.Expanded(
                                      child: pw.Text(
                                        "Invoice Number",
                                        textAlign: pw.TextAlign.right,
                                        style: pw.TextStyle(
                                          fontSize: 8,
                                          color: PdfColors.black,
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Value row
                              pw.Container(
                                padding: const pw.EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 8),
                                child: pw.Row(
                                  children: [
                                    pw.Expanded(
                                      child: pw.Text(
                                        outputDateFormat.format(DateTime.now()),
                                        style: const pw.TextStyle(
                                          fontSize: 8,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                    ),
                                    pw.Expanded(
                                      child: pw.Text(
                                        '${customerData.route}_$billId',
                                        textAlign: pw.TextAlign.right,
                                        style: const pw.TextStyle(
                                          fontSize: 8,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 7),
                        showDeliveryNote
                            ? pw.Container(
                                width: 200, // Added fixed width
                                decoration: pw.BoxDecoration(
                                  borderRadius: pw.BorderRadius.circular(6),
                                  border: pw.Border.all(
                                    color: PdfColors.grey400,
                                    width: 1,
                                  ),
                                ),
                                child: pw.Column(
                                  children: [
                                    // Header row
                                    pw.Container(
                                      padding: const pw.EdgeInsets.symmetric(
                                          vertical: 6, horizontal: 8),
                                      decoration: pw.BoxDecoration(
                                        color: PdfColors.grey300,
                                        borderRadius:
                                            const pw.BorderRadius.only(
                                          topLeft: pw.Radius.circular(5),
                                          topRight: pw.Radius.circular(5),
                                        ),
                                      ),
                                      child: pw.Row(
                                        children: [
                                          pw.Expanded(
                                            child: pw.Text(
                                              'P.O Number',
                                              style: pw.TextStyle(
                                                fontSize: 8,
                                                font: fontBold,
                                                color: PdfColors.black,
                                              ),
                                            ),
                                          ),
                                          pw.Expanded(
                                            child: pw.Text(
                                              'Terms',
                                              textAlign: pw.TextAlign.right,
                                              style: pw.TextStyle(
                                                fontSize: 8,
                                                font: fontBold,
                                                color: PdfColors.black,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Value row
                                    pw.Container(
                                      padding: const pw.EdgeInsets.symmetric(
                                          vertical: 6, horizontal: 8),
                                      child: pw.Row(
                                        children: [
                                          pw.Expanded(
                                            child: pw.Text(
                                              customerData.poNumber ?? '',
                                              style: pw.TextStyle(
                                                fontSize: 8,
                                                font: font,
                                                color: PdfColors.black,
                                              ),
                                            ),
                                          ),
                                          pw.Expanded(
                                            child: pw.Text(
                                              'Credit',
                                              textAlign: pw.TextAlign.right,
                                              style: pw.TextStyle(
                                                fontSize: 8,
                                                font: font,
                                                color: PdfColors.black,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : pw.SizedBox(),
                      ],
                    ),
                  ],
                ),

                pw.SizedBox(height: 10),

                // Items Table with VAT
                showDeliveryNote
                    ? _deliveryNoteTable(
                        customerData: customerData,
                        salesmanPro: salesmanPro,
                        font: font,
                        fontMedium: fontBold)
                    : pw.Container(
                        padding: const pw.EdgeInsets.all(1),
                        decoration: pw.BoxDecoration(
                          borderRadius:
                              const pw.BorderRadius.all(pw.Radius.circular(5)),
                          border: pw.Border.all(color: PdfColors.grey300),
                        ),
                        child: pw.Column(
                          children: [
                            _buildItemsTableWithVATForCA(
                              orderedProducts: billedProduct,
                              customerData: customerData,
                            ),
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
                                          text: "Total Amount: ",
                                          style: pw.TextStyle(
                                            fontSize: 9,
                                            color: PdfColors.black,
                                            fontWeight: pw.FontWeight.bold,
                                          ),
                                        ),
                                        pw.TextSpan(
                                          text:
                                              "$totalAmount",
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
          );
        },
      ),
    );

    // final randomNumber = Random().nextInt(99);
    // final pdfBytes = await pdf.save();
    // ServiceAgreementProviderForSE serviceProvider =
    // Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
    // serviceProvider.isLoadingPdf(false);
    // unawaited(Printing.sharePdf(
    //   bytes: pdfBytes,
    //   filename: 'invoice$randomNumber.pdf',
    // ));

    final randomNumber = Random().nextInt(99);
    final pdfBytes = await pdf.save();

    final fileName = 'invoice_$randomNumber.pdf';

    await savePdfToDownloads(
      bytes: pdfBytes,
      fileName: fileName,
    );

    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: fileName,
    );

    ServiceAgreementProviderForSE serviceProvider =
        Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
    serviceProvider.isLoadingPdf(false);
  }

  static Future<File?> savePdfToDownloads({
    required List<int> bytes,
    required String fileName,
  }) async {
    try {
      Directory? directory;

      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      }

      if (directory == null) return null;

      final file = File('${directory.path}/$fileName');
      await file.writeAsBytes(bytes, flush: true);
      return file;
    } catch (e) {
      debugPrint('PDF save error: $e');
      return null;
    }
  }

  static pw.Widget _buildItemsTableWithVATForCA({
    // required List<OrderedProductModel> orderedProducts,
    required List<BillProductModel> orderedProducts,
    required CustomerDetailsModel customerData,
  }) {
    List<List<String>> tableData = [];

    /// TABLE HEADER
    tableData.add([
      "Sl No",
      "Description",
      "Quantity",
      "Unit Price",
      "Gross Amt.",
      "VAT",
      "VAT Amt.",
      "Net Amount"
    ]);

    double totalGross = 0.0;
    double totalVatAmt = 0.0;
    double totalNet = 0.0;

    for (int i = 0; i < orderedProducts.length; i++) {
      final item = orderedProducts[i];

      final double quantity = item.quantity.toDouble();
      final double rate = item.price.toDouble();

      /// TAX CALCULATION
      double unitPrice;
      if (customerData.customerTaxCategory == "INCLUDING") {
        unitPrice = rate / 1.05;
      } else {
        unitPrice = rate;
      }

      final double grossAmount = unitPrice * quantity;
      final double vatPercentage = 5.0;
      final double vatAmount = grossAmount * vatPercentage / 100;
      final double netAmount = grossAmount + vatAmount;

      totalGross += grossAmount;
      totalVatAmt += vatAmount;
      totalNet += netAmount;

      tableData.add([
        '${i + 1}',
        '${item.name} (${item.category})',
        quantity.toStringAsFixed(0),
        unitPrice.toStringAsFixed(2),
        grossAmount.toStringAsFixed(2),
        '5%',
        vatAmount.toStringAsFixed(2),
        netAmount.toStringAsFixed(2),
      ]);
    }

    /// SUBTOTAL ROW
    tableData.add([
      '',
      'Subtotal',
      '',
      '',
      totalGross.toStringAsFixed(2),
      '',
      totalVatAmt.toStringAsFixed(2),
      totalNet.toStringAsFixed(2),
    ]);

    return pw.Table.fromTextArray(
      border: const pw.TableBorder(
        horizontalInside: pw.BorderSide(color: PdfColors.grey300),
        bottom: pw.BorderSide(color: PdfColors.grey300),
      ),
      headerDecoration: const pw.BoxDecoration(
        color: PdfColors.white,
      ),
      headerHeight: 20,
      cellHeight: 18,
      cellAlignments: {
        0: pw.Alignment.center,
        1: pw.Alignment.centerLeft,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
        4: pw.Alignment.center,
        5: pw.Alignment.center,
        6: pw.Alignment.center,
        7: pw.Alignment.center,
      },
      headerStyle: pw.TextStyle(
        color: PdfColors.black,
        fontSize: 7,
        fontWeight: pw.FontWeight.bold,
      ),
      cellStyle: const pw.TextStyle(
        color: PdfColors.black,
        fontSize: 6.5,
      ),
      data: tableData,
    );
  }

  static Future<void> generateConsumptionInvoiceCA({
    required BuildContext context,
    required ConsumptionModel consumption,
    required CustomerDetailsModel customerData,
    required String billId,
  }) async {
    final pdf = pw.Document();
    final logoImage = await _loadLogoImage();
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context ctx) {
          return pw.Container(
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey200),
            ),
            child: pw.Column(
              children: [
                /// HEADER
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "Tax Invoice",
                      style: pw.TextStyle(fontSize: 11, font: fontBold),
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        if (logoImage != null) pw.Image(logoImage, width: 80),
                        pw.Text("Mineral Water Factory",
                            style: pw.TextStyle(fontSize: 8)),
                        pw.Text("Toll Free 800 50005",
                            style: pw.TextStyle(fontSize: 8)),
                        pw.Text("TRN: 100264623800003",
                            style: pw.TextStyle(fontSize: 8)),
                      ],
                    )
                  ],
                ),

                pw.SizedBox(height: 6),
                pw.Divider(color: PdfColors.grey300),

                /// CUSTOMER + INVOICE INFO
                pw.SizedBox(height: 6),
                _buildCustomerBlockCA(customerData, billId, font),

                pw.SizedBox(height: 10),

                /// ITEMS TABLE
                pw.Container(
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey300),
                  ),
                  child: _buildConsumptionItemsTableCA(
                    consumption: consumption,
                    customerData: customerData,
                  ),
                ),

                pw.Spacer(),

                /// FOOTER
                pw.Text(
                  "Thank you",
                  style: pw.TextStyle(fontSize: 7, font: fontBold),
                ),
              ],
            ),
          );
        },
      ),
    );

    // final bytes = await pdf.save();
    // await Printing.sharePdf(
    //   bytes: bytes,
    //   filename: 'invoice_$billId.pdf',
    // );
    final randomNumber = Random().nextInt(99);
    final pdfBytes = await pdf.save();

    final fileName = 'invoice_$randomNumber.pdf';

    await savePdfToDownloads(
      bytes: pdfBytes,
      fileName: fileName,
    );

    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: fileName,
    );

    ServiceAgreementProviderForSE serviceProvider =
        Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
    serviceProvider.isLoadingPdf(false);
  }

  static pw.Widget _buildCustomerBlockCA(
    CustomerDetailsModel customerData,
    String billId,
    pw.Font font,
  ) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        /// BILL TO
        pw.Expanded(
          flex: 3,
          child: pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey300),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text("Bill to:",
                    style: pw.TextStyle(
                        fontSize: 9, fontWeight: pw.FontWeight.bold)),
                pw.Text(customerData.customerName,
                    style: pw.TextStyle(fontSize: 9)),
                pw.Text(
                  "${customerData.buildingName}, ${customerData.buildingNumber}",
                  style: pw.TextStyle(fontSize: 9),
                ),
                pw.Text("TEL: ${customerData.customerPhone}",
                    style: pw.TextStyle(fontSize: 9)),
                if (customerData.trnNumber.isNotEmpty)
                  pw.Text("TRN: ${customerData.trnNumber}",
                      style: pw.TextStyle(fontSize: 9)),
              ],
            ),
          ),
        ),

        pw.SizedBox(width: 10),

        /// DATE + INVOICE
        pw.Container(
          width: 200,
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey300),
            borderRadius: pw.BorderRadius.circular(6),
          ),
          child: pw.Column(
            children: [
              pw.Container(
                padding: const pw.EdgeInsets.all(6),
                color: PdfColors.grey200,
                child: pw.Row(
                  children: [
                    pw.Expanded(
                      child: pw.Text("Date",
                          style: pw.TextStyle(
                              fontSize: 8, fontWeight: pw.FontWeight.bold)),
                    ),
                    pw.Expanded(
                      child: pw.Text("Invoice No",
                          textAlign: pw.TextAlign.right,
                          style: pw.TextStyle(
                              fontSize: 8, fontWeight: pw.FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.all(6),
                child: pw.Row(
                  children: [
                    pw.Expanded(
                      child: pw.Text(
                        outputDateFormat.format(DateTime.now()),
                        style: pw.TextStyle(fontSize: 8),
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Text(
                        billId,
                        textAlign: pw.TextAlign.right,
                        style: pw.TextStyle(fontSize: 8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildConsumptionItemsTableCA({
    required ConsumptionModel consumption,
    required CustomerDetailsModel customerData,
  }) {
    List<List<String>> tableData = [];

    tableData.add([
      "Sl",
      "Description",
      "Qty",
      "Unit Price",
      "Gross",
      "VAT",
      "VAT Amt",
      "Net"
    ]);

    double totalGross = 0, totalVat = 0, totalNet = 0;
    int sl = 1;

    void addRow(
      String name,
      double qty,
      double rate,
    ) {
      final unitPrice =
          customerData.customerTaxCategory == "INCLUDING" ? rate / 1.05 : rate;

      final gross = unitPrice * qty;
      final vat = gross * 0.05;
      final net = gross + vat;

      totalGross += gross;
      totalVat += vat;
      totalNet += net;

      tableData.add([
        (sl++).toString(),
        name,
        qty.toStringAsFixed(0),
        unitPrice.toStringAsFixed(2),
        gross.toStringAsFixed(2),
        '5%',
        vat.toStringAsFixed(2),
        net.toStringAsFixed(2),
      ]);
    }

    /// Water
    if (consumption.filledFiveGallonCount != '0') {
      addRow(
        "Water (5 Gallon)",
        double.parse(consumption.filledFiveGallonCount),
        double.parse(consumption.customerPrice),
      );
    }

    /// Products
    for (final p in consumption.productModel) {
      addRow(
        "${p.productName} (${p.productPlan})",
        p.quantity.toDouble(),
        p.productPlan == "Facility" ? 0 : p.productPrice.toDouble(),
      );
    }

    /// Coupons
    for (final c in consumption.couponData) {
      addRow(
        c.name,
        c.quantity.toDouble(),
        c.price.toDouble(),
      );
    }

    /// SUBTOTAL
    tableData.add([
      '',
      'Subtotal',
      '',
      '',
      totalGross.toStringAsFixed(2),
      '',
      totalVat.toStringAsFixed(2),
      totalNet.toStringAsFixed(2),
    ]);

    return pw.Table.fromTextArray(
      data: tableData,
      headerStyle: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
      cellStyle: pw.TextStyle(fontSize: 6.5),
      cellAlignments: {
        0: pw.Alignment.center,
        1: pw.Alignment.centerLeft,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
        4: pw.Alignment.center,
        5: pw.Alignment.center,
        6: pw.Alignment.center,
        7: pw.Alignment.center,
      },
      border: pw.TableBorder(
        horizontalInside: pw.BorderSide(color: PdfColors.grey300),
        bottom: pw.BorderSide(color: PdfColors.grey300),
      ),
    );
  }

  static void _addRow(
    List<List<String>> table,
    int sl,
    String name,
    double qty,
    double rate,
    CustomerDetailsModel customerData,
    Function(double gross, double vat, double net) onTotal,
  ) {
    double unitPrice =
        customerData.customerTaxCategory == "INCLUDING" ? rate / 1.05 : rate;

    double gross = qty * unitPrice;
    double vat = gross * 0.05;
    double net = gross + vat;

    onTotal(gross, vat, net);

    table.add([
      sl.toString(),
      name,
      qty.toStringAsFixed(0),
      unitPrice.toStringAsFixed(2),
      gross.toStringAsFixed(2),
      '5%',
      vat.toStringAsFixed(2),
      net.toStringAsFixed(2),
    ]);
  }

  static Future<void> generateAndSharePdf({
    required BuildContext context,
    required CustomerDetailsModel customerData,
    required String billId,
    required SalesManProvider salesmanPro,
    required double totalAmount,
    bool showDeliveryNote = false,
  }) async {
    final pdf = pw.Document();
    final logoImage = await _loadLogoImage();
    final fontBold = await PdfGoogleFonts.interBold();
    final font = await PdfGoogleFonts.interRegular();
    final fontMedium = await PdfGoogleFonts.interMedium();

    final tableItems = _getPdfTableItems(salesmanPro, customerData, isDeliveryNote: showDeliveryNote);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return _buildInvoicePdfPage(
            customerData: customerData,
            billId: billId,
            title: showDeliveryNote ? "Delivery Note" : "Tax Invoice",
            tableItems: tableItems,
            logoImage: logoImage,
            font: font,
            fontBold: fontBold,
            fontMedium: fontMedium,
          );
        },
      ),
    );

    final randomNumber = Random().nextInt(99);
    final pdfBytes = await pdf.save();
    ServiceAgreementProviderForSE serviceProvider =
        Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
    serviceProvider.isLoadingPdf(false);
    unawaited(Printing.sharePdf(
      bytes: pdfBytes,
      filename: 'invoice$randomNumber.pdf',
    ));
  }

  static pw.Widget _deliveryNoteTable({
    required SalesManProvider salesmanPro,
    required CustomerDetailsModel customerData,
    required pw.Font font,
    required pw.Font fontMedium,
  }) {
    List<Map<String, dynamic>> itemsList = [];

    // Calculate water quantity excluding coupon payments
    int waterQuantityForInvoice = salesmanPro.dsrSaleCount;
    if (salesmanPro.selectedPaymentTypes.contains("Coupon")) {
      waterQuantityForInvoice =
          salesmanPro.dsrSaleCount - salesmanPro.numberOfCoupons;
    }

    // Add water items
    if (waterQuantityForInvoice > 0) {
      itemsList.add({
        'name': 'Water',
        'type': 'Sale',
        'quantity': waterQuantityForInvoice,
      });
    }

    // Add FOC water
    if (salesmanPro.soldFocBottles > 0) {
      itemsList.add({
        'name': 'FOC Water',
        'type': 'Facility',
        'quantity': salesmanPro.soldFocBottles,
      });
    }
    if (salesmanPro.soldMfocBottles > 0) {
      itemsList.add({
        'name': 'M-FOC Water',
        'type': 'Facility',
        'quantity': salesmanPro.soldMfocBottles,
      });
    }
    // Add other products (excluding coupon-associated hardware for DN)
    for (var item in salesmanPro.getSelectedProductsItems().where((item) => item.productStatus != "COUPON_PRODUCT")) {
      itemsList.add({
        'name': item.productName,
        'type': 'Sale',
        'quantity': item.salesCount,
      });
    }
    // ── Pet bottle FOC rows ──
    for (var item
        in salesmanPro.petBottlesWithTissueList.where((e) => e.focCount > 0)) {
      itemsList.add({
        'name': '${item.productName} (FOC)',
        'type': 'FOC',
        'quantity': item.focCount,
      });
    }

    // Add coupons
    for (var coupon
        in salesmanPro.couponsDataList.where((item) => item.isSelected)) {
      itemsList.add({
        'name': coupon.couponName,
        'type': 'Sale',
        'quantity': coupon.selectedQuantity,
      });
    }

    // Add extra agreement items (excluding coupon-associated hardware for DN)
    for (var item in salesmanPro.getSelectedExtraAgreementItems().where((item) => item.productStatus != "COUPON_PRODUCT")) {
      if (item.plans == "Sale") {
        itemsList.add({
          'name': item.productName,
          'type': item.plans,
          'quantity': item.salesCount,
        });
      }
    }

    // Build table rows
    final rows = <pw.TableRow>[];
    for (int i = 0; i < itemsList.length; i++) {
      final item = itemsList[i];
      final String name = (item['name'] ?? '').toString();
      final String type = (item['type'] ?? '').toString();
      final dynamic quantityValue = item['quantity'];
      double? qtyNumber;

      if (quantityValue is num) {
        qtyNumber = quantityValue.toDouble();
      } else {
        qtyNumber = double.tryParse(quantityValue?.toString() ?? '');
      }

      final String qtyText = qtyNumber == null
          ? '--'
          : (qtyNumber == qtyNumber.roundToDouble()
              ? qtyNumber.toInt().toString()
              : qtyNumber.toStringAsFixed(2));

      final String description = type.isNotEmpty && type.toUpperCase() != 'SALE'
          ? '$name (${type.toString()})'
          : name;

      rows.add(
        pw.TableRow(
          children: [
            _deliveryNoteCell((i + 1).toString(), font,
                alignment: pw.TextAlign.center),
            _deliveryNoteCell(description, fontMedium,
                alignment: pw.TextAlign.center),
            _deliveryNoteCell(qtyText, font, alignment: pw.TextAlign.center),
          ],
        ),
      );
    }

    // Handle empty state
    if (rows.isEmpty) {
      rows.add(
        pw.TableRow(
          children: [
            _deliveryNoteCell('-', font, alignment: pw.TextAlign.center),
            _deliveryNoteCell('No items', font, alignment: pw.TextAlign.center),
            _deliveryNoteCell('-', font, alignment: pw.TextAlign.center),
          ],
        ),
      );
    }

    // Return PDF table
    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 1),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
        left: pw.BorderSide(color: PdfColors.grey, width: 1),
        right: pw.BorderSide(color: PdfColors.grey, width: 1),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.7),
      ),
      columnWidths: const {
        0: pw.FixedColumnWidth(45),
        1: pw.FlexColumnWidth(),
        2: pw.FixedColumnWidth(60),
      },
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            _deliveryNoteHeaderCell('Sl No', fontMedium),
            _deliveryNoteHeaderCell('Description', fontMedium),
            _deliveryNoteHeaderCell('Qty', fontMedium),
          ],
        ),
        ...rows,
      ],
    );
  }

  static pw.Widget _deliveryNoteCell(String text, pw.Font font,
      {pw.TextAlign alignment = pw.TextAlign.center}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: font,
          fontSize: 8,
          color: PdfColors.black,
        ),
        textAlign: alignment,
      ),
    );
  }

  static pw.Widget _deliveryNoteHeaderCell(String text, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: font,
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.black,
        ),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  // Helper method to build the items table with VAT
  static pw.Widget _buildItemsTableWithVAT(
      SalesManProvider salesmanPro, CustomerDetailsModel customerData) {
    List<List<String>> tableData = [];
    List<Map<String, dynamic>> itemsList = [];

    // Calculate total bottles redeemed via coupon leaves (COUPON_DETAILS redeemed_count)
    int redeemedByLeaf = salesmanPro
        .selectedCoupons // <-- need actual property name
        .fold<int>(
            0, (sum, c) => sum + c.redeemedCount); // <-- need actual field name

    // Calculate water quantity excluding coupon payments AND leaf redemptions
    int waterQuantityForInvoice = salesmanPro.dsrSaleCount;
    if (salesmanPro.selectedPaymentTypes.contains("Coupon")) {
      waterQuantityForInvoice =
          salesmanPro.dsrSaleCount - salesmanPro.numberOfCoupons;
    }

    // Subtract bottles already covered by leaf redemptions
    waterQuantityForInvoice =
        (waterQuantityForInvoice - redeemedByLeaf).clamp(0, 99999);

    // Add water items only if remaining quantity > 0
    if (waterQuantityForInvoice > 0) {
      itemsList.add({
        'itemName': 'Water',
        'saleType': 'Sale',
        'price': customerData.customerPrice,
        'quantity': waterQuantityForInvoice,
      });
    }

    // Add FOC water
    if (salesmanPro.soldFocBottles > 0) {
      itemsList.add({
        'itemName': 'FOC Water',
        'saleType': 'Facility',
        'price': 0.0,
        'quantity': salesmanPro.soldFocBottles,
      });
    }

    if (salesmanPro.soldMfocBottles > 0) {
      itemsList.add({
        'itemName': 'M-FOC Water',
        'saleType': 'Facility',
        'price': 0.0,
        'quantity': salesmanPro.soldMfocBottles,
      });
    }

    // Add products
    for (var item in salesmanPro.getSelectedProductsItems()) {
      itemsList.add({
        'itemName': item.productName,
        'saleType': 'Sale',
        'price': item.price,
        'quantity': item.salesCount,
      });
    }
    // ── Pet bottle FOC rows ──
    for (var item
        in salesmanPro.petBottlesWithTissueList.where((e) => e.focCount > 0)) {
      itemsList.add({
        'itemName': '${item.productName} (FOC)',
        'saleType': 'FOC',
        'price': 0.0,
        'quantity': item.focCount,
      });
    }

    // Add coupons
    for (var item
        in salesmanPro.couponsDataList.where((item) => item.isSelected)) {
      itemsList.add({
        'itemName': item.couponName,
        'saleType': 'Sale',
        'price': item.couponPrice.toDouble(),
        'quantity': item.selectedQuantity,
      });
    }

    // Add extra agreement items
    for (var item in salesmanPro.getSelectedExtraAgreementItemsForInvoice()) {
      if (item.plans == "Sale") {
        itemsList.add({
          'itemName': item.productName,
          'saleType': item.plans,
          'price': item.price,
          'quantity': item.salesCount,
        });
      }
    }

    // Add table headers
    tableData.add([
      "Sl No",
      "Description",
      "Quantity",
      "Unit Price",
      "Gross Amt.",
      "VAT",
      "VAT Amt.",
      "Net Amount"
    ]);

    double totalGross = 0.0;
    double totalVatAmt = 0.0;
    double totalNet = 0.0;

    // Add item rows
    for (int i = 0; i < itemsList.length; i++) {
      var item = itemsList[i];
      double quantity = item['quantity'].toDouble();
      double rate = item['price'];

      double unitPrice;
      if (customerData.customerTaxCategory == "INCLUDING") {
        unitPrice = rate / 1.05;
      } else {
        unitPrice = rate;
      }

      double grossAmount = quantity * unitPrice;
      double vatPercentage = 5.0;
      double vatAmount = grossAmount * (vatPercentage / 100);
      double netAmount = grossAmount + vatAmount;

      totalGross += grossAmount;
      totalVatAmt += vatAmount;
      totalNet += netAmount;

      tableData.add([
        '${i + 1}',
        '${item['itemName']} (${item['saleType']})',
        quantity.toStringAsFixed(0),
        unitPrice.toStringAsFixed(2),
        grossAmount.toStringAsFixed(2),
        '5%',
        vatAmount.toStringAsFixed(2),
        netAmount.toStringAsFixed(2),
      ]);
    }

    // Add subtotal row
    tableData.add([
      '',
      'Subtotal',
      '',
      '',
      totalGross.toStringAsFixed(2),
      '',
      totalVatAmt.toStringAsFixed(2),
      totalNet.toStringAsFixed(2),
    ]);

    return pw.Table.fromTextArray(
      border: const pw.TableBorder(
        horizontalInside: pw.BorderSide(color: PdfColors.grey300),
        bottom: pw.BorderSide(color: PdfColors.grey300),
      ),
      headerDecoration: const pw.BoxDecoration(
        color: PdfColors.white,
      ),
      headerHeight: 20,
      cellHeight: 18,
      cellAlignments: {
        0: pw.Alignment.center,
        1: pw.Alignment.centerLeft,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
        4: pw.Alignment.center,
        5: pw.Alignment.center,
        6: pw.Alignment.center,
        7: pw.Alignment.center,
      },
      headerStyle: pw.TextStyle(
        color: PdfColors.black,
        fontSize: 7,
        fontWeight: pw.FontWeight.bold,
      ),
      cellStyle: const pw.TextStyle(
        color: PdfColors.black,
        fontSize: 6.5,
      ),
      data: tableData,
    );
  }

  // Helper method to load the logo image
  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/agitha.png');
      final Uint8List bytes = data.buffer.asUint8List();
      return pw.MemoryImage(bytes);
    } catch (e) {
      print('Error loading logo image: $e');
      return null;
    }
  }
}

class AgreementPdfExport {
  // Method to generate and share PDF
  static Future<void> generateAndShareAgreementPdf({
    required SalesManProvider salesmanPro,
    required CustomerDetailsModel customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
  }) async {
    // Create a PDF document
    final pdf = pw.Document();
    // Load the logo image for PDF
    final logoImage = await _loadLogoImage();
    final ByteData backImageBytes =
        await rootBundle.load('assets/invoice_backside.png');
    final Uint8List backImage = backImageBytes.buffer.asUint8List();
    // Add a page to the PDF
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                          if (customerData.trnNumber.isNotEmpty)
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
                    ],
                  ),

                  pw.SizedBox(height: 10),

                  // Items Table
                  pw.Container(
                    padding: const pw.EdgeInsets.all(1),
                    decoration: pw.BoxDecoration(
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      children: [
                        _buildItemsTable(
                            salesmanPro, customerData, totalAmount),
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
                          text:
                              "This is agreed between both parties mentioned here under on the ",
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.normal,
                          ),
                        ),
                        pw.TextSpan(
                          text:
                              "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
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
                            text: customerData.customerName,
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            )),
                        pw.TextSpan(
                          text: " Shall be called as second party.",
                          style: pw.TextStyle(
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
                    padding: const pw.EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: pw.BoxDecoration(
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                            "Service Day : ${customerData.serviceDay}",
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
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
    await Printing.sharePdf(
        bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
  }

  // Helper method to build the items table
  static pw.Widget _buildItemsTable(SalesManProvider salesmanPro,
      CustomerDetailsModel customerData, double totalAmount) {
    List<List<String>> tableData = [];

    // Add table headers
    tableData.add(["ITEM", "SERIAL NUMBER", "SALE TYPE", "QTY"]);

    // Add sales items
    if (salesmanPro.extraFiveGallonDepositQty != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Deposit',
        salesmanPro.extraFiveGallonDepositQty.toString(),
      ]);
    }

    // Add facility items
    if (salesmanPro.extraFiveGallonFacilityQty != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Facility',
        salesmanPro.extraFiveGallonFacilityQty.toString(),
      ]);
    }
    // Add products items (Hide coupon books, Show coupon-associated hardware)
    for (var item in salesmanPro.getSelectedProductsItems().where((item) => item.productStatus != "COUPON_PRODUCT" || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
      tableData.add([
        item.productName,
        '--',
        "Sale",
        item.salesCount.toString(),
      ]);
    }
    // ── Pet bottle FOC rows ──
    for (var item
        in salesmanPro.petBottlesWithTissueList.where((e) => e.focCount > 0)) {
      tableData.add([
        '${item.productName} (FOC)',
        '--',
        'FOC',
        item.focCount.toString(),
      ]);
    }
    // Add extra agreement items (Robust coupon filtering)
    for (var item in salesmanPro.getSelectedExtraAgreementItems().where((item) => item.productStatus != "COUPON_PRODUCT" || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
      if (item.plans == "Facility") {
        tableData.add([
          item.productName,
          '--',
          item.plans,
          item.salesCount.toString(),
        ]);
      }
    }

    // Add return deposit items
    if (salesmanPro.fiveGallonReturnDeposit != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Deposit',
        salesmanPro.fiveGallonReturnDeposit.toString(),
      ]);
    }
    if (salesmanPro.fiveGallonReturnFacility != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Facility',
        salesmanPro.fiveGallonReturnFacility.toString(),
      ]);
    }
    for (var item in salesmanPro.getSelectedReturnAgreementItems().where((item) => item.productStatus != "COUPON_PRODUCT" || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
      tableData.add([
        item.productName,
        '--',
        'Facility',
        item.salesCount.toString(),
      ]);
    }
    if (salesmanPro.fiveGallonLostDeposit != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Deposit',
        salesmanPro.fiveGallonLostDeposit.toString(),
      ]);
    }
    if (salesmanPro.fiveGallonLostFacility != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Facility',
        salesmanPro.fiveGallonLostFacility.toString(),
      ]);
    }
    // Add lost agreement items (Robust coupon filtering)
    for (var item in salesmanPro.getSelectedLostAgreementItems().where((item) => item.productStatus != "COUPON_PRODUCT" || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
      tableData.add([
        item.productName,
        '--',
        'Facility',
        item.salesCount.toString(),
      ]);
    }

    /// coupons
    for (var item
        in salesmanPro.couponsDataList.where((item) => item.isSelected)) {
      tableData.add([
        item.couponName,
        '--',
        "Sale",
        item.selectedQuantity.toString(),
      ]);
    }
    if (salesmanPro.isCancelAgreement == "YES") {
      if (customerData.fiveGallonBottle.deposit != 0) {
        tableData.add([
          'Five Gallon',
          '--',
          'Deposit',
          customerData.fiveGallonBottle.deposit.toString(),
        ]);
      }
      if (customerData.fiveGallonBottle.facility != 0) {
        tableData.add([
          'Five Gallon',
          '--',
          'Facility',
          customerData.fiveGallonBottle.facility.toString(),
        ]);
      }
      for (var item in salesmanPro.cancelledAccessoriesList) {
        tableData.add([
          (item.productName),
          'Facility',
          item.price.toStringAsFixed(2),
          item.quantity.toString(),
        ]);
      }
    }
    // Create the table
    return pw.Table.fromTextArray(
      border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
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

  // Helper method to load the logo image
  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/agitha.png');
      final Uint8List bytes = data.buffer.asUint8List();
      return pw.MemoryImage(bytes);
    } catch (e) {
      print('Error loading logo image: $e');
      return null;
    }
  }
}

class CombinedPdfExport {
  // static Future<void> generateAndShareCombinedPdf({
  //   required BuildContext context,
  //   required CustomerDetailsModel customerData,
  //   required String billId,
  //   required SalesManProvider salesmanPro,
  //   required double totalAmount,
  //   required String userPhone,
  //   required String agreementType,
  //   required bool  showInvoice,
  // }) async {
  //   final mergedPdf = pw.Document();
  //   final logoImage = await InvoicePdfExport._loadLogoImage();
  //   final backImageBytes = await rootBundle.load('assets/invoice_backside.png');
  //   final backImage = backImageBytes.buffer.asUint8List();
  //
  //   final font = await PdfGoogleFonts.interRegular();
  //   final fontBold = await PdfGoogleFonts.interBold();
  //   final fontMedium = await PdfGoogleFonts.interMedium();
  //   if(showInvoice){
  //     mergedPdf.addPage(
  //       pw.Page(
  //         pageFormat: PdfPageFormat.a4,
  //         build: (pw.Context context) {
  //           return pw.AspectRatio(
  //             aspectRatio: 1 / 1.41,
  //             child: pw.Container(
  //               width: double.infinity,
  //               padding:
  //               const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
  //               decoration: const pw.BoxDecoration(
  //                 color: PdfColors.white,
  //                 boxShadow: [
  //                   pw.BoxShadow(
  //                     color: PdfColors.grey300,
  //                     offset: PdfPoint(0, 0),
  //                     blurRadius: 6,
  //                     spreadRadius: 0,
  //                   ),
  //                 ],
  //               ),
  //               child: pw.Column(
  //                 children: [
  //                   // Header with Invoice and Logo
  //                   pw.Row(
  //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                         children: [
  //                           pw.Text(
  //                             "Tax Invoice",
  //                             style: pw.TextStyle(
  //                               fontSize: 14,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
  //                             ),
  //                           ),
  //                           pw.SizedBox(height: 3),
  //                           pw.Text(
  //                             "TRN: $billId",
  //                             style: pw.TextStyle(
  //                               fontSize: 11,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                       pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.end,
  //                         children: [
  //                           logoImage != null
  //                               ? pw.Image(logoImage, width: 80)
  //                               : pw.Container(),
  //                           pw.SizedBox(height: 2),
  //                           pw.Text(
  //                             "Mineral-Water",
  //                             style: const pw.TextStyle(
  //                                 fontSize: 8, color: PdfColors.black),
  //                           ),
  //                           pw.Text(
  //                             "Desalination & Filling Factory ",
  //                             style: const pw.TextStyle(
  //                                 fontSize: 8, color: PdfColors.black),
  //                           ),
  //                           pw.Text(
  //                             "Toll Free 800 50005",
  //                             style: const pw.TextStyle(
  //                                 fontSize: 8, color: PdfColors.black),
  //                           ),
  //                           pw.Text(
  //                             "E-mail: info@rivierewater.com",
  //                             style: const pw.TextStyle(
  //                                 fontSize: 8, color: PdfColors.black),
  //                           )
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //
  //                   pw.SizedBox(height: 3),
  //                   pw.Divider(color: PdfColors.grey300),
  //                   pw.SizedBox(height: 5),
  //
  //                   // Customer Information
  //                   pw.Row(
  //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                     mainAxisAlignment: pw.MainAxisAlignment.start,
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
  //                               "${customerData.region},${customerData.route},${customerData.buildingName},${customerData.buildingNumber},${customerData.floor},${customerData.roomNumber},",
  //                               style: const pw.TextStyle(
  //                                   fontSize: 8, color: PdfColors.black),
  //                               maxLines: 1,
  //                             ),
  //                             pw.Text(
  //                               customerData.customerPhone,
  //                               style: const pw.TextStyle(
  //                                   fontSize: 8, color: PdfColors.black),
  //                             ),
  //                             pw.Text(
  //                               customerData.email,
  //                               style: const pw.TextStyle(
  //                                   fontSize: 8, color: PdfColors.black),
  //                             ),
  //                             pw.SizedBox(height: 5),
  //                             pw.Text(
  //                               'Invoice No          : $billId',
  //                               style: pw.TextStyle(
  //                                   fontSize: 10.2,
  //                                   fontWeight: pw.FontWeight.normal),
  //                             ),
  //                             pw.Text(
  //                               'Payment Mode  : ${salesmanPro.selectedPaymentTypes.join(", ")}',
  //                               style: pw.TextStyle(
  //                                   fontSize: 10.2,
  //                                   fontWeight: pw.FontWeight.normal),
  //                             ),
  //                             pw.Text(
  //                               'Date & Time       : ${outputDateTimeInvoiceFormat.format(DateTime.now())}',
  //                               style: pw.TextStyle(
  //                                   fontSize: 10.2,
  //                                   fontWeight: pw.FontWeight.normal),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //
  //                   pw.SizedBox(height: 10),
  //
  //                   // Items Table
  //                   _buildItemsTableInvoice(
  //                       salesmanPro, customerData, font, fontBold, fontMedium),
  //
  //                   pw.Spacer(),
  //
  //                   // Thank you message
  //                   pw.Center(
  //                     child: pw.Text(
  //                       "Thank you",
  //                       style: pw.TextStyle(
  //                         fontSize: 7,
  //                         color: PdfColors.black,
  //                         fontWeight: pw.FontWeight.bold,
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           );
  //         },
  //       ),
  //     );
  //   }
  //
  //   // --- Agreement PDF ---
  //
  //   mergedPdf.addPage(
  //     pw.Page(
  //       pageFormat: PdfPageFormat.a4,
  //       build: (pw.Context context) {
  //         return pw.AspectRatio(
  //           aspectRatio: 1 / 1.41,
  //           child: pw.Container(
  //             width: double.infinity,
  //             padding:
  //                 const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
  //             decoration: const pw.BoxDecoration(
  //               color: PdfColors.white,
  //               boxShadow: [
  //                 pw.BoxShadow(
  //                   color: PdfColors.grey300,
  //                   blurRadius: 6,
  //                   spreadRadius: 0,
  //                 ),
  //               ],
  //             ),
  //             child: pw.Column(
  //               children: [
  //                 // Header with Logo and Details
  //                 pw.Row(
  //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         logoImage != null
  //                             ? pw.Image(logoImage, width: 50)
  //                             : pw.Container(),
  //                         pw.SizedBox(height: 2),
  //                         pw.Text(
  //                           "Mineral-Water",
  //                           style: pw.TextStyle(
  //                             fontSize: 12,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.SizedBox(height: 3),
  //                         pw.Text(
  //                           "Inside (ICAD - Building #504 - Al Jazair St - 1)",
  //                           style: pw.TextStyle(
  //                             fontSize: 7,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Toll Free 800 50005",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "email: info@rivierawater.com",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         pw.Text(
  //                           "$agreementType Agreement",
  //                           style: pw.TextStyle(
  //                             fontSize: 13,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "${customerData.region}-${customerData.route}",
  //                           style: pw.TextStyle(
  //                             fontSize: 11,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           customerData.landMark,
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //
  //                 pw.SizedBox(height: 5),
  //                 pw.Divider(color: PdfColors.grey300),
  //                 pw.SizedBox(height: 5),
  //
  //                 // Customer Information
  //                 pw.Row(
  //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     pw.Expanded(
  //                       child: pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                         children: [
  //                           pw.Text(
  //                             customerData.customerName,
  //                             style: pw.TextStyle(
  //                               fontSize: 10,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             customerData.customerId,
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                             maxLines: 1,
  //                           ),
  //                           pw.Text(
  //                             customerData.customerPhone,
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             customerData.email,
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         pw.Text(
  //                           "Building Name  : ${customerData.buildingName}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Building Number: ${customerData.buildingNumber}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Floor Number    : ${customerData.floor}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Room Number   : ${customerData.roomNumber}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //
  //                 pw.SizedBox(height: 10),
  //
  //                 // Items Table
  //                 _buildItemsTable(salesmanPro, customerData, totalAmount, font,
  //                     fontBold, fontMedium, agreementType),
  //
  //                 pw.SizedBox(height: 10),
  //
  //                 // Agreement Text
  //                 pw.RichText(
  //                   text: pw.TextSpan(
  //                     children: [
  //                       pw.TextSpan(
  //                         text:
  //                             "This is agreed between both parties mentioned here under on the ",
  //                         style: pw.TextStyle(
  //                           fontSize: 8,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.normal,
  //                         ),
  //                       ),
  //                       pw.TextSpan(
  //                         text: "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
  //                         style: pw.TextStyle(
  //                           fontSize: 8,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.bold,
  //                         ),
  //                       ),
  //                       pw.TextSpan(
  //                         text:
  //                             " Riviere Mineral Water desalination & filling factory shall be called first party and ",
  //                         style: pw.TextStyle(
  //                           fontSize: 8,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.normal,
  //                         ),
  //                       ),
  //                       pw.TextSpan(
  //                           text: customerData.customerName,
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           )),
  //                       pw.TextSpan(
  //                         text: " Shall be called as second party.",
  //                         style: pw.TextStyle(
  //                           fontSize: 8,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.normal,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //
  //                 pw.SizedBox(height: 15),
  //
  //                 // Customer Signed Verification
  //                 pw.Container(
  //                   width: double.infinity,
  //                   padding: const pw.EdgeInsets.symmetric(
  //                       horizontal: 10, vertical: 6),
  //                   decoration: pw.BoxDecoration(
  //                     borderRadius:
  //                         const pw.BorderRadius.all(pw.Radius.circular(5)),
  //                     border: pw.Border.all(color: PdfColors.grey300),
  //                   ),
  //                   child: pw.Column(
  //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                     children: [
  //                       pw.Text(
  //                         "Customer signed and verified details through OTP",
  //                         style: pw.TextStyle(
  //                           fontSize: 9,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.bold,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //
  //                 pw.Spacer(),
  //
  //                 // Footer
  //                 pw.Row(
  //                   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         pw.Text(
  //                           "Area Salesman Mob No : $userPhone",
  //                           style: pw.TextStyle(
  //                             fontSize: 7,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.end,
  //                       children: [
  //                         pw.Text(
  //                           "Service Day : ${customerData.serviceDay}",
  //                           style: pw.TextStyle(
  //                             fontSize: 7,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  //   mergedPdf.addPage(
  //     pw.Page(
  //       pageFormat: PdfPageFormat.a4,
  //       build: (pw.Context context) {
  //         return pw.Container(
  //           width: double.infinity,
  //           padding:
  //               const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
  //           decoration: pw.BoxDecoration(
  //             image: pw.DecorationImage(
  //               image: pw.MemoryImage(backImage),
  //               fit: pw.BoxFit.cover,
  //             ),
  //           ),
  //           child: pw.Container(),
  //         );
  //       },
  //     ),
  //   );
  //
  //   // === Save and Share ===
  //   final mergedBytes = await mergedPdf.save();
  //   final random = Random().nextInt(99);
  //   ServiceAgreementProviderForSE serviceProvider =
  //       Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
  //   serviceProvider.isLoadingPdf(false);
  //   unawaited(Printing.sharePdf(
  //     bytes: mergedBytes,
  //     filename: 'invoice_agreement_$random.pdf',
  //   ));
  // }
  static Future<void> generateAndShareCombinedPdf({
    required BuildContext context,
    required CustomerDetailsModel customerData,
    required String billId,
    required SalesManProvider salesmanPro,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
    required bool showInvoice,
    bool showDeliveryNote = false,
  }) async {
    final mergedPdf = pw.Document();
    final logoImage = await InvoicePdfExport._loadLogoImage();
    final backImageBytes = await rootBundle.load('assets/invoice_backside.png');
    final backImage = backImageBytes.buffer.asUint8List();

    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();
    String getAgreementTitle(String agreementType) {
      switch (agreementType.toUpperCase()) {
        case "CANCEL":
          return "Cl";
        case "LOST":
          return "Ll";
        case "NEW":
          return "Nw";
        case "RETURN":
          return "Rt";
        case "EXTRA":
          return "Ex";
        default:
          return "$agreementType";
      }
    }

    if (showDeliveryNote) {
      final tableItems = _getPdfTableItems(salesmanPro, customerData, isDeliveryNote: true);
      mergedPdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return _buildInvoicePdfPage(
              customerData: customerData,
              billId: billId,
              title: "Delivery Note",
              tableItems: tableItems,
              logoImage: logoImage,
              font: font,
              fontBold: fontBold,
              fontMedium: fontMedium,
            );
          },
        ),
      );
    }

    if (showInvoice) {
      final tableItems = _getPdfTableItems(salesmanPro, customerData, isDeliveryNote: false);
      mergedPdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return _buildInvoicePdfPage(
              customerData: customerData,
              billId: billId,
              title: "Tax Invoice",
              tableItems: tableItems,
              logoImage: logoImage,
              font: font,
              fontBold: fontBold,
              fontMedium: fontMedium,
            );
          },
        ),
      );
    }
    // --- Agreement PDF ---

    mergedPdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                            getAgreementTitle(agreementType) + "$billId",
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
                          if (customerData.trnNumber.isNotEmpty)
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
                    ],
                  ),

                  pw.SizedBox(height: 10),

                  // Items Table
                  _buildItemsTable(salesmanPro, customerData, totalAmount, font,
                      fontBold, fontMedium, agreementType),

                  pw.SizedBox(height: 10),

                  // Agreement Text
                  pw.RichText(
                    text: pw.TextSpan(
                      children: [
                        pw.TextSpan(
                          text:
                              "This is agreed between both parties mentioned here under on the ooooooo",
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.normal,
                          ),
                        ),
                        pw.TextSpan(
                          text:
                              "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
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
                            text: customerData.customerName,
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            )),
                        pw.TextSpan(
                          text: " Shall be called as second party.",
                          style: pw.TextStyle(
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
                    padding: const pw.EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: pw.BoxDecoration(
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                            "Service Day : ${customerData.serviceDay}",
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
    mergedPdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Container(
            width: double.infinity,
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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

    // === Save and Share ===
    final mergedBytes = await mergedPdf.save();
    final random = Random().nextInt(99);
    ServiceAgreementProviderForSE serviceProvider =
        Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
    serviceProvider.isLoadingPdf(false);
    unawaited(Printing.sharePdf(
      bytes: mergedBytes,
      filename: 'invoice_agreement_$random.pdf',
    ));
  }

  static pw.Widget _buildInfoBox1({
    required String titleLeft,
    required String titleRight,
    required String valueLeft,
    required String valueRight,
    required pw.Font font,
    required pw.Font boldFont,
  }) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Column(
        children: [
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            decoration: pw.BoxDecoration(
              color: PdfColors.grey300,
              borderRadius: const pw.BorderRadius.only(
                topLeft: pw.Radius.circular(5),
                topRight: pw.Radius.circular(5),
              ),
            ),
            child: pw.Row(
              children: [
                pw.Expanded(
                    child: pw.Text(titleLeft,
                        style: pw.TextStyle(font: boldFont, fontSize: 10))),
                pw.Expanded(
                  child: pw.Text(titleRight,
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(font: boldFont, fontSize: 10)),
                ),
              ],
            ),
          ),
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: pw.Row(
              children: [
                pw.Expanded(
                    child: pw.Text(valueLeft,
                        style: pw.TextStyle(font: font, fontSize: 10))),
                pw.Expanded(
                  child: pw.Text(valueRight,
                      textAlign: pw.TextAlign.right,
                      style: pw.TextStyle(font: font, fontSize: 10)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _deliveryNoteTable2({
    required SalesManProvider salesmanPro,
    required CustomerDetailsModel customerData,
    required pw.Font font,
    required pw.Font fontMedium,
  }) {
    List<Map<String, dynamic>> itemsList = [];
    // Calculate water quantity excluding coupon payments
    int waterQuantityForInvoice = salesmanPro.dsrSaleCount;
    if (salesmanPro.selectedPaymentTypes.contains("Coupon")) {
      waterQuantityForInvoice =
          salesmanPro.dsrSaleCount - salesmanPro.numberOfCoupons;
    }

    // Add water items
    if (waterQuantityForInvoice > 0) {
      itemsList.add({
        'name': 'Water',
        'type': 'Sale',
        'quantity': waterQuantityForInvoice,
      });
    }

    // Add FOC water
    if (salesmanPro.soldFocBottles > 0) {
      itemsList.add({
        'name': 'FOC Water',
        'type': 'Facility',
        'quantity': salesmanPro.soldFocBottles,
      });
    } else if ((customerData.extraRequestedCount ?? 0) > 0) {
      itemsList.add({
        'name': 'FOC Water',
        'type': 'Facility',
        'quantity': (customerData.extraRequestedCount ?? 0)
      });
    }

    if (salesmanPro.soldMFocBottles > 0) {
      itemsList.add({
        'name': 'M-FOC Water',
        'type': 'Facility',
        'quantity': salesmanPro.soldMFocBottles,
      });
    } else if ((customerData.extraRequestedMFOCCount ?? 0) > 0) {
      itemsList.add({
        'name': 'M-FOC Water',
        'type': 'Facility',
        'quantity': (customerData.extraRequestedMFOCCount ?? 0)
      });
    }

    // Add other products
    for (var item in salesmanPro.getSelectedProductsItems()) {
      itemsList.add({
        'name': item.productName,
        'type': 'Sale',
        'quantity': item.salesCount,
      });
    }
    // ── Pet bottle FOC rows ──
    for (var item
        in salesmanPro.petBottlesWithTissueList.where((e) => e.focCount > 0)) {
      itemsList.add({
        'name': '${item.productName} (FOC)',
        'type': 'FOC',
        'quantity': item.focCount,
      });
    }

    // Add coupons
    for (var coupon
        in salesmanPro.couponsDataList.where((item) => item.isSelected)) {
      itemsList.add({
        'name': coupon.couponName,
        'type': 'Sale',
        'quantity': coupon.selectedQuantity,
      });
    }

    // Add extra agreement items
    for (var item in salesmanPro.getSelectedExtraAgreementItemsForInvoice()) {
      if (item.plans == "Sale") {
        itemsList.add({
          'name': item.productName,
          'type': item.plans,
          'quantity': item.salesCount,
        });
      }
    }

    for (var item in salesmanPro.getSelectedLostAgreementItems()) {
      itemsList.add({
        'name': item.productName,
        'type': item.plans,
        'quantity': item.salesCount,
      });
    }

    if (salesmanPro.fiveGallonLostFacility != 0) {
      itemsList.add({
        'name': 'Five Gallon',
        'type': 'Facility',
        'quantity': salesmanPro.fiveGallonLostFacility,
      });
    }

    for (var item in salesmanPro.getSelectedLostAgreementItems()) {
      if (item.plans == "Sale") {
        itemsList.add({
          'name': item.productName,
          'type': item.plans,
          'quantity': item.salesCount,
        });
      }
    }

    // Build table rows
    final rows = <pw.TableRow>[];
    for (int i = 0; i < itemsList.length; i++) {
      final item = itemsList[i];
      final String name = (item['name'] ?? '').toString();
      final String type = (item['type'] ?? '').toString();
      final dynamic quantityValue = item['quantity'];
      double? qtyNumber;

      if (quantityValue is num) {
        qtyNumber = quantityValue.toDouble();
      } else {
        qtyNumber = double.tryParse(quantityValue?.toString() ?? '');
      }

      final String qtyText = qtyNumber == null
          ? '--'
          : (qtyNumber == qtyNumber.roundToDouble()
              ? qtyNumber.toInt().toString()
              : qtyNumber.toStringAsFixed(2));

      final String description = type.isNotEmpty && type.toUpperCase() != 'SALE'
          ? '$name (${type.toString()})'
          : name;

      rows.add(
        pw.TableRow(
          children: [
            _deliveryNoteCell2((i + 1).toString(), font,
                alignment: pw.TextAlign.center),
            _deliveryNoteCell2(description, fontMedium,
                alignment: pw.TextAlign.center),
            _deliveryNoteCell2(qtyText, font, alignment: pw.TextAlign.center),
          ],
        ),
      );
    }

    // Handle empty state
    if (rows.isEmpty) {
      rows.add(
        pw.TableRow(
          children: [
            _deliveryNoteCell2('-', font, alignment: pw.TextAlign.center),
            _deliveryNoteCell2('No items', font,
                alignment: pw.TextAlign.center),
            _deliveryNoteCell2('-', font, alignment: pw.TextAlign.center),
          ],
        ),
      );
    }

    // Return PDF table
    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 1),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
        left: pw.BorderSide(color: PdfColors.grey, width: 1),
        right: pw.BorderSide(color: PdfColors.grey, width: 1),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.7),
      ),
      columnWidths: const {
        0: pw.FixedColumnWidth(45),
        1: pw.FlexColumnWidth(),
        2: pw.FixedColumnWidth(60),
      },
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            _deliveryNoteHeaderCell2('Sl No', fontMedium),
            _deliveryNoteHeaderCell2('Description', fontMedium),
            _deliveryNoteHeaderCell2('Qty', fontMedium),
          ],
        ),
        ...rows,
      ],
    );
  }

  static pw.Widget _deliveryNoteCell2(String text, pw.Font font,
      {pw.TextAlign alignment = pw.TextAlign.center}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: font,
          fontSize: 8,
          color: PdfColors.black,
        ),
        textAlign: alignment,
      ),
    );
  }

  static pw.Widget _deliveryNoteHeaderCell2(String text, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: font,
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.black,
        ),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  static pw.Widget _buildItemsTableInvoice(
    SalesManProvider salesmanPro,
    CustomerDetailsModel customerData,
    pw.Font font,
    pw.Font fontBold,
    pw.Font fontMedium,
  ) {
    List<Map<String, dynamic>> tableItems = [];

    // Calculate number of coupons
    int waterQuantityForInvoice = salesmanPro.dsrSaleCount;
    if (salesmanPro.selectedPaymentTypes.contains("Coupon")) {
      int totalCouponUnits = salesmanPro.selectedCoupons.fold(
        0,
        (sum, c) => sum + c.redeemedCount,
      );
      waterQuantityForInvoice = salesmanPro.dsrSaleCount - totalCouponUnits;
      if (waterQuantityForInvoice < 0) waterQuantityForInvoice = 0;
    }

    if (waterQuantityForInvoice > 0) {
      tableItems.add(
        {
          'itemName': 'Water',
          'saleType': 'Sale',
          'price': customerData.customerPrice,
          'quantity': waterQuantityForInvoice,
        },
      );
    }
    if (salesmanPro.soldFocBottles > 0) {
      tableItems.add(
        {
          'itemName': 'FOC Water',
          'saleType': 'Facility',
          'price': 0.0,
          'quantity': salesmanPro.soldFocBottles,
        },
      );
    }

    if (salesmanPro.soldMFocBottles > 0) {
      tableItems.add(
        {
          'itemName': 'M-FOC Water',
          'saleType': 'Facility',
          'price': 0.0,
          'quantity': salesmanPro.soldMFocBottles,
        },
      );
    }

    for (var item in salesmanPro.getSelectedProductsItems()) {
      tableItems.add(
        {
          'itemName': item.productName,
          'saleType': "Sale",
          'price': item.price,
          'quantity': item.salesCount,
        },
      );
    }
    // ── Pet bottle FOC rows ──
    for (var item
        in salesmanPro.petBottlesWithTissueList.where((e) => e.focCount > 0)) {
      tableItems.add(
        {
          'itemName': '${item.productName} (FOC)',
          'saleType': 'FOC',
          'price': 0.0,
          'quantity': item.focCount,
        },
      );
    }

    /// coupons
    for (var item
        in salesmanPro.couponsDataList.where((item) => item.isSelected)) {
      tableItems.add(
        {
          'itemName': item.couponName,
          'saleType': "Sale",
          'price': item.couponPrice.toDouble(),
          'quantity': item.selectedQuantity,
        },
      );
    }
    for (var item in salesmanPro.getSelectedExtraAgreementItemsForInvoice()) {
      if (item.plans == "Sale") {
        tableItems.add(
          {
            'itemName': item.productName,
            'saleType': item.plans,
            'price': item.price,
            'quantity': item.salesCount,
          },
        );
      }
    }

    // if (salesmanPro.fiveGallonLostDeposit != 0) {
    //   tableItems.add({
    //     'itemName': 'Five Gallon ',
    //     'saleType':'Deposit',
    //     'price':0.0,
    //     'quantity': salesmanPro.fiveGallonLostDeposit,
    //   });
    // }

    if (salesmanPro.fiveGallonLostFacility != 0) {
      tableItems.add({
        'itemName': 'Five Gallon(Lost)',
        'saleType': 'Facility',
        'price': customerData.fiveGallonBottle.depositPrice,
        'quantity': salesmanPro.fiveGallonLostFacility,
        // (customerData.fiveGallonBottle.depositPrice *
        //     salesmanPro.fiveGallonLostFacility)
        //     .toStringAsFixed(2),
      });
    }

    for (var item in salesmanPro.getSelectedLostAgreementItems()) {
      tableItems.add({
        'itemName': '${item.productName} ',
        'saleType': item.plans,
        'price': item.price,
        'quantity': item.salesCount.toString(),
        // (item.salesCount * item.price).toStringAsFixed(2),
      });
    }

    double subtotalGross = 0.0;
    double subtotalVat = 0.0;
    double subtotalNet = 0.0;
    for (var item in tableItems) {
      double quantity = item['quantity'].toDouble();
      double rate = item['price'];
      double unitPrice =
          customerData.customerTaxCategory == "INCLUDING" ? rate / 1.05 : rate;
      double grossAmount = quantity * unitPrice;
      double vatAmount = grossAmount * 0.05;
      double netAmount = grossAmount + vatAmount;
      subtotalGross += grossAmount;
      subtotalVat += vatAmount;
      subtotalNet += netAmount;
    }

    // Build table
    pw.Table table = pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        left: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        right: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        verticalInside: pw.BorderSide.none,
      ),
      defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,
      children: [
        // Header Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'Sl No',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'Description',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'Quantity',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'Unit Price',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'Gross Amt.',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'VAT',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'VAT Amt.',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'Net Amount',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
          ],
        ),
        // Data Rows
        ...tableItems.asMap().entries.map((entry) {
          int index = entry.key;
          var item = entry.value;
          double quantity = item['quantity'].toDouble();
          double rate = item['price'];
          double unitPrice = customerData.customerTaxCategory == "INCLUDING"
              ? rate / 1.05
              : rate;
          double grossAmount = quantity * unitPrice;
          double vatPercentage = 5.0;
          double vatAmount = grossAmount * (vatPercentage / 100);
          double netAmount = grossAmount + vatAmount;

          return pw.TableRow(
            children: [
              pw.Container(
                alignment: pw.Alignment.center,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(2),
                  child: pw.Text(
                    '${index + 1}',
                    style: pw.TextStyle(font: font, fontSize: 6.5),
                  ),
                ),
              ),
              pw.Container(
                alignment: pw.Alignment.center,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(2),
                  child: pw.Text(
                    '${item['itemName']} (${item['saleType']})',
                    style: pw.TextStyle(font: font, fontSize: 6.5),
                  ),
                ),
              ),
              pw.Container(
                alignment: pw.Alignment.center,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(2),
                  child: pw.Text(
                    '${quantity.toStringAsFixed(0)}',
                    style: pw.TextStyle(font: font, fontSize: 6.5),
                  ),
                ),
              ),
              pw.Container(
                alignment: pw.Alignment.center,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(2),
                  child: pw.Text(
                    unitPrice.toStringAsFixed(2),
                    style: pw.TextStyle(font: font, fontSize: 6.5),
                  ),
                ),
              ),
              pw.Container(
                alignment: pw.Alignment.center,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(2),
                  child: pw.Text(
                    grossAmount.toStringAsFixed(2),
                    style: pw.TextStyle(font: font, fontSize: 6.5),
                  ),
                ),
              ),
              pw.Container(
                alignment: pw.Alignment.center,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(2),
                  child: pw.Text(
                    '${vatPercentage.toStringAsFixed(0)}%',
                    style: pw.TextStyle(font: font, fontSize: 6.5),
                  ),
                ),
              ),
              pw.Container(
                alignment: pw.Alignment.center,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(2),
                  child: pw.Text(
                    vatAmount.toStringAsFixed(2),
                    style: pw.TextStyle(font: font, fontSize: 6.5),
                  ),
                ),
              ),
              pw.Container(
                alignment: pw.Alignment.center,
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(2),
                  child: pw.Text(
                    netAmount.toStringAsFixed(2),
                    style: pw.TextStyle(font: fontBold, fontSize: 6.5),
                  ),
                ),
              ),
            ],
          );
        }).toList(),
        // Subtotal Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.Container(),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  'Subtotal',
                  style: pw.TextStyle(font: fontBold, fontSize: 7),
                ),
              ),
            ),
            pw.Container(),
            pw.Container(),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  subtotalGross.toStringAsFixed(2),
                  style: pw.TextStyle(font: fontBold, fontSize: 6.5),
                ),
              ),
            ),
            pw.Container(),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  subtotalVat.toStringAsFixed(2),
                  style: pw.TextStyle(font: fontBold, fontSize: 6.5),
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              child: pw.Padding(
                padding: const pw.EdgeInsets.all(2),
                child: pw.Text(
                  subtotalNet.toStringAsFixed(2),
                  style: pw.TextStyle(font: fontBold, fontSize: 6.5),
                ),
              ),
            ),
          ],
        ),
      ],
    );

    return pw.Column(
      children: [
        pw.SizedBox(
          width: double.infinity,
          child: table,
        ),
        pw.SizedBox(height: 10),
        pw.Padding(
          padding: const pw.EdgeInsets.only(right: 8),
          child: pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              "Total Amount:     ${subtotalNet.toStringAsFixed(2)} AED",
              style: pw.TextStyle(
                font: fontBold,
                fontSize: 9,
                color: PdfColors.black,
              ),
            ),
          ),
        ),
        pw.SizedBox(height: 5),
      ],
    );
  }

  static pw.Widget _buildItemsTable(
      SalesManProvider salesmanPro,
      CustomerDetailsModel customerData,
      double totalAmount,
      pw.Font font,
      pw.Font fontBold,
      pw.Font fontMedium,
      String agreementType) {
    List<List<String>> tableData = [];

    // Add sales items
    if (salesmanPro.extraFiveGallonDepositQty != 0) {
      tableData.add([
        'Five Gallon ',
        'Deposit',
        customerData.fiveGallonBottle.depositPrice.toStringAsFixed(2),
        salesmanPro.extraFiveGallonDepositQty.toString(),
        (customerData.fiveGallonBottle.depositPrice *
                salesmanPro.extraFiveGallonDepositQty)
            .toStringAsFixed(2),
      ]);
    }

    if (salesmanPro.extraFiveGallonFacilityQty != 0) {
      tableData.add([
        'Five Gallon ',
        'Facility',
        '0',
        salesmanPro.extraFiveGallonFacilityQty.toString(),
        '0',
      ]);
    } else if ((customerData.extraRequestedCount ?? 0) > 0) {
      tableData.add([
        'Five Gallon ',
        'Facility',
        '0',
        customerData.extraRequestedCount.toString(),
        '0',
      ]);
    }

    if ((customerData.extraRequestedMFOCCount ?? 0) > 0) {
      tableData.add([
        'Five Gallon',
        'Facility',
        '0',
        customerData.extraRequestedMFOCCount.toString(),
        '0',
      ]);
    }
    for (var item in salesmanPro.getSelectedExtraAgreementItems().where((item) => item.productStatus != "COUPON_PRODUCT" || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
      if (item.plans == "Facility") {
        tableData.add([
          '${item.productName} ',
          item.plans,
          '0',
          item.salesCount.toStringAsFixed(2),
          '0',
        ]);
      } else if (item.plans == "Sale") {
        tableData.add([
          item.productName,
          item.plans,
          item.plans == "Sale" ? item.price.toStringAsFixed(2) : '0',
          item.salesCount.toString(),
          item.plans == "Sale"
              ? (item.price * item.salesCount).toStringAsFixed(2)
              : '0',
        ]);
      }
    }

    // Add coupon-associated physical hardware to agreement PDF table
    for (var coupon in salesmanPro.couponsDataList.where((c) => c.isSelected && c.couponProducts.isNotEmpty)) {
      coupon.couponProducts.forEach((productId, productData) {
        final pd = productData as Map<String, dynamic>;
        String itemName = pd['NAME'] ?? "Coupon Product";
        double itemPrice = (pd['PRICE'] as num?)?.toDouble() ?? 0.0;
        int itemQty = (pd['QUANTITY'] as num?)?.toInt() ?? 1;

        tableData.add([
          itemName,
          "Sale",
          itemPrice.toStringAsFixed(2),
          itemQty.toString(),
          (itemPrice * itemQty).toStringAsFixed(2),
        ]);
      });
    }

    if (salesmanPro.fiveGallonReturnDeposit != 0) {
      tableData.add([
        'Five Gallon ',
        'Deposit',
        customerData.fiveGallonBottle.depositPrice.toStringAsFixed(2),
        salesmanPro.fiveGallonReturnDeposit.toString(),
        (customerData.fiveGallonBottle.depositPrice *
                salesmanPro.fiveGallonReturnDeposit)
            .toStringAsFixed(2),
      ]);
    }

    if (salesmanPro.fiveGallonReturnFacility != 0) {
      tableData.add([
        'Five Gallon ',
        'Facility',
        '0',
        salesmanPro.fiveGallonReturnFacility.toString(),
        '0',
      ]);
    }

    for (var item in salesmanPro.getSelectedReturnAgreementItems().where((item) => item.productStatus != "COUPON_PRODUCT" || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
      tableData.add([
        '${item.productName} ',
        'Facility',
        '0',
        item.salesCount.toStringAsFixed(2),
        '0',
      ]);
    }

    if (salesmanPro.fiveGallonLostDeposit != 0) {
      tableData.add([
        'Five Gallon ',
        'Deposit',
        '0',
        salesmanPro.fiveGallonLostDeposit.toString(),
        '0',
      ]);
    }

    if (salesmanPro.fiveGallonLostFacility != 0) {
      tableData.add([
        'Five Gallon(Lost)',
        'Facility',
        customerData.fiveGallonBottle.depositPrice.toStringAsFixed(2),
        salesmanPro.fiveGallonLostFacility.toString(),
        (customerData.fiveGallonBottle.depositPrice *
                salesmanPro.fiveGallonLostFacility)
            .toStringAsFixed(2),
      ]);
    }

    for (var item in salesmanPro.getSelectedLostAgreementItems().where((item) => item.productStatus != "COUPON_PRODUCT" || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
      tableData.add([
        '${item.productName} ',
        item.plans,
        item.price.toStringAsFixed(2),
        item.salesCount.toString(),
        (item.salesCount * item.price).toStringAsFixed(2),
      ]);
    }



    if (salesmanPro.isCancelAgreement == "YES") {
      if (customerData.fiveGallonBottle.deposit != 0) {
        tableData.add([
          'Five Gallon ',
          'Deposit',
          customerData.fiveGallonBottle.depositPrice.toStringAsFixed(2),
          customerData.fiveGallonBottle.deposit.toString(),
          (customerData.fiveGallonBottle.depositPrice *
                  customerData.fiveGallonBottle.deposit)
              .toStringAsFixed(2),
        ]);
      }
      if (customerData.fiveGallonBottle.facility != 0) {
        tableData.add([
          'Five Gallon',
          'Facility',
          '0',
          customerData.fiveGallonBottle.facility.toString(),
          '0',
        ]);
      }

      for (var item in salesmanPro.cancelledAccessoriesList) {
        tableData.add([
          '${item.productName} ',
          'Facility',
          item.price.toStringAsFixed(2),
          item.quantity.toString(),
          (item.price * item.quantity).toStringAsFixed(2),
        ]);
      }
    }
    double totalAmountCalc = tableData.fold(0.0, (sum, row) {
      double val = double.tryParse(row[4]) ?? 0.0;
      return sum + val;
    });

    if (tableData.isEmpty) {
      return pw.SizedBox.shrink();
    }
    // Build PDF Table
    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 1),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
        left: pw.BorderSide(color: PdfColors.grey, width: 1),
        right: pw.BorderSide(color: PdfColors.grey, width: 1),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 1),
      ),
      children: [
        // Header Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('ITEM',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('SALE TYPE',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('RATE',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('QTY',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('AMOUNT',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
          ],
        ),
        // Data Rows
        ...tableData.map((itemRow) => pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[0],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[1],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[2],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[3],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text('${itemRow[4]} AED',
                      style: pw.TextStyle(font: fontBold, fontSize: 7)),
                ),
              ],
            )),
        // Total Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.SizedBox(),
            pw.SizedBox(),
            pw.SizedBox(),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(
                  (agreementType == "Extra" || agreementType == "Lost")
                      ? 'Total Amount:'
                      : 'Return Amount:',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('${totalAmountCalc.toStringAsFixed(2)} AED',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
          ],
        ),
      ],
    );
  }

  // static pw.Widget _buildItemsTableInvoice(
  //   SalesManProvider salesmanPro,
  //   CustomerDetailsModel customerData,
  //   pw.Font font,
  //   pw.Font fontBold,
  //   pw.Font fontMedium,
  // ) {
  //   List<List<String>> tableData = [];
  //
  //   // Add sales items
  //   if (salesmanPro.dsrSaleCount > 0) {
  //     tableData.add([
  //       'Water',
  //       'Sale',
  //       customerData.customerPrice.toStringAsFixed(2),
  //       salesmanPro.dsrSaleCount.toString(),
  //       (customerData.customerPrice * salesmanPro.dsrSaleCount)
  //           .toStringAsFixed(2)
  //     ]);
  //   }
  //   if (salesmanPro.soldFocBottles > 0) {
  //     tableData.add([
  //       'FOC Water',
  //       'Facility',
  //      '0.0',
  //       salesmanPro.soldFocBottles.toString(),
  //       '0.0',
  //     ]);
  //   }
  //
  //
  //   // Add five gallon deposit items
  //   // if (salesmanPro.extraFiveGallonDepositQty != 0) {
  //   //   tableData.add([
  //   //     'Five Gallon',
  //   //     'Deposit',
  //   //     (salesmanPro.extraFiveGallonTotalPrice / salesmanPro.extraFiveGallonDepositQty).toStringAsFixed(2),
  //   //     salesmanPro.extraFiveGallonDepositQty.toString(),
  //   //     salesmanPro.extraFiveGallonTotalPrice.toStringAsFixed(2)
  //   //   ]);
  //   // }
  //   // // Add facility items
  //   // if (salesmanPro.extraFiveGallonFacilityQty != 0) {
  //   //   tableData.add([
  //   //     'Five Gallon',
  //   //     'Facility',
  //   //     '0',
  //   //     salesmanPro.extraFiveGallonFacilityQty.toString(),
  //   //     '0'
  //   //   ]);
  //   // }
  //   // Add products items
  //   for (var item in salesmanPro.getSelectedProductsItems()) {
  //     tableData.add([
  //       item.productName,
  //       // item.plans,
  //       "Sale",
  //       item.price.toStringAsFixed(2),
  //       item.salesCount.toString(),
  //       (item.price * item.salesCount).toStringAsFixed(2)
  //     ]);
  //   }
  //
  //   for (var item in salesmanPro.getSelectedExtraAgreementItems()) {
  //     if (item.plans == "Sale") {
  //       tableData.add([
  //         item.productName,
  //         item.plans,
  //         item.plans == "Sale" ? item.price.toStringAsFixed(2) : '0',
  //         item.salesCount.toString(),
  //         item.plans == "Sale"
  //             ? (item.price * item.salesCount).toStringAsFixed(2)
  //             : '0'
  //       ]);
  //     }
  //   }
  //   // if (salesmanPro.fiveGallonReturnDeposit != 0) {
  //   //   tableData.add([
  //   //     'Five Gallon',
  //   //     'Deposit',
  //   //     customerData.fiveGallonBottle.depositPrice.toStringAsFixed(2),
  //   //     salesmanPro.fiveGallonReturnDeposit.toString(),
  //   //     (salesmanPro.fiveGallonReturnDeposit * customerData.fiveGallonBottle.depositPrice).toStringAsFixed(2)
  //   //   ]);
  //   // }
  //   // if (salesmanPro.fiveGallonReturnFacility != 0) {
  //   //   tableData.add([
  //   //     'Five Gallon',
  //   //     'Facility',
  //   //     '0',
  //   //     salesmanPro.fiveGallonReturnFacility.toString(),
  //   //     '0'
  //   //   ]);
  //   // }
  //
  //   for (var item
  //       in salesmanPro.couponsDataList.where((item) => item.isSelected)) {
  //     tableData.add([
  //       item.couponName,
  //       // item.plans,
  //       "Sale",
  //       item.couponPrice.toStringAsFixed(2),
  //       '1',
  //       item.couponPrice.toStringAsFixed(2),
  //     ]);
  //   }
  //
  //   // // Create the table
  //   // return pw.Table.fromTextArray(
  //   //   border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
  //   //   headerDecoration: const pw.BoxDecoration(
  //   //     color: PdfColors.white,
  //   //   ),
  //   //   headerHeight: 20,
  //   //   cellHeight: 18,
  //   //   cellAlignments: {
  //   //     0: pw.Alignment.centerLeft,
  //   //     1: pw.Alignment.center,
  //   //     2: pw.Alignment.center,
  //   //     3: pw.Alignment.center,
  //   //     4: pw.Alignment.center,
  //   //   },
  //   //   headerStyle: pw.TextStyle(
  //   //     color: PdfColors.black,
  //   //     fontSize: 8,
  //   //     fontWeight: pw.FontWeight.bold,
  //   //   ),
  //   //   cellStyle: const pw.TextStyle(
  //   //     color: PdfColors.black,
  //   //     fontSize: 7,
  //   //   ),
  //   //   data: tableData,
  //   // );
  //
  //   double totalAmountCalc = tableData.fold(0.0, (sum, row) {
  //     double val = double.tryParse(row[4]) ?? 0.0;
  //     return sum + val;
  //   });
  //
  //   return pw.Table(
  //     border: const pw.TableBorder(
  //       top: pw.BorderSide(color: PdfColors.grey, width: 0.5),
  //       bottom: pw.BorderSide(color: PdfColors.grey, width: 0.5),
  //       left: pw.BorderSide(color: PdfColors.grey, width: 0.5),
  //       right: pw.BorderSide(color: PdfColors.grey, width: 0.5),
  //       horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.5),
  //     ),
  //     children: [
  //       // Header Row
  //       pw.TableRow(
  //         decoration: const pw.BoxDecoration(color: PdfColors.white),
  //         children: [
  //           pw.Padding(
  //             padding: const pw.EdgeInsets.all(5),
  //             child: pw.Text('ITEM',
  //                 style: pw.TextStyle(font: fontBold, fontSize: 8)),
  //           ),
  //           pw.Padding(
  //             padding: const pw.EdgeInsets.all(5),
  //             child: pw.Text('SALE TYPE',
  //                 style: pw.TextStyle(font: fontBold, fontSize: 8)),
  //           ),
  //           pw.Padding(
  //             padding: const pw.EdgeInsets.all(5),
  //             child: pw.Text('RATE',
  //                 style: pw.TextStyle(font: fontBold, fontSize: 8)),
  //           ),
  //           pw.Padding(
  //             padding: const pw.EdgeInsets.all(5),
  //             child: pw.Text('QTY',
  //                 style: pw.TextStyle(font: fontBold, fontSize: 8)),
  //           ),
  //           pw.Padding(
  //             padding: const pw.EdgeInsets.all(5),
  //             child: pw.Text('TOTAL',
  //                 style: pw.TextStyle(font: fontBold, fontSize: 8)),
  //           ),
  //         ],
  //       ),
  //       // Data Rows
  //       ...tableData.map((itemRow) => pw.TableRow(
  //             children: [
  //               pw.Padding(
  //                 padding: const pw.EdgeInsets.all(5),
  //                 child: pw.Text(itemRow[0],
  //                     style: pw.TextStyle(font: font, fontSize: 7)),
  //               ),
  //               pw.Padding(
  //                 padding: const pw.EdgeInsets.all(5),
  //                 child: pw.Text(itemRow[1],
  //                     style: pw.TextStyle(font: font, fontSize: 7)),
  //               ),
  //               pw.Padding(
  //                 padding: const pw.EdgeInsets.all(5),
  //                 child: pw.Text(itemRow[2],
  //                     style: pw.TextStyle(font: font, fontSize: 7)),
  //               ),
  //               pw.Padding(
  //                 padding: const pw.EdgeInsets.all(5),
  //                 child: pw.Text(itemRow[3],
  //                     style: pw.TextStyle(font: font, fontSize: 7)),
  //               ),
  //               pw.Padding(
  //                 padding: const pw.EdgeInsets.all(5),
  //                 child: pw.Text('${itemRow[4]} AED',
  //                     style: pw.TextStyle(font: fontBold, fontSize: 7)),
  //               ),
  //             ],
  //           )),
  //       // Total Row
  //       pw.TableRow(
  //         decoration: const pw.BoxDecoration(color: PdfColors.white),
  //         children: [
  //           pw.SizedBox(),
  //           pw.SizedBox(),
  //           pw.SizedBox(),
  //           pw.Padding(
  //             padding: const pw.EdgeInsets.all(5),
  //             child: pw.Text('Total Amount:',
  //                 style: pw.TextStyle(font: fontBold, fontSize: 8)),
  //           ),
  //           pw.Padding(
  //             padding: const pw.EdgeInsets.all(5),
  //             child: pw.Text('${totalAmountCalc.toStringAsFixed(2)} AED',
  //                 style: pw.TextStyle(font: fontBold, fontSize: 8)),
  //           ),
  //         ],
  //       ),
  //     ],
  //   );
  // }

  // static Future<void> shareCancelAndLostPdf({
  //   required BuildContext context,
  //   required CustomerDetailsModel customerData,
  //   required String billId,
  //   required SalesManProvider salesmanPro,
  //   required String userPhone,
  // })
  // async {
  //   final mergedPdf = pw.Document();
  //   final logoImage = await InvoicePdfExport._loadLogoImage();
  //   final backImageBytes = await rootBundle.load('assets/invoice_backside.png');
  //   final backImage = backImageBytes.buffer.asUint8List();
  //
  //   final font = await PdfGoogleFonts.interRegular();
  //   final fontBold = await PdfGoogleFonts.interBold();
  //   final fontMedium = await PdfGoogleFonts.interMedium();
  //
  //   mergedPdf.addPage(
  //     pw.Page(
  //       pageFormat: PdfPageFormat.a4,
  //       build: (pw.Context context) {
  //         return pw.AspectRatio(
  //           aspectRatio: 1 / 1.41,
  //           child: pw.Container(
  //             width: double.infinity,
  //             padding:
  //                 const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
  //             decoration: const pw.BoxDecoration(
  //               color: PdfColors.white,
  //               boxShadow: [
  //                 pw.BoxShadow(
  //                   color: PdfColors.grey300,
  //                   blurRadius: 6,
  //                   spreadRadius: 0,
  //                 ),
  //               ],
  //             ),
  //             child: pw.Column(
  //               children: [
  //                 // Header with Logo and Details
  //                 pw.Row(
  //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         logoImage != null
  //                             ? pw.Image(logoImage, width: 50)
  //                             : pw.Container(),
  //                         pw.SizedBox(height: 2),
  //                         pw.Text(
  //                           "Mineral-Water",
  //                           style: pw.TextStyle(
  //                             fontSize: 12,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.SizedBox(height: 3),
  //                         pw.Text(
  //                           "Inside (ICAD - Building #504 - Al Jazair St - 1)",
  //                           style: pw.TextStyle(
  //                             fontSize: 7,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Toll Free 800 50005",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "email: info@rivierawater.com",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         pw.Text(
  //                           "Cancel Agreement",
  //                           style: pw.TextStyle(
  //                             fontSize: 13,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "${customerData.region}-${customerData.route}",
  //                           style: pw.TextStyle(
  //                             fontSize: 11,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           customerData.landMark,
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //
  //                 pw.SizedBox(height: 5),
  //                 pw.Divider(color: PdfColors.grey300),
  //                 pw.SizedBox(height: 5),
  //
  //                 // Customer Information
  //                 pw.Row(
  //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     pw.Expanded(
  //                       child: pw.Column(
  //                         crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                         children: [
  //                           pw.Text(
  //                             customerData.customerName,
  //                             style: pw.TextStyle(
  //                               fontSize: 10,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             customerData.customerId,
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                             maxLines: 1,
  //                           ),
  //                           pw.Text(
  //                             customerData.customerPhone,
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                           pw.Text(
  //                             customerData.email,
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         pw.Text(
  //                           "Building Name  : ${customerData.buildingName}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Building Number: ${customerData.buildingNumber}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Floor Number    : ${customerData.floor}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.Text(
  //                           "Room Number   : ${customerData.roomNumber}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //
  //                         if(customerData.trnNumber.isNotEmpty)
  //
  //                           pw.Text(
  //                             "TRN    : ${customerData.trnNumber}",
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.normal,
  //                             ),
  //                           ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //
  //                 pw.SizedBox(height: 10),
  //
  //                 // Items Table
  //                 lostShareAgreementTable(salesmanPro, customerData, "Cancel",
  //                     font, fontBold, fontMedium),
  //
  //                 pw.SizedBox(height: 10),
  //
  //                 // Agreement Text
  //                 pw.RichText(
  //                   text: pw.TextSpan(
  //                     children: [
  //                       pw.TextSpan(
  //                         text:
  //                             "This is agreed between both parties mentioned here under on the ",
  //                         style: pw.TextStyle(
  //                           fontSize: 8,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.normal,
  //                         ),
  //                       ),
  //                       pw.TextSpan(
  //                         text:
  //                             "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
  //                         style: pw.TextStyle(
  //                           fontSize: 8,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.bold,
  //                         ),
  //                       ),
  //                       pw.TextSpan(
  //                         text:
  //                             " Riviere Mineral Water desalination & filling factory shall be called first party and ",
  //                         style: pw.TextStyle(
  //                           fontSize: 8,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.normal,
  //                         ),
  //                       ),
  //                       pw.TextSpan(
  //                           text: customerData.customerName,
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           )),
  //                       pw.TextSpan(
  //                         text: " Shall be called as second party.",
  //                         style: pw.TextStyle(
  //                           fontSize: 8,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.normal,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //
  //                 pw.SizedBox(height: 15),
  //
  //                 // Customer Signed Verification
  //                 pw.Container(
  //                   width: double.infinity,
  //                   padding: const pw.EdgeInsets.symmetric(
  //                       horizontal: 10, vertical: 6),
  //                   decoration: pw.BoxDecoration(
  //                     borderRadius:
  //                         const pw.BorderRadius.all(pw.Radius.circular(5)),
  //                     border: pw.Border.all(color: PdfColors.grey300),
  //                   ),
  //                   child: pw.Column(
  //                     crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                     children: [
  //                       pw.Text(
  //                         "Customer signed and verified details through OTP",
  //                         style: pw.TextStyle(
  //                           fontSize: 9,
  //                           color: PdfColors.black,
  //                           fontWeight: pw.FontWeight.bold,
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //
  //                 pw.Spacer(),
  //
  //                 // Footer
  //                 pw.Row(
  //                   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                       children: [
  //                         pw.Text(
  //                           "Area Salesman Mob No : $userPhone",
  //                           style: pw.TextStyle(
  //                             fontSize: 7,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                     pw.Column(
  //                       crossAxisAlignment: pw.CrossAxisAlignment.end,
  //                       children: [
  //                         pw.Text(
  //                           "Service Day : ${customerData.serviceDay}",
  //                           style: pw.TextStyle(
  //                             fontSize: 7,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  //
  //   if (salesmanPro.lostAccessoriesList.any((e) => e.salesCount != 0) ||
  //       salesmanPro.lostFacilityFiveGallon != 0 ||
  //       salesmanPro.lostDepositFiveGallon != 0) {
  //     mergedPdf.addPage(
  //       pw.Page(
  //         pageFormat: PdfPageFormat.a4,
  //         build: (pw.Context context) {
  //           return pw.AspectRatio(
  //             aspectRatio: 1 / 1.41,
  //             child: pw.Container(
  //               width: double.infinity,
  //               padding:
  //                   const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
  //                             "Lost Agreement",
  //                             style: pw.TextStyle(
  //                               fontSize: 13,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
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
  //                           if(customerData.trnNumber.isNotEmpty)
  //
  //                             pw.Text(
  //                               "TRN    : ${customerData.trnNumber}",
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 color: PdfColors.black,
  //                                 fontWeight: pw.FontWeight.normal,
  //                               ),
  //                             ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //
  //                   pw.SizedBox(height: 10),
  //
  //                   // Items Table
  //                   lostShareAgreementTable(salesmanPro, customerData, "Lost",
  //                       font, fontBold, fontMedium),
  //
  //                   pw.SizedBox(height: 10),
  //
  //                   // Agreement Text
  //                   pw.RichText(
  //                     text: pw.TextSpan(
  //                       children: [
  //                         pw.TextSpan(
  //                           text:
  //                               "This is agreed between both parties mentioned here under on the ",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.TextSpan(
  //                           // text: "Date of ${DateTime.now().toString()}",
  //                           text:
  //                               "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.bold,
  //                           ),
  //                         ),
  //                         pw.TextSpan(
  //                           text:
  //                               " Riviere Mineral Water desalination & filling factory shall be called first party and ",
  //                           style: pw.TextStyle(
  //                             fontSize: 8,
  //                             color: PdfColors.black,
  //                             fontWeight: pw.FontWeight.normal,
  //                           ),
  //                         ),
  //                         pw.TextSpan(
  //                             text: customerData.customerName,
  //                             style: pw.TextStyle(
  //                               fontSize: 8,
  //                               color: PdfColors.black,
  //                               fontWeight: pw.FontWeight.bold,
  //                             )),
  //                         pw.TextSpan(
  //                           text: " Shall be called as second party.",
  //                           style: pw.TextStyle(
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
  //                     padding: const pw.EdgeInsets.symmetric(
  //                         horizontal: 10, vertical: 6),
  //                     decoration: pw.BoxDecoration(
  //                       borderRadius:
  //                           const pw.BorderRadius.all(pw.Radius.circular(5)),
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
  //   }
  //
  //   mergedPdf.addPage(
  //     pw.Page(
  //       pageFormat: PdfPageFormat.a4,
  //       build: (pw.Context context) {
  //         return pw.Container(
  //           width: double.infinity,
  //           padding:
  //               const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
  //           decoration: pw.BoxDecoration(
  //             image: pw.DecorationImage(
  //               image: pw.MemoryImage(backImage),
  //               fit: pw.BoxFit.cover,
  //             ),
  //           ),
  //           child: pw.Container(),
  //         );
  //       },
  //     ),
  //   );
  //
  //   // === Save and Share ===
  //   final mergedBytes = await mergedPdf.save();
  //   final random = Random().nextInt(99);
  //   ServiceAgreementProviderForSE serviceProvider =
  //       Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
  //   serviceProvider.loadingShareAgreement(false);
  //   unawaited(Printing.sharePdf(
  //     bytes: mergedBytes,
  //     filename: 'Agreements_$random.pdf',
  //   ));
  // }

  static Future<void> shareCancelAndLostPdf({
    required BuildContext context,
    required CustomerDetailsModel customerData,
    required String billId,
    required SalesManProvider salesmanPro,
    required String userPhone,
    String? callType,
  }) async {
    String getAgreementTitle(String agreementType) {
      switch (agreementType.toUpperCase()) {
        case "CANCEL":
          return "Cl";
        case "LOST":
          return "Ll";
        default:
          return "$agreementType";
      }
    }

    final mergedPdf = pw.Document();
    final logoImage = await InvoicePdfExport._loadLogoImage();
    final backImageBytes = await rootBundle.load('assets/invoice_backside.png');
    final backImage = backImageBytes.buffer.asUint8List();

    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();

    bool isLostSelected = salesmanPro.agreementSelectionIndex == 0;
    bool hasLostItems =
        salesmanPro.lostAccessoriesList.any((e) => e.salesCount != 0) ||
            salesmanPro.lostFacilityFiveGallon != 0 ||
            salesmanPro.lostDepositFiveGallon != 0;
    bool isLostAdjustment = (callType ?? "") == "LostAdjustment";
    print("calltype in pdf: $callType");
    if (isLostSelected && hasLostItems) {
      mergedPdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.AspectRatio(
              aspectRatio: 1 / 1.41,
              child: pw.Container(
                width: double.infinity,
                padding:
                    const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                            pw.Text("Mineral-Water",
                                style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.normal)),
                            pw.SizedBox(height: 3),
                            pw.Text(
                                "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                                style: pw.TextStyle(fontSize: 7)),
                            pw.Text("Toll Free 800 50005",
                                style: pw.TextStyle(fontSize: 8)),
                            pw.Text("email: info@rivierawater.com",
                                style: pw.TextStyle(fontSize: 8)),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text("Lost Agreement",
                                style: pw.TextStyle(
                                    fontSize: 13,
                                    fontWeight: pw.FontWeight.bold)),
                            pw.Text(
                              getAgreementTitle("Lost") + "$billId",
                              style: pw.TextStyle(
                                fontSize: 10,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.Text(
                                "${customerData.region}-${customerData.route}",
                                style: pw.TextStyle(fontSize: 11)),
                            pw.Text(customerData.landMark,
                                style: pw.TextStyle(fontSize: 8)),
                          ],
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 5),
                    pw.Divider(color: PdfColors.grey300),
                    pw.SizedBox(height: 5),
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(customerData.customerName,
                                  style: pw.TextStyle(
                                      fontSize: 10,
                                      fontWeight: pw.FontWeight.bold)),
                              pw.Text(customerData.customerId,
                                  style: pw.TextStyle(fontSize: 8),
                                  maxLines: 1),
                              pw.Text(customerData.customerPhone,
                                  style: pw.TextStyle(fontSize: 8)),
                              pw.Text(customerData.email,
                                  style: pw.TextStyle(fontSize: 8)),
                            ],
                          ),
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                                "Building Name  : ${customerData.buildingName}",
                                style: pw.TextStyle(fontSize: 8)),
                            pw.Text(
                                "Building Number: ${customerData.buildingNumber}",
                                style: pw.TextStyle(fontSize: 8)),
                            pw.Text("Floor Number    : ${customerData.floor}",
                                style: pw.TextStyle(fontSize: 8)),
                            pw.Text(
                                "Room Number   : ${customerData.roomNumber}",
                                style: pw.TextStyle(fontSize: 8)),
                            if (customerData.trnNumber.isNotEmpty)
                              pw.Text("TRN    : ${customerData.trnNumber}",
                                  style: pw.TextStyle(fontSize: 8)),
                          ],
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 10),
                    lostShareAgreementTable(
                      salesmanPro,
                      customerData,
                      "Lost",
                      font,
                      fontBold,
                      fontMedium,
                      callType,
                    ),
                    pw.SizedBox(height: 10),
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                              text:
                                  "This is agreed between both parties mentioned here under on the ",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.TextSpan(
                              text:
                                  "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
                              style: pw.TextStyle(
                                  fontSize: 8, fontWeight: pw.FontWeight.bold)),
                          pw.TextSpan(
                              text:
                                  " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.TextSpan(
                              text: customerData.customerName,
                              style: pw.TextStyle(
                                  fontSize: 8, fontWeight: pw.FontWeight.bold)),
                          pw.TextSpan(
                              text: " Shall be called as second party.",
                              style: pw.TextStyle(fontSize: 8)),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 15),
                    pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius:
                            const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Text(
                          "Customer signed and verified details through OTP",
                          style: pw.TextStyle(
                              fontSize: 9, fontWeight: pw.FontWeight.bold)),
                    ),
                    pw.Spacer(),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text("Area Salesman Mob No : $userPhone",
                            style: pw.TextStyle(
                                fontSize: 7, fontWeight: pw.FontWeight.bold)),
                        pw.Text("Service Day : ${customerData.serviceDay}",
                            style: pw.TextStyle(
                                fontSize: 7, fontWeight: pw.FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    }

    // CANCEL PAGE
    mergedPdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                          pw.Text("Mineral-Water",
                              style: pw.TextStyle(
                                  fontSize: 12,
                                  fontWeight: pw.FontWeight.normal)),
                          pw.SizedBox(height: 3),
                          pw.Text(
                              "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                              style: pw.TextStyle(fontSize: 7)),
                          pw.Text("Toll Free 800 50005",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.Text("email: info@rivierawater.com",
                              style: pw.TextStyle(fontSize: 8)),
                        ],
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text("Cancel Agreement",
                              style: pw.TextStyle(
                                  fontSize: 13,
                                  fontWeight: pw.FontWeight.bold)),
                          pw.Text(
                            getAgreementTitle("Cancel") + "$billId",
                            style: pw.TextStyle(
                              fontSize: 10,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.Text(
                              "${customerData.region}-${customerData.route}",
                              style: pw.TextStyle(fontSize: 11)),
                          pw.Text(customerData.landMark,
                              style: pw.TextStyle(fontSize: 8)),
                        ],
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 5),
                  pw.Divider(color: PdfColors.grey300),
                  pw.SizedBox(height: 5),
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Expanded(
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(customerData.customerName,
                                style: pw.TextStyle(
                                    fontSize: 10,
                                    fontWeight: pw.FontWeight.bold)),
                            pw.Text(customerData.customerId,
                                style: pw.TextStyle(fontSize: 8), maxLines: 1),
                            pw.Text(customerData.customerPhone,
                                style: pw.TextStyle(fontSize: 8)),
                            pw.Text(customerData.email,
                                style: pw.TextStyle(fontSize: 8)),
                          ],
                        ),
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                              "Building Name  : ${customerData.buildingName}",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.Text(
                              "Building Number: ${customerData.buildingNumber}",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.Text("Floor Number    : ${customerData.floor}",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.Text("Room Number   : ${customerData.roomNumber}",
                              style: pw.TextStyle(fontSize: 8)),
                          if (customerData.trnNumber.isNotEmpty)
                            pw.Text("TRN    : ${customerData.trnNumber}",
                                style: pw.TextStyle(fontSize: 8)),
                        ],
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 10),
                  lostShareAgreementTable(
                    salesmanPro,
                    customerData,
                    "Cancel",
                    font,
                    fontBold,
                    fontMedium,
                    callType,
                  ),
                  pw.SizedBox(height: 10),
                  pw.RichText(
                    text: pw.TextSpan(
                      children: [
                        pw.TextSpan(
                            text:
                                "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(fontSize: 8)),
                        pw.TextSpan(
                            text:
                                "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
                            style: pw.TextStyle(
                                fontSize: 8, fontWeight: pw.FontWeight.bold)),
                        pw.TextSpan(
                            text:
                                " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                            style: pw.TextStyle(fontSize: 8)),
                        pw.TextSpan(
                            text: customerData.customerName,
                            style: pw.TextStyle(
                                fontSize: 8, fontWeight: pw.FontWeight.bold)),
                        pw.TextSpan(
                            text: " Shall be called as second party.",
                            style: pw.TextStyle(fontSize: 8)),
                      ],
                    ),
                  ),
                  pw.SizedBox(height: 15),
                  pw.Container(
                    width: double.infinity,
                    padding: const pw.EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: pw.BoxDecoration(
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Text(
                        "Customer signed and verified details through OTP",
                        style: pw.TextStyle(
                            fontSize: 9, fontWeight: pw.FontWeight.bold)),
                  ),
                  pw.Spacer(),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text("Area Salesman Mob No : $userPhone",
                          style: pw.TextStyle(
                              fontSize: 7, fontWeight: pw.FontWeight.bold)),
                      pw.Text("Service Day : ${customerData.serviceDay}",
                          style: pw.TextStyle(
                              fontSize: 7, fontWeight: pw.FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    //  Lost items
    if (!isLostSelected && hasLostItems) {
      mergedPdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.AspectRatio(
              aspectRatio: 1 / 1.41,
              child: pw.Container(
                width: double.infinity,
                padding:
                    const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                              "Lost Agreement",
                              style: pw.TextStyle(
                                fontSize: 13,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.Text(
                              getAgreementTitle("Lost") + "$billId",
                              style: pw.TextStyle(
                                fontSize: 10,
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
                            if (customerData.trnNumber.isNotEmpty)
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
                      ],
                    ),

                    pw.SizedBox(height: 10),

                    // Items Table
                    lostShareAgreementTable(
                      salesmanPro,
                      customerData,
                      "Lost",
                      font,
                      fontBold,
                      fontMedium,
                      callType,
                    ),

                    pw.SizedBox(height: 10),

                    // Agreement Text
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text:
                                "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.TextSpan(
                            // text: "Date of ${DateTime.now().toString()}",
                            text:
                                "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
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
                              text: customerData.customerName,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              )),
                          pw.TextSpan(
                            text: " Shall be called as second party.",
                            style: pw.TextStyle(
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
                      padding: const pw.EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius:
                            const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                              "Service Day : ${customerData.serviceDay}",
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
    }

    // Back page
    mergedPdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Container(
            width: double.infinity,
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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

    // Save and Share
    final mergedBytes = await mergedPdf.save();
    final random = Random().nextInt(99);
    ServiceAgreementProviderForSE serviceProvider =
        Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
    serviceProvider.loadingShareAgreement(false);
    unawaited(Printing.sharePdf(
      bytes: mergedBytes,
      filename: 'Agreements_$random.pdf',
    ));
  }

  static pw.Widget lostShareAgreementTable(
    SalesManProvider salesmanPro,
    CustomerDetailsModel customerData,
    String agreementType,
    pw.Font font,
    pw.Font fontBold,
    pw.Font fontMedium,
    String? callType,
  ) {
    List<List<String>> tableData = [];
    bool isLostAdjustment = (callType ?? "") == "LostAdjustment";
    print("callType in tableeeeeeeeeeeeeeeeee: $callType");

    if (agreementType == "Lost") {
      if (salesmanPro.lostDepositFiveGallon != 0) {
        tableData.add([
          'Five Gallon',
          'Deposit',
          '0',
          salesmanPro.lostDepositFiveGallon.toString(),
          '0.0'
        ]);
      }

      if (salesmanPro.lostFacilityFiveGallon != 0) {
        String price =
            customerData.fiveGallonBottle.depositPrice.toStringAsFixed(2);
        String amount = (customerData.fiveGallonBottle.depositPrice *
                salesmanPro.lostFacilityFiveGallon)
            .toStringAsFixed(2);

        tableData.add([
          'Five Gallon',
          'Facility',
          price,
          salesmanPro.lostFacilityFiveGallon.toString(),
          amount,
        ]);
      }

      for (var item in salesmanPro.lostAccessoriesList) {
        if (item.salesCount > 0) {
          String price = isLostAdjustment ? '0' : item.price.toStringAsFixed(2);
          String amount = isLostAdjustment
              ? '0.0'
              : (item.salesCount * item.price).toStringAsFixed(2);

          tableData.add([
            item.productName,
            item.plans,
            price,
            item.salesCount.toString(),
            amount,
          ]);
        }
      }

      if (isLostAdjustment) {
        if (salesmanPro.inHandFiveGallonQty > 0) {
          tableData.add([
            'Five Gallon (Adjusted)',
            'Facility',
            '0',
            salesmanPro.inHandFiveGallonQty.toString(),
            '0.0',
          ]);
        }

        salesmanPro.inHandProductQty.forEach((productId, qty) {
          if (qty > 0) {
            final product = salesmanPro.cancelledAccessoriesList.firstWhere(
              (item) => item.productId == productId,
              orElse: () => ProductsModel(
                  productId: productId,
                  productName: "",
                  price: 0,
                  originalPrice: 0),
            );

            tableData.add([
              '${product.productName} (Adjusted)',
              product.plans,
              '0',
              qty.toString(),
              '0.0',
            ]);
          }
        });
      }
    } else {
      if (salesmanPro.cancelledFacilityFiveGallon != 0) {
        tableData.add([
          'Five Gallon',
          'Facility',
          '0',
          salesmanPro.cancelledFacilityFiveGallon.toString(),
          '0.0',
        ]);
      }
      // Add facility items
      if (salesmanPro.cancelledDepositFiveGallon != 0) {
        tableData.add([
          'Five Gallon',
          'Deposit',
          customerData.fiveGallonBottle.depositPrice.toStringAsFixed(2),
          salesmanPro.cancelledDepositFiveGallon.toString(),
          (customerData.fiveGallonBottle.depositPrice *
                  salesmanPro.cancelledDepositFiveGallon)
              .toStringAsFixed(2)
        ]);
      }
      print("callType in IF section......................: $callType");
      if (callType == "LostAdjustment" || callType == "LostAgreement") {
        print("contesionworkedddddddddddddd");
        for (var item in salesmanPro.cancelledAccessoriesFromAgreement) {
          if (item.quantity > 0 && item.plans == "Facility") {
            tableData.add([
              item.productName,
              item.plans,
              '0',
              item.salesCount.toString(),
              '0.0',
            ]);
          }
        }
      } else {
        for (var item in salesmanPro.cancelledAccessoriesList) {
          print("callType in else section......................: $callType");
          print("ELSEsECTION......................");
          if (item.quantity > 0 && item.plans == "Facility") {
            tableData.add([
              item.productName,
              item.plans,
              '0',
              item.salesCount.toString(),
              '0.0',
            ]);
          }
        }
      }
    }

    double totalAmountCalc = tableData.fold(0.0, (sum, row) {
      double val = double.tryParse(row[4]) ?? 0.0;
      return sum + val;
    });
    if (agreementType == "Lost" && isLostAdjustment) {
      totalAmountCalc = salesmanPro.cancelAgreementLostGrandTotal;
    }
    if (tableData.isEmpty) {
      return pw.SizedBox.shrink();
    }
    // Build PDF Table
    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 1),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
        left: pw.BorderSide(color: PdfColors.grey, width: 1),
        right: pw.BorderSide(color: PdfColors.grey, width: 1),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 1),
      ),
      children: [
        // Header Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('ITEM',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('SALE TYPE',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('RATE',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('QTY',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('AMOUNT',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
          ],
        ),
        // Data Rows
        ...tableData.map((itemRow) => pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[0],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[1],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[2],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[3],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text('${itemRow[4]} AED',
                      style: pw.TextStyle(font: fontBold, fontSize: 7)),
                ),
              ],
            )),

        // Total Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.SizedBox(),
            pw.SizedBox(),
            pw.SizedBox(),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(
                  agreementType == "Lost" ? 'Total Amount:' : 'Return Amount:',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('${totalAmountCalc.toStringAsFixed(2)} AED',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
          ],
        ),
      ],
    );

    // Create the table
    // return pw.Table.fromTextArray(
    //   border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
    //   headerDecoration: const pw.BoxDecoration(
    //     color: PdfColors.white,
    //   ),
    //   headerHeight: 20,
    //   cellHeight: 18,
    //   cellAlignments: {
    //     0: pw.Alignment.centerLeft,
    //     1: pw.Alignment.center,
    //     2: pw.Alignment.center,
    //     3: pw.Alignment.center,
    //   },
    //   headerStyle: pw.TextStyle(
    //     color: PdfColors.black,
    //     fontSize: 8,
    //     fontWeight: pw.FontWeight.bold,
    //   ),
    //   cellStyle: const pw.TextStyle(
    //     color: PdfColors.black,
    //     fontSize: 7,
    //   ),
    //   data: tableData,
    // );
  }
}

class ServiceAgreementsPdfExportInDb {
  static Future<void> shareServiceAgreementForCompletedSale({
    required ServiceAgreementProviderForSalesMan serviceProvider,
    required ServiceAgreementModelForSalesman customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
    required String agreementId,
    required BuildContext context,
    required SummaryDetailsModel summaryData,
  }) async {
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();
    // Create a PDF document
    try {
      final ByteData backImageBytes =
          await rootBundle.load('assets/invoice_backside.png');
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
                padding:
                    const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                              agreementId,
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
                                customerData.customerCode.isNotEmpty
                                    ? customerData.customerCode
                                    : customerData.customerId,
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
                            if (customerData.trn.isNotEmpty)
                              pw.Text(
                                "TRN    : ${customerData.trn}",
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
                    _buildItemsTableCompletedSale(summaryData, totalAmount,
                        font, fontBold, fontMedium, agreementType),

                    pw.SizedBox(height: 10),

                    // Agreement Text
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text:
                                "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.TextSpan(
                            // text: "Date of ${DateTime.now().toString()}",
                            text:
                                "Date of ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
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
                              text: customerData.customerName,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              )),
                          pw.TextSpan(
                            text: " Shall be called as second party.",
                            style: pw.TextStyle(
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
                      padding: const pw.EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius:
                            const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                              "Service Day : ${customerData.serviceDay}",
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
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
      SalesManProvider salesManProvider =
          Provider.of<SalesManProvider>(context, listen: false);
      serviceProvider.isLoadingPdf(false);
      salesManProvider.agreementLoader(false);
      final pdfBytes = await pdf.save();
      await Printing.sharePdf(
          bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
    } catch (e) {
      SalesManProvider salesManProvider =
          Provider.of<SalesManProvider>(context, listen: false);
      salesManProvider.agreementLoader(false);
      serviceProvider.isLoadingPdf(false);
    }
  }

  // Helper method to build the items table
  static pw.Widget _buildItemsTableCompletedSale(
      SummaryDetailsModel agreementData,
      double totalAmount,
      pw.Font font,
      pw.Font fontBold,
      pw.Font fontMedium,
      String agreementType) {
    List<List<String>> tableData = [];
    // Add table headers
    bool isLostAdjustment = agreementData.lostProductsNotGiven != null &&
        agreementData.lostProductsNotGiven!.isNotEmpty;
    print(
        "iscoming,,,,,,,,,,,,,,,,,,${agreementData.fiveGallonBottle.focExtra} MFOC ${agreementData.fiveGallonBottle.mFocExtra}");
    print(agreementData.agreementType);
    print(agreementData.productStatus);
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
      tableData.add([
        agreementType == "Lost" ? 'Five Gallon(Lost)' : 'Five Gallon',
        'Facility',
        agreementType == "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        agreementData.fiveGallonBottle.facility.toString(),
        agreementType == "Lost"
            ? (agreementData.fiveGallonBottle.facility *
                    agreementData.fiveGallonBottle.depositPrice)
                .toStringAsFixed(2)
            : '0.00',
      ]);
    }
    if ((agreementData.fiveGallonBottle.focExtra ?? 0) > 0) {
      tableData.add([
        'FOC Extra',
        'Facility (FOC)',
        agreementType == "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        agreementData.fiveGallonBottle.focExtra.toString(),
        agreementType == "Lost"
            ? (agreementData.fiveGallonBottle.facility *
                    agreementData.fiveGallonBottle.depositPrice)
                .toStringAsFixed(2)
            : '0.00',
      ]);
    } else if (agreementData.focBottles > 0) {
      tableData.add([
        'FOC Extra',
        'Facility (FOC)',
        agreementType == "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        agreementData.focBottles.toString(),
        agreementType == "Lost"
            ? (agreementData.focBottles *
                    agreementData.fiveGallonBottle.depositPrice)
                .toStringAsFixed(2)
            : '0.00',
      ]);
    }
    if ((agreementData.fiveGallonBottle.mFocExtra ?? 0) > 0) {
      tableData.add([
        'Five Gallon',
        'Facility (M-FOC)',
        agreementType == "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        agreementData.fiveGallonBottle.mFocExtra.toString(),
        agreementType == "Lost"
            ? (agreementData.fiveGallonBottle.facility *
                    agreementData.fiveGallonBottle.depositPrice)
                .toStringAsFixed(2)
            : '0.00',
      ]);
    } else if (agreementData.mFocBottles > 0) {
      tableData.add([
        'Five Gallon',
        'Facility (M-FOC)',
        agreementType == "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        agreementData.mFocBottles.toString(),
        agreementType == "Lost"
            ? (agreementData.mFocBottles *
                    agreementData.fiveGallonBottle.depositPrice)
                .toStringAsFixed(2)
            : '0.00',
      ]);
    }
    for (var item in agreementData.products.values.where((item) => item.productStatus != "COUPON_PRODUCT" || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
      if (agreementType == "Extra") {
        if (item.productCategory == "Accessories") {
          tableData.add([
            item.agreementType == "FOC"
                ? "${item.productName} Foc"
                : item.productName,
            item.plans,
            item.plans == "Facility" ? '0' : item.price.toStringAsFixed(2),
            item.quantity.toString(),
            item.plans == "Facility"
                ? '0.0'
                : (item.price * item.quantity).toStringAsFixed(2),
          ]);
        }
      } else {
        if (item.productCategory == "Accessories" &&
            (item.plans == "Facility" ||
                item.productName == "Service Cooler")) {
          tableData.add([
            item.agreementType == "FOC"
                ? "${item.productName} Foc"
                : item.productName,
            item.plans,
            agreementType == "Lost" ? item.price.toStringAsFixed(2) : '0',
            item.quantity.toString(),
            agreementType == "Lost"
                ? (item.price * item.quantity).toStringAsFixed(2)
                : '0.0',
          ]);
        }
      }
    }

    if (agreementType == "Lost" && isLostAdjustment) {
      if (agreementData.lostProductsNotGiven!.containsKey("FIVE_GALLON")) {
        var fiveGallonNotGiven =
            agreementData.lostProductsNotGiven!["FIVE_GALLON"];
        int adjustedQty = fiveGallonNotGiven["QUANTITY"] ?? 0;

        if (adjustedQty > 0) {
          tableData.add([
            'Five Gallon (Adjusted)',
            'Facility',
            '0',
            adjustedQty.toString(),
            '0.00',
          ]);
        }
      }

      // Accessories (Adjusted)
      agreementData.lostProductsNotGiven!.forEach((key, value) {
        if (key != "FIVE_GALLON") {
          int adjustedQty = value["QUANTITY"] ?? 0;
          String productName = value["PRODUCT_NAME"] ?? "";

          if (adjustedQty > 0) {
            tableData.add([
              '$productName (Adjusted)',
              'Facility',
              '0',
              adjustedQty.toString(),
              '0.00',
            ]);
          }
        }
      });
    }

    // double totalAmountCalc = tableData.fold(0.0, (sum, row) {
    //   double val = double.tryParse(row[4]) ?? 0.0;
    //   return sum + val;
    // });
    double totalAmountCalc = tableData.fold(0.0, (sum, row) {
      double val = double.tryParse(row[4]) ?? 0.0;
      return sum + val;
    });

    if (agreementType == "Lost" && isLostAdjustment) {
      double adjustedAmount = 0.0;
      if (agreementData.lostProductsNotGiven!.containsKey("FIVE_GALLON")) {
        int notGivenQty =
            agreementData.lostProductsNotGiven!["FIVE_GALLON"]["QUANTITY"] ?? 0;
        adjustedAmount =
            notGivenQty * agreementData.fiveGallonBottle.depositPrice;
      }
      totalAmountCalc = totalAmountCalc - adjustedAmount;
    }

    // Build PDF Table
    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        left: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        right: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.5),
      ),
      children: [
        // Header Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('ITEM',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('SALE TYPE',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('RATE',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('QTY',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('AMOUNT',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
          ],
        ),
        // Data Rows
        ...tableData.map((itemRow) => pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[0],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[1],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[2],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[3],
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text('${itemRow[4]} AED',
                      style: pw.TextStyle(font: fontBold, fontSize: 7)),
                ),
              ],
            )),
        if (agreementData.agreementType.toUpperCase() == "EXTRA" &&
            agreementData.productStatus.toUpperCase() == 'STAND BY')
          pw.TableRow(
            decoration: const pw.BoxDecoration(color: PdfColors.white),
            children: [
              pw.Padding(
                padding: const pw.EdgeInsets.all(8),
                child: pw.Text(
                  "Stand By ..",
                  style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 9,
                    color: PdfColors.black,
                  ),
                ),
              ),
              pw.SizedBox(), // SALE TYPE
              pw.SizedBox(), // RATE
              pw.SizedBox(), // QTY
              pw.SizedBox(), // AMOUNT
            ],
          ),
        // Total Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.SizedBox(),
            pw.SizedBox(),
            pw.SizedBox(),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(
                  (agreementType == "Extra" || agreementType == "Lost")
                      ? 'Total Amount:'
                      : 'Return Amount:',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('${totalAmountCalc.toStringAsFixed(2)} AED',
                  style: pw.TextStyle(font: fontBold, fontSize: 8)),
            ),
          ],
        ),
      ],
    );
  }

  ///for preview
  static Future<Uint8List> previewServiceAgreementForCompletedSale({
    required BuildContext context,
    required ServiceAgreementProviderForSalesMan serviceProvider,
    required ServiceAgreementModelForSalesman customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
    required String agreementId,
    required SummaryDetailsModel summaryData,
  }) async {
    try {
      print(agreementId);
      print("agreementId");
      // Load backside image for page 2
      final ByteData backImageBytes =
          await rootBundle.load('assets/invoice_backside.png');
      final Uint8List backImage = backImageBytes.buffer.asUint8List();

      final pdf = pw.Document();
      final logoImage = await _loadLogoImage();
      final font = await PdfGoogleFonts.interRegular();
      final fontBold = await PdfGoogleFonts.interBold();
      final fontMedium = await PdfGoogleFonts.interMedium();
      // First page
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.AspectRatio(
              aspectRatio: 1 / 1.41,
              child: pw.Container(
                width: double.infinity,
                padding:
                    const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                              agreementId,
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
                                customerData.customerCode.isNotEmpty
                                    ? customerData.customerCode
                                    : customerData.customerId,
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
                              if (customerData.trn.isNotEmpty)
                                pw.Text(
                                  "TRN    : ${customerData.trn}",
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
                                  fontSize: 8, color: PdfColors.black),
                            ),
                            pw.Text(
                              "Building Number: ${customerData.buildingNumber}",
                              style: pw.TextStyle(
                                  fontSize: 8, color: PdfColors.black),
                            ),
                            pw.Text(
                              "Floor Number    : ${customerData.floor}",
                              style: pw.TextStyle(
                                  fontSize: 8, color: PdfColors.black),
                            ),
                            pw.Text(
                              "Room Number   : ${customerData.roomNumber}",
                              style: pw.TextStyle(
                                  fontSize: 8, color: PdfColors.black),
                            ),
                          ],
                        ),
                      ],
                    ),

                    pw.SizedBox(height: 10),

                    // Items Table
                    _buildItemsTableCompletedSale(summaryData, totalAmount,
                        font, fontBold, fontMedium, agreementType),

                    pw.SizedBox(height: 10),

                    // Agreement Text
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          const pw.TextSpan(
                            text:
                                "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(
                                fontSize: 8, color: PdfColors.black),
                          ),
                          pw.TextSpan(
                            // text: "Date of ${DateTime.now().toString()}",
                            text:
                                "Date of ${DateFormat('dd MM yy').format(summaryData.addedDate)}",
                            style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold),
                          ),
                          pw.TextSpan(
                            text:
                                " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                            style: pw.TextStyle(
                                fontSize: 8, color: PdfColors.black),
                          ),
                          pw.TextSpan(
                            text: customerData.customerName,
                            style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold),
                          ),
                          pw.TextSpan(
                            text: " Shall be called as second party.",
                            style: pw.TextStyle(
                                fontSize: 8, color: PdfColors.black),
                          ),
                        ],
                      ),
                    ),

                    pw.SizedBox(height: 15),

                    // Customer Signed Verification
                    pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius:
                            const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                                fontWeight: pw.FontWeight.bold),
                          ),
                        ],
                      ),
                    ),

                    pw.Spacer(),

                    // Footer
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          "Area Salesman Mob No : $userPhone",
                          style: pw.TextStyle(
                              fontSize: 7,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold),
                        ),
                        pw.Text(
                          "Service Day : ${customerData.serviceDay}",
                          style: pw.TextStyle(
                              fontSize: 7,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold),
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

      // Second page (background)
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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

      // Return PDF bytes for preview
      return await pdf.save();
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> shareServiceAgreementPdf({
    required ServiceAgreementProviderForSalesMan serviceProvider,
    required ServiceAgreementModelForSalesman customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
    required BuildContext context,
  }) async {
    // Create a PDF document
    try {
      final ByteData backImageBytes =
          await rootBundle.load('assets/invoice_backside.png');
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
                padding:
                    const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                              customerData.agreementId,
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
                            if (customerData.trn.isNotEmpty)
                              pw.Text(
                                "TRN    : ${customerData.trn}",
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
                        borderRadius:
                            const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Column(
                        children: [
                          _buildItemsTable(
                              customerData, totalAmount, agreementType),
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
                            text:
                                "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.TextSpan(
                            // text: "Date of ${DateTime.now().toString()}",
                            text:
                                "Date of ${DateFormat('dd MM yy').format(DateTime.now())}",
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
                              text: customerData.customerName,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              )),
                          pw.TextSpan(
                            text: " Shall be called as second party.",
                            style: pw.TextStyle(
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
                      padding: const pw.EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius:
                            const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                              "Service Day : ${customerData.serviceDay}",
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
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
      SalesManProvider salesManProvider =
          Provider.of<SalesManProvider>(context, listen: false);
      serviceProvider.isLoadingPdf(false);
      salesManProvider.agreementLoader(false);
      await Printing.sharePdf(
          bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
    } catch (e) {
      SalesManProvider salesManProvider =
          Provider.of<SalesManProvider>(context, listen: false);
      salesManProvider.agreementLoader(false);
      serviceProvider.isLoadingPdf(false);
    }
  }

  static Future<Uint8List> previewServiceAgreementPdfHome({
    required BuildContext context,
    required ServiceAgreementProviderForSalesMan serviceProvider,
    required ServiceAgreementModelForSalesmanager customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
  }) async {
    try {
      final ByteData backImageBytes =
          await rootBundle.load('assets/invoice_backside.png');
      final Uint8List backImage = backImageBytes.buffer.asUint8List();
      final pdf = pw.Document();
      final logoImage = await _loadLogoImage();
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.AspectRatio(
                aspectRatio: 1 / 1.41,
                child: pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.symmetric(
                      horizontal: 10, vertical: 20),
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
                                customerData.agreementId,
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
                              if (customerData.trn.isNotEmpty)
                                pw.Text(
                                  "TRN    : ${customerData.trn}",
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
                      pw.Container(
                        padding: const pw.EdgeInsets.all(1),
                        decoration: pw.BoxDecoration(
                          borderRadius:
                              const pw.BorderRadius.all(pw.Radius.circular(5)),
                          border: pw.Border.all(color: PdfColors.grey300),
                        ),
                        child: pw.Column(
                          children: [
                            _buildItemsTableHome(
                                customerData, totalAmount, agreementType),
                            pw.SizedBox(height: 10),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 10),
                      pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text:
                                  "This is agreed between both parties mentioned here under on the ",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                            pw.TextSpan(
                              text:
                                  "Date of ${DateFormat('dd MM yy').format(DateTime.now())}",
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
                              text: customerData.customerName,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.TextSpan(
                              text: " Shall be called as second party.",
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 15),
                      pw.Container(
                        width: double.infinity,
                        padding: const pw.EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: pw.BoxDecoration(
                          borderRadius:
                              const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                                "Service Day : ${customerData.serviceDay}",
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
                ));
          },
        ),
      );
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
      return await pdf.save();
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> shareServiceAgreementPdfHome({
    required ServiceAgreementProviderForSalesMan serviceProvider,
    required ServiceAgreementModelForSalesmanager customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
    required BuildContext context,
  }) async {
    // Create a PDF document
    try {
      final ByteData backImageBytes =
          await rootBundle.load('assets/invoice_backside.png');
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
                padding:
                    const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                              customerData.agreementId,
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
                            if (customerData.trn.isNotEmpty)
                              pw.Text(
                                "TRN    : ${customerData.trn}",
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
                        borderRadius:
                            const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Column(
                        children: [
                          _buildItemsTableHome(
                              customerData, totalAmount, agreementType),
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
                            text:
                                "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.TextSpan(
                            // text: "Date of ${DateTime.now().toString()}",
                            text:
                                "Date of ${DateFormat('dd MM yy').format(DateTime.now())}",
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
                              text: customerData.customerName,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              )),
                          pw.TextSpan(
                            text: " Shall be called as second party.",
                            style: pw.TextStyle(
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
                      padding: const pw.EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius:
                            const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                              "Service Day : ${customerData.serviceDay}",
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
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
      SalesManProvider salesManProvider =
          Provider.of<SalesManProvider>(context, listen: false);
      serviceProvider.isLoadingPdf(false);
      salesManProvider.agreementLoader(false);
      await Printing.sharePdf(
          bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
    } catch (e) {
      SalesManProvider salesManProvider =
          Provider.of<SalesManProvider>(context, listen: false);
      salesManProvider.agreementLoader(false);
      serviceProvider.isLoadingPdf(false);
    }
  }

  // Helper method to build the items table
  static pw.Widget _buildItemsTable(
      ServiceAgreementModelForSalesman agreementData,
      double totalAmount,
      String agreementType) {
    List<List<String>> tableData = [];
    print("Agreement Type in Table: $agreementType");
    bool hasStandByProduct = agreementData.products.values
        .any((item) => item.productStatus == "Stand By");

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
          facilityAmount =
              remainingBottles * agreementData.fiveGallonBottle.depositPrice;
          actualQuantity = remainingBottles;
        }
      }

      tableData.add([
        'Five Gallon',
        'Facility',
        agreementType == "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        (agreementData.fiveGallonBottle.facility + agreementData.mfocBottles)
            .toString(),
        agreementType == "Lost" ? facilityAmount.toStringAsFixed(2) : '0.00',
      ]);
    }

    if (agreementData.focBottles != 0) {
      tableData.add([
        'Foc bottle',
        'Facility',
        '0',
        agreementData.focBottles.toString(),
        '0.00',
      ]);
    }
    if (agreementData.mfocBottles != 0) {
      tableData.add([
        'M-Foc bottle',
        'Facility',
        '0',
        agreementData.mfocBottles.toString(),
        '0.00',
      ]);
    }
    for (var item in agreementData.products.values) {
      if (item.productCategory == "Pet Bottles") {
        // tableData.add([
        //   item.productName,
        //   item.plans ?? "One Time",
        //   item.price.toStringAsFixed(2),
        //   item.quantity.toString(),
        //   (item.price * item.quantity).toStringAsFixed(2),
        // ]);

        continue; // Skip Pet Bottles
      }
    }
    for (var item in agreementData.products.values) {
      if (agreementType == 'New' || agreementType == 'Extra') {
        if (item.productCategory == "Accessories") {
          tableData.add([
            item.productName,
            item.plans ?? "",
            item.plans == "Facility" ? '0' : item.price.toStringAsFixed(2),
            item.quantity.toString(),
            item.plans == "Facility"
                ? '0.0'
                : (item.price * item.quantity).toStringAsFixed(2),
          ]);
        }
      } else {
        if (item.productCategory == "Accessories" &&
            item.plans == "Facility" &&
            item.productName != "Service Cooler") {
          double accessoryAmount = 0.0;

          if (agreementType == "Lost") {
            if (item.lostQuantity == item.quantity) {
              accessoryAmount = 0.0;
            } else {
              int remainingQty = item.quantity - item.lostQuantity;
              accessoryAmount = remainingQty * item.price;
            }
          }

          tableData.add([
            item.productName,
            item.plans ?? "",
            agreementType == "Lost" ? item.price.toStringAsFixed(2) : '0',
            item.quantity.toString(),
            agreementType == "Lost"
                ? accessoryAmount.toStringAsFixed(2)
                : '0.0',
          ]);
        }
      }
    }
    for (var item in agreementData.products.values) {
      if (item.productStatus == "Stand By" && agreementType == "Return") {
        tableData.add([
          item.productName,
          item.plans ?? "",
          '0',
          item.quantity.toString(),
          '0.00',
        ]);
      }
    }
    if (agreementType == "Lost") {
      bool hasLostProductsNotGiven =
          agreementData.lostProductsNotGiven != null &&
              agreementData.lostProductsNotGiven!.isNotEmpty;

      if (hasLostProductsNotGiven) {
        if (agreementData.lostProductsNotGiven!.containsKey("FIVE_GALLON")) {
          var fiveGallonNotGiven =
              agreementData.lostProductsNotGiven!["FIVE_GALLON"];
          int adjustedQty = fiveGallonNotGiven["QUANTITY"] ?? 0;

          if (adjustedQty > 0) {
            tableData.add([
              'Five Gallon (Adjusted)',
              'Facility',
              '0',
              adjustedQty.toString(),
              '0.00',
            ]);
          }
        }

        agreementData.lostProductsNotGiven!.forEach((key, value) {
          if (key != "FIVE_GALLON") {
            int adjustedQty = value["QUANTITY"] ?? 0;
            String productName = value["PRODUCT_NAME"] ?? "";

            if (adjustedQty > 0) {
              tableData.add([
                '$productName (Adjusted)',
                'Facility',
                '0',
                adjustedQty.toString(),
                '0.00',
              ]);
            }
          }
        });
      }
    }
    double totalAmountCalc = tableData.fold(0.0, (sum, row) {
      double val = double.tryParse(row[4]) ?? 0.0;
      return sum + val;
    });

    // Build PDF Table
    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        left: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        right: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.5),
      ),
      children: [
        // Header Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('ITEM',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('SALE TYPE',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('RATE',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('QTY',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('AMOUNT',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
          ],
        ),
        // Data Rows
        ...tableData.map((itemRow) => pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[0],
                      style: const pw.TextStyle(fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[1],
                      style: const pw.TextStyle(fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[2],
                      style: const pw.TextStyle(fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[3],
                      style: const pw.TextStyle(fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text('${itemRow[4]} AED',
                      style: pw.TextStyle(
                          fontSize: 7, fontWeight: pw.FontWeight.bold)),
                ),
              ],
            )),
        if (agreementType == "Extra" && hasStandByProduct)
          pw.TableRow(
            decoration: const pw.BoxDecoration(color: PdfColors.white),
            children: [
              pw.Padding(
                padding: const pw.EdgeInsets.all(5),
                child: pw.Text(
                  'Stand By',
                  style:
                      pw.TextStyle(fontSize: 5, fontWeight: pw.FontWeight.bold),
                ),
              ),
              pw.SizedBox(),
              pw.SizedBox(),
              pw.SizedBox(),
              pw.SizedBox(),
            ],
          ),
        // Total Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.SizedBox(),
            pw.SizedBox(),
            pw.SizedBox(),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('Total Amount:',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('${totalAmountCalc.toStringAsFixed(2)} AED',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
          ],
        ),
      ],
    );
  }
  // static pw.Widget _buildItemsTable(
  //     ServiceAgreementModelForSalesman agreementData,
  //     double totalAmount,
  //     String agreementType) {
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
  //     border: const pw.TableBorder(
  //         horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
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

  static pw.Widget _buildItemsTableHome(
      ServiceAgreementModelForSalesmanager agreementData,
      double totalAmount,
      String agreementType) {
    List<List<String>> tableData = [];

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
      tableData.add([
        'Five Gallon',
        'Facility',
        agreementType == "Lost"
            ? agreementData.fiveGallonBottle.depositPrice.toStringAsFixed(2)
            : '0',
        agreementData.fiveGallonBottle.facility.toString(),
        agreementType == "Lost"
            ? (agreementData.fiveGallonBottle.facility *
                    agreementData.fiveGallonBottle.depositPrice)
                .toStringAsFixed(2)
            : '0.00',
      ]);
    }
    if (agreementData.focBottles != 0) {
      tableData.add([
        'Foc bottle',
        'Facility',
        '0',
        agreementData.focBottles.toString(),
        '0.00',
      ]);
    }

    for (var product in agreementData.products.values) {
      final dynamic item = product;
      final category = item is ProductsModel
          ? item.productCategory
          : item["productCategory"];
      final plans =
          item is ProductsModel ? item.plans : (item["plans"] ?? item["PLAN"]);
      final price = item is ProductsModel
          ? item.price
          : (item["price"] ?? item["PRICE"] ?? 0).toDouble();
      final quantity = item is ProductsModel
          ? item.quantity
          : (item["quantity"] ?? item["QUANTITY"] ?? 0) as int;

      if (category == "Accessories" && plans == "Facility") {
        tableData.add([
          item is ProductsModel
              ? item.productName
              : (item["productName"] ?? ""),
          plans ?? "",
          agreementType == "Lost" ? price.toStringAsFixed(2) : '0',
          quantity.toString(),
          agreementType == "Lost"
              ? (price * quantity).toStringAsFixed(2)
              : '0.0',
        ]);
      }
    }

    double totalAmountCalc = tableData.fold(0.0, (sum, row) {
      double val = double.tryParse(row[4]) ?? 0.0;
      return sum + val;
    });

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
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('ITEM',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('SALE TYPE',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('RATE',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('QTY',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('AMOUNT',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
          ],
        ),
        ...tableData.map((itemRow) => pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[0],
                      style: const pw.TextStyle(fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[1],
                      style: const pw.TextStyle(fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[2],
                      style: const pw.TextStyle(fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text(itemRow[3],
                      style: const pw.TextStyle(fontSize: 7)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Text('${itemRow[4]} AED',
                      style: pw.TextStyle(
                          fontSize: 7, fontWeight: pw.FontWeight.bold)),
                ),
              ],
            )),
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.SizedBox(),
            pw.SizedBox(),
            pw.SizedBox(),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(
                  (agreementType == "Extra" || agreementType == "Lost")
                      ? 'Total Amount:'
                      : 'Return Amount:',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('${totalAmountCalc.toStringAsFixed(2)} AED',
                  style: pw.TextStyle(
                      fontSize: 8, fontWeight: pw.FontWeight.bold)),
            ),
          ],
        ),
      ],
    );
  }

  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/agitha.png');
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
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
                            style: const pw.TextStyle(
                                fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "Desalination & Filling Factory ",
                            style: const pw.TextStyle(
                                fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "Toll Free 800 50005",
                            style: const pw.TextStyle(
                                fontSize: 8, color: PdfColors.black),
                          ),
                          pw.Text(
                            "E-mail: info@rivierewater.com",
                            style: const pw.TextStyle(
                                fontSize: 8, color: PdfColors.black),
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
                              "${customerData.region},${customerData.route},${customerData.buildingName},${customerData.buildingNumber},${customerData.floor},${customerData.roomNumber},",
                              style: const pw.TextStyle(
                                  fontSize: 8, color: PdfColors.black),
                              maxLines: 1,
                            ),
                            pw.Text(
                              customerData.customerPhone,
                              style: const pw.TextStyle(
                                  fontSize: 8, color: PdfColors.black),
                            ),
                            pw.Text(
                              customerData.email,
                              style: const pw.TextStyle(
                                  fontSize: 8, color: PdfColors.black),
                            ),
                            pw.SizedBox(height: 5),
                            pw.Text(
                              'Invoice No          : $billId',
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold),
                            ),
                            pw.Text(
                              // 'Payment Mode  : ${salesmanPro.selectedSalePaymentType}',
                              'Payment Mode  : ${summaryData.paymentsTypes.join(", ")}',
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold),
                            ),
                            pw.Text(
                              'Date & Time       : ${outputDateTimeInvoiceFormat.format(summaryData.addedDate)}',
                              style: pw.TextStyle(
                                  fontSize: 10, fontWeight: pw.FontWeight.bold),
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
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      children: [
                        invoiceItemsTable(
                            summaryData, customerData, agreementType),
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
    await Printing.sharePdf(
        bytes: pdfBytes, filename: 'invoice$randomNumber.pdf');
    SalesManProvider salesManProvider =
        Provider.of<SalesManProvider>(context, listen: false);
    salesManProvider.invoiceLoader(false);
  }

  static pw.Widget invoiceItemsTable(SummaryDetailsModel summaryData,
      CustomerDetailsModel customerData, String agreementType) {
    List<List<String>> tableData = [];
    // Add table headers
    tableData.add(["ITEM", "SALE TYPE", "PRICE", "QTY", "TOTAL"]);
    // Add sales items
    if (summaryData.dsrBottles > 0 &&
        (agreementType == "NEW" || agreementType == "EXTRA")) {
      tableData.add([
        'Water',
        'Sale',
        customerData.customerPrice.toStringAsFixed(2),
        summaryData.dsrBottles.toString(),
        (customerData.customerPrice * summaryData.dsrBottles).toStringAsFixed(2)
      ]);
    }
    // Add five gallon deposit items
    if (summaryData.fiveGallonBottle.deposit != 0) {
      tableData.add([
        'Five Gallon ',
        'Deposit',
        (customerData.fiveGallonBottle.depositPrice).toStringAsFixed(2),
        customerData.fiveGallonBottle.deposit.toString(),
        (customerData.fiveGallonBottle.depositPrice *
                customerData.fiveGallonBottle.deposit)
            .toStringAsFixed(2)
      ]);
    }
    // Add facility items
    if (summaryData.fiveGallonBottle.facility != 0) {
      tableData.add([
        'Five Gallon',
        'Facility',
        agreementType == "LOST"
            ? customerData.fiveGallonBottle.depositPrice.toString()
            : '0',
        customerData.fiveGallonBottle.facility.toString(),
        agreementType == "LOST"
            ? (customerData.fiveGallonBottle.depositPrice *
                    customerData.fiveGallonBottle.facility)
                .toString()
            : '0'
      ]);
    }
    // Add products items
    for (var item in summaryData.products.values) {
      tableData.add([
        item.productName,
        item.productCategory == "Accessories" ? item.plans : "Sale",
        item.price.toStringAsFixed(2),
        item.quantity.toString(),
        (item.price * item.quantity).toStringAsFixed(2)
      ]);
    }

    // Create the table
    return pw.Table.fromTextArray(
      border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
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
    bool showDeliveryNote = false,
  }) async {
    final pdfBytes = await generateInvoicePdfBytes(
        context: context,
        customerData: customerData,
        billId: billId,
        totalAmount: totalAmount,
        summaryData: summaryData,
        agreementType: agreementType,
        showDeliveryNote: showDeliveryNote);

    final randomNumber = Random().nextInt(99);

    // Share the PDF using Printing package
    await Printing.sharePdf(
        bytes: pdfBytes, filename: 'invoice$randomNumber.pdf');
    SalesManProvider salesManProvider =
        Provider.of<SalesManProvider>(context, listen: false);
    salesManProvider.invoiceLoader(false);
  }

  ///preview invoice pdf
  static Future<void> previewInvoiceForCompleteSale({
    required BuildContext context,
    required CustomerDetailsModel customerData,
    required String billId,
    required double totalAmount,
    required SummaryDetailsModel summaryData,
    required String agreementType,
  }) async {
    final pdf = pw.Document();
    final logoImage =
        await _loadLogoImage(); // same as in your original function
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();
    // Build PDF content (same as your download function)
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
                            "Tax Invoice",
                            style: pw.TextStyle(
                              fontSize: 14,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 3),
                          pw.Text("TRN: 100264623800003",
                              style: pw.TextStyle(fontSize: 11)),
                        ],
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          if (logoImage != null) pw.Image(logoImage, width: 80),
                          pw.SizedBox(height: 2),
                          pw.Text("Mineral-Water",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.Text("Desalination & Filling Factory",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.Text("Toll Free 800 50005",
                              style: pw.TextStyle(fontSize: 8)),
                          pw.Text("E-mail: info@rivierewater.com",
                              style: pw.TextStyle(fontSize: 8)),
                        ],
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 5),
                  pw.Divider(color: PdfColors.grey300),
                  pw.SizedBox(height: 5),

                  // Bill to and Date/Invoice section
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      // Bill to section (left)
                      pw.Expanded(
                        flex: 3,
                        child: pw.Container(
                          padding: const pw.EdgeInsets.all(8),
                          decoration: pw.BoxDecoration(
                            border:
                                pw.Border.all(color: PdfColors.grey, width: 1),
                            borderRadius: const pw.BorderRadius.all(
                                pw.Radius.circular(5)),
                          ),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                'Bill to:',
                                style: pw.TextStyle(
                                  fontSize: 9,
                                  fontWeight: pw.FontWeight.bold,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.SizedBox(height: 5),
                              pw.Text(
                                customerData.customerName,
                                style: pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                  fontWeight: pw.FontWeight.bold,
                                ),
                              ),
                              pw.Text(
                                "${customerData.region}, Route ${customerData.route}",
                                style: const pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                "${customerData.buildingName}, ${customerData.buildingNumber}",
                                style: const pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                "Floor: ${customerData.floor}, Room: ${customerData.roomNumber}",
                                style: const pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                customerData.customerPhone,
                                style: const pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                customerData.email,
                                style: const pw.TextStyle(
                                  fontSize: 8,
                                  color: PdfColors.black,
                                ),
                              ),
                              if (customerData.trnNumber.isNotEmpty)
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
                      ),
                      pw.SizedBox(width: 10),
                      // Date and Invoice Number table (right)
                      pw.Expanded(
                        flex: 2,
                        child: pw.Table(
                          border: pw.TableBorder.all(
                              color: PdfColors.grey, width: 1),
                          children: [
                            pw.TableRow(
                              decoration: const pw.BoxDecoration(
                                  color: PdfColors.grey200),
                              children: [
                                pw.Padding(
                                  padding: const pw.EdgeInsets.all(5),
                                  child: pw.Text(
                                    'Date',
                                    style: pw.TextStyle(
                                      fontSize: 8,
                                      fontWeight: pw.FontWeight.bold,
                                      color: PdfColors.black,
                                    ),
                                  ),
                                ),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.all(5),
                                  child: pw.Text(
                                    DateFormat('dd-MM-yyyy')
                                        .format(summaryData.addedDate),
                                    style: const pw.TextStyle(
                                      fontSize: 8,
                                      color: PdfColors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            pw.TableRow(
                              decoration: const pw.BoxDecoration(
                                  color: PdfColors.grey200),
                              children: [
                                pw.Padding(
                                  padding: const pw.EdgeInsets.all(5),
                                  child: pw.Text(
                                    'Invoice Number',
                                    style: pw.TextStyle(
                                      fontSize: 8,
                                      fontWeight: pw.FontWeight.bold,
                                      color: PdfColors.black,
                                    ),
                                  ),
                                ),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.all(5),
                                  child: pw.Text(
                                    billId,
                                    style: const pw.TextStyle(
                                      fontSize: 8,
                                      color: PdfColors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  pw.SizedBox(height: 10),

                  // Items Table - NEW VAT TABLE
                  _buildVATTableForCompleteSale(
                    summaryData: summaryData,
                    customerData: customerData,
                    agreementType: agreementType,
                    font: font,
                    fontBold: fontBold,
                    fontMedium: fontMedium,
                  ),
                  pw.Spacer(),
                  pw.Center(
                      child: pw.Text("Thank you",
                          style: pw.TextStyle(
                              fontSize: 7, fontWeight: pw.FontWeight.bold))),
                ],
              ),
            ),
          );
        },
      ),
    );

    // Instead of downloading, we preview the PDF
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );

    // Stop loader if any
    Provider.of<SalesManProvider>(context, listen: false).invoiceLoader(false);
  }

  static Map<String, double> _calculateDetailedTotalsForCompleteSale(
    SummaryDetailsModel summaryData,
    CustomerDetailsModel customerData,
  ) {
    final taxCategory = customerData.customerTaxCategory ?? "EXCLUDING";
    final vatRate = 0.05;
    double subtotal = 0.0;
    double vatTotal = 0.0;

    double calculateUnitPrice(double rate, String taxCat) {
      if (taxCat == "INCLUDING") {
        return rate / (1 + vatRate);
      } else {
        return rate;
      }
    }

    void addLine(double rate, int quantity) {
      double unitPrice = calculateUnitPrice(rate, taxCategory);
      double grossAmount = unitPrice * quantity;
      double vatAmount = grossAmount * vatRate;
      subtotal += grossAmount;
      vatTotal += vatAmount;
    }

    // Check if coupons are used as payment
    final List<dynamic> paymentTypes = summaryData.paymentsTypes ?? [];
    final bool hasCouponPayment =
        paymentTypes.any((type) => type.toString().toUpperCase() == "COUPON");

    // Calculate water quantity excluding coupon payments
    int waterQuantityForInvoice = summaryData.filledfivegallonbottle;
    if (hasCouponPayment) {
      waterQuantityForInvoice =
          summaryData.filledfivegallonbottle - summaryData.couponCount;
    }

    if (waterQuantityForInvoice > 0) {
      addLine(customerData.customerPrice, waterQuantityForInvoice);
    }

    for (var item in summaryData.products.values) {
      if (item.productStatus == "COUPON_PRODUCT") continue;
      bool isTissue = item.productName.toLowerCase().contains("tissue");
      bool shouldInclude = false;

      if (item.productCategory == "Accessories") {
        shouldInclude = item.plans == "Sale" ||
            isTissue ||
            summaryData.agreementType == "LOST";
      } else if (item.productCategory == "Pet Bottles") {
        shouldInclude = true;
      } else if (item.productCategory == "Others" || isTissue) {
        shouldInclude = true;
      } else {
        shouldInclude = isTissue;
      }

      if (shouldInclude && item.quantity > 0) {
        addLine(item.price, item.quantity);
      }
    }

    for (var coupon in summaryData.couponDataList.values) {
      addLine(coupon.price, coupon.qty);
    }

    if (summaryData.fiveGallonBottle.facility != 0 &&
        summaryData.agreementType == "LOST") {
      double rate = summaryData.fiveGallonBottle.depositPrice;
      int quantity = summaryData.fiveGallonBottle.facility;

      bool isLostAdjustment = summaryData.lostProductsNotGiven != null &&
          summaryData.lostProductsNotGiven!.isNotEmpty;
      if (isLostAdjustment &&
          summaryData.lostProductsNotGiven!.containsKey("FIVE_GALLON")) {
        int notGivenQty =
            summaryData.lostProductsNotGiven!["FIVE_GALLON"]["QUANTITY"] ?? 0;
        quantity = quantity - notGivenQty;
        if (quantity < 0) quantity = 0;
      }

      addLine(rate, quantity);
    }

    return {
      'subtotal': subtotal,
      'vatTotal': vatTotal,
      'netTotal': subtotal + vatTotal,
    };
  }

  static Future<Uint8List> generateInvoicePdfBytes({
    required BuildContext context,
    required CustomerDetailsModel customerData,
    required String billId,
    required double totalAmount,
    required SummaryDetailsModel summaryData,
    required String agreementType,
    bool showDeliveryNote = false,
  }) async {
    print(summaryData);
    print(billId);
    print("summary121212");
    final pdf = pw.Document();
    final logoImage = await _loadLogoImage();
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();

    final totals = _calculateDetailedTotalsForCompleteSale(summaryData, customerData);
    final subtotal = totals['subtotal'] ?? 0.0;
    final vatTotal = totals['vatTotal'] ?? 0.0;
    final netTotal = totals['netTotal'] ?? 0.0;

    final String displayBillId = billId.contains(customerData.route) ? billId : "${customerData.route}_$billId";

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Container(
            width: double.infinity,
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            color: PdfColors.white,
            child: pw.Column(
              children: [
                _buildHeader(
                  showDeliveryNote: showDeliveryNote,
                  logoImage: logoImage,
                  fontBold: fontBold,
                  customerData: customerData,
                  font: font,
                ),
                pw.SizedBox(height: 4),
                pw.Divider(color: PdfColors.grey400, thickness: 0.5),
                pw.SizedBox(height: 6),
                _buildBillToSection(
                  customerData: customerData,
                  billId: displayBillId,
                  summaryData: summaryData,
                  showDeliveryNote: showDeliveryNote,
                  font: font,
                  fontBold: fontBold,
                ),
                pw.SizedBox(height: 10),
                if (showDeliveryNote)
                  _buildDeliveryNoteTable(
                    summaryData: summaryData,
                    font: font,
                    fontMedium: fontMedium,
                  )
                else
                  _buildVATTableForCompleteSale(
                    summaryData: summaryData,
                    customerData: customerData,
                    agreementType: agreementType,
                    font: font,
                    fontBold: fontBold,
                    fontMedium: fontMedium,
                  ),
                pw.SizedBox(height: 8),

                // Footer Row
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    if (!showDeliveryNote)
                      pw.Container(
                        width: 175,
                        padding: const pw.EdgeInsets.all(5),
                        decoration: pw.BoxDecoration(
                          border: pw.Border.all(color: PdfColors.grey300, width: 0.5),
                          borderRadius: pw.BorderRadius.circular(4),
                        ),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "Please make your payments in favour of:",
                              style: pw.TextStyle(
                                font: fontBold,
                                fontSize: 5.5,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.SizedBox(height: 1),
                            pw.Text(
                              "Account Name: RIVIERE MNRL WTR DESLN&FLNG FCT LLC\n"
                              "Account Number: 0004269398061\n"
                              "Swift Code: NRAKAEAK\n"
                              "IBAN: AE330400000004269398061\n"
                              "Bank Name: RAK bank\n"
                              "Address: Abu Dhabi Branch",
                              style: pw.TextStyle(
                                font: font,
                                fontSize: 5,
                                color: PdfColors.black,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      pw.SizedBox(width: 175),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.SizedBox(
                          width: 140,
                          child: pw.Column(
                            children: [
                              if (!showDeliveryNote) ...[
                                pw.Container(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                  decoration: pw.BoxDecoration(
                                    border: pw.Border.all(color: PdfColors.black, width: 0.8),
                                  ),
                                  child: pw.Row(
                                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.Text(
                                        "Subtotal:",
                                        style: pw.TextStyle(
                                          font: fontBold,
                                          fontSize: 6.5,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                      pw.Text(
                                        "AED ${subtotal.toStringAsFixed(2)}",
                                        style: pw.TextStyle(
                                          font: fontBold,
                                          fontSize: 6.5,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                pw.SizedBox(height: 4),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                                  child: pw.Row(
                                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.Text(
                                        "Rounding:",
                                        style: pw.TextStyle(
                                          font: font,
                                          fontSize: 6.5,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                      pw.Text(
                                        "AED 0.00",
                                        style: pw.TextStyle(
                                          font: fontBold,
                                          fontSize: 6.5,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                pw.SizedBox(height: 2),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                                  child: pw.Row(
                                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.Text(
                                        "Total Before Tax:",
                                        style: pw.TextStyle(
                                          font: font,
                                          fontSize: 6.5,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                      pw.Text(
                                        "AED ${subtotal.toStringAsFixed(2)}",
                                        style: pw.TextStyle(
                                          font: fontBold,
                                          fontSize: 6.5,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                pw.SizedBox(height: 2),
                                pw.Padding(
                                  padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                                  child: pw.Row(
                                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.Text(
                                        "Total Tax Amount:",
                                        style: pw.TextStyle(
                                          font: font,
                                          fontSize: 6.5,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                      pw.Text(
                                        "AED ${vatTotal.toStringAsFixed(2)}",
                                        style: pw.TextStyle(
                                          font: fontBold,
                                          fontSize: 6.5,
                                          color: PdfColors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                pw.SizedBox(height: 4),
                              ],
                              pw.Container(
                                padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                decoration: pw.BoxDecoration(
                                  border: pw.Border.all(color: PdfColors.black, width: 0.8),
                                ),
                                child: pw.Row(
                                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                  children: [
                                    pw.Text(
                                      "Total Amount",
                                      style: pw.TextStyle(
                                        font: fontBold,
                                        fontSize: 6.5,
                                        color: PdfColors.black,
                                      ),
                                    ),
                                    pw.Text(
                                      "AED ${netTotal.toStringAsFixed(2)}",
                                      style: pw.TextStyle(
                                        font: fontBold,
                                        fontSize: 6.5,
                                        color: PdfColors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 8),
                        pw.Container(
                          width: 175,
                          padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                          decoration: pw.BoxDecoration(
                            border: pw.Border.all(color: PdfColors.black, width: 0.8),
                            borderRadius: pw.BorderRadius.circular(8),
                          ),
                          child: pw.Center(
                            child: pw.Text(
                              _pdfAmountToWords(netTotal),
                              textAlign: pw.TextAlign.center,
                              style: pw.TextStyle(
                                font: fontBold,
                                fontSize: 7,
                                color: PdfColors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.Spacer(),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Container(
                          width: 110,
                          height: 0.8,
                          color: PdfColors.black,
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          "Customer Signature",
                          style: pw.TextStyle(
                            font: fontBold,
                            fontSize: 7,
                            color: PdfColors.black,
                          ),
                        ),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Container(
                          width: 110,
                          height: 0.8,
                          color: PdfColors.black,
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          "For Riviere Mineral Water",
                          style: pw.TextStyle(
                            font: fontBold,
                            fontSize: 7,
                            color: PdfColors.black,
                          ),
                        ),
                        pw.SizedBox(height: 2),
                        // pw.Text(
                        //   "Carry Over: 0.00",
                        //   style: pw.TextStyle(
                        //     font: font,
                        //     fontSize: 6,
                        //     color: PdfColors.black,
                        //   ),
                        // ),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 15),
                pw.Text(
                  ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .",
                  style: pw.TextStyle(color: PdfColors.grey400, fontSize: 6),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  "Note: If no comments Received from customer within 15 days, the invoice is deemed to be accepted and the amount is due as per the credit terms.",
                  style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 6,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

    return await pdf.save();
  }

  static pw.Widget _buildHeader({
    required bool showDeliveryNote,
    required pw.ImageProvider? logoImage,
    required pw.Font fontBold,
    required CustomerDetailsModel customerData,
    required pw.Font font,
  }) {
    final String title = showDeliveryNote ? "Delivery Note" : "Tax Invoice";
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            if (logoImage != null)
              pw.Image(logoImage, width: 80, height: 45)
            else
              pw.SizedBox(width: 80, height: 45),
            pw.SizedBox(width: 8),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  "RIVIERE MINERAL WATER DESALINATION\nAND FILLING FACTORY - L.L.C - S.P.C",
                  style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 7,
                    color: PdfColors.black,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi\n"
                  "Tel: +9712500280\n"
                  "email: accounts.riviere@agthia.com\n"
                  "TRN: 100264623800003",
                  style: pw.TextStyle(
                    font: font,
                    fontSize: 6,
                    color: PdfColors.black,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ],
        ),
        pw.Text(
          title,
          style: pw.TextStyle(
            font: fontBold,
            fontSize: 16,
            color: PdfColors.black,
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildBillToSection({
    required CustomerDetailsModel customerData,
    required String billId,
    required SummaryDetailsModel summaryData,
    required bool showDeliveryNote,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          flex: 3,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
                  borderRadius: const pw.BorderRadius.only(
                    topLeft: pw.Radius.circular(4),
                    topRight: pw.Radius.circular(4),
                  ),
                  color: PdfColors.white,
                ),
                child: pw.Text(
                  "Bill to",
                  style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 7.5,
                    color: PdfColors.black,
                  ),
                ),
              ),
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(8),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
                  borderRadius: const pw.BorderRadius.only(
                    bottomLeft: pw.Radius.circular(4),
                    bottomRight: pw.Radius.circular(4),
                  ),
                  color: PdfColors.white,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      customerData.customerName,
                      style: pw.TextStyle(
                        font: fontBold,
                        fontSize: 7.5,
                        color: PdfColors.black,
                      ),
                    ),
                    pw.SizedBox(height: 1),
                    pw.Text(
                      "${customerData.buildingName}, ${customerData.buildingNumber},\n"
                      "${customerData.region}, ${customerData.route}",
                      style: pw.TextStyle(
                        font: font,
                        fontSize: 7,
                        color: PdfColors.black,
                        height: 1.2,
                      ),
                    ),
                    pw.SizedBox(height: 1),
                    pw.Text(
                      "TEL: ${customerData.customerPhone}",
                      style: pw.TextStyle(
                        font: font,
                        fontSize: 7,
                        color: PdfColors.black,
                      ),
                    ),
                    if (customerData.trnNumber.isNotEmpty) ...[
                      pw.SizedBox(height: 1),
                      pw.Text(
                        "TRN: ${customerData.trnNumber}",
                        style: pw.TextStyle(
                          font: font,
                          fontSize: 7,
                          color: PdfColors.black,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        pw.SizedBox(width: 10),
        pw.Expanded(
          flex: 2,
          child: showDeliveryNote
              ? _buildDeliveryNoteInfoTable(
                  billId: billId,
                  summaryData: summaryData,
                  customerData: customerData,
                  font: font,
                  fontBold: fontBold,
                )
              : _buildInvoiceInfoTable(
                  billId: billId,
                  summaryData: summaryData,
                  font: font,
                  fontBold: fontBold),
        ),
      ],
    );
  }

  static pw.Widget _buildDeliveryNoteInfoTable({
    required String billId,
    required SummaryDetailsModel summaryData,
    required CustomerDetailsModel customerData,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    final String poNumber =
        (customerData.poNumber != null && customerData.poNumber!.isNotEmpty)
            ? customerData.poNumber!
            : 'N/A';

    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
      columnWidths: const {
        0: pw.FlexColumnWidth(1),
        1: pw.FlexColumnWidth(1),
      },
      children: [
        pw.TableRow(
          children: [
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
              child: pw.Text(
                "Date",
                style: pw.TextStyle(
                  font: fontBold,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
              child: pw.Text(
                "Invoice #",
                style: pw.TextStyle(
                  font: fontBold,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
          ],
        ),
        pw.TableRow(
          children: [
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: pw.Text(
                DateFormat('dd-MM-yyyy').format(summaryData.addedDate),
                style: pw.TextStyle(
                  font: font,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: pw.Text(
                billId,
                style: pw.TextStyle(
                  font: font,
                  fontSize: 7,
                  color: PdfColors.black,
                ),
              ),
            ),
          ],
        ),
        pw.TableRow(
          children: [
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
              child: pw.Text(
                "P.O. Number",
                style: pw.TextStyle(
                  font: fontBold,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
              child: pw.Text(
                "Terms",
                style: pw.TextStyle(
                  font: fontBold,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
          ],
        ),
        pw.TableRow(
          children: [
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: pw.Text(
                poNumber,
                style: pw.TextStyle(
                  font: font,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: pw.Text(
                "CREDIT",
                style: pw.TextStyle(
                  font: font,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  static pw.Widget _buildInvoiceInfoTable({
    required String billId,
    required SummaryDetailsModel summaryData,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
      columnWidths: const {
        0: pw.FlexColumnWidth(1),
        1: pw.FlexColumnWidth(1),
      },
      children: [
        pw.TableRow(
          children: [
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
              child: pw.Text(
                "Date",
                style: pw.TextStyle(
                  font: fontBold,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
              child: pw.Text(
                "Invoice #",
                style: pw.TextStyle(
                  font: fontBold,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
          ],
        ),
        pw.TableRow(
          children: [
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: pw.Text(
                DateFormat('dd-MM-yyyy').format(summaryData.addedDate),
                style: pw.TextStyle(
                  font: font,
                  fontSize: 7.5,
                  color: PdfColors.black,
                ),
              ),
            ),
            pw.Container(
              alignment: pw.Alignment.center,
              padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: pw.Text(
                billId,
                style: pw.TextStyle(
                  font: font,
                  fontSize: 7,
                  color: PdfColors.black,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  static pw.Widget _infoCell(String text, pw.Font font,
      {bool applyAccent = true}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: font,
          fontSize: 8,
          color: applyAccent ? PdfColors.black : PdfColors.white,
        ),
      ),
    );
  }

  static pw.Widget _infoHeaderCell(String text, pw.Font font) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: font,
          fontSize: 8,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.black,
        ),
      ),
    );
  }

  static pw.Widget _buildDeliveryNoteTable({
    required SummaryDetailsModel summaryData,
    required pw.Font font,
    required pw.Font fontMedium,
  }) {
    final rows = <pw.TableRow>[];
    int sl = 1;

    void addRow(String label, int qty) {
      if (qty <= 0) return;
      rows.add(
        pw.TableRow(
          children: [
            _deliveryCell(sl.toString(), font),
            _deliveryCell(label, fontMedium),
            _deliveryCell(qty.toString(), font),
          ],
        ),
      );
      sl++;
    }

    // Calculate water quantity excluding coupon payments (coupons already prepaid)
    final List<dynamic> paymentTypes = summaryData.paymentsTypes ?? [];
    final bool hasCouponPayment =
        paymentTypes.any((type) => type.toString().toUpperCase() == "COUPON");

    int waterQuantityForDeliveryNote = summaryData.filledfivegallonbottle;
    if (hasCouponPayment) {
      // Subtract coupon count from total water count
      waterQuantityForDeliveryNote =
          summaryData.filledfivegallonbottle - summaryData.couponCount;
    }

    addRow('Five Gallon Water', waterQuantityForDeliveryNote);

    // Add FOC Water
    addRow('FOC Water', summaryData.focBottles);
    addRow('M-FOC Water', summaryData.mFocBottles);

    for (final item in summaryData.products.values) {
      if (item.productStatus == "COUPON_PRODUCT") continue;
      if (item.productCategory == "Accessories" && item.plans == "Facility") {
        print("SKIPPING: Accessories with Facility plan - ${item.productName}");
        continue; // Skip this item
      }
      addRow(item.productName, item.quantity);
    }

    // Add coupons to delivery note
    print(
        'Delivery Note - Coupon data list check: isEmpty=${summaryData.couponDataList.isEmpty}, length=${summaryData.couponDataList.length}');
    if (summaryData.couponDataList.isNotEmpty) {
      print(
          'Processing ${summaryData.couponDataList.length} coupons for delivery note');
      summaryData.couponDataList.forEach((key, val) {
        try {
          print(
              'Processing coupon for delivery note: key=$key, val type=${val.runtimeType}');
          String name = key.toString();
          int qty = 1;

          if (val is Map<String, dynamic>) {
            name = val['NAME']?.toString() ?? val['name']?.toString() ?? name;
            qty =
                (val['QUANTITY'] ?? val['qty'] ?? val['quantity'] ?? 1).toInt();
            print('Coupon from Map: name=$name, qty=$qty');
          } else if (val is CouponModel) {
            name = val.name;
            qty = val.qty;
            print('Coupon from CouponModel: name=$name, qty=$qty');
          } else {
            // Fallback: try to convert to string and parse
            print(
                'Unknown coupon type: ${val.runtimeType}, trying to extract data');
            try {
              final json = val as dynamic;
              if (json != null) {
                name = json['NAME']?.toString() ??
                    json['name']?.toString() ??
                    json.toString();
                qty = (json['QUANTITY'] ?? json['qty'] ?? json['quantity'] ?? 1)
                    .toInt();
              }
            } catch (e) {
              print('Error in fallback coupon parsing: $e');
            }
          }

          if (qty > 0) {
            addRow(name, qty);
            print('Added coupon to delivery note: $name, qty=$qty');
          } else {
            print('Skipping coupon with zero quantity: $name');
          }
        } catch (e, stackTrace) {
          debugPrint('Error processing coupon $key in delivery note: $e');
          debugPrint('Stack trace: $stackTrace');
        }
      });
    } else {
      print('No coupons found in couponDataList for delivery note');
    }

    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey, width: 0.8),
      columnWidths: {
        0: const pw.FixedColumnWidth(40),
        1: const pw.FlexColumnWidth(),
        2: const pw.FixedColumnWidth(60),
      },
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.grey200),
          children: [
            _deliveryCell('Sl No', fontMedium, bold: true),
            _deliveryCell('Description', fontMedium, bold: true),
            _deliveryCell('Qty', fontMedium, bold: true),
          ],
        ),
        ...rows,
      ],
    );
  }

  static pw.Widget _deliveryCell(String text, pw.Font font,
      {bool bold = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: pw.Text(
        text,
        style: pw.TextStyle(
            font: font,
            fontSize: 8,
            fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal),
      ),
    );
  }

  // Helper method to build VAT table
  static pw.Widget _buildVATTableForCompleteSale({
    required SummaryDetailsModel summaryData,
    required CustomerDetailsModel customerData,
    required String agreementType,
    required pw.Font font,
    required pw.Font fontBold,
    required pw.Font fontMedium,
  }) {
    print(" _buildVATTableForCompleteSale agreementType: $agreementType");
    print(" summaryData.agreementType: ${summaryData.agreementType}");
    final taxCategory = customerData.customerTaxCategory ?? "EXCLUDING";
    final vatRate = 0.05; // 5% VAT

    List<pw.TableRow> rows = [];
    int slNo = 1;

    // Helper function to calculate amounts
    double calculateGrossAmount(double rate, int quantity) {
      return rate * quantity;
    }

    double calculateVATAmount(double grossAmount) {
      return grossAmount * vatRate;
    }

    double calculateNetAmount(double grossAmount, double vatAmount) {
      return grossAmount + vatAmount;
    }

    // Helper function to calculate unit price
    double calculateUnitPrice(double rate, String taxCat) {
      if (taxCat == "INCLUDING") {
        return rate / (1 + vatRate); // Remove VAT from price
      } else {
        return rate; // Price already excludes VAT
      }
    }

    // Add header row (9 columns matching checkout PDF)
    rows.add(
      pw.TableRow(
        decoration: const pw.BoxDecoration(color: PdfColors.white),
        children: [
          _buildTableHeaderCell('S.No', font: fontBold),
          _buildTableHeaderCell('Description', font: fontBold),
          _buildTableHeaderCell('UOM', font: fontBold),
          _buildTableHeaderCell('Quantity', font: fontBold),
          _buildTableHeaderCell('Price\n(AED)', font: fontBold),
          _buildTableHeaderCell('Taxable\nValue\n(AED)', font: fontBold),
          _buildTableHeaderCell('Vat Rate\n(%)', font: fontBold),
          _buildTableHeaderCell('VAT Amt.\n(AED)', font: fontBold),
          _buildTableHeaderCell('Total\nAmount\n(AED)', font: fontBold),
        ],
      ),
    );

    // Add water items - exclude coupon-purchased water (already prepaid)
    // Calculate water quantity excluding coupon payments
    final List<dynamic> paymentTypes = summaryData.paymentsTypes ?? [];
    final bool hasCouponPayment =
        paymentTypes.any((type) => type.toString().toUpperCase() == "COUPON");

    int waterQuantityForInvoice = summaryData.filledfivegallonbottle;
    if (hasCouponPayment) {
      // Subtract coupon count from total water count
      waterQuantityForInvoice =
          summaryData.filledfivegallonbottle - summaryData.couponCount;
    }

    if (waterQuantityForInvoice > 0) {
      double rate = customerData.customerPrice;
      int quantity = waterQuantityForInvoice;
      double unitPrice = calculateUnitPrice(rate, taxCategory);
      double grossAmount = calculateGrossAmount(unitPrice, quantity);
      double vatAmount = calculateVATAmount(grossAmount);
      double netAmount = calculateNetAmount(grossAmount, vatAmount);

      rows.add(
        pw.TableRow(
          children: [
            _buildTableDataCell(slNo.toString(), font: font),
            _buildTableDataCell('Water', font: font),
            _buildTableDataCell('1 PCS', font: font),
            _buildTableDataCell(quantity.toString(), font: font),
            _buildTableDataCell(unitPrice.toStringAsFixed(4), font: font),
            _buildTableDataCell(grossAmount.toStringAsFixed(2), font: font),
            _buildTableDataCell('5.00', font: font),
            _buildTableDataCell(vatAmount.toStringAsFixed(2), font: font),
            _buildTableDataCell(netAmount.toStringAsFixed(2), font: font),
          ],
        ),
      );
      slNo++;
    }

    // Add FOC Water
    if (summaryData.focBottles > 0) {
      rows.add(
        pw.TableRow(
          children: [
            _buildTableDataCell(slNo.toString(), font: font),
            _buildTableDataCell('FOC Water', font: font),
            _buildTableDataCell('1 PCS', font: font),
            _buildTableDataCell(summaryData.focBottles.toString(), font: font),
            _buildTableDataCell('0.0000', font: font),
            _buildTableDataCell('0.00', font: font),
            _buildTableDataCell('5.00', font: font),
            _buildTableDataCell('0.00', font: font),
            _buildTableDataCell('0.00', font: font),
          ],
        ),
      );
      slNo++;
    }

    // Add MFOC Water
    if (summaryData.mFocBottles > 0) {
      rows.add(
        pw.TableRow(
          children: [
            _buildTableDataCell(slNo.toString(), font: font),
            _buildTableDataCell('M-FOC Water', font: font),
            _buildTableDataCell('1 PCS', font: font),
            _buildTableDataCell(summaryData.mFocBottles.toString(), font: font),
            _buildTableDataCell('0.0000', font: font),
            _buildTableDataCell('0.00', font: font),
            _buildTableDataCell('5.00', font: font),
            _buildTableDataCell('0.00', font: font),
            _buildTableDataCell('0.00', font: font),
          ],
        ),
      );
      slNo++;
    }

    // Add products
    print("Total products in summary: ${summaryData.products.length}");
    for (var item in summaryData.products.values) {
      if (item.productStatus == "COUPON_PRODUCT") continue;
      print(
          "Processing product: ${item.productName}, Category: ${item.productCategory}, Plan: ${item.plans}, Quantity: ${item.quantity}, Price: ${item.price}");

      // Check if it's tissue (case-insensitive)
      bool isTissue = item.productName.toLowerCase().contains("tissue");

      // Skip Facility plan items (except tissue and except for LOST agreements)
      if (item.productCategory == "Accessories" &&
          item.plans == "Facility" &&
          !isTissue &&
          agreementType.toUpperCase() != "LOST") {
        continue;
      }

      // Include products based on category and plan
      bool shouldInclude = false;

      if (item.productCategory == "Accessories") {
        // Include Accessories with Sale plan OR Tissue (regardless of plan)
        shouldInclude = item.plans == "Sale" ||
            isTissue ||
            agreementType.toUpperCase() == "LOST";
        print(
            "Accessories - shouldInclude: $shouldInclude (plan: ${item.plans}, isTissue: $isTissue)");
      } else if (item.productCategory == "Pet Bottles") {
        // Include all Pet Bottles (which includes tissue)
        shouldInclude = true;
        print("Pet Bottles - shouldInclude: true");
      } else if (item.productCategory == "Others" || isTissue) {
        // Include Others category products (includes tissue) - always include regardless of plan
        shouldInclude = true;
        print(
            "Others category (${item.productCategory}) - shouldInclude: true (isTissue: $isTissue)");
      } else {
        // Include any other category that might contain tissue
        shouldInclude = isTissue;
        print(
            "Other category (${item.productCategory}) - shouldInclude: $shouldInclude (isTissue: $isTissue)");
      }

      if (shouldInclude && item.quantity > 0) {
        double rate = item.price;
        int quantity = item.quantity;
        double unitPrice = calculateUnitPrice(rate, taxCategory);
        double grossAmount = calculateGrossAmount(unitPrice, quantity);
        double vatAmount = calculateVATAmount(grossAmount);
        double netAmount = calculateNetAmount(grossAmount, vatAmount);

        String productUom = (item.piecesCount != null && item.piecesCount! > 0)
            ? "${item.piecesCount} PCS"
            : "1 PCS";

        rows.add(
          pw.TableRow(
            children: [
              _buildTableDataCell(slNo.toString(), font: font),
              _buildTableDataCell(
                  item.agreementType == "FOC"
                      ? "${item.productName} Foc"
                      : item.productName,
                  font: font),
              _buildTableDataCell(productUom, font: font),
              _buildTableDataCell(quantity.toString(), font: font),
              _buildTableDataCell(unitPrice.toStringAsFixed(4), font: font),
              _buildTableDataCell(grossAmount.toStringAsFixed(2), font: font),
              _buildTableDataCell('5.00', font: font),
              _buildTableDataCell(vatAmount.toStringAsFixed(2), font: font),
              _buildTableDataCell(netAmount.toStringAsFixed(2), font: font),
            ],
          ),
        );
        slNo++;
      }
    }

    // Add coupons to invoice table
    print(
        'Coupon data list check: isEmpty=${summaryData.couponDataList.isEmpty}, length=${summaryData.couponDataList.length}');
    if (summaryData.couponDataList.isNotEmpty) {
      print('Processing ${summaryData.couponDataList.length} coupons');
      summaryData.couponDataList.forEach((key, val) {
        try {
          print('Processing coupon: key=$key, val type=${val.runtimeType}');
          String name = key.toString();
          double price = 0.0;
          int qty = 1;

          if (val is Map<String, dynamic>) {
            name = val['NAME']?.toString() ?? val['name']?.toString() ?? name;
            price = (val['PRICE'] ?? val['price'] ?? 0).toDouble();
            qty =
                (val['QUANTITY'] ?? val['qty'] ?? val['quantity'] ?? 1).toInt();
            print('Coupon from Map: name=$name, price=$price, qty=$qty');
          } else if (val is CouponModel) {
            name = val.name;
            price = val.price;
            qty = val.qty;
            print(
                'Coupon from CouponModel: name=$name, price=$price, qty=$qty');
          } else {
            // Fallback: try to convert to string and parse
            print(
                'Unknown coupon type: ${val.runtimeType}, trying to extract data');
            try {
              final json = val as dynamic;
              if (json != null) {
                name = json['NAME']?.toString() ??
                    json['name']?.toString() ??
                    json.toString();
                price = (json['PRICE'] ?? json['price'] ?? 0).toDouble();
                qty = (json['QUANTITY'] ?? json['qty'] ?? json['quantity'] ?? 1)
                    .toInt();
              }
            } catch (e) {
              print('Error in fallback coupon parsing: $e');
            }
          }

          if (price > 0 || qty > 0) {
            double unitPrice = calculateUnitPrice(price, taxCategory);
            double grossAmount = calculateGrossAmount(unitPrice, qty);
            double vatAmount = calculateVATAmount(grossAmount);
            double netAmount = calculateNetAmount(grossAmount, vatAmount);

            rows.add(
              pw.TableRow(
                children: [
                  _buildTableDataCell(slNo.toString(), font: font),
                  _buildTableDataCell(name, font: font),
                  _buildTableDataCell('1 PCS', font: font),
                  _buildTableDataCell(qty.toString(), font: font),
                  _buildTableDataCell(unitPrice.toStringAsFixed(4), font: font),
                  _buildTableDataCell(grossAmount.toStringAsFixed(2),
                      font: font),
                  _buildTableDataCell('5.00', font: font),
                  _buildTableDataCell(vatAmount.toStringAsFixed(2), font: font),
                  _buildTableDataCell(netAmount.toStringAsFixed(2), font: font),
                ],
              ),
            );
            slNo++;
            print('Added coupon row: $name');
          } else {
            print('Skipping coupon with zero price and quantity: $name');
          }
        } catch (e, stackTrace) {
          debugPrint('Error processing coupon $key: $e');
          debugPrint('Stack trace: $stackTrace');
        }
      });
    } else {
      print('No coupons found in couponDataList');
    }

    // Add Five Gallon Facility
    if (summaryData.fiveGallonBottle.facility != 0 &&
        summaryData.agreementType == "LOST") {
      double rate = summaryData.agreementType == "LOST"
          ? summaryData.fiveGallonBottle.depositPrice
          : 0.0;
      int quantity = summaryData.fiveGallonBottle.facility;
      double unitPrice = calculateUnitPrice(rate, taxCategory);
      double grossAmount = calculateGrossAmount(unitPrice, quantity);
      double vatAmount = calculateVATAmount(grossAmount);
      double netAmount = calculateNetAmount(grossAmount, vatAmount);

      rows.add(
        pw.TableRow(
          children: [
            _buildTableDataCell(slNo.toString(), font: font),
            _buildTableDataCell('Five Gallon (Lost)(Facility)', font: font),
            _buildTableDataCell('1 PCS', font: font),
            _buildTableDataCell(quantity.toString(), font: font),
            _buildTableDataCell(unitPrice.toStringAsFixed(4), font: font),
            _buildTableDataCell(grossAmount.toStringAsFixed(2), font: font),
            _buildTableDataCell('5.00', font: font),
            _buildTableDataCell(vatAmount.toStringAsFixed(2), font: font),
            _buildTableDataCell(netAmount.toStringAsFixed(2), font: font),
          ],
        ),
      );
      slNo++;
      if (summaryData.fiveGallonBottle.deposit != 0 &&
          summaryData.agreementType == "LOST") {
        rows.add(
          pw.TableRow(
            children: [
              _buildTableDataCell(slNo.toString(), font: font),
              _buildTableDataCell('Five Gallon (Lost)(Deposit)', font: font),
              _buildTableDataCell('1 PCS', font: font),
              _buildTableDataCell(
                  summaryData.fiveGallonBottle.deposit.toString(),
                  font: font),
              _buildTableDataCell('0.0000', font: font), // ← 0
              _buildTableDataCell('0.00', font: font), // ← 0
              _buildTableDataCell('5.00', font: font),
              _buildTableDataCell('0.00', font: font), // ← 0
              _buildTableDataCell('0.00', font: font), // ← 0
            ],
          ),
        );
        slNo++;
      }
      bool isLostAdjustment = summaryData.lostProductsNotGiven != null &&
          summaryData.lostProductsNotGiven!.isNotEmpty;
      if (isLostAdjustment &&
          summaryData.lostProductsNotGiven!.containsKey("FIVE_GALLON")) {
        int notGivenQty =
            summaryData.lostProductsNotGiven!["FIVE_GALLON"]["QUANTITY"] ?? 0;
        if (notGivenQty > 0) {
          rows.add(pw.TableRow(
            children: [
              _buildTableDataCell(slNo.toString(), font: font),
              _buildTableDataCell('Five Gallon (Adjusted)', font: font),
              _buildTableDataCell('1 PCS', font: font),
              _buildTableDataCell(notGivenQty.toString(), font: font),
              _buildTableDataCell('0.0000', font: font),
              _buildTableDataCell('0.00', font: font),
              _buildTableDataCell('5.00', font: font),
              _buildTableDataCell('0.00', font: font),
              _buildTableDataCell('0.00', font: font),
            ],
          ));
          slNo++;
        }
      }
    }

    // Calculate totals - no subtotal row inside table as it is in the footer

    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 1),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
        left: pw.BorderSide(color: PdfColors.grey, width: 1),
        right: pw.BorderSide(color: PdfColors.grey, width: 1),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.5),
        verticalInside: pw.BorderSide(color: PdfColors.grey, width: 0.5),
      ),
      columnWidths: const {
        0: pw.FixedColumnWidth(25),
        1: pw.FlexColumnWidth(),
        2: pw.FixedColumnWidth(35),
        3: pw.FixedColumnWidth(35),
        4: pw.FixedColumnWidth(40),
        5: pw.FixedColumnWidth(45),
        6: pw.FixedColumnWidth(35),
        7: pw.FixedColumnWidth(40),
        8: pw.FixedColumnWidth(50),
      },
      children: rows,
    );
  }

  static pw.Widget _buildTableHeaderCell(String text, {required pw.Font font}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(4),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 7,
          font: font,
          color: PdfColors.black,
        ),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  static pw.Widget _buildTableDataCell(String text, {required pw.Font font}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(4),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 7,
          font: font,
          color: PdfColors.black,
        ),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  // static double _calculateTotalAmountForCompleteSale(
  //   SummaryDetailsModel summaryData,
  //   CustomerDetailsModel customerData,
  // ) {
  //   double total = 0.0;
  //
  //   // Add water
  //   if (summaryData.filledfivegallonbottle > 0) {
  //     total += customerData.customerPrice * summaryData.filledfivegallonbottle;
  //   }
  //
  //   // Add products
  //   for (var item in summaryData.products.values) {
  //     if (item.productCategory == "Accessories" && item.plans == "Sale") {
  //       total += item.price * item.quantity;
  //     } else if (item.productCategory == "Pet Bottles") {
  //       total += item.price * item.quantity;
  //     }
  //   }
  //
  //   // Add coupons
  //   for (var coupon in summaryData.couponDataList.values) {
  //     total += coupon.price;
  //   }
  //
  //   return total;
  // }

  static double _calculateTotalAmountForCompleteSale(
    SummaryDetailsModel summaryData,
    CustomerDetailsModel customerData,
  ) {
    final taxCategory = customerData.customerTaxCategory ?? "EXCLUDING";
    final vatRate = 0.05;
    double total = 0.0;

    double calculateUnitPrice(double rate, String taxCat) {
      if (taxCat == "INCLUDING") {
        return rate / (1 + vatRate);
      } else {
        return rate;
      }
    }

    double calculateNetAmount(double rate, int quantity) {
      double unitPrice = calculateUnitPrice(rate, taxCategory);
      double grossAmount = unitPrice * quantity;
      double vatAmount = grossAmount * vatRate;
      return grossAmount + vatAmount;
    }

    // Check if coupons are used as payment
    final List<dynamic> paymentTypes = summaryData.paymentsTypes ?? [];
    print('${summaryData.paymentsTypes} KJFRKJRNRF ');
    final bool hasCouponPayment =
        paymentTypes.any((type) => type.toString().toUpperCase() == "COUPON");
    print('${hasCouponPayment} RMFKRJFRJFR ');
    // Calculate water quantity excluding coupon payments (coupons are prepaid)
    int waterQuantityForInvoice = summaryData.filledfivegallonbottle;
    if (hasCouponPayment) {
      // Subtract coupon count from total water count (coupons already prepaid)
      waterQuantityForInvoice =
          summaryData.filledfivegallonbottle - summaryData.couponCount;
      print(
          "Coupon payment detected: Excluding ${summaryData.couponCount} coupon bottles from water quantity");
    }

    // Add water (excluding coupon-purchased water)
    if (waterQuantityForInvoice > 0) {
      total += calculateNetAmount(
        customerData.customerPrice,
        waterQuantityForInvoice,
      );
      print(
          "Added water to total: quantity=$waterQuantityForInvoice (excluding ${summaryData.couponCount} coupon bottles)");
    }

    for (var item in summaryData.products.values) {
      if (item.productStatus == "COUPON_PRODUCT") continue;
      // Check if it's tissue (case-insensitive)
      bool isTissue = item.productName.toLowerCase().contains("tissue");

      // Determine if this product should be included in total
      bool shouldInclude = false;

      if (item.productCategory == "Accessories") {
        // Include Accessories with Sale plan OR Tissue (regardless of plan)
        shouldInclude = item.plans == "Sale" ||
            isTissue ||
            summaryData.agreementType == "LOST";
        print(
            "Accessories - shouldInclude: $shouldInclude (plan: ${item.plans}, isTissue: $isTissue)");
      } else if (item.productCategory == "Pet Bottles") {
        // Include all Pet Bottles (which includes tissue)
        shouldInclude = true;
        print("Pet Bottles - shouldInclude: true");
      } else if (item.productCategory == "Others" || isTissue) {
        // Include Others category products (includes tissue) - always include regardless of plan
        shouldInclude = true;
        print(
            "Others category (${item.productCategory}) - shouldInclude: true (isTissue: $isTissue)");
      } else {
        // Include any other category that might contain tissue
        shouldInclude = isTissue;
        print(
            "Other category (${item.productCategory}) - shouldInclude: $shouldInclude (isTissue: $isTissue)");
      }

      if (shouldInclude && item.quantity > 0) {
        double itemTotal = calculateNetAmount(item.price, item.quantity);
        total += itemTotal;
        print("ADDED TO TOTAL: ${item.productName} - Amount: $itemTotal");
      } else {
        print(
            "SKIPPED: ${item.productName} - shouldInclude: $shouldInclude, quantity: ${item.quantity}");
      }
      print("====================");
    }

    for (var coupon in summaryData.couponDataList.values) {
      total += calculateNetAmount(coupon.price, coupon.qty);
      print(
          "Added coupon sale to total: ${coupon.name}, price: ${coupon.price}, qty: ${coupon.qty}");
    }
    if (summaryData.fiveGallonBottle.facility != 0 &&
        summaryData.agreementType == "LOST") {
      double rate = summaryData.fiveGallonBottle.depositPrice;
      int quantity = summaryData.fiveGallonBottle.facility;

      bool isLostAdjustment = summaryData.lostProductsNotGiven != null &&
          summaryData.lostProductsNotGiven!.isNotEmpty;
      if (isLostAdjustment &&
          summaryData.lostProductsNotGiven!.containsKey("FIVE_GALLON")) {
        int notGivenQty =
            summaryData.lostProductsNotGiven!["FIVE_GALLON"]["QUANTITY"] ?? 0;
        quantity = quantity - notGivenQty;
        if (quantity < 0) quantity = 0;
      }

      double facilityTotal = calculateNetAmount(rate, quantity);
      total += facilityTotal;
    }
    return total;
  }
}

class InvoicePdfExportSR {
  // Method to generate and share PDF
  static Future<void> generateAndSharePdf({
    required BuildContext context,
    required ServiceRequestSalesMan customerData,
    required SalesManProvider salesmanPro,
    required addedByPhone,
  }) async {
    // Create a PDF document
    final pdf = pw.Document();
    // Load the logo image for PDF
    final logoImage = await _loadLogoImage();
    final ByteData backImageBytes =
        await rootBundle.load('assets/invoice_backside.png');
    final Uint8List backImage = backImageBytes.buffer.asUint8List();
    // Add a page to the PDF
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                            "New Agreement",
                            style: pw.TextStyle(
                              fontSize: 13,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.Text(
                            "${customerData.region}-${customerData.routeno}",
                            style: pw.TextStyle(
                              fontSize: 11,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            customerData.street,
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
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Building Name  : ${customerData.buildingname}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Building Number: ${customerData.buildingno}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Floor Number    : ${customerData.floorno}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Room Number   : ${customerData.roomNo}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          if (customerData.trn.isNotEmpty)
                            pw.Text(
                              "TRN    : ${customerData.trn}",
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
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      children: [
                        _buildItemsTable(
                          salesmanPro,
                          customerData,
                        ),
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
                          text:
                              "This is agreed between both parties mentioned here under on the ",
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.normal,
                          ),
                        ),
                        pw.TextSpan(
                          text:
                              "Date of ${DateFormat('dd-MM-yyyy').format(DateTime.now())}",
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
                            text: customerData.customerName,
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            )),
                        pw.TextSpan(
                          text: " Shall be called as second party.",
                          style: pw.TextStyle(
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
                    padding: const pw.EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: pw.BoxDecoration(
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                            "Area Salesman Mob No : $addedByPhone",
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
                            "Service Day : ${customerData.deliveryDay}",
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
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
    await Printing.sharePdf(
        bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
  }

  // Helper method to build the items table
  static pw.Widget _buildItemsTable(
      SalesManProvider salesmanPro, ServiceRequestSalesMan customerData) {
    List<List<String>> tableData = [];

    // Add table headers
    tableData.add(["ITEM", "SALE TYPE", "PRICE", "QTY", "TOTAL"]);
    // Add sales items

    tableData.add(
        ['Hot&Cool Dispensor', customerData.serviceRequestId, 'Facility', '1']);

    // Add five gallon deposit items

    // Create the table
    return pw.Table.fromTextArray(
      border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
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

  // Helper method to load the logo image
  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/agitha.png');
      final Uint8List bytes = data.buffer.asUint8List();
      return pw.MemoryImage(bytes);
    } catch (e) {
      print('Error loading logo image: $e');
      return null;
    }
  }
}

class AgreementPdfExportSR {
  // Method to generate and share PDF
  static Future<void> generateAndShareAgreementPdf({
    required SalesManProvider salesmanPro,
    required ServiceRequestSalesMan customerData,
    required double totalAmount,
    required String userPhone,
    required String agreementType,
  }) async {
    // Create a PDF document
    final pdf = pw.Document();
    // Load the logo image for PDF
    final logoImage = await _loadLogoImage();
    final ByteData backImageBytes =
        await rootBundle.load('assets/invoice_backside.png');
    final Uint8List backImage = backImageBytes.buffer.asUint8List();
    // Add a page to the PDF
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                            "Return Agreement",
                            style: pw.TextStyle(
                              fontSize: 13,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.Text(
                            "${customerData.region}-${customerData.routeno}",
                            style: pw.TextStyle(
                              fontSize: 11,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            customerData.street,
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
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Building Name  : ${customerData.buildingname}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Building Number: ${customerData.buildingno}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Floor Number    : ${customerData.floorno}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Room Number   : ${customerData.roomNo}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          if (customerData.trn.isNotEmpty)
                            pw.Text(
                              "TRN    : ${customerData.trn}",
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
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      children: [
                        _buildItemsTable(
                            salesmanPro, customerData, totalAmount),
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
                          text:
                              "This is agreed between both parties mentioned here under on the ",
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.normal,
                          ),
                        ),
                        pw.TextSpan(
                          text:
                              "Date of ${DateFormat('dd-MM-yyyy').format(DateTime.now())}",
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
                            text: customerData.customerName,
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            )),
                        pw.TextSpan(
                          text: " Shall be called as second party.",
                          style: pw.TextStyle(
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
                    padding: const pw.EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: pw.BoxDecoration(
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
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
                            "Service Day : ${customerData.deliveryDay}",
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
            padding:
                const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
    await Printing.sharePdf(
        bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
  }

  // Helper method to build the items table
  static pw.Widget _buildItemsTable(SalesManProvider salesmanPro,
      ServiceRequestSalesMan customerData, double totalAmount) {
    List<List<String>> tableData = [];

    // Add table headers
    tableData.add(["ITEM", "SERIAL NUMBER", "SALE TYPE", "QTY"]);

    // Add sales items

    tableData.add(
        ['Hot&Cool Dispensor', customerData.serviceRequestId, 'Facility', '1']);

    // Create the table
    return pw.Table.fromTextArray(
      border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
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

  // Helper method to create the items table
  static pw.Widget _createItemsTable(ServiceAgreementModel agreement) {
    print("asdasdadsaf");
    List<List<String>> tableData = [];

    // Add table headers
    tableData.add(["ITEM", "SERIAL NUMBER", "SALE TYPE", "QTY"]);

    // Add Five Gallon Bottle items
    if (agreement.fiveGallonBottle != null &&
        agreement.fiveGallonBottle!["QUANTITY"] != null) {
      tableData.add([
        'Five Gallon',
        '--',
        'Sale',
        agreement.fiveGallonBottle!["QUANTITY"].toString(),
      ]);
    }

    // Add deposit and facility items
    if (agreement.fiveGallonBottle != null &&
        agreement.fiveGallonBottle!["DEPOSIT"] != null &&
        agreement.fiveGallonBottle!["DEPOSIT"] != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Deposit',
        agreement.fiveGallonBottle!["DEPOSIT"].toString(),
      ]);
    }
    if (agreement.fiveGallonBottle != null &&
        agreement.fiveGallonBottle!["FACILITY"] != null &&
        agreement.fiveGallonBottle!["FACILITY"] != 0) {
      tableData.add([
        'Five Gallon',
        '--',
        'Facility',
        agreement.fiveGallonBottle!["FACILITY"].toString(),
      ]);
    }

    // Add other products
    if (agreement.products != null && agreement.products!.isNotEmpty) {
      agreement.products!.forEach((productName, details) {
        if (details["QUANTITY"] != null) {
          tableData.add([
            productName,
            '--',
            'Sale',
            details["QUANTITY"].toString(),
          ]);
        }
      });
    }

    // Add DSR Bottle if applicable
    if (agreement.dsrBottle != 0) {
      tableData.add([
        'DSR Bottle',
        '--',
        'Sale',
        agreement.dsrBottle.toString(),
      ]);
    }

    // Add Required Bottle if applicable
    if (agreement.requiredBottle != 0) {
      tableData.add([
        'Required Bottle',
        '--',
        'Sale',
        agreement.requiredBottle.toString(),
      ]);
    }

    // Create the table
    return pw.Table.fromTextArray(
      border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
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

  // Helper method to load the logo image
  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/agitha.png');
      final Uint8List bytes = data.buffer.asUint8List();
      return pw.MemoryImage(bytes);
    } catch (e) {
      print('Error loading logo image: $e');
      return null;
    }
  }
}


class _PdfItem {
  final String itemName;
  final String saleType;
  final double price;
  final int quantity;
  final double amount;
  final String uom;

  _PdfItem({
    required this.itemName,
    required this.saleType,
    required this.price,
    required this.quantity,
    required this.amount,
    required this.uom,
  });
}

List<_PdfItem> _getPdfTableItems(SalesManProvider salesManPro, CustomerDetailsModel customerData, {required bool isDeliveryNote}) {
  List<_PdfItem> tableItems = [];

  int waterQuantityForInvoice = salesManPro.dsrSaleCount;
  if (salesManPro.selectedPaymentTypes.contains("Coupon")) {
    int totalCouponUnits = salesManPro.selectedCoupons.fold(
      0,
      (sum, c) => sum + c.redeemedCount,
    );
    waterQuantityForInvoice = salesManPro.dsrSaleCount - totalCouponUnits;
    if (waterQuantityForInvoice < 0) {
      waterQuantityForInvoice = 0;
    }
  }

  if (waterQuantityForInvoice > 0) {
    tableItems.add(
      _PdfItem(
        itemName: 'Water',
        saleType: 'Sale',
        price: customerData.customerPrice,
        quantity: waterQuantityForInvoice,
        amount: customerData.customerPrice * waterQuantityForInvoice,
        uom: "1 PCS",
      ),
    );
  }

  if (salesManPro.soldMFocBottles > 0) {
    tableItems.add(
      _PdfItem(
        itemName: 'MFOC Water',
        saleType: 'Facility',
        price: 0.0,
        quantity: salesManPro.soldMFocBottles,
        amount: 0.0,
        uom: "1 PCS",
      ),
    );
  }
  if (salesManPro.soldFocBottles > 0) {
    tableItems.add(
      _PdfItem(
        itemName: 'FOC Water',
        saleType: 'Facility',
        price: 0.0,
        quantity: salesManPro.soldFocBottles,
        amount: 0.0,
        uom: "1 PCS",
      ),
    );
  }

  for (var item in salesManPro.getSelectedProductsItems()) {
    tableItems.add(
      _PdfItem(
        itemName: item.productName,
        saleType: "Sale",
        price: item.price,
        quantity: item.salesCount,
        amount: item.price * item.salesCount,
        uom: (item.piecesCount != null && item.piecesCount! > 0)
            ? "${item.piecesCount} PCS"
            : "1 PCS",
      ),
    );
  }
  for (var item in salesManPro.petBottlesWithTissueList.where((e) => e.focCount > 0)) {
    tableItems.add(
      _PdfItem(
        itemName: isDeliveryNote ? item.productName : '${item.productName} (FOC)',
        saleType: "FOC",
        price: 0.0,
        quantity: item.focCount,
        amount: 0.0,
        uom: (item.piecesCount != null && item.piecesCount! > 0)
            ? "${item.piecesCount} PCS"
            : "1 PCS",
      ),
    );
  }

  for (var item in salesManPro.couponsDataList.where((item) => item.isSelected)) {
    tableItems.add(
      _PdfItem(
        itemName: item.couponName,
        saleType: "Sale",
        price: item.couponPrice.toDouble(),
        quantity: item.selectedQuantity,
        amount: item.couponPrice.toDouble() * item.selectedQuantity,
        uom: "1 PCS",
      ),
    );
  }

  if (!isDeliveryNote) {
    if (salesManPro.fiveGallonLostFacility != 0 ||
        salesManPro.fiveGallonLostDeposit != 0 ||
        salesManPro.lostFocQuantity != 0) {
      if (salesManPro.fiveGallonLostFacility != 0 || salesManPro.lostFocQuantity != 0) {
        final int lostTotal = salesManPro.fiveGallonLostFacility + salesManPro.lostFocQuantity;
        tableItems.add(
          _PdfItem(
            itemName: 'Five Gallon (Lost)',
            saleType: 'Facility',
            price: customerData.fiveGallonBottle.depositPrice,
            quantity: lostTotal,
            amount: lostTotal * customerData.fiveGallonBottle.depositPrice,
            uom: "1 PCS",
          ),
        );
      }
      if (salesManPro.fiveGallonLostDeposit != 0) {
        tableItems.add(
          _PdfItem(
            itemName: 'Five Gallon (Lost)',
            saleType: 'Deposit',
            price: 0,
            quantity: salesManPro.fiveGallonLostDeposit,
            amount: 0,
            uom: "1 PCS",
          ),
        );
      }
    }

    for (var item in salesManPro.getSelectedLostAgreementItems()) {
      tableItems.add(
        _PdfItem(
          itemName: item.productName,
          saleType: 'Facility',
          price: item.price,
          quantity: item.salesCount,
          amount: item.price * item.salesCount,
          uom: (item.piecesCount != null && item.piecesCount! > 0)
              ? "${item.piecesCount} PCS"
              : "1 PCS",
        ),
      );
    }
  }

  for (var item in salesManPro.getSelectedExtraAgreementItemsForInvoice()) {
    if (item.plans == "Sale") {
      tableItems.add(
        _PdfItem(
          itemName: item.productName,
          saleType: item.plans,
          price: item.plans == "Sale" ? item.price : 0,
          quantity: item.salesCount,
          amount: item.plans == "Sale" ? item.price * item.salesCount : 0,
          uom: (item.piecesCount != null && item.piecesCount! > 0)
              ? "${item.piecesCount} PCS"
              : "1 PCS",
        ),
      );
    }
  }
  return tableItems.where((item) => item.quantity > 0).toList();
}

pw.Widget _buildInvoicePdfPage({
  required CustomerDetailsModel customerData,
  required String billId,
  required String title,
  required List<_PdfItem> tableItems,
  required pw.ImageProvider? logoImage,
  required pw.Font font,
  required pw.Font fontBold,
  required pw.Font fontMedium,
}) {
  double subtotal = 0;
  double vatTotal = 0;
  for (var item in tableItems) {
    double quantity = item.quantity.toDouble();
    double rate = item.price;
    double unitPrice = customerData.customerTaxCategory == "INCLUDING" ? rate / 1.05 : rate;
    double grossAmount = quantity * unitPrice;
    double vatAmount = grossAmount * 0.05;
    subtotal += grossAmount;
    vatTotal += vatAmount;
  }
  double netTotal = subtotal + vatTotal;
  final bool isDeliveryNote = title == "Delivery Note";

  final headerStyle = pw.TextStyle(font: fontBold, fontSize: 6.5, color: PdfColors.black);
  final cellStyle = pw.TextStyle(font: font, fontSize: 6.5, color: PdfColors.black);

  return pw.Container(
    width: double.infinity,
    padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 15),
    decoration: const pw.BoxDecoration(
      color: PdfColors.white,
    ),
    child: pw.Column(
      children: [
        // Header
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                if (logoImage != null)
                  pw.Image(logoImage, width: 80, height: 45)
                else
                  pw.SizedBox(width: 80, height: 45),
                pw.SizedBox(width: 8),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "RIVIERE MINERAL WATER DESALINATION\nAND FILLING FACTORY - L.L.C - S.P.C",
                      style: pw.TextStyle(
                        font: fontBold,
                        fontSize: 7,
                        color: PdfColors.black,
                      ),
                    ),
                    pw.SizedBox(height: 2),
                    pw.Text(
                      "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi\n"
                      "Tel: +9712500280\n"
                      "email: accounts.riviere@agthia.com\n"
                      "TRN: 100264623800003",
                      style: pw.TextStyle(
                        font: font,
                        fontSize: 6,
                        color: PdfColors.black,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            pw.Text(
              title,
              style: pw.TextStyle(
                font: fontBold,
                fontSize: 16,
                color: PdfColors.black,
              ),
            ),
          ],
        ),
        pw.SizedBox(height: 4),
        pw.Divider(color: PdfColors.grey400, thickness: 0.5),
        pw.SizedBox(height: 6),

        // Bill to and Date row
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(
              flex: 3,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: double.infinity,
                    padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
                      borderRadius: const pw.BorderRadius.only(
                        topLeft: pw.Radius.circular(4),
                        topRight: pw.Radius.circular(4),
                      ),
                      color: PdfColors.white,
                    ),
                    child: pw.Text(
                      "Bill to",
                      style: pw.TextStyle(
                        font: fontBold,
                        fontSize: 7.5,
                        color: PdfColors.black,
                      ),
                    ),
                  ),
                  pw.Container(
                    width: double.infinity,
                    padding: const pw.EdgeInsets.all(8),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
                      borderRadius: const pw.BorderRadius.only(
                        bottomLeft: pw.Radius.circular(4),
                        bottomRight: pw.Radius.circular(4),
                      ),
                      color: PdfColors.white,
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          customerData.customerName,
                          style: pw.TextStyle(
                            font: fontBold,
                            fontSize: 7.5,
                            color: PdfColors.black,
                          ),
                        ),
                        pw.SizedBox(height: 1),
                        pw.Text(
                          "${customerData.buildingName}, ${customerData.buildingNumber},\n"
                          "${customerData.region}, ${customerData.route}",
                          style: pw.TextStyle(
                            font: font,
                            fontSize: 7,
                            color: PdfColors.black,
                            height: 1.2,
                          ),
                        ),
                        pw.SizedBox(height: 1),
                        pw.Text(
                          "TEL: ${customerData.customerPhone}",
                          style: pw.TextStyle(
                            font: font,
                            fontSize: 7,
                            color: PdfColors.black,
                          ),
                        ),
                        if (customerData.trnNumber.isNotEmpty) ...[
                          pw.SizedBox(height: 1),
                          pw.Text(
                            "TRN: ${customerData.trnNumber}",
                            style: pw.TextStyle(
                              font: font,
                              fontSize: 7,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            pw.SizedBox(width: 8),
            pw.Expanded(
              flex: 2,
              child: pw.Table(
                border: pw.TableBorder.all(
                  color: PdfColors.grey400,
                  width: 0.5,
                ),
                columnWidths: const {
                  0: pw.FlexColumnWidth(1),
                  1: pw.FlexColumnWidth(1),
                },
                children: [
                  pw.TableRow(
                    children: [
                      pw.Container(
                        alignment: pw.Alignment.center,
                        padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                        child: pw.Text(
                          "Date",
                          style: pw.TextStyle(
                            font: fontBold,
                            fontSize: 7.5,
                            color: PdfColors.black,
                          ),
                        ),
                      ),
                      pw.Container(
                        alignment: pw.Alignment.center,
                        padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                        child: pw.Text(
                          title == "Delivery Note" ? "Delivery Note #" : "Invoice #",
                          style: pw.TextStyle(
                            font: fontBold,
                            fontSize: 7.5,
                            color: PdfColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Container(
                        alignment: pw.Alignment.center,
                        padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                        child: pw.Text(
                          DateFormat('dd-MM-yyyy').format(DateTime.now()),
                          style: pw.TextStyle(
                            font: font,
                            fontSize: 7.5,
                            color: PdfColors.black,
                          ),
                        ),
                      ),
                      pw.Container(
                        alignment: pw.Alignment.center,
                        padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                        child: pw.Text(
                          billId,
                          style: pw.TextStyle(
                            font: font,
                            fontSize: 7,
                            color: PdfColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (title == "Delivery Note") ...[
                    pw.TableRow(
                      children: [
                        pw.Container(
                          alignment: pw.Alignment.center,
                          padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                          child: pw.Text(
                            "P.O. Number",
                            style: pw.TextStyle(
                              font: fontBold,
                              fontSize: 7.5,
                              color: PdfColors.black,
                            ),
                          ),
                        ),
                        pw.Container(
                          alignment: pw.Alignment.center,
                          padding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                          child: pw.Text(
                            "Terms",
                            style: pw.TextStyle(
                              font: fontBold,
                              fontSize: 7.5,
                              color: PdfColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    pw.TableRow(
                      children: [
                        pw.Container(
                          alignment: pw.Alignment.center,
                          padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                          child: pw.Text(
                            (customerData.poNumber != null && customerData.poNumber!.isNotEmpty)
                                ? customerData.poNumber!
                                : 'N/A',
                            style: pw.TextStyle(
                              font: font,
                              fontSize: 7.5,
                              color: PdfColors.black,
                            ),
                          ),
                        ),
                        pw.Container(
                          alignment: pw.Alignment.center,
                          padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                          child: pw.Text(
                            "CREDIT",
                            style: pw.TextStyle(
                              font: font,
                              fontSize: 7.5,
                              color: PdfColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        pw.SizedBox(height: 8),

        // Table
        pw.Container(
          width: double.infinity,
          decoration: pw.BoxDecoration(
            borderRadius: pw.BorderRadius.circular(4),
            border: pw.Border.all(color: PdfColors.grey300, width: 0.5),
          ),
          child: pw.Table(
              border: const pw.TableBorder(
                horizontalInside: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
                verticalInside: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
                bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
              ),
              columnWidths: title == "Delivery Note"
                  ? const {
                      0: pw.FixedColumnWidth(40),
                      1: pw.FlexColumnWidth(),
                      2: pw.FixedColumnWidth(60),
                    }
                  : const {
                      0: pw.FixedColumnWidth(25),
                      1: pw.FlexColumnWidth(),
                      2: pw.FixedColumnWidth(35),
                      3: pw.FixedColumnWidth(35),
                      4: pw.FixedColumnWidth(40),
                      5: pw.FixedColumnWidth(45),
                      6: pw.FixedColumnWidth(35),
                      7: pw.FixedColumnWidth(40),
                      8: pw.FixedColumnWidth(50),
                    },
              children: [
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey100),
                  children: title == "Delivery Note"
                      ? [
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("Sl No", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 4), child: pw.Text("Description", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("Qty", style: headerStyle, textAlign: pw.TextAlign.center)),
                        ]
                      : [
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("S.No", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 4), child: pw.Text("Description", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("UOM", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("Quantity", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("Price\n(AED)", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("Taxable\nValue\n(AED)", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("Vat Rate\n(%)", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("VAT Amt.\n(AED)", style: headerStyle, textAlign: pw.TextAlign.center)),
                          pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 4), child: pw.Text("Total\nAmount\n(AED)", style: headerStyle, textAlign: pw.TextAlign.center)),
                        ],
                ),
                ...tableItems.asMap().entries.map((entry) {
                  int index = entry.key;
                  var item = entry.value;
                  double quantity = item.quantity.toDouble();
                  double rate = item.price;
                  double unitPrice = customerData.customerTaxCategory == "INCLUDING" ? rate / 1.05 : rate;
                  double grossAmount = quantity * unitPrice;
                  double vatPercentage = 5.0;
                  double vatAmount = grossAmount * 0.05;
                  double netAmount = grossAmount + vatAmount;

                  return pw.TableRow(
                    children: title == "Delivery Note"
                        ? [
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text("${index + 1}", style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.centerLeft, padding: const pw.EdgeInsets.symmetric(vertical: 3, horizontal: 4), child: pw.Text(item.itemName, style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text(quantity.toStringAsFixed(0), style: cellStyle)),
                          ]
                        : [
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text("${index + 1}", style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.centerLeft, padding: const pw.EdgeInsets.symmetric(vertical: 3, horizontal: 4), child: pw.Text(item.itemName, style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text(item.uom, style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text(quantity.toStringAsFixed(0), style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text(unitPrice.toStringAsFixed(4), style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text(grossAmount.toStringAsFixed(2), style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text(vatPercentage.toStringAsFixed(2), style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text(vatAmount.toStringAsFixed(2), style: cellStyle)),
                            pw.Container(alignment: pw.Alignment.center, padding: const pw.EdgeInsets.symmetric(vertical: 3), child: pw.Text(netAmount.toStringAsFixed(2), style: cellStyle)),
                          ],
                  );
                }).toList(),
              ],
            ),
          ),
        pw.SizedBox(height: 8),

        // Footer Row
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            if (!isDeliveryNote)
              pw.Container(
                width: 175,
                padding: const pw.EdgeInsets.all(5),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey300, width: 0.5),
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "Please make your payments in favour of:",
                      style: pw.TextStyle(
                        font: fontBold,
                        fontSize: 5.5,
                        color: PdfColors.black,
                      ),
                    ),
                    pw.SizedBox(height: 1),
                    pw.Text(
                      "Account Name: RIVIERE MNRL WTR DESLN&FLNG FCT LLC\n"
                      "Account Number: 0004269398061\n"
                      "Swift Code: NRAKAEAK\n"
                      "IBAN: AE330400000004269398061\n"
                      "Bank Name: RAK bank\n"
                      "Address: Abu Dhabi Branch",
                      style: pw.TextStyle(
                        font: font,
                        fontSize: 5,
                        color: PdfColors.black,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              )
            else
              pw.SizedBox(width: 175),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                pw.SizedBox(
                  width: 140,
                  child: pw.Column(
                    children: [
                      if (!isDeliveryNote) ...[
                        pw.Container(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          decoration: pw.BoxDecoration(
                            border: pw.Border.all(color: PdfColors.black, width: 0.8),
                          ),
                          child: pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                "Subtotal:",
                                style: pw.TextStyle(
                                  font: fontBold,
                                  fontSize: 6.5,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                "AED ${subtotal.toStringAsFixed(2)}",
                                style: pw.TextStyle(
                                  font: fontBold,
                                  fontSize: 6.5,
                                  color: PdfColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          child: pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                "Rounding:",
                                style: pw.TextStyle(
                                  font: font,
                                  fontSize: 6.5,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                "AED 0.00",
                                style: pw.TextStyle(
                                  font: fontBold,
                                  fontSize: 6.5,
                                  color: PdfColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 2),
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          child: pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                "Total Before Tax:",
                                style: pw.TextStyle(
                                  font: font,
                                  fontSize: 6.5,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                "AED ${subtotal.toStringAsFixed(2)}",
                                style: pw.TextStyle(
                                  font: fontBold,
                                  fontSize: 6.5,
                                  color: PdfColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 2),
                        pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          child: pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                "Total Tax Amount:",
                                style: pw.TextStyle(
                                  font: font,
                                  fontSize: 6.5,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                "AED ${vatTotal.toStringAsFixed(2)}",
                                style: pw.TextStyle(
                                  font: fontBold,
                                  fontSize: 6.5,
                                  color: PdfColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        pw.SizedBox(height: 4),
                      ],
                      pw.Container(
                        padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        decoration: pw.BoxDecoration(
                          border: pw.Border.all(color: PdfColors.black, width: 0.8),
                        ),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              "Total Amount",
                              style: pw.TextStyle(
                                font: fontBold,
                                fontSize: 6.5,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "AED ${netTotal.toStringAsFixed(2)}",
                              style: pw.TextStyle(
                                font: fontBold,
                                fontSize: 6.5,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 8),
                pw.Container(
                  width: 175,
                  padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.black, width: 0.8),
                    borderRadius: pw.BorderRadius.circular(8),
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      _pdfAmountToWords(netTotal),
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        font: fontBold,
                        fontSize: 7,
                        color: PdfColors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        pw.Spacer(),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.center,
              children: [
                pw.Container(
                  width: 110,
                  height: 0.8,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  "Customer Signature",
                  style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 7,
                    color: PdfColors.black,
                  ),
                ),
              ],
            ),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.center,
              children: [
                pw.Container(
                  width: 110,
                  height: 0.8,
                  color: PdfColors.black,
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  "For Riviere Mineral Water",
                  style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 7,
                    color: PdfColors.black,
                  ),
                ),
                pw.SizedBox(height: 2),
                // pw.Text(
                //   "Carry Over: 0.00",
                //   style: pw.TextStyle(
                //     font: font,
                //     fontSize: 6,
                //     color: PdfColors.black,
                //   ),
                // ),
              ],
            ),
          ],
        ),
        pw.SizedBox(height: 15),
        pw.Text(
          ". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .",
          style: pw.TextStyle(color: PdfColors.grey400, fontSize: 6),
        ),
        pw.SizedBox(height: 6),
        pw.Text(
          "Note: If no comments Received from customer within 15 days, the invoice is deemed to be accepted and the amount is due as per the credit terms.",
          style: pw.TextStyle(
            font: fontBold,
            fontSize: 6,
            color: PdfColors.grey700,
          ),
        ),
      ],
    ),
  );
}

pw.Widget _buildPdfTotalRow(String label, String value, bool isBold, pw.Font font, pw.Font fontBold) {
  return pw.Container(
    padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
    decoration: pw.BoxDecoration(
      border: isBold ? const pw.Border(top: pw.BorderSide(color: PdfColors.black, width: 0.8)) : null,
      color: isBold ? PdfColors.grey100 : null,
    ),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(
          label,
          style: pw.TextStyle(
            font: isBold ? fontBold : font,
            fontSize: 6.5,
            color: PdfColors.black,
          ),
        ),
        pw.Text(
          value,
          style: pw.TextStyle(
            font: fontBold,
            fontSize: 6.5,
            color: PdfColors.black,
          ),
        ),
      ],
    ),
  );
}

String _pdfAmountToWords(double amount) {
  if (amount <= 0) return "ZERO AED ONLY";

  int dirhams = amount.truncate();
  int fils = ((amount - dirhams) * 100).round();

  String dirhamWords = _pdfConvertIntegerToWords(dirhams);
  String filsWords = fils > 0 ? _pdfConvertIntegerToWords(fils) : "";

  String result = dirhamWords.toUpperCase() + " AED";
  if (filsWords.isNotEmpty) {
    result += " AND " + filsWords.toUpperCase() + " FILS";
  }
  result += " ONLY";
  return result;
}

String _pdfConvertIntegerToWords(int number) {
  if (number == 0) return "zero";

  const ones = [
    "", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine",
    "ten", "eleven", "twelve", "thirteen", "fourteen", "fifteen", "sixteen", "seventeen", "eighteen", "nineteen"
  ];

  const tens = [
    "", "", "twenty", "thirty", "forty", "fifty", "sixty", "seventy", "eighty", "ninety"
  ];

  String convertLessThanOneThousand(int n) {
    String words = "";
    if (n >= 100) {
      words += ones[n ~/ 100] + " hundred";
      n %= 100;
      if (n > 0) words += " ";
    }
    if (n >= 20) {
      words += tens[n ~/ 10];
      n %= 10;
      if (n > 0) words += " " + ones[n];
    } else if (n > 0) {
      words += ones[n];
    }
    return words;
  }

  int temp = number;
  String result = "";
  int place = 0;

  const thousands = ["", "thousand", "million", "billion"];

  while (temp > 0) {
    int n = temp % 1000;
    if (n != 0) {
      String s = convertLessThanOneThousand(n);
      result = s + (thousands[place].isNotEmpty ? " " + thousands[place] : "") + (result.isNotEmpty ? " " + result : "");
    }
    temp ~/= 1000;
    place++;
  }

  return result.trim();
}
