import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_html/html.dart' as html;
import '../../../Cashier(Web)/models/CouponReportModel.dart';

class SaleByCouponPdfService {
  Future<void> generatePDF({
    required Map<String, CouponReportModelNew> data,
    required String dateText,
    required String routeNumber,
  }) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.poppinsRegular();
    final fontBold = await PdfGoogleFonts.poppinsBold();

    final List<CouponReportModelNew> reportList = data.values.toList();

    int totalQty = 0;
    double totalAmount = 0.0;

    for (var item in reportList) {
      totalQty += item.couponCount;
      totalAmount += item.totalPrice;
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (context) => [
          pw.Column(
            children: [
              pw.Text("RIVIERE MINERAL WATER",
                  style: pw.TextStyle(font: fontBold, fontSize: 18)),
              pw.SizedBox(height: 5),
              pw.Text("Coupon Sales Report (Leaf Wise)",
                  style: pw.TextStyle(font: fontBold, fontSize: 14)),
              pw.SizedBox(height: 5),
              pw.Text("Date: $dateText - Route: $routeNumber",
                  style: pw.TextStyle(font: font, fontSize: 12)),
              pw.SizedBox(height: 20),
              pw.Table(
                border: pw.TableBorder.all(width: 0.5),
                children: [
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.grey300),
                    children: [
                      _cell('Sl No', fontBold, align: pw.TextAlign.center),
                      _cell('Coupon Name', fontBold,
                          align: pw.TextAlign.center),
                      _cell('Unit Price', fontBold, align: pw.TextAlign.center),
                      _cell('Qty', fontBold, align: pw.TextAlign.center),
                      _cell('Total', fontBold, align: pw.TextAlign.center),
                    ],
                  ),
                  ...List.generate(reportList.length, (index) {
                    final item = reportList[index];
                    return pw.TableRow(
                      children: [
                        _cell('${index + 1}', font, align: pw.TextAlign.center),
                        _cell(item.couponName, font,
                            align: pw.TextAlign.center),
                        _cell(item.unitPrice.toStringAsFixed(2), font,
                            align: pw.TextAlign.center),
                        _cell('${item.couponCount}', font,
                            align: pw.TextAlign.center),
                        _cell(item.totalPrice.toStringAsFixed(2), font,
                            align: pw.TextAlign.center),
                      ],
                    );
                  }),
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.grey200),
                    children: [
                      _cell('', fontBold),
                      _cell('Total', fontBold, align: pw.TextAlign.center),
                      _cell('', fontBold),
                      _cell('$totalQty', fontBold, align: pw.TextAlign.center),
                      _cell(totalAmount.toStringAsFixed(2), fontBold,
                          align: pw.TextAlign.center),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );

    Uint8List bytes = await pdf.save();

    if (kIsWeb) {
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);

      html.AnchorElement(href: url)
        ..setAttribute("download", "Coupon_Sales_Report_$routeNumber.pdf")
        ..click();

      html.Url.revokeObjectUrl(url);

      print("PDF Downloaded in Browser");
    } else {
      final directory = await getApplicationDocumentsDirectory();
      final file =
          File("${directory.path}/Coupon_Sales_Report_$routeNumber.pdf");
      await file.writeAsBytes(bytes);
      print("PDF Saved at: ${file.path}");
    }
  }

  pw.Widget _cell(
    String text,
    pw.Font font, {
    pw.TextAlign align = pw.TextAlign.left,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        textAlign: align,
        style: pw.TextStyle(font: font, fontSize: 10),
      ),
    );
  }
}
