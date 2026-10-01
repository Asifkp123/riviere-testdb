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
    final ByteData logoBytes = await rootBundle.load("assets/images/agitha.png");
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
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Image(
                          pw.MemoryImage(logoImage),
                          width: 80,
                          height: 45,
                          fit: pw.BoxFit.contain,
                        ),
                        pw.SizedBox(width: 8),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "RIVIERE MINERAL WATER DESALINATION\nAND FILLING FACTORY - L.L.C - S.P.C",
                              style: pw.TextStyle(
                                fontSize: 7,
                                font: fontBold,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.SizedBox(height: 2),
                            pw.Text(
                              "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi",
                              style: pw.TextStyle(
                                  fontSize: 6,
                                  font: font,
                                  color: PdfColors.black),
                            ),
                            pw.Text(
                              "Tel: +9712500280",
                              style: pw.TextStyle(
                                  fontSize: 6,
                                  font: font,
                                  color: PdfColors.black),
                            ),
                            pw.Text(
                              "email: accounts.riviere@agthia.com",
                              style: pw.TextStyle(
                                  fontSize: 6,
                                  font: font,
                                  color: PdfColors.black),
                            ),
                            pw.Text(
                              "TRN: 100264623800003",
                              style: pw.TextStyle(
                                fontSize: 6.5,
                                font: fontBold,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    pw.Text(
                      documentTitle,
                      style: pw.TextStyle(
                        fontSize: 16,
                        font: fontBold,
                        color: PdfColors.black,
                      ),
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
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Container(
                            width: double.infinity,
                            padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                            decoration: pw.BoxDecoration(
                              color: PdfColors.white,
                              borderRadius: pw.BorderRadius.circular(4),
                              border: pw.Border.all(
                                color: PdfColors.grey400,
                                width: 1,
                              ),
                            ),
                            child: pw.Text(
                              'Bill to',
                              style: pw.TextStyle(
                                fontSize: 8,
                                font: fontBold,
                                color: PdfColors.black,
                              ),
                            ),
                          ),
                          pw.SizedBox(height: 4),
                          pw.Container(
                            width: double.infinity,
                            padding: const pw.EdgeInsets.all(8),
                            decoration: pw.BoxDecoration(
                              color: PdfColors.white,
                              borderRadius: pw.BorderRadius.circular(4),
                              border: pw.Border.all(
                                color: PdfColors.grey400,
                                width: 1,
                              ),
                            ),
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(
                                  customerName,
                                  style: pw.TextStyle(
                                      fontSize: 9,
                                      font: fontBold,
                                      color: PdfColors.black),
                                ),
                                pw.SizedBox(height: 2),
                                pw.Text(
                                  '$buildingName, $buildingNumber',
                                  style: pw.TextStyle(
                                      fontSize: 8,
                                      font: font,
                                      color: PdfColors.black),
                                ),
                                pw.Text(
                                  'TEL: $phone',
                                  style: pw.TextStyle(
                                      fontSize: 8,
                                      font: font,
                                      color: PdfColors.black),
                                ),
                                pw.Text(
                                  '$region, $route',
                                  style: pw.TextStyle(
                                      fontSize: 8,
                                      font: font,
                                      color: PdfColors.black),
                                ),
                                if (address.isNotEmpty)
                                  pw.Text(
                                    address,
                                    style: pw.TextStyle(
                                        fontSize: 8,
                                        font: font,
                                        color: PdfColors.black),
                                  ),
                                if (model.trnNumber.isNotEmpty) ...[
                                  pw.SizedBox(height: 2),
                                  pw.Text(
                                    'TRN: ${model.trnNumber}',
                                    style: pw.TextStyle(
                                        fontSize: 8,
                                        font: fontBold,
                                        color: PdfColors.black),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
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

                // Bottom section: Bank details (left) + Total Amount (right)
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    // Bank details
                    pw.Container(
                      width: 180,
                      padding: const pw.EdgeInsets.all(6),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            'Please make your payments in favour of:',
                            style: pw.TextStyle(font: fontBold, fontSize: 6, color: PdfColors.black),
                          ),
                          pw.SizedBox(height: 2),
                          pw.Text(
                            'Account Name: RIVIERE MINERAL WATER DESALINATION AND FILLING FACTORY LLc SPC\n'
                          'Account Number: 019101090480\n'
                          'Swift Code: BOMLAEAD\n'
                          'IBAN: AE110330000019101090480\n'
                          'Bank Name: Mashreg Bank PSC, P.O.Box 1250, Dubai, UAE\n'
                          'Address: Abu-Dhabi-Main',
                            style: pw.TextStyle(font: font, fontSize: 5.5, color: PdfColors.black, lineSpacing: 1.5),
                          ),
                        ],
                      ),
                    ),
                    // Totals column
                    pw.Builder(builder: (context) {
                      final totals = _computeVATTotals(items, taxCategory);
                      return pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          if (!shouldShowDeliveryNote) ...[
                            pw.Container(
                              width: 160,
                              padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                              decoration: pw.BoxDecoration(
                                border: pw.Border.all(color: PdfColors.black, width: 0.8),
                              ),
                              child: pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Text('Subtotal:', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                                  pw.Text('AED ${totals.subtotal.toStringAsFixed(2)}', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                                ],
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Container(
                              width: 160,
                              padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              child: pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Text('Rounding:', style: pw.TextStyle(font: font, fontSize: 7, color: PdfColors.black)),
                                  pw.Text('AED 0.00', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                                ],
                              ),
                            ),
                            pw.SizedBox(height: 2),
                            pw.Container(
                              width: 160,
                              padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              child: pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Text('Total Before Tax:', style: pw.TextStyle(font: font, fontSize: 7, color: PdfColors.black)),
                                  pw.Text('AED ${totals.subtotal.toStringAsFixed(2)}', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                                ],
                              ),
                            ),
                            pw.SizedBox(height: 2),
                            pw.Container(
                              width: 160,
                              padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              child: pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Text('Total Tax Amount:', style: pw.TextStyle(font: font, fontSize: 7, color: PdfColors.black)),
                                  pw.Text('AED ${totals.vatTotal.toStringAsFixed(2)}', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                                ],
                              ),
                            ),
                            pw.SizedBox(height: 3),
                          ],
                          pw.Container(
                            width: 160,
                            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                            decoration: pw.BoxDecoration(
                              border: pw.Border.all(color: PdfColors.black, width: 0.8),
                            ),
                            child: pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [
                                pw.Text('Total Amount', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                                pw.Text('AED ${totals.netTotal.toStringAsFixed(2)}', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                              ],
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          pw.Container(
                            width: 185,
                            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            decoration: pw.BoxDecoration(
                              border: pw.Border.all(color: PdfColors.black, width: 0.8),
                              borderRadius: pw.BorderRadius.circular(6),
                            ),
                            child: pw.Center(
                              child: pw.Text(
                                _amountToWords(totals.netTotal),
                                textAlign: pw.TextAlign.center,
                                style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black),
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),

                pw.Spacer(),

                // Signatures row
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Container(width: 110, height: 0.8, color: PdfColors.black),
                        pw.SizedBox(height: 3),
                        pw.Text('Customer Signature', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Container(width: 110, height: 0.8, color: PdfColors.black),
                        pw.SizedBox(height: 3),
                        pw.Text('For Riviere Mineral Water', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                      ],
                    ),
                  ],
                ),

                pw.SizedBox(height: 10),

                // Dashed separator
                pw.Row(
                  children: List.generate(
                    200,
                    (i) => pw.Expanded(
                      child: pw.Container(
                        height: 0.5,
                        color: i % 2 == 0 ? PdfColors.white : PdfColors.grey400,
                      ),
                    ),
                  ),
                ),
                pw.SizedBox(height: 4),

                // Footer note
                pw.Text(
                  'Note: If no comments Received from customer within 15 days, the invoice is deemed to be accepted and the amount is due as per the credit terms.',
                  style: pw.TextStyle(font: font, fontSize: 5.5, color: PdfColors.grey600),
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

  // Helper method to build VAT table (9 columns matching screen UI)
  static pw.Widget _buildVATTable({
    required List<Map<String, dynamic>> items,
    required pw.Font font,
    required pw.Font fontBold,
    required String taxCategory,
  }) {

    // Helper to extract UOM from product name
    String getUom(Map<String, dynamic> item) {
      final uom = item['uom'] ?? item['UOM'];
      if (uom != null && uom.toString().isNotEmpty) return uom.toString();
      final name = (item['name'] ?? '').toString().toLowerCase();
      final regExp = RegExp(r'\((\d+)\s*pcs?\)');
      final match = regExp.firstMatch(name);
      if (match != null) return '${match.group(1)} PCS';
      return '1 PCS';
    }

    return pw.Container(
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(5),
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Table(
        border: const pw.TableBorder(
          top: pw.BorderSide(color: PdfColors.grey, width: 0.5),
          bottom: pw.BorderSide(color: PdfColors.grey, width: 0.5),
          left: pw.BorderSide(color: PdfColors.grey, width: 0.5),
          right: pw.BorderSide(color: PdfColors.grey, width: 0.5),
          horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 0.5),
          verticalInside: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
        ),
        columnWidths: const {
          0: pw.FixedColumnWidth(22),
          1: pw.FlexColumnWidth(2.5),
          2: pw.FixedColumnWidth(32),
          3: pw.FixedColumnWidth(32),
          4: pw.FixedColumnWidth(45),
          5: pw.FixedColumnWidth(48),
          6: pw.FixedColumnWidth(38),
          7: pw.FixedColumnWidth(42),
          8: pw.FixedColumnWidth(48),
        },
        children: [
          // Header row
          pw.TableRow(
            decoration: const pw.BoxDecoration(color: PdfColors.grey100),
            children: [
              _buildTableHeaderCell('S.No', fontBold, 6),
              _buildTableHeaderCell('Description', fontBold, 6),
              _buildTableHeaderCell('UOM', fontBold, 6),
              _buildTableHeaderCell('Qty', fontBold, 6),
              _buildTableHeaderCell('Price\n(AED)', fontBold, 6),
              _buildTableHeaderCell('Taxable\nValue\n(AED)', fontBold, 6),
              _buildTableHeaderCell('Vat\nRate\n(AED)', fontBold, 6),
              _buildTableHeaderCell('VAT\nAmt.\n(AED)', fontBold, 6),
              _buildTableHeaderCell('Total\nAmount\n(AED)', fontBold, 6),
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
            // double unitPrice = taxCategory == "INCLUDING" ? rate / 1.05 : rate;
            double unitPrice =
            (taxCategory == "INCLUDING" &&
                (item['taxType'] ?? '').toString() != "EXCLUDING")
                ? rate / 1.05
                : rate;
            double grossAmount = quantity * unitPrice;
            const double vatPercentage = 5.0;
            double vatAmount = grossAmount * 0.05;
            double netAmount = grossAmount + vatAmount;
            String uomStr = getUom(item);
            String productName = item['name'] ?? '';

            return pw.TableRow(
              children: [
                _buildTableDataCell('${index + 1}', font, 6),
                _buildTableDataCell(productName, font, 6),
                _buildTableDataCell(uomStr, font, 6),
                _buildTableDataCell(quantity.toStringAsFixed(0), font, 6),
                _buildTableDataCell(unitPrice.toStringAsFixed(4), font, 6),
                _buildTableDataCell(grossAmount.toStringAsFixed(2), font, 6),
                _buildTableDataCell('${vatPercentage.toStringAsFixed(2)}', font, 6),
                _buildTableDataCell(vatAmount.toStringAsFixed(2), font, 6),
                _buildTableDataCell(netAmount.toStringAsFixed(2), fontBold, 6),
              ],
            );
          }),
        ],
      ),
    );
  }

  // Helper to compute net total for PDF
  static _VATTotals _computeVATTotals(List<Map<String, dynamic>> items, String taxCategory) {
    double subtotal = 0, vatTotal = 0;
    for (var item in items) {
      double quantity = item['quantity'] is int
          ? (item['quantity'] as int).toDouble()
          : double.parse(item['quantity'].toString());
      double rate = double.parse(item['rate'].toString());
      // double unitPrice = taxCategory == "INCLUDING" ? rate / 1.05 : rate;
      double unitPrice =
      (taxCategory == "INCLUDING" &&
          (item['taxType'] ?? '').toString() != "EXCLUDING")
          ? rate / 1.05
          : rate;
      double grossAmount = quantity * unitPrice;
      subtotal += grossAmount;
      vatTotal += grossAmount * 0.05;
    }
    return _VATTotals(subtotal: subtotal, vatTotal: vatTotal, netTotal: subtotal + vatTotal);
  }

  static pw.Widget _buildDeliveryNoteInfoTable({
    required String invoiceNumber,
    required String formattedDate,
    required CustomerDetailsModel model,
    required pw.Font font,
    required pw.Font fontBold,
  }) {
    final String poNumber = model.poNumber!.isNotEmpty ? model.poNumber! : '--';
    const String terms = "Credit";

    return pw.Column(
      children: [
        // Table 1: Date & Delivery Note #
        pw.Container(
          decoration: pw.BoxDecoration(
            borderRadius: pw.BorderRadius.circular(4),
            border: pw.Border.all(
              color: PdfColors.grey400,
              width: 1,
            ),
          ),
          child: pw.Table(
            columnWidths: const {
              0: pw.FlexColumnWidth(1),
              1: pw.FlexColumnWidth(1),
            },
            border: const pw.TableBorder(
              horizontalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
              verticalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
            ),
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(
                  color: PdfColors.grey100,
                  borderRadius: pw.BorderRadius.only(
                    topLeft: pw.Radius.circular(3),
                    topRight: pw.Radius.circular(3),
                  ),
                ),
                children: [
                  _infoTableCell('Date', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                  _infoTableCell('Delivery Note #', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                ],
              ),
              pw.TableRow(
                children: [
                  _infoTableCell(formattedDate, font, alignment: pw.TextAlign.center),
                  _infoTableCell(invoiceNumber, font, alignment: pw.TextAlign.center),
                ],
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 8),
        // Table 2: P.O. Number & Terms
        pw.Container(
          decoration: pw.BoxDecoration(
            borderRadius: pw.BorderRadius.circular(4),
            border: pw.Border.all(
              color: PdfColors.grey400,
              width: 1,
            ),
          ),
          child: pw.Table(
            columnWidths: const {
              0: pw.FlexColumnWidth(1),
              1: pw.FlexColumnWidth(1),
            },
            border: const pw.TableBorder(
              horizontalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
              verticalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
            ),
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(
                  color: PdfColors.grey100,
                  borderRadius: pw.BorderRadius.only(
                    topLeft: pw.Radius.circular(3),
                    topRight: pw.Radius.circular(3),
                  ),
                ),
                children: [
                  _infoTableCell('P.O.Number', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                  _infoTableCell('Terms', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                ],
              ),
              pw.TableRow(
                children: [
                  _infoTableCell(poNumber, font, alignment: pw.TextAlign.center),
                  _infoTableCell(terms, font, alignment: pw.TextAlign.center),
                ],
              ),
            ],
          ),
        ),
      ],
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
        borderRadius: pw.BorderRadius.circular(4),
        border: pw.Border.all(
          color: PdfColors.grey400,
          width: 1,
        ),
      ),
      child: pw.Table(
        columnWidths: const {
          0: pw.FlexColumnWidth(1),
          1: pw.FlexColumnWidth(1),
        },
        border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
          verticalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
        ),
        children: [
          pw.TableRow(
            decoration: const pw.BoxDecoration(
              color: PdfColors.grey100,
              borderRadius: pw.BorderRadius.only(
                topLeft: pw.Radius.circular(3),
                topRight: pw.Radius.circular(3),
              ),
            ),
            children: [
              _infoTableCell('Date', fontBold, isHeader: true, alignment: pw.TextAlign.center),
              _infoTableCell('Invoice #', fontBold, isHeader: true, alignment: pw.TextAlign.center),
            ],
          ),
          pw.TableRow(
            children: [
              _infoTableCell(formattedDate, font, alignment: pw.TextAlign.center),
              _infoTableCell(invoiceNumber, font, alignment: pw.TextAlign.center),
            ],
          ),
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

      // double unitPrice = taxCategory == "INCLUDING" ? rate / 1.05 : rate;
      double unitPrice =
      (taxCategory == "INCLUDING" &&
          (item['taxType'] ?? '').toString() != "EXCLUDING")
          ? rate / 1.05
          : rate;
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
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Image(
                    pw.MemoryImage(logoImage),
                    width: 80,
                    height: 45,
                    fit: pw.BoxFit.contain,
                  ),
                  pw.SizedBox(width: 8),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        "RIVIERE MINERAL WATER DESALINATION\nAND FILLING FACTORY - L.L.C - S.P.C",
                        style: pw.TextStyle(
                          fontSize: 7,
                          font: fontBold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(height: 2),
                      pw.Text(
                        "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi",
                        style: pw.TextStyle(
                            fontSize: 6,
                            font: font,
                            color: PdfColors.black),
                      ),
                      pw.Text(
                        "Tel: +9712500280",
                        style: pw.TextStyle(
                            fontSize: 6,
                            font: font,
                            color: PdfColors.black),
                      ),
                      pw.Text(
                        "email: accounts.riviere@agthia.com",
                        style: pw.TextStyle(
                            fontSize: 6,
                            font: font,
                            color: PdfColors.black),
                      ),
                      pw.Text(
                        "TRN: 100264623800003",
                        style: pw.TextStyle(
                          fontSize: 6.5,
                          font: fontBold,
                          color: PdfColors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              pw.Text(
                showDeliveryNote ? 'Delivery Note' : 'Tax Invoice',
                style: pw.TextStyle(
                  fontSize: 16,
                  font: fontBold,
                  color: PdfColors.black,
                ),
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
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        borderRadius: pw.BorderRadius.circular(4),
                        border: pw.Border.all(
                          color: PdfColors.grey400,
                          width: 1,
                        ),
                      ),
                      child: pw.Text(
                        'Bill to',
                        style: pw.TextStyle(
                          fontSize: 8,
                          font: fontBold,
                          color: PdfColors.black,
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.all(8),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        borderRadius: pw.BorderRadius.circular(4),
                        border: pw.Border.all(
                          color: PdfColors.grey400,
                          width: 1,
                        ),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            customerName,
                            style: pw.TextStyle(
                                fontSize: 9,
                                font: fontBold,
                                color: PdfColors.black),
                          ),
                          pw.SizedBox(height: 2),
                          pw.Text(
                            '$buildingName, $buildingNumber',
                            style: pw.TextStyle(
                                fontSize: 8, font: font, color: PdfColors.black),
                          ),
                          pw.Text(
                            'TEL: $phone',
                            style: pw.TextStyle(
                                fontSize: 8, font: font, color: PdfColors.black),
                          ),
                          pw.Text(
                            address,
                            style: pw.TextStyle(
                                fontSize: 8, font: font, color: PdfColors.black),
                          ),
                          if (trnNumber.isNotEmpty) ...[
                            pw.SizedBox(height: 2),
                            pw.Text(
                              'TRN: $trnNumber',
                              style: pw.TextStyle(
                                  fontSize: 8,
                                  font: fontBold,
                                  color: PdfColors.black),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(width: 10),
              // Date and Invoice Number table - WRAPPED IN EXPANDED
              pw.Expanded(
                flex: 2,
                child: showDeliveryNote
                    ? pw.Column(
                        children: [
                          // Table 1: Date & Delivery Note #
                          pw.Container(
                            decoration: pw.BoxDecoration(
                              borderRadius: pw.BorderRadius.circular(4),
                              border: pw.Border.all(
                                color: PdfColors.grey400,
                                width: 1,
                              ),
                            ),
                            child: pw.Table(
                              columnWidths: const {
                                0: pw.FlexColumnWidth(1),
                                1: pw.FlexColumnWidth(1),
                              },
                              border: const pw.TableBorder(
                                horizontalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
                                verticalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
                              ),
                              children: [
                                pw.TableRow(
                                  decoration: const pw.BoxDecoration(
                                    color: PdfColors.grey100,
                                    borderRadius: pw.BorderRadius.only(
                                      topLeft: pw.Radius.circular(3),
                                      topRight: pw.Radius.circular(3),
                                    ),
                                  ),
                                  children: [
                                    _infoTableCell('Date', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                                    _infoTableCell('Delivery Note ', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                                  ],
                                ),
                                pw.TableRow(
                                  children: [
                                    _infoTableCell(
                                      outputDateTimeInvoiceFormat.format(DateTime.now()),
                                      font,
                                      alignment: pw.TextAlign.center,
                                    ),
                                    _infoTableCell(
                                      '${route}_$billid',
                                      font,
                                      alignment: pw.TextAlign.center,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          pw.SizedBox(height: 8),
                          // Table 2: P.O. Number & Terms
                          pw.Container(
                            decoration: pw.BoxDecoration(
                              borderRadius: pw.BorderRadius.circular(4),
                              border: pw.Border.all(
                                color: PdfColors.grey400,
                                width: 1,
                              ),
                            ),
                            child: pw.Table(
                              columnWidths: const {
                                0: pw.FlexColumnWidth(1),
                                1: pw.FlexColumnWidth(1),
                              },
                              border: const pw.TableBorder(
                                horizontalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
                                verticalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
                              ),
                              children: [
                                pw.TableRow(
                                  decoration: const pw.BoxDecoration(
                                    color: PdfColors.grey100,
                                    borderRadius: pw.BorderRadius.only(
                                      topLeft: pw.Radius.circular(3),
                                      topRight: pw.Radius.circular(3),
                                    ),
                                  ),
                                  children: [
                                    _infoTableCell('P.O.Number', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                                    _infoTableCell('Terms', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                                  ],
                                ),
                                pw.TableRow(
                                  children: [
                                    _infoTableCell(
                                      poNumber?.isNotEmpty == true ? poNumber! : '--',
                                      font,
                                      alignment: pw.TextAlign.center,
                                    ),
                                    _infoTableCell(
                                      'Credit',
                                      font,
                                      alignment: pw.TextAlign.center,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : pw.Container(
                        decoration: pw.BoxDecoration(
                          borderRadius: pw.BorderRadius.circular(4),
                          border: pw.Border.all(
                            color: PdfColors.grey400,
                            width: 1,
                          ),
                        ),
                        child: pw.Table(
                          columnWidths: const {
                            0: pw.FlexColumnWidth(1),
                            1: pw.FlexColumnWidth(1),
                          },
                          border: const pw.TableBorder(
                            horizontalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
                            verticalInside: pw.BorderSide(color: PdfColors.grey400, width: 1),
                          ),
                          children: [
                            pw.TableRow(
                              decoration: const pw.BoxDecoration(
                                color: PdfColors.grey100,
                                borderRadius: pw.BorderRadius.only(
                                  topLeft: pw.Radius.circular(3),
                                  topRight: pw.Radius.circular(3),
                                ),
                              ),
                              children: [
                                _infoTableCell('Date', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                                _infoTableCell('Invoice #', fontBold, isHeader: true, alignment: pw.TextAlign.center),
                              ],
                            ),
                            pw.TableRow(
                              children: [
                                _infoTableCell(
                                  outputDateTimeInvoiceFormat.format(DateTime.now()),
                                  font,
                                  alignment: pw.TextAlign.center,
                                ),
                                _infoTableCell(
                                  '${route}_$billid',
                                  font,
                                  alignment: pw.TextAlign.center,
                                ),
                              ],
                            ),
                          ],
                        ),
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

          pw.SizedBox(height: 8),

          // Bottom section: Bank details (left) + Totals (right)
          pw.Builder(builder: (context) {
            final totals = _computeVATTotals(items, taxCategory);
            return pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                // Bank details
                pw.Container(
                  width: 180,
                  padding: const pw.EdgeInsets.all(6),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
                    borderRadius: pw.BorderRadius.circular(4),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Please make your payments in favour of:',
                        style: pw.TextStyle(font: fontBold, fontSize: 6, color: PdfColors.black),
                      ),
                      pw.SizedBox(height: 2),
                      pw.Text(
                        'Account Name: RIVIERE MINERAL WATER DESALINATION AND FILLING FACTORY LLc SPC\n'
                        'Account Number: 019101090480\n'
                        'Swift Code: BOMLAEAD\n'
                        'IBAN: AE110330000019101090480\n'
                        'Bank Name: Mashreg Bank PSC, P.O.Box 1250, Dubai, UAE\n'
                        'Address: Abu-Dhabi-Main',
                        style: pw.TextStyle(font: font, fontSize: 5.5, color: PdfColors.black, lineSpacing: 1.5),
                      ),
                    ],
                  ),
                ),
                // Totals column
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    if (!showDeliveryNote) ...[
                      pw.Container(
                        width: 160,
                        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                        decoration: pw.BoxDecoration(
                          border: pw.Border.all(color: PdfColors.black, width: 0.8),
                        ),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('Subtotal:', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                            pw.Text('AED ${totals.subtotal.toStringAsFixed(2)}', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 3),
                      pw.Container(
                        width: 160,
                        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('Rounding:', style: pw.TextStyle(font: font, fontSize: 7, color: PdfColors.black)),
                            pw.Text('AED 0.00', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 2),
                      pw.Container(
                        width: 160,
                        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('Total Before Tax:', style: pw.TextStyle(font: font, fontSize: 7, color: PdfColors.black)),
                            pw.Text('AED ${totals.subtotal.toStringAsFixed(2)}', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 2),
                      pw.Container(
                        width: 160,
                        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('Total Tax Amount:', style: pw.TextStyle(font: font, fontSize: 7, color: PdfColors.black)),
                            pw.Text('AED ${totals.vatTotal.toStringAsFixed(2)}', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 3),
                    ],
                    pw.Container(
                      width: 160,
                      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.black, width: 0.8),
                      ),
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text('Total Amount', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                          pw.Text('AED ${totals.netTotal.toStringAsFixed(2)}', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Container(
                      width: 185,
                      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.black, width: 0.8),
                        borderRadius: pw.BorderRadius.circular(6),
                      ),
                      child: pw.Center(
                        child: pw.Text(
                          _amountToWords(totals.netTotal),
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          }),

          pw.Spacer(),

          // Signatures row
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  pw.Container(width: 110, height: 0.8, color: PdfColors.black),
                  pw.SizedBox(height: 3),
                  pw.Text('Customer Signature', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  pw.Container(width: 110, height: 0.8, color: PdfColors.black),
                  pw.SizedBox(height: 3),
                  pw.Text('For Riviere Mineral Water', style: pw.TextStyle(font: fontBold, fontSize: 7, color: PdfColors.black)),
                  pw.SizedBox(height: 2),
                  // pw.Text('Carry Over: 0.00', style: pw.TextStyle(font: font, fontSize: 6, color: PdfColors.black)),
                ],
              ),
            ],
          ),

          pw.SizedBox(height: 10),

          // Dashed separator
          pw.Row(
            children: List.generate(
              200,
              (i) => pw.Expanded(
                child: pw.Container(
                  height: 0.5,
                  color: i % 2 == 0 ? PdfColors.white : PdfColors.grey400,
                ),
              ),
            ),
          ),
          pw.SizedBox(height: 4),

          // Footer note
          pw.Text(
            'Note: If no comments Received from customer within 15 days, the invoice is deemed to be accepted and the amount is due as per the credit terms.',
            style: pw.TextStyle(font: font, fontSize: 5.5, color: PdfColors.grey600),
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

  /// Convert amount to words (e.g. 105.25 → "ONE HUNDRED FIVE AED AND TWENTY FIVE FILS ONLY")
  static String _amountToWords(double amount) {
    if (amount <= 0) return "ZERO AED ONLY";
    int dirhams = amount.truncate();
    int fils = ((amount - dirhams) * 100).round();
    String dirhamWords = _convertNum(dirhams);
    String filsWords = fils > 0 ? _convertNum(fils) : "";
    String result = dirhamWords.toUpperCase() + " AED";
    if (filsWords.isNotEmpty) result += " AND " + filsWords.toUpperCase() + " FILS";
    result += " ONLY";
    return result;
  }

  static String _convertNum(int number) {
    if (number == 0) return "zero";
    const ones = ["", "one","two","three","four","five","six","seven","eight","nine",
      "ten","eleven","twelve","thirteen","fourteen","fifteen","sixteen","seventeen","eighteen","nineteen"];
    const tens = ["","","twenty","thirty","forty","fifty","sixty","seventy","eighty","ninety"];
    String ltk(int n) {
      String w = "";
      if (n >= 100) { w += ones[n ~/ 100] + " hundred"; n %= 100; if (n > 0) w += " "; }
      if (n >= 20) { w += tens[n ~/ 10]; n %= 10; if (n > 0) w += " " + ones[n]; }
      else if (n > 0) w += ones[n];
      return w;
    }
    int temp = number;
    String result = "";
    int place = 0;
    const thousands = ["", "thousand", "million", "billion"];
    while (temp > 0) {
      int n = temp % 1000;
      if (n != 0) {
        String s = ltk(n);
        result = s + (thousands[place].isNotEmpty ? " " + thousands[place] : "") + (result.isNotEmpty ? " " + result : "");
      }
      temp ~/= 1000;
      place++;
    }
    return result.trim();
  }
}

/// Simple data class for VAT totals
class _VATTotals {
  final double subtotal;
  final double vatTotal;
  final double netTotal;
  _VATTotals({required this.subtotal, required this.vatTotal, required this.netTotal});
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
      _cacheImage('logoImage', "assets/images/agitha.png"),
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
                    style: pw.TextStyle(font: fontBold, fontSize: 8),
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
