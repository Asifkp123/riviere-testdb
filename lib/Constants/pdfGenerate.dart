import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';

import '../Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import '../Modules/Sales Executive/models/customerDetailsModel.dart'; // For date formatting

class InvoicePDFGenerator {
  static Future<Uint8List> generateInvoicePDF({
    required String customerName,
    required String buildingName,
    required String buildingNumber,
    required String floorNumber,
    required String roomNumber,
    required String address,
    required String phone,
    required String email,
    required String refNo,
    required String date,
    required String salesExecutive,
    required String serviceDay,
    required String paymentType,
    required List<Map<String, dynamic>> items,
    required double totalAmount,
    required String route,
    required String billid,
    required String region,
    required BuildContext context,
    required CustomerDetailsModel model,
    bool? showDeliveryNote,
  }) async {
    print("ddddddddddddddddddddddd");
    final bool shouldShowDeliveryNote = showDeliveryNote ??
        !(model.creditCustomerStatus == "PENDING" ||
            (model.creditCustomerStatus.isEmpty ?? true));
    final String documentTitle =
        shouldShowDeliveryNote ? 'Delivery Note' : 'Tax Invoice';
    // Create a PDF document
    final pdf = pw.Document();

    // Load custom fonts
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();

    // Load logo and background images
    final ByteData logoBytes = await rootBundle.load("assets/images/Logo.png");
    final Uint8List logoImage = logoBytes.buffer.asUint8List();
    final ByteData backImageBytes =
        await rootBundle.load('assets/invoice_backside.png');
    final Uint8List backImage = backImageBytes.buffer.asUint8List();

    // Date formatter
    final outputDateTimeInvoiceFormat = DateFormat('dd-MM-yyyy');

    // Get tax category from context
    final SalesExecutiveProvider salesExecutiveProvider =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    final String taxCategory = model.customerTaxCategory ?? "EXCLUDING";

    // Page 1: Invoice Details
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Container(
            padding: const pw.EdgeInsets.all(15),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Header Section
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          documentTitle,
                          style: pw.TextStyle(
                            fontSize: 14,
                            font: fontBold,
                            color: PdfColors.black,
                          ),
                        ),
                        // if (!shouldShowDeliveryNote) ...[
                        //   pw.SizedBox(height: 3),
                        //   pw.Text(
                        //     'TRN: 100264623800003',
                        //     style: pw.TextStyle(
                        //       fontSize: 11,
                        //       font: font,
                        //       color: PdfColors.black,
                        //     ),
                        //   ),
                      ],
                      // ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Image(pw.MemoryImage(logoImage), width: 50),
                        pw.SizedBox(height: 2),
                        pw.Text(
                          'Mineral-Water',
                          style: pw.TextStyle(
                              font: fontMedium,
                              fontSize: 8,
                              color: PdfColors.black),
                        ),
                        pw.Text(
                          'Desalination & Filling Factory',
                          style: pw.TextStyle(
                              font: font, fontSize: 8, color: PdfColors.black),
                        ),
                        pw.Text(
                          'Toll Free 800 50005',
                          style: pw.TextStyle(
                              font: font, fontSize: 8, color: PdfColors.black),
                        ),
                        pw.Text(
                          'E-mail: info@rivierewater.com',
                          style: pw.TextStyle(
                              font: font, fontSize: 8, color: PdfColors.black),
                        ),
                        pw.Text(
                          'TRN: 100264623800003',
                          style: pw.TextStyle(
                              font: font, fontSize: 8, color: PdfColors.black),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 3),
                pw.Divider(color: PdfColors.grey500),
                pw.SizedBox(height: 5),

