import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AgreementPDFGenerator {
  static Future<Uint8List> generateAgreementPDF({
    required String customerName,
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
  }) async {
    // Create a PDF document
    final pdf = pw.Document();

    // Load custom font
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();

    // Load logo image
    final ByteData logoBytes = await rootBundle.load('assets/images/Logo.png');
    final Uint8List logoImage = logoBytes.buffer.asUint8List();
    final ByteData backImageBytes = await rootBundle.load('assets/invoice_backside.png');
    final Uint8List backImage = backImageBytes.buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Container(
            padding: pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Header
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Left side header
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Service Agreement',
                          style: pw.TextStyle(font: fontBold, fontSize: 14),
                        ),
                        pw.Text(
                          'Ref.No. $refNo',
                          style: pw.TextStyle(font: fontMedium, fontSize: 11),
                        ),
                        pw.Text(
                          'New Agreement',
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                      ],
                    ),
                    // Right side header
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Image(pw.MemoryImage(logoImage), width: 80),
                        pw.SizedBox(height: 2),
                        pw.Text(
                          'Riviere-Mineral-Water',
                          style: pw.TextStyle(font: fontMedium, fontSize: 8),
                        ), pw.Text(
                          'Inside (ICAD - Building #504 - Al Jazair St - 1)',
                          style: pw.TextStyle(font: fontMedium, fontSize: 8),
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
                  ],
                ),

                pw.SizedBox(height: 10),
                pw.Divider(),
                pw.SizedBox(height: 10),

                // Agreement text
                pw.Text(
                  'This agreed between both parties mentioned here under on the $date Riviere Mineral Water desalination & filling factory shall be called first party and',
                  style: pw.TextStyle(font: font, fontSize: 7),
                ),

                pw.SizedBox(height: 10),

                // Customer details
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('Mr', style: pw.TextStyle(font: font, fontSize: 7)),
                        pw.Text(customerName,
                            style: pw.TextStyle(font: fontBold, fontSize: 10)),
                        pw.Text(address,
                            style: pw.TextStyle(font: fontMedium, fontSize: 8)),
                        pw.Text(phone,
                            style: pw.TextStyle(font: fontMedium, fontSize: 8)),
                        pw.Text(email,
                            style: pw.TextStyle(font: fontMedium, fontSize: 8)),
                      ],
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text('Amount',
                            style: pw.TextStyle(font: font, fontSize: 8)),
                        pw.Text('$totalAmount AED',
                            style: pw.TextStyle(
                                font: fontBold, fontSize: 9, color: PdfColors.red)),
                        pw.Text('Issued on: $date',
                            style: pw.TextStyle(font: font, fontSize: 8)),
                      ],
                    ),
                  ],
                ),

                pw.SizedBox(height: 20),

                // Items table
                pw.Table(
                  border: pw.TableBorder.all(),
                  children: [
                    // Table header
                    pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('NEW ITEM',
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
                        ),pw.Padding(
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
                    // Table rows from items list
                    ...items.map((item) => pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text(item['name'],
                              style: pw.TextStyle(font: font, fontSize: 7)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text(item['type'],
                              style: pw.TextStyle(font: font, fontSize: 7)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(5),
                          child: pw.Text('${item['rate']} AED',
                              style: pw.TextStyle(font: font, fontSize: 7)),
                        ), pw.Padding(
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
                  ],
                ),

                pw.Spacer(),
                pw.Container(
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey),
                  ),
                  child: pw.Text(
                    'PAYMENT DETAILS\nPayment Mode : $paymentType',
                    style: pw.TextStyle(font: fontMedium, fontSize: 7),
                  ),
                ),

                pw.SizedBox(height: 15),

                // Footer
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'Sales Executive Name   : $salesExecutive\nArea Salesman Mob No : 055 8745216',
                      style: pw.TextStyle(font: fontMedium, fontSize: 7),
                    ),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text('Service Day : $serviceDay',
                            style: pw.TextStyle(font: fontMedium, fontSize: 6)),
                        pw.Text('Thank You!',
                            style: pw.TextStyle(font: font, fontSize: 8)),
                      ],
                    ),
                  ],
                ),
              ],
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

    return pdf.save();
  }
}