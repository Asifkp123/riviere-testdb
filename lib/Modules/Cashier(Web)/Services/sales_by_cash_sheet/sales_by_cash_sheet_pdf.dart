import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:universal_html/html.dart' as html;

class SalesByCashSheetPdfService {
  final List<double> columnWidths = [
    15, 25, 53, 25, 25, 25, 20, 20, 20, 22,
    25, 32, 32, 32, 32, 32, 32, 32, 32, 40,
    32, 22, 40, 40, 40, 40,
  ];

  Future<void> generateSalesByCashPDF({
    required String dateText,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
    String? staffName,
    String? fromWhere,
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
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: pw.BoxDecoration(border: pw.Border.all()),
            child: pw.Row(
              children: [
                pw.Expanded(
                  child: pw.Align(
                    alignment: pw.Alignment.centerLeft,
                    child: fromWhere == "SALES_EXECUTIVE" && staffName != null
                        ? pw.Text(
                      'Sales Executive : $staffName',
                      style: pw.TextStyle(font: boldFont, fontSize: 8),
                    )
                        : pw.Container(),
                  ),
                ),
                pw.Expanded(
                  flex: 2,
                  child: pw.Center(
                    child: pw.Text(
                      'SALES BY CASH SUMMARY REPORT',
                      style: pw.TextStyle(font: boldFont, fontSize: 11),
                    ),
                  ),
                ),
                pw.Expanded(
                  child: pw.Align(
                    alignment: pw.Alignment.centerRight,
                    child: pw.Text(
                      'Date: $dateText',
                      style: pw.TextStyle(font: font, fontSize: 8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 2),
        ]),
        build: (context) {
          return [
            _buildTableHeader(font, boldFont),
            ...dataRows.map((row) => _buildDataRow(row, font)),
            _buildTotalRow(columnTotals, boldFont),
          ];
        },
      ),
    );

    final bytes = await pdf.save();
    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    html.AnchorElement()
      ..href = url
      ..setAttribute("download", "Sales_By_Cash_Sheet_$dateText.pdf")
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  pw.Widget _buildTableHeader(pw.Font font, pw.Font boldFont) {
    return pw.Column(children: [
      pw.Row(children: [
        _cell('SL\nNO', columnWidths[0], boldFont, height: 35, size: 5),
        _cell('Route\nNo', columnWidths[1], boldFont, height: 35, size: 5),
        _cell('SALESMAN', columnWidths[2], boldFont, height: 35, size: 6),
        _groupHeader('5 GALLON',
            columnWidths.sublist(3, 11).reduce((a, b) => a + b), boldFont),
        _cell('Total 5\nGln Cash', columnWidths[11], boldFont, height: 35, size: 5),
        _cell('Bottle\nDeposit', columnWidths[12], boldFont, height: 35, size: 5),
        _cell('Loss\nCharge', columnWidths[13], boldFont, height: 35, size: 5),
        _cell('Cooler\nSale', columnWidths[14], boldFont, height: 35, size: 5),
        _cell('Manual\nPump', columnWidths[15], boldFont, height: 35, size: 5),
        _cell('Dispenser', columnWidths[16], boldFont, height: 35, size: 5),
        _cell('Coupon\nBook Sale', columnWidths[17], boldFont, height: 35, size: 5),
        _cell('Carton\nSale /\nTissue', columnWidths[18], boldFont, height: 35, size: 5),
        _cell('Total Cash\nCollection\nWithout VAT', columnWidths[19], boldFont, height: 35, size: 4.5),
        _cell('VAT\nCollected\nfrom\nCustomer', columnWidths[20], boldFont, height: 35, size: 4.5),
        _cell('Round\noff', columnWidths[21], boldFont, height: 35, size: 5),

        // ✅ FIXED INDEXES
        _cell('Card Sale\nQty from\nSalesman', columnWidths[22], boldFont, height: 35, size: 4.5),
        _cell('Total Cash\nCollection', columnWidths[23], boldFont, height: 35, size: 5),
        _cell('Liquid\nCash from\nSalesman', columnWidths[24], boldFont, height: 35, size: 4.5),
        _cell('Excess and\nShort', columnWidths[25], boldFont, height: 35, size: 5),
      ]),
      pw.Row(children: [
        pw.SizedBox(width: columnWidths[0] + columnWidths[1] + columnWidths[2]),
        _cell('CASH\nSALE Qty', columnWidths[3], font, height: 15, size: 4),
        _cell('CARD\nSALE Qty', columnWidths[4], font, height: 15, size: 4),
        _cell('CR. SALE\nQty', columnWidths[5], font, height: 15, size: 4),
        _cell('Free', columnWidths[6], font, height: 15, size: 4),
        _cell('M-FOC', columnWidths[7], font, height: 15, size: 4),
        _cell('Coupon\nFOC', columnWidths[8], font, height: 15, size: 4),
        _cell('Coupon\nLeaf', columnWidths[9], font, height: 15, size: 4),
        _cell('TOTAL\nBOTTLE', columnWidths[10], font, height: 15, size: 4),
        pw.SizedBox(width: columnWidths.sublist(11).reduce((a, b) => a + b)),
      ]),
    ]);
  }

  pw.Widget _buildDataRow(Map<String, dynamic> row, pw.Font font) {
    return pw.Row(children: [
      _cell('${row['sl'] ?? ''}', columnWidths[0], font),
      _cell(row['route'] ?? '', columnWidths[1], font),
      _cell(row['name'] ?? '', columnWidths[2], font, alignment: pw.Alignment.centerLeft),
      _cell(_format(row['CASH_SALE_QTY']), columnWidths[3], font),
      _cell(_format(row['CARD_SALE_QTY']), columnWidths[4], font),
      _cell(_format(row['CR_SALE_QTY']), columnWidths[5], font),
      _cell(_format(row['FREE']), columnWidths[6], font),
      _cell(_format(row['M_FOC']), columnWidths[7], font),
      _cell(_format(row['COUPON_FOC']), columnWidths[8], font),
      _cell(_format(row['COUPON_LEAF']), columnWidths[9], font),
      _cell(_format(row['TOTAL_BOTTLE']), columnWidths[10], font),
      _cell(_format(row['TOTAL_5GLN_CASH']), columnWidths[11], font),
      _cell(_format(row['BOTTLE_DEPOSIT']), columnWidths[12], font),
      _cell(_format(row['LOSS_CHARGE']), columnWidths[13], font),
      _cell(_format(row['COOLER_SALE']), columnWidths[14], font),
      _cell(_format(row['PUMP_AMNT']), columnWidths[15], font),
      _cell(_format(row['DISPENSER_AMNT']), columnWidths[16], font),
      _cell(_format(row['COUPON_BOOK_SALE']), columnWidths[17], font),
      _cell(_format(row['PET_TISSUE_AMNT']), columnWidths[18], font),
      _cell(_format(row['TOTAL_CASH_NO_VAT']), columnWidths[19], font),
      _cell(_format(row['VAT_COLLECTED']), columnWidths[20], font),
      _cell(_format(row['ROUND_OFF']), columnWidths[21], font),
      _cell(_format(row['CARD_SALES']), columnWidths[22], font),

      // ✅ FIXED
      _cell(_format(row['TOTAL_CASH']), columnWidths[23], font),
      _cell(_format(row['LIQUID_CASH']), columnWidths[24], font, isBold: true),
      _cell(_format(row['EXCESS_SHORT']), columnWidths[25], font),
    ]);
  }

  pw.Widget _buildTotalRow(Map<String, double> totals, pw.Font font) {
    return pw.Container(
      decoration: const pw.BoxDecoration(color: PdfColors.grey200),
      child: pw.Row(children: [
        _cell('', columnWidths[0], font),
        _cell('', columnWidths[1], font),
        _cell('TOTAL', columnWidths[2], font),
        _cell(_format(totals['CASH_SALE_QTY']), columnWidths[3], font),
        _cell(_format(totals['CARD_SALE_QTY']), columnWidths[4], font),
        _cell(_format(totals['CR_SALE_QTY']), columnWidths[5], font),
        _cell(_format(totals['FREE']), columnWidths[6], font),
        _cell(_format(totals['M_FOC']), columnWidths[7], font),
        _cell(_format(totals['COUPON_FOC']), columnWidths[8], font),
        _cell(_format(totals['COUPON_LEAF']), columnWidths[9], font),
        _cell(_format(totals['TOTAL_BOTTLE']), columnWidths[10], font),
        _cell(_format(totals['TOTAL_5GLN_CASH']), columnWidths[11], font),
        _cell(_format(totals['BOTTLE_DEPOSIT']), columnWidths[12], font),
        _cell(_format(totals['LOSS_CHARGE']), columnWidths[13], font),
        _cell(_format(totals['COOLER_SALE']), columnWidths[14], font),
        _cell(_format(totals['PUMP_AMNT']), columnWidths[15], font),
        _cell(_format(totals['DISPENSER_AMNT']), columnWidths[16], font),
        _cell(_format(totals['COUPON_BOOK_SALE']), columnWidths[17], font),
        _cell(_format(totals['PET_TISSUE_AMNT']), columnWidths[18], font),
        _cell(_format(totals['TOTAL_CASH_NO_VAT']), columnWidths[19], font),
        _cell(_format(totals['VAT_COLLECTED']), columnWidths[20], font),
        _cell(_format(totals['ROUND_OFF']), columnWidths[21], font),
        _cell(_format(totals['CARD_SALES']), columnWidths[22], font),

        // ✅ FIXED
        _cell(_format(totals['TOTAL_CASH']), columnWidths[23], font),
        _cell(_format(totals['LIQUID_CASH']), columnWidths[24], font),
        _cell(_format(totals['EXCESS_SHORT']), columnWidths[25], font),
      ]),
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


//
// import 'dart:math' as math;
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:universal_html/html.dart' as html;
//
// class SalesByCashSheetPdfService {
//
//   final List<double> columnWidths = [
//     15, 25, 53, 25, 25, 25, 20, 20, 20, 22,
//     25, 32, 32, 32, 32, 32, 32, 32, 32, 40,
//     32, 22, 40, 40, 40, 40,
//   ];
//   Future<void> generateSalesByCashPDF({
//     required String dateText,
//     required List<Map<String, dynamic>> dataRows,
//     required Map<String, double> columnTotals,
//     String? staffName,
//     String? fromWhere,
//   }) async {
//     final pdf = pw.Document();
//     final font = pw.Font.helvetica();
//     final boldFont = pw.Font.helveticaBold();
//
//     pdf.addPage(
//       pw.MultiPage(
//         // FIX 1: Use native Landscape. This eliminates the "cut-off" issue.
//         pageFormat: PdfPageFormat.a4.landscape,
//         margin: const pw.EdgeInsets.all(20),
//         header: (context) => pw.Container(
//           alignment: pw.Alignment.center,
//           margin: const pw.EdgeInsets.only(bottom: 10),
//           child: pw.Text(
//             "SALES BY CASH SUMMARY REPORT",
//             style: pw.TextStyle(
//               font: boldFont,
//               fontSize: 14,
//               decoration: pw.TextDecoration.underline,
//             ),
//           ),
//         ),
//         build: (context) {
//           return [
//             pw.Column(
//               crossAxisAlignment: pw.CrossAxisAlignment.center,
//               children: [
//                 _buildTableHeader(font, boldFont),
//                 ...dataRows.map((row) => _buildDataRow(row, font)),
//                 _buildTotalRow(columnTotals, boldFont),
//               ],
//             ),
//           ];
//         },
//       ),
//     );
//
//     // ... (Rest of your saving logic remains the same)
//     final bytes = await pdf.save();
//     final blob = html.Blob([bytes], 'application/pdf');
//     final url = html.Url.createObjectUrlFromBlob(blob);
//     html.AnchorElement()
//       ..href = url
//       ..setAttribute("download", "Sales_By_Cash_Sheet_$dateText.pdf")
//       ..click();
//     html.Url.revokeObjectUrl(url);
//   }
//
//   pw.Widget _buildTableHeader(pw.Font font, pw.Font boldFont) {
//
//     return pw.Column(
//       children: [
//
//         pw.Row(
//           children: [
//
//             _cell('SL\nNO', columnWidths[0], boldFont, height: 35, size: 5),
//
//             _cell('Route\nNo', columnWidths[1], boldFont, height: 35, size: 5),
//
//             _cell('SALESMAN', columnWidths[2], boldFont, height: 35, size: 6),
//
//             _groupHeader(
//                 '5 GALLON',
//                 columnWidths.sublist(3, 11).reduce((a, b) => a + b),
//                 boldFont),
//
//             _cell('Total 5\nGln Cash', columnWidths[11], boldFont,
//                 height: 35, size: 5),
//
//             _cell('Bottle\nDeposit', columnWidths[12], boldFont,
//                 height: 35, size: 5),
//
//             _cell('Loss\nCharge', columnWidths[13], boldFont,
//                 height: 35, size: 5),
//
//             _cell('Cooler\nSale', columnWidths[14], boldFont,
//                 height: 35, size: 5),
//
//             _cell('Manual\nPump', columnWidths[15], boldFont,
//                 height: 35, size: 5),
//
//             _cell('Dispenser', columnWidths[16], boldFont,
//                 height: 35, size: 5),
//
//             _cell('Coupon\nBook Sale', columnWidths[17], boldFont,
//                 height: 35, size: 5),
//
//             _cell('Carton\nSale /\nTissue', columnWidths[18], boldFont,
//                 height: 35, size: 5),
//
//             _cell(
//                 'Total Cash\nCollection\nWithout VAT',
//                 columnWidths[19],
//                 boldFont,
//                 height: 35,
//                 size: 4.5),
//
//             _cell(
//                 'VAT\nCollected\nfrom\nCustomer',
//                 columnWidths[20],
//                 boldFont,
//                 height: 35,
//                 size: 4.5),
//
//             _cell('Round\noff', columnWidths[21], boldFont,
//                 height: 35, size: 5),
//
//             _cell(
//                 'Card Sale\nQty from\nSalesman',
//                 columnWidths[22],
//                 boldFont,
//                 height: 35,
//                 size: 4.5),
//
//             _cell('Total Cash\nCollection', columnWidths[23], boldFont,
//                 height: 35, size: 5),
//
//             _cell(
//                 'Liquid\nCash from\nSalesman',
//                 columnWidths[24],
//                 boldFont,
//                 height: 35,
//                 size: 4.5),
//
//             _cell('Excess and\nShort', columnWidths[25], boldFont,
//                 height: 35, size: 5),
//           ],
//         ),
//
//         pw.Row(
//           children: [
//
//             pw.SizedBox(
//                 width: columnWidths[0] +
//                     columnWidths[1] +
//                     columnWidths[2]),
//
//             _cell('CASH\nSALE Qty', columnWidths[3], font,
//                 height: 15, size: 4),
//
//             _cell('CARD\nSALE Qty', columnWidths[4], font,
//                 height: 15, size: 4),
//
//             _cell('CR. SALE\nQty', columnWidths[5], font,
//                 height: 15, size: 4),
//
//             _cell('Free', columnWidths[6], font,
//                 height: 15, size: 4),
//
//             _cell('M-FOC', columnWidths[7], font,
//                 height: 15, size: 4),
//
//             _cell('Coupon\nFOC', columnWidths[8], font,
//                 height: 15, size: 4),
//
//             _cell('Coupon\nLeaf', columnWidths[9], font,
//                 height: 15, size: 4),
//
//             _cell('TOTAL\nBOTTLE', columnWidths[10], font,
//                 height: 15, size: 4),
//
//             pw.SizedBox(
//                 width: columnWidths.sublist(11).reduce((a, b) => a + b)),
//           ],
//         ),
//       ],
//     );
//   }
//
//   pw.Widget _buildDataRow(Map<String, dynamic> row, pw.Font font) {
//
//     return pw.Row(
//       children: [
//
//         _cell('${row['sl'] ?? ''}', columnWidths[0], font),
//
//         _cell(row['route'] ?? '', columnWidths[1], font),
//
//         _cell(row['name'] ?? '', columnWidths[2], font,
//             alignment: pw.Alignment.centerLeft),
//
//         _cell(_format(row['CASH_SALE_QTY']), columnWidths[3], font),
//
//         _cell(_format(row['CARD_SALE_QTY']), columnWidths[4], font),
//
//         _cell(_format(row['CR_SALE_QTY']), columnWidths[5], font),
//
//         _cell(_format(row['FREE']), columnWidths[6], font),
//
//         _cell(_format(row['M_FOC']), columnWidths[7], font),
//
//         _cell(_format(row['COUPON_FOC']), columnWidths[8], font),
//
//         _cell(_format(row['COUPON_LEAF']), columnWidths[9], font),
//
//         _cell(_format(row['TOTAL_BOTTLE']), columnWidths[10], font),
//
//         _cell(_format(row['TOTAL_5GLN_CASH']), columnWidths[11], font),
//
//         _cell(_format(row['BOTTLE_DEPOSIT']), columnWidths[12], font),
//
//         _cell(_format(row['LOSS_CHARGE']), columnWidths[13], font),
//
//         _cell(_format(row['COOLER_SALE']), columnWidths[14], font),
//
//         _cell(_format(row['PUMP_AMNT']), columnWidths[15], font),
//
//         _cell(_format(row['DISPENSER_AMNT']), columnWidths[16], font),
//
//         _cell(_format(row['COUPON_BOOK_SALE']), columnWidths[17], font),
//
//         _cell(_format(row['PET_TISSUE_AMNT']), columnWidths[18], font),
//
//         _cell(_format(row['TOTAL_CASH_NO_VAT']), columnWidths[19], font),
//
//         _cell(_format(row['VAT_COLLECTED']), columnWidths[20], font),
//
//         _cell(_format(row['ROUND_OFF']), columnWidths[21], font),
//
//         _cell(_format(row['CARD_SALES']), columnWidths[22], font),
//
//         _cell(_format(row['TOTAL_CASH']), columnWidths[23], font),
//
//         _cell(_format(row['LIQUID_CASH']), columnWidths[24], font,
//             isBold: true),
//
//         _cell(_format(row['EXCESS_SHORT']), columnWidths[25], font),
//       ],
//     );
//   }
//
//   pw.Widget _buildTotalRow(Map<String, double> totals, pw.Font font) {
//
//     return pw.Container(
//
//       decoration: const pw.BoxDecoration(
//           color: PdfColors.grey200),
//
//       child: pw.Row(
//         children: [
//
//           _cell('', columnWidths[0], font),
//
//           _cell('', columnWidths[1], font),
//
//           _cell('TOTAL', columnWidths[2], font),
//
//           _cell(_format(totals['CASH_SALE_QTY']), columnWidths[3], font),
//
//           _cell(_format(totals['CARD_SALE_QTY']), columnWidths[4], font),
//
//           _cell(_format(totals['CR_SALE_QTY']), columnWidths[5], font),
//
//           _cell(_format(totals['FREE']), columnWidths[6], font),
//
//           _cell(_format(totals['M_FOC']), columnWidths[7], font),
//
//           _cell(_format(totals['COUPON_FOC']), columnWidths[8], font),
//
//           _cell(_format(totals['COUPON_LEAF']), columnWidths[9], font),
//
//           _cell(_format(totals['TOTAL_BOTTLE']), columnWidths[10], font),
//
//           _cell(_format(totals['TOTAL_5GLN_CASH']), columnWidths[11], font),
//
//           _cell(_format(totals['BOTTLE_DEPOSIT']), columnWidths[12], font),
//
//           _cell(_format(totals['LOSS_CHARGE']), columnWidths[13], font),
//
//           _cell(_format(totals['COOLER_SALE']), columnWidths[14], font),
//
//           _cell(_format(totals['PUMP_AMNT']), columnWidths[15], font),
//
//           _cell(_format(totals['DISPENSER_AMNT']), columnWidths[16], font),
//
//           _cell(_format(totals['COUPON_BOOK_SALE']), columnWidths[17], font),
//
//           _cell(_format(totals['PET_TISSUE_AMNT']), columnWidths[18], font),
//
//           _cell(_format(totals['TOTAL_CASH_NO_VAT']), columnWidths[19], font),
//
//           _cell(_format(totals['VAT_COLLECTED']), columnWidths[20], font),
//
//           _cell(_format(totals['ROUND_OFF']), columnWidths[21], font),
//
//           _cell(_format(totals['CARD_SALES']), columnWidths[22], font),
//
//           _cell(_format(totals['TOTAL_CASH']), columnWidths[23], font),
//
//           _cell(_format(totals['LIQUID_CASH']), columnWidths[24], font),
//
//           _cell(_format(totals['EXCESS_SHORT']), columnWidths[25], font),
//         ],
//       ),
//     );
//   }
//
//   pw.Widget _cell(
//       String text,
//       double width,
//       pw.Font font,
//       {double? height,
//         double size = 6,
//         bool isBold = false,
//         pw.Alignment? alignment}) {
//
//     return pw.Container(
//       width: width,
//       height: height ?? 14,
//       alignment: alignment ?? pw.Alignment.center,
//       decoration:
//       pw.BoxDecoration(border: pw.Border.all(width: 0.5)),
//       padding: const pw.EdgeInsets.all(1),
//       child: pw.Text(
//         text,
//         style: pw.TextStyle(
//             font: isBold ? pw.Font.helveticaBold() : font,
//             fontSize: size),
//         textAlign: pw.TextAlign.center,
//       ),
//     );
//   }
//
//   pw.Widget _groupHeader(String title, double width, pw.Font font) {
//
//     return pw.Container(
//       width: width,
//       height: 20,
//       alignment: pw.Alignment.center,
//       decoration: pw.BoxDecoration(
//         border: pw.Border.all(width: 0.5),
//         color: PdfColors.grey300,
//       ),
//       child: pw.Text(
//         title,
//         style: pw.TextStyle(font: font, fontSize: 6),
//       ),
//     );
//   }
//
//   String _format(dynamic val) {
//
//     if (val == null || val == 0) return '';
//
//     if (val is int) return val.toString();
//
//     if (val is double) {
//
//       if (val == val.toInt()) return val.toInt().toString();
//
//       return val.toStringAsFixed(2);
//     }
//
//     return val.toString();
//   }
// }

