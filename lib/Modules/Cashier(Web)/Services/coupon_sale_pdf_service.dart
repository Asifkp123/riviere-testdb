import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/CouponReportModel.dart';
import 'package:riviere/Modules/Sales%20Executive/models/salesReportModelForSe.dart';

import 'package:universal_html/html.dart' as html;

class CouponSalePdfService {
  Future<void> generateCouponBookSalePDF({
    required List<SalesReportModelForSe> reports,
    required String dateText,
    required String routeNumber,
  }) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.poppinsRegular();
    final boldFont = await PdfGoogleFonts.poppinsBold();

    // 1. Extract Unique Coupons and Process Data
    final Set<String> uniqueCoupons = {};
    // Map<StaffName, Map<CouponName, Count>>
    final Map<String, Map<String, int>> staffData = {};

    for (var report in reports) {
      final staffName =
          report.addedByName.isNotEmpty ? report.addedByName : "-";

      if (!staffData.containsKey(staffName)) {
        staffData[staffName] = {};
      }

      if (report.couponData.isNotEmpty) {
        final couponMap = Map<String, dynamic>.from(report.couponData);
        for (var entry in couponMap.entries) {
          final data = Map<String, dynamic>.from(entry.value);
          final name = (data['NAME'] ?? '').toString();
          final quantity = _toInt(data['QUANTITY']);

          if (name.isNotEmpty) {
            uniqueCoupons.add(name);
            staffData[staffName]![name] =
                (staffData[staffName]![name] ?? 0) + quantity;
          }
        }
      }
    }

    final sortedCoupons = uniqueCoupons.toList()..sort();

    // Calculate Column Totals
    final Map<String, int> columnTotals = {};
    for (var coupon in sortedCoupons) {
      columnTotals[coupon] = 0;
    }
    int grandTotal = 0;

    staffData.forEach((staff, coupons) {
      coupons.forEach((coupon, count) {
        columnTotals[coupon] = (columnTotals[coupon] ?? 0) + count;
        grandTotal += count;
      });
    });

