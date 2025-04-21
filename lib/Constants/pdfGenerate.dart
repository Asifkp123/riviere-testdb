import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';

import '../Modules/Sales Executive/controller/salesExecutiveProvider.dart'; // For date formatting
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
  }) async {
    // Create a PDF document
    final pdf = pw.Document();

    // Load custom fonts
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();

    // Load logo and background images
    final ByteData logoBytes = await rootBundle.load("assets/images/Logo.png");
    final Uint8List logoImage = logoBytes.buffer.asUint8List();
    final ByteData backImageBytes = await rootBundle.load('assets/invoice_backside.png');
    final Uint8List backImage = backImageBytes.buffer.asUint8List();

    // Date formatter
    final outputDateTimeInvoiceFormat = DateFormat('yyyy-MM-dd HH:mm:ss');

    // Page 1: Invoice Details
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Container(
            padding: const pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Invoice',
                          style: pw.TextStyle(
                            fontSize: 14,
                            font: fontBold,
                            color: PdfColors.black,
                          ),
                        ),
                        pw.SizedBox(height: 3),
                        pw.Text(
                          'TRN: ${route}_$billid',
                          style: pw.TextStyle(
                            fontSize: 11,
                            font: font,
                            color: PdfColors.black,
                          ),
                        ),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Image(pw.MemoryImage(logoImage), width: 50),
                        pw.SizedBox(height: 2),
                        pw.Text(
                          'Riviere-Mineral-Water',
                          style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.black),
                        ),
                        pw.Text(
                          'Desalination & Filling Factory',
                          style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.black),
                        ),
                        pw.Text(
                          'Toll Free 800 50005',
                          style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.black),
                        ),
                        pw.Text(
                          'E-mail: info@rivierewater.com',
                          style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.black),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 10),
                pw.Divider(color: PdfColors.grey),
                pw.SizedBox(height: 5),

                // Customer Details
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(customerName, style: pw.TextStyle(font: fontBold, fontSize: 10)),
                    pw.Text(address, style: pw.TextStyle(font: fontMedium, fontSize: 8)),
                    pw.Text(phone, style: pw.TextStyle(font: fontMedium, fontSize: 8)),
                  ],
                ),
                pw.SizedBox(height: 10),

                // Invoice Details
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('Invoice No: ${route}_$billid',
                        style: pw.TextStyle(font: fontBold, fontSize: 8)),
                    pw.Text('Payment Mode: $paymentType',
                        style: pw.TextStyle(font: fontBold, fontSize: 8)),
                    pw.Text('Date & Time: ${outputDateTimeInvoiceFormat.format(DateTime.now())}',
                        style: pw.TextStyle(font: fontBold, fontSize: 8)),
                  ],
                ),
                pw.SizedBox(height: 20),

                // Items Table
                pw.Table(
                  border: const pw.TableBorder(
                    top: pw.BorderSide(color: PdfColors.grey, width: 1),
                    bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
                    left: pw.BorderSide(color: PdfColors.grey, width: 1),
                    right: pw.BorderSide(color: PdfColors.grey, width: 1),
                    horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 1),
                    verticalInside: pw.BorderSide.none,
                  ),
                  children: [
                    pw.TableRow(
                      decoration: const pw.BoxDecoration(color: PdfColors.white),
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('ITEM', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('RATE', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('QTY', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('AMOUNT', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                      ],
                    ),
                    ...items.map((item) => pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text(item['name'], style: pw.TextStyle(font: font, fontSize: 7)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${item['rate']} AED',
                              style: pw.TextStyle(font: font, fontSize: 7)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${item['quantity']}',
                              style: pw.TextStyle(font: font, fontSize: 7)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${item['amount']} AED',
                              style: pw.TextStyle(font: fontBold, fontSize: 7)),
                        ),
                      ],
                    )),
                    pw.TableRow(
                      children: [
                        pw.SizedBox(),
                        pw.SizedBox(),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('Total Amount:',
                              style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${totalAmount.toStringAsFixed(2)} AED',
                              style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.Spacer(),
                pw.Center(
                  child: pw.Text('Thank You!', style: pw.TextStyle(font: font, fontSize: 8)),
                ),
              ],
            ),
          );
        },
      ),
    );

    SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
    salesExecutiveProvider.downloadInvoiceLoaderOff();
    salesExecutiveProvider.downloadLoaderOff();
    return pdf.save();
  }
}

