import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:universal_html/html.dart' as html;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';

class RegionSalesReportCashSheetPdfService {
  final List<double> columnWidths = [
    15, // 0: SL NO
    53, // 1: Route No & Executive Staff
    25, // 2: CASH SALE Qty
    25, // 3: CARD SALE Qty
    25, // 4: CR. SALE Qty
    20, // 5: Free
    20, // 6: M-FOC
    20, // 7: Coupon FOC
    22, // 8: Coupon Leaf
    25, // 9: TOTAL BOTTLE
    32, // 10: Total 5 Gln Cash
    32, // 11: Bottle Deposit
    32, // 12: Loss Charge
    32, // 13: Cooler Sale
    32, // 14: Manual Pump
    32, // 15: Dispenser
    32, // 16: Coupon Book Sale
    32, // 17: Carton Sale / Tissue
    40, // 18: Total Cash Collection Without VAT
    32, // 19: VAT Collected from Customer
    22, // 20: Round off
    40, // 21: Card sales from Salesman
    40, // 22: Total Cash Collection
    40, // 23: Liquid Cash from Salesman
    30, // 24: Excess
    30, // 25: Shortage
  ];

  Future<void> generateRegionSalesReportCashSheetPDF({
    required String dateText,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
  }) async {
    final pdf = pw.Document();
    final font = pw.Font.helvetica();
    final boldFont = pw.Font.helveticaBold();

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
                pw.Text('REGION SALES REPORT CASH SHEET',
                    style: pw.TextStyle(font: boldFont, fontSize: 11)),
                pw.Positioned(
                  right: 0,
                  child: pw.Text('Date: $dateText',
                      style: pw.TextStyle(font: font, fontSize: 8)),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 2),
        ]),
        build: (context) {
          int globalSlNo = 1;
          final List<pw.Widget> rows = [];

          // 1. Add all route rows first
          for (var row in dataRows) {
            final String route = row['route']?.toString().trim() ?? '';
            if (route.isEmpty) continue;
            rows.add(_buildRouteRow(row, font, boldFont, globalSlNo++));
          }

          // 2. Add all executive name rows last with aggregated data
          final Map<String, Map<String, dynamic>> executiveAggregates = {};
          for (var row in dataRows) {
            final String name = row['name']?.toString().trim() ?? '';
            if (name.isEmpty) continue;
            if (!executiveAggregates.containsKey(name)) {
              executiveAggregates[name] = {
                'name': name,
                'CASH_SALE_QTY': 0.0,
                'CARD_SALE_QTY': 0.0,
                'CR_SALE_QTY': 0.0,
                'FREE': 0.0,
                'M_FOC': 0.0,
                'COUPON_FOC': 0.0,
                'COUPON_LEAF': 0.0,
                'TOTAL_BOTTLE': 0.0,
                'TOTAL_5GLN_CASH': 0.0,
                'BOTTLE_DEPOSIT': 0.0,
                'LOSS_CHARGE': 0.0,
                'COOLER_SALE': 0.0,
                'PUMP_AMNT': 0.0,
                'DISPENSER_AMNT': 0.0,
                'COUPON_BOOK_SALE': 0.0,
                'PET_TISSUE_AMNT': 0.0,
                'TOTAL_CASH_NO_VAT': 0.0,
                'VAT_COLLECTED': 0.0,
                'ROUND_OFF': 0.0,
                'CARD_SALES': 0.0,
                'TOTAL_CASH': 0.0,
                'LIQUID_CASH': 0.0,
                'EXCESS': 0.0,
                'SHORTAGE': 0.0,
              };
            }
            final agg = executiveAggregates[name]!;
            final keys = [
              'CASH_SALE_QTY', 'CARD_SALE_QTY', 'CR_SALE_QTY', 'FREE', 'M_FOC',
              'COUPON_FOC', 'COUPON_LEAF', 'TOTAL_BOTTLE', 'TOTAL_5GLN_CASH',
              'BOTTLE_DEPOSIT', 'LOSS_CHARGE', 'COOLER_SALE', 'PUMP_AMNT',
              'DISPENSER_AMNT', 'COUPON_BOOK_SALE', 'PET_TISSUE_AMNT',
              'TOTAL_CASH_NO_VAT', 'VAT_COLLECTED', 'ROUND_OFF', 'CARD_SALES',
              'TOTAL_CASH', 'LIQUID_CASH', 'EXCESS', 'SHORTAGE'
            ];
            for (var key in keys) {
              agg[key] = (agg[key] as double) + ((row[key] ?? 0.0) as num).toDouble();
            }
          }

          final List<String> sortedExecutiveNames = executiveAggregates.keys.toList()..sort();
          for (var name in sortedExecutiveNames) {
            rows.add(_buildExecutiveRow(executiveAggregates[name]!, font, globalSlNo++));
          }

          return [
            _buildTableHeader(font, boldFont),
            ...rows,
            _buildTotalRow(columnTotals, boldFont),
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
        ..setAttribute(
            "download", "Region_Sales_Report_Cash_Sheet_$dateText.pdf")
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final directory = await getApplicationDocumentsDirectory();
      final file = File(
        "${directory.path}/Region_Sales_Report_Cash_Sheet_$dateText.pdf",
      );
      await file.writeAsBytes(bytes);
      print("PDF Saved at: ${file.path}");
    }
  }

  pw.Widget _buildTableHeader(pw.Font font, pw.Font boldFont) {
    return pw.Column(
      children: [
        pw.Row(
          children: [
            _cell('SL\nNO', columnWidths[0], boldFont, height: 35, size: 5),
            _cell('Route Number', columnWidths[1], boldFont,
                height: 35, size: 5),
            _groupHeader('5 GALLON',
                columnWidths.sublist(2, 10).reduce((a, b) => a + b), boldFont),
            _cell('Total 5\nGln Cash', columnWidths[10], boldFont,
                height: 35, size: 5),
            _cell('Bottle\nDeposit', columnWidths[11], boldFont,
                height: 35, size: 5),
            _cell('Loss\nCharge', columnWidths[12], boldFont,
                height: 35, size: 5),
            _cell('Cooler\nSale', columnWidths[13], boldFont,
                height: 35, size: 5),
            _cell('Manual\nPump', columnWidths[14], boldFont,
                height: 35, size: 5),
            _cell('Dispenser', columnWidths[15], boldFont, height: 35, size: 5),
            _cell('Coupon\nBook Sale', columnWidths[16], boldFont,
                height: 35, size: 5),
            _cell('Carton\nSale /\nTissue', columnWidths[17], boldFont,
                height: 35, size: 5),
            _cell('Total Cash\nCollection\nWithout VAT', columnWidths[18],
                boldFont,
                height: 35, size: 4.5),
            _cell('VAT\nCollected\nfrom\nCustomer', columnWidths[19], boldFont,
                height: 35, size: 4.5),
            _cell('Round\noff', columnWidths[20], boldFont,
                height: 35, size: 5),
            _cell('Card Sale\nQty from\nSalesman', columnWidths[21], boldFont,
                height: 35, size: 4.5),
            _cell('Total Cash\nCollection', columnWidths[22], boldFont,
                height: 35, size: 5),
            _cell('Liquid\nCash from\nSalesman', columnWidths[23], boldFont,
                height: 35, size: 4.5),
            _cell('Excess', columnWidths[24], boldFont,
                height: 35, size: 5),
            _cell('Shortage', columnWidths[25], boldFont,
                height: 35, size: 5),
          ],
        ),
        pw.Row(
          children: [
            pw.SizedBox(width: columnWidths[0] + columnWidths[1]),
            _cell('CASH\nSALE Qty', columnWidths[2], font, height: 15, size: 4),
            _cell('CARD\nSALE Qty', columnWidths[3], font, height: 15, size: 4),
            _cell('CR. SALE\nQty', columnWidths[4], font, height: 15, size: 4),
            _cell('Free', columnWidths[5], font, height: 15, size: 4),
            _cell('M-FOC', columnWidths[6], font, height: 15, size: 4),
            _cell('Coupon\nFOC', columnWidths[7], font, height: 15, size: 4),
            _cell('Coupon\nLeaf', columnWidths[8], font, height: 15, size: 4),
            _cell('TOTAL\nBOTTLE', columnWidths[9], font, height: 15, size: 4),
            pw.SizedBox(
                width: columnWidths.sublist(10).reduce((a, b) => a + b)),
          ],
        ),
      ],
    );
  }

  pw.Widget _buildRouteRow(Map<String, dynamic> row, pw.Font font,
      pw.Font boldFont, int slNo) {
    return pw.Row(
      children: [
        _cell('$slNo', columnWidths[0], font),
        _cell("${row['route'] ?? ''}", columnWidths[1], boldFont,
            alignment: pw.Alignment.center),
        _cell(_format(row['CASH_SALE_QTY']), columnWidths[2], font),
        _cell(_format(row['CARD_SALE_QTY']), columnWidths[3], font),
        _cell(_format(row['CR_SALE_QTY']), columnWidths[4], font),
        _cell(_format(row['FREE']), columnWidths[5], font),
        _cell(_format(row['M_FOC']), columnWidths[6], font),
        _cell(_format(row['COUPON_FOC']), columnWidths[7], font),
        _cell(_format(row['COUPON_LEAF']), columnWidths[8], font),
        _cell(_format(row['TOTAL_BOTTLE']), columnWidths[9], font),
        _cell(_format(row['TOTAL_5GLN_CASH']), columnWidths[10], font),
        _cell(_format(row['BOTTLE_DEPOSIT']), columnWidths[11], font),
        _cell(_format(row['LOSS_CHARGE']), columnWidths[12], font),
        _cell(_format(row['COOLER_SALE']), columnWidths[13], font),
        _cell(_format(row['PUMP_AMNT']), columnWidths[14], font),
        _cell(_format(row['DISPENSER_AMNT']), columnWidths[15], font),
        _cell(_format(row['COUPON_BOOK_SALE']), columnWidths[16], font),
        _cell(_format(row['PET_TISSUE_AMNT']), columnWidths[17], font),
        _cell(_format(row['TOTAL_CASH_NO_VAT']), columnWidths[18], font),
        _cell(_format(row['VAT_COLLECTED']), columnWidths[19], font),
        _cell(_format(row['ROUND_OFF']), columnWidths[20], font),
        _cell(_format(row['CARD_SALES']), columnWidths[21], font),
        _cell(_format(row['TOTAL_CASH']), columnWidths[22], font),
        _cell(_format(row['LIQUID_CASH']), columnWidths[23], font,
            isBold: true),
        _cell(_format(row['EXCESS']), columnWidths[24], font),
        _cell(_format(row['SHORTAGE']), columnWidths[25], font),
      ],
    );
  }

  pw.Widget _buildExecutiveRow(Map<String, dynamic> row, pw.Font font, int slNo) {
    return pw.Row(
      children: [
        _cell('$slNo', columnWidths[0], font),
        _cell("${row['name'] ?? ''}", columnWidths[1], font,
            alignment: pw.Alignment.center),
        _cell(_format(row['CASH_SALE_QTY']), columnWidths[2], font),
        _cell(_format(row['CARD_SALE_QTY']), columnWidths[3], font),
        _cell(_format(row['CR_SALE_QTY']), columnWidths[4], font),
        _cell(_format(row['FREE']), columnWidths[5], font),
        _cell(_format(row['M_FOC']), columnWidths[6], font),
        _cell(_format(row['COUPON_FOC']), columnWidths[7], font),
        _cell(_format(row['COUPON_LEAF']), columnWidths[8], font),
        _cell(_format(row['TOTAL_BOTTLE']), columnWidths[9], font),
        _cell(_format(row['TOTAL_5GLN_CASH']), columnWidths[10], font),
        _cell(_format(row['BOTTLE_DEPOSIT']), columnWidths[11], font),
        _cell(_format(row['LOSS_CHARGE']), columnWidths[12], font),
        _cell(_format(row['COOLER_SALE']), columnWidths[13], font),
        _cell(_format(row['PUMP_AMNT']), columnWidths[14], font),
        _cell(_format(row['DISPENSER_AMNT']), columnWidths[15], font),
        _cell(_format(row['COUPON_BOOK_SALE']), columnWidths[16], font),
        _cell(_format(row['PET_TISSUE_AMNT']), columnWidths[17], font),
        _cell(_format(row['TOTAL_CASH_NO_VAT']), columnWidths[18], font),
        _cell(_format(row['VAT_COLLECTED']), columnWidths[19], font),
        _cell(_format(row['ROUND_OFF']), columnWidths[20], font),
        _cell(_format(row['CARD_SALES']), columnWidths[21], font),
        _cell(_format(row['TOTAL_CASH']), columnWidths[22], font),
        _cell(_format(row['LIQUID_CASH']), columnWidths[23], font,
            isBold: true),
        _cell(_format(row['EXCESS']), columnWidths[24], font),
        _cell(_format(row['SHORTAGE']), columnWidths[25], font),
      ],
    );
  }

  pw.Widget _buildTotalRow(Map<String, double> totals, pw.Font font) {
    return pw.Container(
      decoration: const pw.BoxDecoration(color: PdfColors.grey200),
      child: pw.Row(
        children: [
          _cell('', columnWidths[0], font),
          _cell('TOTAL', columnWidths[1], font),
          _cell(_format(totals['CASH_SALE_QTY']), columnWidths[2], font),
          _cell(_format(totals['CARD_SALE_QTY']), columnWidths[3], font),
          _cell(_format(totals['CR_SALE_QTY']), columnWidths[4], font),
          _cell(_format(totals['FREE']), columnWidths[5], font),
          _cell(_format(totals['M_FOC']), columnWidths[6], font),
          _cell(_format(totals['COUPON_FOC']), columnWidths[7], font),
          _cell(_format(totals['COUPON_LEAF']), columnWidths[8], font),
          _cell(_format(totals['TOTAL_BOTTLE']), columnWidths[9], font),
          _cell(_format(totals['TOTAL_5GLN_CASH']), columnWidths[10], font),
          _cell(_format(totals['BOTTLE_DEPOSIT']), columnWidths[11], font),
          _cell(_format(totals['LOSS_CHARGE']), columnWidths[12], font),
          _cell(_format(totals['COOLER_SALE']), columnWidths[13], font),
          _cell(_format(totals['PUMP_AMNT']), columnWidths[14], font),
          _cell(_format(totals['DISPENSER_AMNT']), columnWidths[15], font),
          _cell(_format(totals['COUPON_BOOK_SALE']), columnWidths[16], font),
          _cell(_format(totals['PET_TISSUE_AMNT']), columnWidths[17], font),
          _cell(_format(totals['TOTAL_CASH_NO_VAT']), columnWidths[18], font),
          _cell(_format(totals['VAT_COLLECTED']), columnWidths[19], font),
          _cell(_format(totals['ROUND_OFF']), columnWidths[20], font),
          _cell(_format(totals['CARD_SALES']), columnWidths[21], font),
          _cell(_format(totals['TOTAL_CASH']), columnWidths[22], font),
          _cell(_format(totals['LIQUID_CASH']), columnWidths[23], font),
          _cell(_format(totals['EXCESS']), columnWidths[24], font),
          _cell(_format(totals['SHORTAGE']), columnWidths[25], font),
        ],
      ),
    );
  }

  pw.Widget _cell(String text, double width, pw.Font font,
      {double? height,
      double size = 6,
      bool isBold = false,
      pw.Alignment? alignment}) {
    return pw.Container(
      width: width,
      height: height ?? 14,
      alignment: alignment ?? pw.Alignment.center,
      decoration: pw.BoxDecoration(border: pw.Border.all(width: 0.5)),
      padding: const pw.EdgeInsets.all(1),
      child: pw.Text(text,
          style: pw.TextStyle(
              font: isBold ? pw.Font.helveticaBold() : font, fontSize: size),
          textAlign: pw.TextAlign.center),
    );
  }

  pw.Widget _groupHeader(String title, double width, pw.Font font) {
    return pw.Container(
      width: width,
      height: 20,
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(
          border: pw.Border.all(width: 0.5), color: PdfColors.grey300),
      child: pw.Text(title, style: pw.TextStyle(font: font, fontSize: 6)),
    );
  }

  String _format(dynamic val) {
    if (val == null || val == 0) return '';
    if (val is int) return val.toString();
    if (val is double) {
      if (val == val.toInt()) return val.toInt().toString();
      return val.toStringAsFixed(2);
    }
    return val.toString();
  }
}