                // Bill to and Invoice Details Row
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
                          borderRadius: pw.BorderRadius.circular(6),
                          border: pw.Border.all(
                            color: PdfColors.grey400,
                            width: 1,
                          ),
                        ),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              'Bill to:',
                              style: pw.TextStyle(
                                fontSize: 9,
                                font: fontBold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              customerName,
                              style: pw.TextStyle(
                                  fontSize: 9,
                                  font: fontMedium,
                                  color: PdfColors.black),
                            ),
                            pw.Text(
                              '$buildingName, $buildingNumber',
                              style: pw.TextStyle(
                                  fontSize: 9,
                                  font: font,
                                  color: PdfColors.black),
                            ),
                            pw.Text(
                              'TEL: $phone',
                              style: pw.TextStyle(
                                  fontSize: 9,
                                  font: font,
                                  color: PdfColors.black),
                            ),
                            pw.Text(
                              '$region, $route',
                              style: pw.TextStyle(
                                  fontSize: 9,
                                  font: font,
                                  color: PdfColors.black),
                            ),
                            pw.Text(
                              address,
                              style: pw.TextStyle(
                                  fontSize: 9,
                                  font: font,
                                  color: PdfColors.black),
                            ),
                            // if (!shouldShowDeliveryNote && model.trnNumber.isNotEmpty)
                            pw.Text(
                              'TRN: ${model.trnNumber}',
                              style: pw.TextStyle(
                                  fontSize: 9,
                                  font: font,
                                  color: PdfColors.black),
                            ),
                          ],
                        ),
                      ),
                    ),
                    pw.SizedBox(width: 10),
                    // Date and Invoice Number table
                    pw.Expanded(
                      flex: 2,
                      child: shouldShowDeliveryNote
                          ? _buildDeliveryNoteInfoTable(
                              invoiceNumber: '${route}_$billid',
                              formattedDate: outputDateTimeInvoiceFormat
                                  .format(DateTime.now()),
                              model: model,
                              font: font,
                              fontBold: fontBold,
                            )
                          : _buildInvoiceInfoTable(
                              invoiceNumber: '${route}_$billid',
                              formattedDate: outputDateTimeInvoiceFormat
                                  .format(DateTime.now()),
                              font: font,
                              fontBold: fontBold,
                            ),
                    ),
                  ],
                ),
                pw.SizedBox(height: 10),

                // Items Table with VAT
                shouldShowDeliveryNote
                    ? _buildDeliveryNoteTable(
                        items: items,
                        font: font,
                        fontMedium: fontMedium,
                      )
                    : _buildVATTable(
                        items: items,
                        font: font,
                        fontBold: fontBold,
                        taxCategory: taxCategory,
                      ),

                pw.SizedBox(height: 10),

                // Total Amount
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.Padding(
                      padding: const pw.EdgeInsets.only(right: 8),
                      child: pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: 'Total Amount',
                              style: pw.TextStyle(
                                fontSize: 9,
                                font: fontBold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.TextSpan(
                              text: ': ',
                              style: pw.TextStyle(
                                fontSize: 9,
                                font: fontBold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.TextSpan(
                              text:
                                  '${shouldShowDeliveryNote ? totalAmount.toStringAsFixed(2) : _calculateTotalAmount(items, taxCategory)} AED',
                              style: pw.TextStyle(
                                fontSize: 9,
                                font: fontBold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                pw.Spacer(),
                pw.Center(
                  child: pw.Text(
                      shouldShowDeliveryNote
                          ? 'Delivery confirmed'
                          : 'Thank you',
                      style: pw.TextStyle(font: font, fontSize: 7)),
                ),
              ],
            ),
          );
        },
      ),
    );

    salesExecutiveProvider.downloadInvoiceLoaderOff();
    salesExecutiveProvider.downloadLoaderOff();
    return pdf.save();
  }

  // Helper method to build VAT table
  static pw.Widget _buildVATTable({
    required List<Map<String, dynamic>> items,
    required pw.Font font,
    required pw.Font fontBold,
    required String taxCategory,
  }) {
    // Calculate totals for subtotal row
    double totalGrossAmount = 0.0;
    double totalVATAmount = 0.0;
    double totalNetAmount = 0.0;

    for (var item in items) {
      double quantity = item['quantity'] is int
          ? (item['quantity'] as int).toDouble()
          : double.parse(item['quantity'].toString());
      double rate = double.parse(item['rate'].toString());

      double unitPrice = taxCategory == "INCLUDING" ? rate / 1.05 : rate;
      double grossAmount = quantity * unitPrice;
      double vatAmount = grossAmount * 0.05;
      double netAmount = grossAmount + vatAmount;

      totalGrossAmount += grossAmount;
      totalVATAmount += vatAmount;
      totalNetAmount += netAmount;
    }

    return pw.Container(
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(5),
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Column(
        children: [
          pw.Table(
            border: const pw.TableBorder(
              top: pw.BorderSide(color: PdfColors.grey, width: 1),
              bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
              left: pw.BorderSide(color: PdfColors.grey, width: 1),
              right: pw.BorderSide(color: PdfColors.grey, width: 1),
              horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 1),
              verticalInside: pw.BorderSide.none,
            ),
            columnWidths: {
              0: const pw.FixedColumnWidth(30),
              1: const pw.FlexColumnWidth(2),
              2: const pw.FixedColumnWidth(50),
              3: const pw.FixedColumnWidth(55),
              4: const pw.FixedColumnWidth(60),
              5: const pw.FixedColumnWidth(40),
              6: const pw.FixedColumnWidth(55),
              7: const pw.FixedColumnWidth(65),
            },
            children: [
              // Header row
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.white),
                children: [
                  _buildTableHeaderCell('Sl No', fontBold, 7),
                  _buildTableHeaderCell('Description', fontBold, 7),
                  _buildTableHeaderCell('Quantity', fontBold, 7),
                  _buildTableHeaderCell('Unit Price', fontBold, 7),
                  _buildTableHeaderCell('Gross Amt.', fontBold, 7),
                  _buildTableHeaderCell('VAT', fontBold, 7),
                  _buildTableHeaderCell('VAT Amt.', fontBold, 7),
                  _buildTableHeaderCell('Net Amount', fontBold, 7),
                ],
              ),
              // Data rows
              ...items.asMap().entries.map((entry) {
                int index = entry.key;
                var item = entry.value;
                double quantity = item['quantity'] is int
                    ? (item['quantity'] as int).toDouble()
                    : double.parse(item['quantity'].toString());
                double rate = double.parse(item['rate'].toString());

                double unitPrice =
                    taxCategory == "INCLUDING" ? rate / 1.05 : rate;
                double grossAmount = quantity * unitPrice;
                double vatPercentage = 5.0;
                double vatAmount = grossAmount * (vatPercentage / 100);
                double netAmount = grossAmount + vatAmount;

                return pw.TableRow(
                  children: [
                    _buildTableDataCell('${index + 1}', font, 6.5),
                    _buildTableDataCell(
                        '${item['name']} (${item['type'] ?? 'Sale'})',
                        font,
                        6.5),
                    _buildTableDataCell(quantity.toStringAsFixed(0), font, 6.5),
                    _buildTableDataCell(
                        unitPrice.toStringAsFixed(2), font, 6.5),
                    _buildTableDataCell(
                        grossAmount.toStringAsFixed(2), font, 6.5),
                    _buildTableDataCell(
                        '${vatPercentage.toStringAsFixed(0)}%', font, 6.5),
                    _buildTableDataCell(
                        vatAmount.toStringAsFixed(2), font, 6.5),
                    _buildTableDataCell(
                        netAmount.toStringAsFixed(2), fontBold, 6.5),
                  ],
                );
              }),
              // Subtotal row
              pw.TableRow(
                children: [
                  pw.SizedBox(),
                  _buildTableDataCell('Subtotal', fontBold, 7,
                      alignment: pw.TextAlign.right),
                  pw.SizedBox(),
                  pw.SizedBox(),
                  _buildTableDataCell(
                      totalGrossAmount.toStringAsFixed(2), fontBold, 6.5),
                  pw.SizedBox(),
                  _buildTableDataCell(
                      totalVATAmount.toStringAsFixed(2), fontBold, 6.5),
                  _buildTableDataCell(
                      totalNetAmount.toStringAsFixed(2), fontBold, 6.5),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildDeliveryNoteInfoTable({
    required String invoiceNumber,
    required String formattedDate,
    required CustomerDetailsModel model,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    final String? poNumber = model.poNumber!.isNotEmpty ? model.poNumber : '--';
    String terms = "Credit";

    return pw.Container(
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(6),
        border: pw.Border.all(
          color: PdfColors.grey400,
          width: 1,
        ),
      ),
      child: pw.Table(
        columnWidths: const {
          0: pw.FlexColumnWidth(),
          1: pw.FlexColumnWidth(),
        },
        border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey200, width: 0.7),
          verticalInside: pw.BorderSide.none,
        ),
        children: [
          _infoHeaderRow('Date', 'Delivery Note No', fontBold),
          _infoDataRow(formattedDate, invoiceNumber, font),
          _infoHeaderRow('P.O. Number', 'Terms', fontBold),
          _infoDataRow(poNumber!, terms, font),
        ],
      ),
    );
  }

  static pw.Widget _buildInvoiceInfoTable({
    required String invoiceNumber,
    required String formattedDate,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(6),
        border: pw.Border.all(
          color: PdfColors.grey400,
          width: 1,
        ),
      ),
      child: pw.Table(
        columnWidths: const {
          0: pw.FlexColumnWidth(),
          1: pw.FlexColumnWidth(),
        },
        border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey200, width: 0.7),
          verticalInside: pw.BorderSide.none,
        ),
        children: [
          _infoHeaderRow('Date', 'Invoice Number', fontBold),
          _infoDataRow(formattedDate, invoiceNumber, font),
        ],
      ),
    );
  }

  static pw.TableRow _infoHeaderRow(
      String left, String right, pw.Font fontBold) {
    return pw.TableRow(
      decoration: const pw.BoxDecoration(color: PdfColors.grey300),
      children: [
        _infoTableCell(left, fontBold, isHeader: true),
        _infoTableCell(right, fontBold,
            isHeader: true, alignment: pw.TextAlign.right),
      ],
    );
  }

  static pw.TableRow _infoDataRow(String left, String right, pw.Font font) {
    return pw.TableRow(
      children: [
        _infoTableCell(left, font, alignment: pw.TextAlign.left),
        _infoTableCell(right, font, alignment: pw.TextAlign.right),
      ],
    );
  }

  static pw.Widget _infoTableCell(String text, pw.Font font,
      {bool isHeader = false, pw.TextAlign alignment = pw.TextAlign.left}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: font,
          fontSize: 8,
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: PdfColors.black,
        ),
        textAlign: alignment,
      ),
    );
  }

  static pw.Widget _buildDeliveryNoteTable({
    required List<Map<String, dynamic>> items,
    required pw.Font font,
    required pw.Font fontMedium,
  }) {
    final rows = <pw.TableRow>[];
    int sl = 1;

    for (final item in items) {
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
            _deliveryNoteCell(sl.toString(), font),
            _deliveryNoteCell(description, fontMedium,
                alignment: pw.TextAlign.left),
            _deliveryNoteCell(qtyText, font, alignment: pw.TextAlign.right),
          ],
        ),
      );
      sl++;
    }

    if (rows.isEmpty) {
      rows.add(
        pw.TableRow(
          children: [
            _deliveryNoteCell('-', font),
            _deliveryNoteCell('No items', font, alignment: pw.TextAlign.left),
            _deliveryNoteCell('-', font, alignment: pw.TextAlign.right),
          ],
        ),
      );
    }

    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 1),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
        left: pw.BorderSide(color: PdfColors.grey, width: 1),
        right: pw.BorderSide(color: PdfColors.grey, width: 1),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.7),
        verticalInside: pw.BorderSide(color: PdfColors.grey, width: 0.7),
      ),
      columnWidths: const {
        0: pw.FixedColumnWidth(45),
        1: pw.FlexColumnWidth(),
        2: pw.FixedColumnWidth(60),
      },
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.grey300),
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

  // Helper method to create table header cells
  static pw.Widget _buildTableHeaderCell(
      String text, pw.Font font, double fontSize) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: fontSize),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  // Helper method to create table data cells
  static pw.Widget _buildTableDataCell(
      String text, pw.Font font, double fontSize,
      {pw.TextAlign alignment = pw.TextAlign.center}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: fontSize),
        textAlign: alignment,
      ),
    );
  }

  // Helper method to calculate total amount
  static String _calculateTotalAmount(
      List<Map<String, dynamic>> items, String taxCategory) {
    double total = 0.0;
    for (var item in items) {
      double quantity = item['quantity'] is int
          ? (item['quantity'] as int).toDouble()
          : double.parse(item['quantity'].toString());
      double rate = double.parse(item['rate'].toString());

      double unitPrice = taxCategory == "INCLUDING" ? rate / 1.05 : rate;
      double grossAmount = quantity * unitPrice;
      double vatAmount = grossAmount * 0.05;
      total += (grossAmount + vatAmount);
    }
    return total.toStringAsFixed(2);
  }

  // static pw.Widget buildPage({
  //   required pw.Font font,
  //   required pw.Font fontBold,
  //   required pw.Font fontMedium,
  //   required Uint8List logoImage,
  //   required String customerName,
  //   required String buildingName,
  //   required String buildingNumber,
  //   required String floorNumber,
  //   required String roomNumber,
  //   required String address,
  //   required String phone,
  //   required String email,
  //   required String refNo,
  //   required String date,
  //   required String salesExecutive,
  //   required String serviceDay,
  //   required String paymentType,
  //   required List<Map<String, dynamic>> items,
  //   required double totalAmount,
  //   required String route,
  //   required String billid,
  //   required String region,
  //   required String? poNumber,
  //   String taxCategory = "INCLUDING",
  //   bool showDeliveryNote = false,
  // }) {
  //   print("fbjnfgkjtnjkg");
  //   final outputDateTimeInvoiceFormat = DateFormat('dd-MM-yyyy');
  //
  //   return pw.Container(
  //     padding: const pw.EdgeInsets.all(15),
  //     child: pw.Column(
  //       crossAxisAlignment: pw.CrossAxisAlignment.start,
  //       children: [
  //         // Header Section
  //         pw.Row(
  //           crossAxisAlignment: pw.CrossAxisAlignment.start,
  //           mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  //           children: [
  //             pw.Column(
  //               crossAxisAlignment: pw.CrossAxisAlignment.start,
  //               children: [
  //                 pw.Text(
  //                   showDeliveryNote?'Delivery Note': 'Tax Invoice',
  //                   style: pw.TextStyle(
  //                     fontSize: 14,
  //                     font: fontBold,
  //                     color: PdfColors.black,
  //                   ),
  //                 ),
  //                showDeliveryNote?pw.SizedBox():
  //                 pw.SizedBox(height: 3),
  //                 showDeliveryNote?pw.SizedBox():
  //                 pw.Text(
  //                   'TRN: ${route}_$billid',
  //                   style: pw.TextStyle(
  //                     fontSize: 11,
  //                     font: font,
  //                     color: PdfColors.black,
  //                   ),
  //                 )
  //               ],
  //             ),
  //             pw.Column(
  //               crossAxisAlignment: pw.CrossAxisAlignment.end,
  //               children: [
  //                 pw.Image(pw.MemoryImage(logoImage), width: 50),
  //                 pw.SizedBox(height: 2),
  //                 pw.Text(
  //                   'Mineral-Water',
  //                   style: pw.TextStyle(font: fontMedium, fontSize: 8, color: PdfColors.black),
  //                 ),
  //                 pw.Text(
  //                   'Desalination & Filling Factory',
  //                   style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.black),
  //                 ),
  //                 pw.Text(
  //                   'Toll Free 800 50005',
  //                   style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.black),
  //                 ),
  //                 pw.Text(
  //                   'E-mail: info@rivierewater.com',
  //                   style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.black),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //         pw.SizedBox(height: 3),
  //         pw.Divider(color: PdfColors.grey500),
  //         pw.SizedBox(height: 5),
  //
  //         // Bill to and Invoice Details Row
  //         pw.Row(
  //           crossAxisAlignment: pw.CrossAxisAlignment.start,
  //           children: [
  //             // Bill to container
  //             pw.Expanded(
  //               flex: 3,
  //               child: pw.Container(
  //                 padding: const pw.EdgeInsets.all(10),
  //                 decoration: pw.BoxDecoration(
  //                   color: PdfColors.white,
  //                   borderRadius: pw.BorderRadius.circular(6),
  //                   border: pw.Border.all(
  //                     color: PdfColors.grey400,
  //                     width: 1,
  //                   ),
  //                 ),
  //                 child: pw.Column(
  //                   crossAxisAlignment: pw.CrossAxisAlignment.start,
  //                   children: [
  //                     pw.Text(
  //                       'Bill to:',
  //                       style: pw.TextStyle(
  //                         fontSize: 9,
  //                         font: fontBold,
  //                         color: PdfColors.black,
  //                       ),
  //                     ),
  //                     pw.SizedBox(height: 3),
  //                     pw.Text(
  //                       customerName,
  //                       style: pw.TextStyle(fontSize: 9, font: fontMedium, color: PdfColors.black),
  //                     ),
  //                     pw.Text(
  //                       '$buildingName, $buildingNumber',
  //                       style: pw.TextStyle(fontSize: 9, font: font, color: PdfColors.black),
  //                     ),
  //                     pw.Text(
  //                       'TEL: $phone',
  //                       style: pw.TextStyle(fontSize: 9, font: font, color: PdfColors.black),
  //                     ),
  //                     pw.Text(
  //                       '$region, $route',
  //                       style: pw.TextStyle(fontSize: 9, font: font, color: PdfColors.black),
  //                     ),
  //                     pw.Text(
  //                       address,
  //                       style: pw.TextStyle(fontSize: 9, font: font, color: PdfColors.black),
  //                     ),
  //                     pw.Text(
  //                       'TRN: ${route}_$billid',
  //                       style: pw.TextStyle(fontSize: 9, font: font, color: PdfColors.black),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //             pw.SizedBox(width: 10),
  //             // Date and Invoice Number table
  //             pw.Column(
  //               children: [
  //             pw.Container(
  //                 decoration: pw.BoxDecoration(
  //                   borderRadius: pw.BorderRadius.circular(6),
  //                   border: pw.Border.all(
  //                     color: PdfColors.grey400,
  //                     width: 1,
  //                   ),
  //                 ),
  //                 child: pw.Column(
  //                   children: [
  //                     // Header row
  //                     pw.Container(
  //                       padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
  //                       decoration: pw.BoxDecoration(
  //                         color: PdfColors.grey300,
  //                         borderRadius: const pw.BorderRadius.only(
  //                           topLeft: pw.Radius.circular(5),
  //                           topRight: pw.Radius.circular(5),
  //                         ),
  //                       ),
  //                       child: pw.Row(
  //                         children: [
  //                           pw.Expanded(
  //                             child: pw.Text(
  //                               'Date',
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 font: fontBold,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ),
  //                           pw.Expanded(
  //                             child: pw.Text(
  //                               'Invoice Number',
  //                               textAlign: pw.TextAlign.right,
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 font: fontBold,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                     // Value row
  //                     pw.Container(
  //                       padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
  //                       child: pw.Row(
  //                         children: [
  //                           pw.Expanded(
  //                             child: pw.Text(
  //                               outputDateTimeInvoiceFormat.format(DateTime.now()),
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 font: font,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ),
  //                           pw.Expanded(
  //                             child: pw.Text(
  //                               '${route}_$billid',
  //                               textAlign: pw.TextAlign.right,
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 font: font,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //
  //                 pw.SizedBox(height: 7),
  //                 pw.Container(
  //                 decoration: pw.BoxDecoration(
  //                   borderRadius: pw.BorderRadius.circular(6),
  //                   border: pw.Border.all(
  //                     color: PdfColors.grey400,
  //                     width: 1,
  //                   ),
  //                 ),
  //                 child: pw.Column(
  //                   children: [
  //                     // Header row
  //                     pw.Container(
  //                       padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
  //                       decoration: pw.BoxDecoration(
  //                         color: PdfColors.grey300,
  //                         borderRadius: const pw.BorderRadius.only(
  //                           topLeft: pw.Radius.circular(5),
  //                           topRight: pw.Radius.circular(5),
  //                         ),
  //                       ),
  //                       child: pw.Row(
  //                         children: [
  //                           pw.Expanded(
  //                             child: pw.Text(
  //                               'P.O Number',
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 font: fontBold,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ),
  //                           pw.Expanded(
  //                             child: pw.Text(
  //                               'Terms',
  //                               textAlign: pw.TextAlign.right,
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 font: fontBold,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                     // Value row
  //                     pw.Container(
  //                       padding: const pw.EdgeInsets.symmetric(vertical: 6, horizontal: 8),
  //                       child: pw.Row(
  //                         children: [
  //                           pw.Expanded(
  //                             child: pw.Text(
  //                               poNumber!,
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 font: font,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ),
  //                           pw.Expanded(
  //                             child: pw.Text(
  //                               'Credit',
  //                               textAlign: pw.TextAlign.right,
  //                               style: pw.TextStyle(
  //                                 fontSize: 8,
  //                                 font: font,
  //                                 color: PdfColors.black,
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //     ],
  //   ),
  //
  //           ],
  //         ),
  //         pw.SizedBox(height: 10),
  //
  //         // Items Table with VAT
  //        showDeliveryNote?_deliveryNoteTable(
  //            items: items, font: font, fontMedium: fontBold):
  //        _buildVATTable(
  //           items: items,
  //           font: font,
  //           fontBold: fontBold,
  //           taxCategory: taxCategory,
  //         ),
  //
  //         pw.SizedBox(height: 10),
  //
  //         // Total Amount
  //         showDeliveryNote?pw.SizedBox():  pw.Row(
  //           mainAxisAlignment: pw.MainAxisAlignment.end,
  //           children: [
  //             pw.Padding(
  //               padding: const pw.EdgeInsets.only(right: 8),
  //               child: pw.RichText(
  //                 text: pw.TextSpan(
  //                   children: [
  //                     pw.TextSpan(
  //                       text: 'Total Amount',
  //                       style: pw.TextStyle(
  //                         fontSize: 9,
  //                         font: fontBold,
  //                         color: PdfColors.black,
  //                       ),
  //                     ),
  //                     pw.TextSpan(
  //                       text: ': ',
  //                       style: pw.TextStyle(
  //                         fontSize: 9,
  //                         font: fontBold,
  //                         color: PdfColors.black,
  //                       ),
  //                     ),
  //                     pw.TextSpan(
  //                       text: '${_calculateTotalAmount(items, taxCategory)} AED',
  //                       style: pw.TextStyle(
  //                         fontSize: 9,
  //                         font: fontBold,
  //                         color: PdfColors.black,
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //
  //         pw.Spacer(),
  //         pw.Center(
  //           child: pw.Text('Thank you', style: pw.TextStyle(font: font, fontSize: 7)),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  static pw.Widget buildPage({
    required pw.Font font,
    required pw.Font fontBold,
    required pw.Font fontMedium,
    required Uint8List logoImage,
    required String customerName,
    required String buildingName,
    required String buildingNumber,
    required String floorNumber,
    required String roomNumber,
    required String address,
    required String phone,
    required String email,
    required String refNo,
    required String date,
    required String salesExecutive,
    required String serviceDay,
    required String paymentType,
    required List<Map<String, dynamic>> items,
    required double totalAmount,
    required String route,
    required String billid,
    required String region,
    required String trnNumber,
    required String? poNumber,
    String taxCategory = "INCLUDING",
    bool showDeliveryNote = false,
  }) {
    print("fbjnfgkjtnaaaaaaaaaaaaaajkg");
    final outputDateTimeInvoiceFormat = DateFormat('dd-MM-yyyy');

    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey100, width: 1)),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Header Section
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    showDeliveryNote ? 'Delivery Note' : 'Tax Invoice',
                    style: pw.TextStyle(
                      fontSize: 14,
                      font: fontBold,
                      color: PdfColors.black,
                    ),
                  ),
                  showDeliveryNote ? pw.SizedBox() : pw.SizedBox(height: 3),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  pw.Image(pw.MemoryImage(logoImage), width: 50),
                  pw.SizedBox(height: 2),
                  pw.Text(
                    'Mineral-Water',
                    style: pw.TextStyle(
                        font: fontMedium, fontSize: 8, color: PdfColors.black),
                  ),
                  pw.Text(
                    'Desalination & Filling Factory',
                    style: pw.TextStyle(
                        font: font, fontSize: 8, color: PdfColors.black),
                  ),
                  pw.Text(
                    'Toll Free 800 50005',
                    style: pw.TextStyle(
                        font: font, fontSize: 8, color: PdfColors.black),
                  ),
                  pw.Text(
                    'E-mail: info@rivierewater.com',
                    style: pw.TextStyle(
                        font: font, fontSize: 8, color: PdfColors.black),
                  ),
                  pw.Text(
                    "TRN: 100264623800003",
                    style: pw.TextStyle(
                        font: font, fontSize: 8, color: PdfColors.black),
                  ),
                ],
              ),
            ],
          ),
          pw.SizedBox(height: 3),
          pw.Divider(color: PdfColors.grey500),
          pw.SizedBox(height: 5),

          // Bill to and Invoice Details Row - CORRECTED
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
                    borderRadius: pw.BorderRadius.circular(6),
                    border: pw.Border.all(
                      color: PdfColors.grey400,
                      width: 1,
                    ),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Bill to:',
                        style: pw.TextStyle(
                          fontSize: 9,
                          font: fontBold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(height: 3),
                      pw.Text(
                        customerName,
                        style: pw.TextStyle(
                            fontSize: 9,
                            font: fontMedium,
                            color: PdfColors.black),
                      ),
                      pw.Text(
                        '$buildingName, $buildingNumber',
                        style: pw.TextStyle(
                            fontSize: 9, font: font, color: PdfColors.black),
                      ),
                      pw.Text(
                        'TEL: $phone',
                        style: pw.TextStyle(
                            fontSize: 9, font: font, color: PdfColors.black),
                      ),
                      // pw.Text(
                      //   '$region, $route',
                      //   style: pw.TextStyle(
                      //       fontSize: 9, font: font, color: PdfColors.black),
                      // ),
                      pw.Text(
                        address,
                        style: pw.TextStyle(
                            fontSize: 9, font: font, color: PdfColors.black),
                      ),
                      trnNumber.isNotEmpty
                          ? pw.Text(
                              'TRN: $trnNumber',
                              style: pw.TextStyle(
                                  fontSize: 9,
                                  font: font,
                                  color: PdfColors.black),
                            )
                          : pw.SizedBox(),
                    ],
                  ),
                ),
              ),
              pw.SizedBox(width: 10),
              // Date and Invoice Number table - WRAPPED IN EXPANDED
              pw.Expanded(
                flex: 2,
                child: pw.Column(
                  children: [
                    pw.Container(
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
                            decoration: const pw.BoxDecoration(
                              color: PdfColors.grey300,
                              borderRadius: pw.BorderRadius.only(
                                topLeft: pw.Radius.circular(5),
                                topRight: pw.Radius.circular(5),
                              ),
                            ),
                            child: pw.Row(
                              children: [
                                pw.Expanded(
                                  child: pw.Text(
                                    'Date',
                                    style: pw.TextStyle(
                                      fontSize: 8,
                                      font: fontBold,
                                      color: PdfColors.black,
                                    ),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    'Invoice Number',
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
                                    outputDateTimeInvoiceFormat
                                        .format(DateTime.now()),
                                    style: pw.TextStyle(
                                      fontSize: 8,
                                      font: font,
                                      color: PdfColors.black,
                                    ),
                                  ),
                                ),
                                pw.Expanded(
                                  child: pw.Text(
                                    '${route}_$billid',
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
                    ),
                    pw.SizedBox(height: 7),
                    showDeliveryNote
                        ? pw.Container(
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
                                  decoration: const pw.BoxDecoration(
                                    color: PdfColors.grey300,
                                    borderRadius: pw.BorderRadius.only(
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
                                          poNumber ?? '',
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
              ),
            ],
          ),
          pw.SizedBox(height: 10),

          // Items Table with VAT
          showDeliveryNote
              ? _deliveryNoteTable(
                  items: items, font: font, fontMedium: fontBold)
              : _buildVATTable(
                  items: items,
                  font: font,
                  fontBold: fontBold,
                  taxCategory: taxCategory,
                ),

          pw.SizedBox(height: 10),

          // Total Amount
          // showDeliveryNote
          //     ? pw.SizedBox()
          //     :
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.end,
            children: [
              pw.Padding(
                padding: const pw.EdgeInsets.only(right: 8),
                child: pw.RichText(
                  text: pw.TextSpan(
                    children: [
                      pw.TextSpan(
                        text: 'Total Amount',
                        style: pw.TextStyle(
                          fontSize: 9,
                          font: fontBold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.TextSpan(
                        text: ': ',
                        style: pw.TextStyle(
                          fontSize: 9,
                          font: fontBold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.TextSpan(
                        text:
                            '${_calculateTotalAmount(items, taxCategory)} AED',
                        style: pw.TextStyle(
                          fontSize: 9,
                          font: fontBold,
                          color: PdfColors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          pw.Spacer(),
          pw.Center(
            child: pw.Text('Thank you',
                style: pw.TextStyle(font: font, fontSize: 7)),
          ),
        ],
      ),
    );
  }

  static pw.Widget _deliveryNoteTable({
    required List<Map<String, dynamic>> items,
    required pw.Font font,
    required pw.Font fontMedium,
  }) {
    final rows = <pw.TableRow>[];
    int sl = 1;

    for (final item in items) {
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
            _deliveryNoteCell(sl.toString(), font,
                alignment: pw.TextAlign.center),
            _deliveryNoteCell(
              description,
              fontMedium,
              alignment: pw.TextAlign.center,
            ),
            _deliveryNoteCell(qtyText, font, alignment: pw.TextAlign.center),
          ],
        ),
      );
      sl++;
    }

    if (rows.isEmpty) {
      rows.add(
        pw.TableRow(
          children: [
            _deliveryNoteCell('-', font),
            _deliveryNoteCell('No items', font, alignment: pw.TextAlign.left),
            _deliveryNoteCell('-', font, alignment: pw.TextAlign.right),
          ],
        ),
      );
    }

    return pw.Table(
      border: const pw.TableBorder(
        top: pw.BorderSide(color: PdfColors.grey, width: 1),
        bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
        left: pw.BorderSide(color: PdfColors.grey, width: 1),
        right: pw.BorderSide(color: PdfColors.grey, width: 1),
        horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.7),
        // verticalInside: pw.BorderSide(color: PdfColors.grey, width: 0.7),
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
            _deliveryNoteHeaderCell(
              'Sl No',
              fontMedium,
            ),
            _deliveryNoteHeaderCell('Description', fontMedium),
            _deliveryNoteHeaderCell('Qty', fontMedium),
          ],
        ),
        ...rows,
      ],
    );
  }
}

class AgreementPDFGenerator {
  // Static cache for resources - persistent across app lifetime
  static final Map<String, dynamic> _cache = {};

  // Pre-loaded flag
  static bool _resourcesPreloaded = false;

  // Preload all resources at app startup - call this once during app initialization
  static Future<void> preloadResources() async {
    if (_resourcesPreloaded) return;

    // Load fonts in parallel
    await Future.wait([
      _cacheFont('interRegular', PdfGoogleFonts.interRegular()),
      _cacheFont('interBold', PdfGoogleFonts.interBold()),
      _cacheFont('interMedium', PdfGoogleFonts.interMedium()),
    ]);

    // Load images in parallel
    await Future.wait([
      _cacheImage('logoImage', "assets/images/Logo.png"),
      _cacheImage('backImage', 'assets/invoice_backside.png'),
    ]);

    _resourcesPreloaded = true;
  }

  // Helper method to cache fonts
  static Future<void> _cacheFont(String key, Future<pw.Font> fontFuture) async {
    _cache[key] = await fontFuture;
  }

  // Helper method to cache images
  static Future<void> _cacheImage(String key, String assetPath) async {
    final ByteData imageBytes = await rootBundle.load(assetPath);
    _cache[key] = imageBytes.buffer.asUint8List();
  }

  // Optimized PDF generator
  static Future<Uint8List> generateAgreementPDF({
    required String customerName,
    required String buildingName,
    required String buildingNumber,
    required String floorNumber,
    required String roomNumber,
    required String address,
    required String phone,
    required String staffPhone,
    required String email,
    required String refNo,
    required String date,
    required String salesExecutive,
    required String serviceDay,
    required String paymentType,
    required List<Map<String, dynamic>> items,
    required double totalAmount,
    required String route,
    required String billid,
    required String region,
    required String agreementID,
    required BuildContext context,
  }) async {
    // Try to preload resources if not already done
    if (!_resourcesPreloaded) {
      try {
        await preloadResources();
      } catch (e) {
        // Fallback to on-demand loading if preloading fails
      }
    }

    // Get resources from cache
    final font = _cache['interRegular'] as pw.Font;
    final fontBold = _cache['interBold'] as pw.Font;
    final fontMedium = _cache['interMedium'] as pw.Font;
    final logoImage = _cache['logoImage'] as Uint8List;
    final backImage = _cache['backImage'] as Uint8List;

    // Create PDF document with optimized settings
    final pdf = pw.Document(
      compress: true, // Compress PDF output
      version:
          PdfVersion.pdf_1_5, // Use newer PDF version for better compression
    );

    // Create first page with minimal widget rebuilding
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return _buildFirstPage(
            font: font,
            fontBold: fontBold,
            fontMedium: fontMedium,
            logoImage: logoImage,
            customerName: customerName,
            buildingName: buildingName,
            buildingNumber: buildingNumber,
            floorNumber: floorNumber,
            roomNumber: roomNumber,
            phone: phone,
            staffPhone: staffPhone,
            refNo: refNo,
            region: region,
            route: route,
            items: items,
            totalAmount: totalAmount,
            date: date,
            serviceDay: serviceDay,
            agreementID: agreementID,
          );
        },
      ),
    );

    // Add background image page with minimal overhead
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
          );
        },
      ),
    );

    // Schedule UI update on next frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) {
        Provider.of<SalesExecutiveProvider>(context, listen: false)
            .downloadLoaderOff();
      }
    });

    // Generate PDF bytes with optimized settings
    return pdf.save();
  }

  // Extracted method to build first page - reduces widget tree rebuilding
  static pw.Widget _buildFirstPage({
    required pw.Font font,
    required pw.Font fontBold,
    required pw.Font fontMedium,
    required Uint8List logoImage,
    required String customerName,
    required String buildingName,
    required String buildingNumber,
    required String floorNumber,
    required String roomNumber,
    required String phone,
    required String staffPhone,
    required String refNo,
    required String region,
    required String route,
    required List<Map<String, dynamic>> items,
    required double totalAmount,
    required String date,
    required String serviceDay,
    required String agreementID,
  }) {
    // Pre-calculate table rows to avoid repeated calculations
    final List<pw.TableRow> tableRows = [
      // Header row
      pw.TableRow(
        decoration: const pw.BoxDecoration(color: PdfColors.white),
        children: [
          _buildTableCell('ITEM', fontBold, 8),
          _buildTableCell('SALE TYPE', fontBold, 8),
          _buildTableCell('PRICE', fontBold, 8),
          _buildTableCell('QTY', fontBold, 8),
          _buildTableCell('TOTAL', fontBold, 8),
        ],
      ),
      // Item rows
      ...items.map((item) => pw.TableRow(
            children: [
              _buildTableCell(item['name'], font, 7),
              _buildTableCell('${item['type']}', font, 7),
              _buildTableCell('${item['rate']} AED', font, 7),
              _buildTableCell('${item['quantity']}', font, 7),
              _buildTableCell('${item['amount']} AED', fontBold, 7),
            ],
          )),
      // Total row
      pw.TableRow(
        children: [
          pw.SizedBox(),
          pw.SizedBox(),
          pw.SizedBox(),
          _buildTableCell('Total Amount:', fontBold, 8),
          _buildTableCell('${totalAmount.toStringAsFixed(2)} AED', fontBold, 8),
        ],
      ),
    ];

    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: pw.BoxDecoration(
        color: PdfColors.white,
        border: pw.Border.all(color: PdfColors.grey300),
        boxShadow: const [
          pw.BoxShadow(
            color: PdfColors.black,
            blurRadius: 6,
          ),
        ],
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Header Row
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Image(pw.MemoryImage(logoImage), width: 50),
                  pw.SizedBox(height: 2),
                  pw.Text('Mineral-Water',
                      style: pw.TextStyle(font: fontMedium, fontSize: 8)),
                  pw.Text('Inside (ICAD - Building #504 - Al Jazair St - 1)',
                      style: pw.TextStyle(font: font, fontSize: 7)),
                  pw.Text('Toll Free 800 50005',
                      style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text('email: info@rivierawater.com',
                      style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text(
                    'TRN: 100264623800003',
                    style: pw.TextStyle(font: font, fontSize: 8),
                  )
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('New Agreement',
                      style: pw.TextStyle(font: fontBold, fontSize: 13)),
                  pw.Text(agreementID,
                      style: pw.TextStyle(font: fontMedium, fontSize: 11)),
                  pw.Text('$region-$route',
                      style: pw.TextStyle(font: fontMedium, fontSize: 11)),
                ],
              ),
            ],
          ),
          pw.SizedBox(height: 5),
          pw.Divider(color: PdfColors.grey500),
          pw.SizedBox(height: 5),

          // Customer Info Row
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(customerName,
                      style: pw.TextStyle(font: fontBold, fontSize: 10)),
                  pw.Text(refNo, style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text(phone, style: pw.TextStyle(font: font, fontSize: 8)),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('Building Name: $buildingName',
                      style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.Text('Building Number: $buildingNumber',
                      style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text('Floor Number: $floorNumber',
                      style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text('Room Number: $roomNumber',
                      style: pw.TextStyle(font: font, fontSize: 8)),
                ],
              ),
            ],
          ),
          pw.SizedBox(height: 10),

          // Table Section - Optimized with pre-calculated rows
          pw.Table(
            border: const pw.TableBorder(
              top: pw.BorderSide(color: PdfColors.grey, width: 1),
              bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
              left: pw.BorderSide(color: PdfColors.grey, width: 1),
              right: pw.BorderSide(color: PdfColors.grey, width: 1),
              horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 1),
              verticalInside: pw.BorderSide.none,
            ),
            children: tableRows,
          ),
          pw.SizedBox(height: 10),

          // Agreement Text
          pw.RichText(
            text: pw.TextSpan(
              style: pw.TextStyle(font: font, fontSize: 8),
              children: [
                const pw.TextSpan(
                    text:
                        'This is agreed between both parties mentioned here under on the '),
                pw.TextSpan(text: date, style: pw.TextStyle(font: fontBold)),
                const pw.TextSpan(
                    text:
                        ' Riviere Mineral Water desalination & filling factory shall be called first party and '),
                pw.TextSpan(
                    text: customerName, style: pw.TextStyle(font: fontBold)),
                const pw.TextSpan(text: ' shall be called as second party.'),
              ],
            ),
          ),
          pw.SizedBox(height: 15),

          // OTP Verification Container
          pw.Center(
            child: pw.Container(
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey300),
                borderRadius: pw.BorderRadius.circular(5),
              ),
              child: pw.Text('Customer signed and verified details through OTP',
                  style: pw.TextStyle(font: fontMedium, fontSize: 9)),
            ),
          ),
          pw.Spacer(),

          // Footer Row
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Area Salesman Mob No: $staffPhone',
                  style: pw.TextStyle(font: fontMedium, fontSize: 6.69)),
              pw.Text('Service Day: $serviceDay',
                  style: pw.TextStyle(font: fontMedium, fontSize: 6)),
            ],
          ),
        ],
      ),
    );
  }

  // Helper method to create table cells - reduces repetitive code
  static pw.Widget _buildTableCell(String text, pw.Font font, double fontSize) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(text, style: pw.TextStyle(font: font, fontSize: fontSize)),
    );
  }

  static pw.Widget buildPage({
    required pw.Font font,
    required pw.Font fontBold,
    required pw.Font fontMedium,
    required Uint8List logoImage,
    required String customerName,
    required String buildingName,
    required String buildingNumber,
    required String floorNumber,
    required String roomNumber,
    required String address,
    required String phone,
    required String staffPhone,
    required String email,
    required String refNo,
    required String date,
    required String salesExecutive,
    required String serviceDay,
    required String paymentType,
    required List<Map<String, dynamic>> items,
    required double totalAmount,
    required String route,
    required String billid,
    required String region,
    required String agreementID,
    required BuildContext context,
  }) {
    return _buildFirstPage(
      font: font,
      fontBold: fontBold,
      fontMedium: fontMedium,
      logoImage: logoImage,
      customerName: customerName,
      buildingName: buildingName,
      buildingNumber: buildingNumber,
      floorNumber: floorNumber,
      roomNumber: roomNumber,
      phone: phone,
      staffPhone: staffPhone,
      refNo: refNo,
      region: region,
      route: route,
      items: items,
      totalAmount: totalAmount,
      date: date,
      serviceDay: serviceDay,
      agreementID: agreementID,
    );
  }
}