class AgreementPDFGenerator {
  static Future<Uint8List> generateAgreementPDF({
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
  }) async {
    // Create a PDF document
    final pdf = pw.Document();

    // Load custom fonts
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();

    // Load logo and background images
    final ByteData logoBytes = await rootBundle.load("assets/images/Logo.png");
    final Uint8List logoImage = logoBytes.buffer.asUint8List();
    final ByteData backImageBytes = await rootBundle.load('assets/invoice_backside.png');
    final Uint8List backImage = backImageBytes.buffer.asUint8List();

    // Date formatter
    final outputDateTimeInvoiceFormat = DateFormat('yyyy-MM-dd HH:mm:ss');


    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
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
                        pw.Text(
                          'Mineral-Water',
                          style: pw.TextStyle(font: fontMedium, fontSize: 8),
                        ),
                        pw.Text(
                          'Inside (ICAD - Building #504 - Al Jazair St - 1)',
                          style: pw.TextStyle(font: font, fontSize: 7),
                        ),
                        pw.Text(
                          'Toll Free 800 50005',
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                        pw.Text(
                          'email: info@rivierawater.com',
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'New Agreement',
                          style: pw.TextStyle(font: fontBold, fontSize: 13),
                        ),
                        pw.Text(
                          '$region-$route',
                          style: pw.TextStyle(font: fontMedium, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 5),
                pw.Divider(color: PdfColors.grey500),
                pw.SizedBox(height: 5),

                // Customer Info Row (Fixed by removing unnecessary Expanded)
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          customerName,
                          style: pw.TextStyle(font: fontBold, fontSize: 10),
                        ),
                        pw.Text(
                          refNo,
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                        pw.Text(
                          phone,
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Building Name: $buildingName',
                          style: pw.TextStyle(font: font, fontSize: 10),
                        ),
                        pw.Text(
                          'Building Number: $buildingNumber',
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                        pw.Text(
                          'Floor Number: $floorNumber',
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                        pw.Text(
                          'Room Number: $roomNumber',
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 10),

                // Table Section
                pw.Table(
                  border: const pw.TableBorder(
                    top: pw.BorderSide(color: PdfColors.grey, width: 1),
                    bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
                    left: pw.BorderSide(color: PdfColors.grey, width: 1),
                    right: pw.BorderSide(color: PdfColors.grey, width: 1),
                    horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 1),
                    verticalInside: pw.BorderSide.none,
                  ),
                  children: [
                    pw.TableRow(
                      decoration: const pw.BoxDecoration(color: PdfColors.white),
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('ITEM', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('SALE TYPE', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('PRICE', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ), pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('QTY', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('TOTAL', style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                      ],
                    ),
                    ...items.map((item) => pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text(item['name'], style: pw.TextStyle(font: font, fontSize: 7)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${item['type']}',
                              style: pw.TextStyle(font: font, fontSize: 7)),
                        ),  pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${item['rate']} AED',
                              style: pw.TextStyle(font: font, fontSize: 7)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${item['quantity']}',
                              style: pw.TextStyle(font: font, fontSize: 7)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${item['amount']} AED',
                              style: pw.TextStyle(font: fontBold, fontSize: 7)),
                        ),
                      ],
                    )),
                    pw.TableRow(
                      children: [
                        pw.SizedBox(),
                        pw.SizedBox(),
                        pw.SizedBox(),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('Total Amount:',
                              style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${totalAmount.toStringAsFixed(2)} AED',
                              style: pw.TextStyle(font: fontBold, fontSize: 8)),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.SizedBox(height: 10),

                // Agreement Text
                pw.RichText(
                  text: pw.TextSpan(
                    style: pw.TextStyle(font: font, fontSize: 8),
                    children: [
                      const pw.TextSpan(text: 'This is agreed between both parties mentioned here under on the '),
                      pw.TextSpan(
                        text: date,
                        style: pw.TextStyle(font: fontBold),
                      ),
                      const pw.TextSpan(
                        text: ' Riviere Mineral Water desalination & filling factory shall be called first party and ',
                      ),
                      pw.TextSpan(text: customerName, style: pw.TextStyle(font: fontBold)),
                      pw.TextSpan(text: ' shall be called as second party.'),
                    ],
                  ),
                ),
                pw.SizedBox(height: 15),

                // OTP Verification Container
               pw.Center(
                 child:  pw.Container(
                   padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                   decoration: pw.BoxDecoration(
                     border: pw.Border.all(color: PdfColors.grey300),
                     borderRadius: pw.BorderRadius.circular(5),
                   ),
                   child: pw.Text(
                     'Customer signed and verified details through OTP',
                     style: pw.TextStyle(font: fontMedium, fontSize: 9),
                   ),
                 ),
               ),
                pw.Spacer(),

                // Footer Row
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'Area Salesman Mob No: $phone',
                      style: pw.TextStyle(font: fontMedium, fontSize: 6.69),
                    ),
                    pw.Text(
                      'Service Day: $serviceDay',
                      style: pw.TextStyle(font: fontMedium, fontSize: 6),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );

    // Page 3: Background Image Page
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
            child: pw.Container(), // Empty container; add content here if needed
          );
        },
      ),
    );
    SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
    salesExecutiveProvider.downloadLoaderOff();
    return pdf.save();

  }
}