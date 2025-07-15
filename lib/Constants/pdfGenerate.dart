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
                          'Tax Invoice',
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
  }) {
    // ---- everything below is already sync ----
    final outputDateTimeInvoiceFormat = DateFormat('yyyy-MM-dd HH:mm:ss');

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
                    'Tax Invoice',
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
      version: PdfVersion.pdf_1_5, // Use newer PDF version for better compression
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
            refNo: refNo,
            region: region,
            route: route,
            items: items,
            totalAmount: totalAmount,
            date: date,
            serviceDay: serviceDay,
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
            padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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
        Provider.of<SalesExecutiveProvider>(context, listen: false).downloadLoaderOff();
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
    required String refNo,
    required String region,
    required String route,
    required List<Map<String, dynamic>> items,
    required double totalAmount,
    required String date,
    required String serviceDay,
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
                  pw.Text('Mineral-Water', style: pw.TextStyle(font: fontMedium, fontSize: 8)),
                  pw.Text('Inside (ICAD - Building #504 - Al Jazair St - 1)', style: pw.TextStyle(font: font, fontSize: 7)),
                  pw.Text('Toll Free 800 50005', style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text('email: info@rivierawater.com', style: pw.TextStyle(font: font, fontSize: 8)),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('New Agreement', style: pw.TextStyle(font: fontBold, fontSize: 13)),
                  pw.Text('$region-$route', style: pw.TextStyle(font: fontMedium, fontSize: 11)),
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
                  pw.Text(customerName, style: pw.TextStyle(font: fontBold, fontSize: 10)),
                  pw.Text(refNo, style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text(phone, style: pw.TextStyle(font: font, fontSize: 8)),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('Building Name: $buildingName', style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.Text('Building Number: $buildingNumber', style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text('Floor Number: $floorNumber', style: pw.TextStyle(font: font, fontSize: 8)),
                  pw.Text('Room Number: $roomNumber', style: pw.TextStyle(font: font, fontSize: 8)),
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
                const pw.TextSpan(text: 'This is agreed between both parties mentioned here under on the '),
                pw.TextSpan(text: date, style: pw.TextStyle(font: fontBold)),
                const pw.TextSpan(text: ' Riviere Mineral Water desalination & filling factory shall be called first party and '),
                pw.TextSpan(text: customerName, style: pw.TextStyle(font: fontBold)),
                pw.TextSpan(text: ' shall be called as second party.'),
              ],
            ),
          ),
          pw.SizedBox(height: 15),

          // OTP Verification Container
          pw.Center(
            child: pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey300),
                borderRadius: pw.BorderRadius.circular(5),
              ),
              child: pw.Text('Customer signed and verified details through OTP', style: pw.TextStyle(font: fontMedium, fontSize: 9)),
            ),
          ),
          pw.Spacer(),

          // Footer Row
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Area Salesman Mob No: $phone', style: pw.TextStyle(font: fontMedium, fontSize: 6.69)),
              pw.Text('Service Day: $serviceDay', style: pw.TextStyle(font: fontMedium, fontSize: 6)),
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
    required BuildContext context,})  {


    return _buildFirstPage( font: font,
      fontBold: fontBold,
      fontMedium: fontMedium,
      logoImage: logoImage,
      customerName: customerName,
      buildingName: buildingName,
      buildingNumber: buildingNumber,
      floorNumber: floorNumber,
      roomNumber: roomNumber,
      phone: phone,
      refNo: refNo,
      region: region,
      route: route,
      items: items,
      totalAmount: totalAmount,
      date: date,
      serviceDay: serviceDay,);
  }





}