    // 2. Build PDF
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape, // Landscape for more columns
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return [
            // Header
            pw.Header(
              level: 0,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('RIVIERE MINERAL WATER',
                      style: pw.TextStyle(font: boldFont, fontSize: 18)),
                  pw.SizedBox(height: 5),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text('Date: $dateText - Route: $routeNumber',
                          style: pw.TextStyle(font: font, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),

            // Table
            pw.Table(
              border: pw.TableBorder.all(),
              children: [
                // Header Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    _cell('Sl No', boldFont, align: pw.TextAlign.center),
                    _cell('Staff Name', boldFont, align: pw.TextAlign.center),
                    ...sortedCoupons.map((c) => _cell(_getInitials(c), boldFont,
                        align: pw.TextAlign.center)),
                    _cell('Total', boldFont, align: pw.TextAlign.center),
                  ],
                ),

                // Data Rows
                ...staffData.entries.toList().asMap().entries.map((entry) {
                  final index = entry.key;
                  final staffName = entry.value.key;
                  final coupons = entry.value.value;
                  int staffTotal = 0;

                  final couponCells = sortedCoupons.map((c) {
                    final count = coupons[c] ?? 0;
                    staffTotal += count;
                    return _cell(count > 0 ? count.toString() : '', font,
                        align: pw.TextAlign.center);
                  }).toList();

                  return pw.TableRow(
                    children: [
                      _cell('${index + 1}', font, align: pw.TextAlign.center),
                      _cell(staffName, font, align: pw.TextAlign.center),
                      ...couponCells,
                      _cell(staffTotal.toString(), boldFont,
                          align: pw.TextAlign.center),
                    ],
                  );
                }).toList(),

                // Footer Row (Totals)
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                  children: [
                    _cell('', font),
                    _cell('Total Coupon', boldFont),
                    ...sortedCoupons.map((c) => _cell(
                        columnTotals[c].toString(), boldFont,
                        align: pw.TextAlign.center)),
                    _cell(grandTotal.toString(), boldFont,
                        align: pw.TextAlign.center),
                  ],
                ),
              ],
            ),
          ];
        },
      ),
    );

    // 3. Save/Download PDF
    final bytes = await pdf.save();

    // Create Blob and Download
    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement()
      ..href = url
      ..style.display = 'none'
      ..download = 'Coupon_Sale_${dateText.replaceAll('/', '-')}.pdf';

    html.document.body?.children.add(anchor);
    anchor.click();
    html.document.body?.children.remove(anchor);
    html.Url.revokeObjectUrl(url);
  }

  pw.Widget _cell(String text, pw.Font font,
      {pw.TextAlign align = pw.TextAlign.left}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: 10),
        textAlign: align,
      ),
    );
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  String _getInitials(String name) {
    if (name.trim().isEmpty) return "";
    return name.trim()[0].toUpperCase();
  }

  Future<void> generateSaleByCouponPDF({
    required Map<String, CouponReportModelNew> data,
    required String dateText,
    required String routeNumber,
  }) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.poppinsRegular();
    final boldFont = await PdfGoogleFonts.poppinsBold();

    // Process Data
    final List<CouponReportModelNew> couponList = data.values.toList();

    // Calculate Totals
    int totalQty = 0;
    double totalPrice = 0.0;

    for (var item in couponList) {
      totalQty += item.couponCount;
      totalPrice += item.totalPrice;
    }

    // Build PDF
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return [
            pw.Header(
              level: 0,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text('RIVIERE MINERAL WATER',
                            style: pw.TextStyle(font: boldFont, fontSize: 18)),
                        pw.Text('Sale by coupon',
                            style: pw.TextStyle(font: boldFont, fontSize: 18)),
                      ]),
                  pw.SizedBox(height: 5),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text('Date: $dateText',
                          style: pw.TextStyle(font: font, fontSize: 12)),
                      pw.Text('Route: $routeNumber',
                          style: pw.TextStyle(font: font, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),

            // Table
            pw.Table(
              border: pw.TableBorder.all(),
              children: [
                // Header Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    _cell('Sl No', boldFont, align: pw.TextAlign.center),
                    _cell('Coupon Name', boldFont, align: pw.TextAlign.center),
                    _cell('Unit Price', boldFont, align: pw.TextAlign.center),
                    _cell('Qty', boldFont, align: pw.TextAlign.center),
                    _cell('Total', boldFont, align: pw.TextAlign.center),
                  ],
                ),

                // Data Rows
                ...couponList.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return pw.TableRow(
                    children: [
                      _cell('${index + 1}', font, align: pw.TextAlign.center),
                      _cell(item.couponName, font),
                      _cell(item.unitPrice.toStringAsFixed(2), font,
                          align: pw.TextAlign.right),
                      _cell(item.couponCount.toString(), font,
                          align: pw.TextAlign.center),
                      _cell(item.totalPrice.toStringAsFixed(2), font,
                          align: pw.TextAlign.right),
                    ],
                  );
                }).toList(),

                // Footer Row (Totals)
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                  children: [
                    _cell('', font),
                    _cell('Total', boldFont),
                    _cell('', font),
                    _cell(totalQty.toString(), boldFont,
                        align: pw.TextAlign.center),
                    _cell(totalPrice.toStringAsFixed(2), boldFont,
                        align: pw.TextAlign.right),
                  ],
                ),
              ],
            ),
          ];
        },
      ),
    );

    // Save/Download PDF
    final bytes = await pdf.save();

    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement()
      ..href = url
      ..style.display = 'none'
      ..download = 'Sale_By_Coupon_${dateText.replaceAll('/', '-')}.pdf';

    html.document.body?.children.add(anchor);
    anchor.click();
    html.document.body?.children.remove(anchor);
    html.Url.revokeObjectUrl(url);
  }
}
