import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:universal_html/html.dart' as html;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';

class SaleByCashSheetPdfService {
  Future<void> generateSaleByCashSheetPDF({
    required String dateText,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
  }) async {
    final pdf = pw.Document();
    final font = pw.Font.helvetica();
    final boldFont = pw.Font.helveticaBold();

    final double categoryWidth = 120;
    final double itemWidth = 50;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(10),
        header: (context) => pw.Column(children: [
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(5),
            decoration: pw.BoxDecoration(border: pw.Border.all()),
            child: pw.Stack(
              alignment: pw.Alignment.center,
              children: [
                pw.Text('SALE BY CASH SHEET',
                    style: pw.TextStyle(font: boldFont, fontSize: 11)),
                pw.Positioned(
                  right: 0,
                  child: pw.Text('Date: $dateText',
                      style: pw.TextStyle(font: font, fontSize: 8)),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 5),
        ]),
        build: (context) {
          return [
            pw.Table(
              border: pw.TableBorder.all(width: 0.5),
              children: [
                // SL NO
                _buildTableRow('SL NO', 'sl', dataRows, columnTotals, font,
                    boldFont, categoryWidth, itemWidth,
                    showTotal: false),
                // Route Number
                _buildTableRow('Route Number', 'route', dataRows, columnTotals,
                    font, boldFont, categoryWidth, itemWidth,
                    showTotal: false),
                // SALESMAN
                _buildTableRow('SALESMAN', 'name', dataRows, columnTotals, font,
                    boldFont, categoryWidth, itemWidth,
                    showTotal: false, alignment: pw.Alignment.centerLeft),

                // 5 GALLON GROUP
                pw.TableRow(
                  children: [
                    pw.Container(
                      width: categoryWidth,
                      height: 120, // 8 rows * 15px
                      alignment: pw.Alignment.center,
                      decoration:
                          const pw.BoxDecoration(color: PdfColors.grey300),
                      child: pw.Transform.rotate(
                        angle: 1.5708, // pi/2
                        child: pw.Text('5 GALLON',
                            style: pw.TextStyle(font: boldFont, fontSize: 8)),
                      ),
                    ),
                    pw.Container(
                      child: pw.Table(
                        border: pw.TableBorder(
                            verticalInside: pw.BorderSide(width: 0.5)),
                        children: [
                          _buildSubRow(
                              'CASH SALE Qty',
                              'CASH_SALE_QTY',
                              dataRows,
                              columnTotals,
                              font,
                              boldFont,
                              80,
                              itemWidth),
                          _buildSubRow(
                              'CARD SALE Qty',
                              'CARD_SALE_QTY',
                              dataRows,
                              columnTotals,
                              font,
                              boldFont,
                              80,
                              itemWidth),
                          _buildSubRow('CR. SALE Qty', 'CR_SALE_QTY', dataRows,
                              columnTotals, font, boldFont, 80, itemWidth),
                          _buildSubRow('Free', 'FREE', dataRows, columnTotals,
                              font, boldFont, 80, itemWidth),
                          _buildSubRow('M-FOC', 'M_FOC', dataRows, columnTotals,
                              font, boldFont, 80, itemWidth),
                          _buildSubRow('Coupon FOC', 'COUPON_FOC', dataRows,
                              columnTotals, font, boldFont, 80, itemWidth),
                          _buildSubRow('Coupon Leaf', 'COUPON_LEAF', dataRows,
                              columnTotals, font, boldFont, 80, itemWidth),
                          _buildSubRow('TOTAL BOTTLE', 'TOTAL_BOTTLE', dataRows,
                              columnTotals, font, boldFont, 80, itemWidth),
                        ],
                      ),
                    ),
                  ],
                ),

                // REST OF THE ROWS
                _buildTableRow('Total 5 Gln Cash', 'TOTAL_5GLN_CASH', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
                _buildTableRow('Bottle Deposit', 'BOTTLE_DEPOSIT', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
                _buildTableRow('Loss Charge', 'LOSS_CHARGE', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
                _buildTableRow('Cooler Sale', 'COOLER_SALE', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
                _buildTableRow('Manual Pump', 'PUMP_AMNT', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
                _buildTableRow('Dispenser', 'DISPENSER_AMNT', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
                _buildTableRow('Coupon Book Sale', 'COUPON_BOOK_SALE', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
                _buildTableRow(
                    'Carton Sale / Tissue',
                    'PET_TISSUE_AMNT',
                    dataRows,
                    columnTotals,
                    font,
                    boldFont,
                    categoryWidth,
                    itemWidth),
                _buildTableRow(
                    'Total Cash Collection Without VAT',
                    'TOTAL_CASH_NO_VAT',
                    dataRows,
                    columnTotals,
                    font,
                    boldFont,
                    categoryWidth,
                    itemWidth,
                    size: 5),
                _buildTableRow(
                    'VAT Collected from Customer',
                    'VAT_COLLECTED',
                    dataRows,
                    columnTotals,
                    font,
                    boldFont,
                    categoryWidth,
                    itemWidth,
                    size: 5),
                _buildTableRow('Round off', 'ROUND_OFF', dataRows, columnTotals,
                    font, boldFont, categoryWidth, itemWidth),
                _buildTableRow(
                    'Card Sale Qty from Salesman',
                    'CARD_SALES',
                    dataRows,
                    columnTotals,
                    font,
                    boldFont,
                    categoryWidth,
                    itemWidth,
                    size: 5),
                _buildTableRow('Total Cash Collection', 'TOTAL_CASH', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth,
                    isBold: true),
                _buildTableRow(
                    'Liquid Cash from Salesman',
                    'LIQUID_CASH',
                    dataRows,
                    columnTotals,
                    font,
                    boldFont,
                    categoryWidth,
                    itemWidth,
                    isBold: true,
                    size: 7),
                _buildTableRow('Excess', 'EXCESS', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
                _buildTableRow('Shortage', 'SHORTAGE', dataRows,
                    columnTotals, font, boldFont, categoryWidth, itemWidth),
              ],
            ),
          ];
        },
      ),
    );

    final bytes = await pdf.save();

    if (kIsWeb) {
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.AnchorElement()
        ..href = url
        ..setAttribute("download", "Sale_By_Cash_Sheet_$dateText.pdf")
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final directory = await getApplicationDocumentsDirectory();
      final file = File(
        "${directory.path}/Sale_By_Cash_Sheet_$dateText.pdf",
      );
      await file.writeAsBytes(bytes);
      print("PDF Saved at: ${file.path}");
    }
  }

  pw.TableRow _buildTableRow(
    String label,
    String key,
    List<Map<String, dynamic>> dataRows,
    Map<String, double> columnTotals,
    pw.Font font,
    pw.Font boldFont,
    double categoryWidth,
    double itemWidth, {
    bool showTotal = true,
    bool isBold = false,
    double size = 6,
    pw.Alignment? alignment,
  }) {
    return pw.TableRow(
      children: [
        _cell(label, categoryWidth, boldFont,
            alignment: alignment ?? pw.Alignment.centerLeft,
            size: size,
            isBold: true),
        pw.Container(
          child: pw.Row(
            children: [
              ...dataRows.map((row) => _cell(
                  _format(row[key]), itemWidth, isBold ? boldFont : font,
                  size: size)),
              if (showTotal)
                _cell(_format(columnTotals[key]), itemWidth, boldFont,
                    size: size, color: PdfColors.grey200),
              if (!showTotal) _cell('', itemWidth, font),
            ],
          ),
        ),
      ],
    );
  }

  pw.TableRow _buildSubRow(
    String label,
    String key,
    List<Map<String, dynamic>> dataRows,
    Map<String, double> columnTotals,
    pw.Font font,
    pw.Font boldFont,
    double labelWidth,
    double itemWidth,
  ) {
    return pw.TableRow(
      children: [
        _cell(label, labelWidth, font,
            alignment: pw.Alignment.centerLeft, size: 5),
        pw.Container(
          child: pw.Row(
            children: [
              ...dataRows.map(
                  (row) => _cell(_format(row[key]), itemWidth, font, size: 6)),
              _cell(_format(columnTotals[key]), itemWidth, boldFont,
                  size: 6, color: PdfColors.grey200),
            ],
          ),
        ),
      ],
    );
  }

  pw.Widget _cell(String text, double width, pw.Font font,
      {double? height,
      double size = 6,
      bool isBold = false,
      pw.Alignment? alignment,
      PdfColor? color}) {
    return pw.Container(
      width: width,
      height: height ?? 15,
      alignment: alignment ?? pw.Alignment.center,
      decoration: pw.BoxDecoration(
        border: pw.Border.all(width: 0.2),
        color: color,
      ),
      padding: const pw.EdgeInsets.symmetric(horizontal: 2),
      child: pw.Text(text,
          style: pw.TextStyle(font: font, fontSize: size),
          textAlign: pw.TextAlign.center),
    );
  }

  String _format(dynamic val) {
    if (val == null || val == 0 || val == '0') return '-';
    if (val is int) return val.toString();
    if (val is double) {
      if (val == val.toInt()) return val.toInt().toString();
      return val.toStringAsFixed(2);
    }
    return val.toString();
  }
}
