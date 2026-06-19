import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

class SalesByCashSheetExcelService {
  Future<void> generateSalesByCashExcel({
    required String dateText,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
    required List<String> productHeaders,
    String? staffName,
    String? fromWhere,
  }) async {
    try {
      final xlsio.Workbook workbook = xlsio.Workbook();
      final xlsio.Worksheet sheet = workbook.worksheets[0];
      sheet.name = "Sales By Cash Summary";

      // ------------------ STYLES ------------------
      xlsio.Style titleStyle = workbook.styles.add('titleStyle');
      titleStyle.bold = true;
      titleStyle.fontSize = 14;
      titleStyle.hAlign = xlsio.HAlignType.center;

      xlsio.Style headerStyle = workbook.styles.add('headerStyle');
      headerStyle.bold = true;
      headerStyle.backColor = '#D3D3D3';
      headerStyle.hAlign = xlsio.HAlignType.center;
      headerStyle.vAlign = xlsio.VAlignType.center;
      headerStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      xlsio.Style dataStyle = workbook.styles.add('dataStyle');
      dataStyle.hAlign = xlsio.HAlignType.center;
      dataStyle.vAlign = xlsio.VAlignType.center;
      dataStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      xlsio.Style totalStyle = workbook.styles.add('totalStyle');
      totalStyle.bold = true;
      totalStyle.backColor = '#E0E0E0';
      totalStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      // ------------------ HEADER OFFSET ------------------
      int headerRowOffset =
          (fromWhere == "SALES_EXECUTIVE" && staffName != null) ? 1 : 0;

      // ------------------ TOTAL COLUMNS COUNT ------------------
      int totalCols = 21 + (productHeaders.length * 2) + 7;

      // ------------------ TITLE & HEADER ------------------
      if (headerRowOffset > 0) {
        sheet.getRangeByIndex(1, 1, 1, totalCols).merge();
        sheet.getRangeByIndex(1, 1).setText('Sales Executive : $staffName');
        sheet.getRangeByIndex(1, 1).cellStyle = headerStyle;
      }

      sheet
          .getRangeByIndex(1 + headerRowOffset, 1, 1 + headerRowOffset, totalCols)
          .merge();
      sheet
          .getRangeByIndex(1 + headerRowOffset, 1)
          .setText('SALES BY CASH SUMMARY REPORT');
      sheet.getRangeByIndex(1 + headerRowOffset, 1).cellStyle = titleStyle;

      sheet.getRangeByIndex(2 + headerRowOffset, 1).setText('Date: $dateText');
      sheet.getRangeByIndex(2 + headerRowOffset, 1).cellStyle.bold = true;

      // ------------------ HEADERS ------------------
      int rowIndex = 4 + headerRowOffset;

      // SL NO
      sheet.getRangeByIndex(rowIndex, 1, rowIndex + 2, 1).merge();
      sheet.getRangeByIndex(rowIndex, 1).setText('SL NO');

      // Route No
      sheet.getRangeByIndex(rowIndex, 2, rowIndex + 2, 2).merge();
      sheet.getRangeByIndex(rowIndex, 2).setText('Route No');

      // SALESMAN
      sheet.getRangeByIndex(rowIndex, 3, rowIndex + 2, 3).merge();
      sheet.getRangeByIndex(rowIndex, 3).setText('SALESMAN');

      // 5 GALLON Group
      sheet.getRangeByIndex(rowIndex, 4, rowIndex, 18).merge();
      sheet.getRangeByIndex(rowIndex, 4).setText('5 GALLON');

      // CASH SALE
      sheet.getRangeByIndex(rowIndex + 1, 4, rowIndex + 1, 5).merge();
      sheet.getRangeByIndex(rowIndex + 1, 4).setText('CASH SALE');
      sheet.getRangeByIndex(rowIndex + 2, 4).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 5).setText('AMT');

      // CARD SALE
      sheet.getRangeByIndex(rowIndex + 1, 6, rowIndex + 1, 7).merge();
      sheet.getRangeByIndex(rowIndex + 1, 6).setText('CARD SALE');
      sheet.getRangeByIndex(rowIndex + 2, 6).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 7).setText('AMT');

      // CR. SALE
      sheet.getRangeByIndex(rowIndex + 1, 8, rowIndex + 1, 9).merge();
      sheet.getRangeByIndex(rowIndex + 1, 8).setText('CR. SALE');
      sheet.getRangeByIndex(rowIndex + 2, 8).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 9).setText('AMT');

      // Free
      sheet.getRangeByIndex(rowIndex + 1, 10, rowIndex + 1, 11).merge();
      sheet.getRangeByIndex(rowIndex + 1, 10).setText('Free');
      sheet.getRangeByIndex(rowIndex + 2, 10).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 11).setText('AMT');

      // M-FOC
      sheet.getRangeByIndex(rowIndex + 1, 12, rowIndex + 1, 13).merge();
      sheet.getRangeByIndex(rowIndex + 1, 12).setText('M-FOC');
      sheet.getRangeByIndex(rowIndex + 2, 12).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 13).setText('AMT');

      // Coupon FOC
      sheet.getRangeByIndex(rowIndex + 1, 14, rowIndex + 1, 15).merge();
      sheet.getRangeByIndex(rowIndex + 1, 14).setText('Coupon FOC');
      sheet.getRangeByIndex(rowIndex + 2, 14).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 15).setText('AMT');

      // Coupon Leaf
      sheet.getRangeByIndex(rowIndex + 1, 16, rowIndex + 1, 17).merge();
      sheet.getRangeByIndex(rowIndex + 1, 16).setText('Coupon Leaf');
      sheet.getRangeByIndex(rowIndex + 2, 16).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 17).setText('AMT');

      // TOTAL BOTTLE
      sheet.getRangeByIndex(rowIndex + 1, 18, rowIndex + 2, 18).merge();
      sheet.getRangeByIndex(rowIndex + 1, 18).setText('TOTAL BOTTLE');

      // Total 5 Gln Cash
      sheet.getRangeByIndex(rowIndex, 19, rowIndex + 2, 19).merge();
      sheet.getRangeByIndex(rowIndex, 19).setText('Total 5 Gln Cash');

      // Bottle Deposit
      sheet.getRangeByIndex(rowIndex, 20, rowIndex + 2, 20).merge();
      sheet.getRangeByIndex(rowIndex, 20).setText('Bottle Deposit');

      // Loss Charge
      sheet.getRangeByIndex(rowIndex, 21, rowIndex + 2, 21).merge();
      sheet.getRangeByIndex(rowIndex, 21).setText('Loss Charge');

      // Dynamic products
      int colIdx = 22;
      for (var prod in productHeaders) {
        sheet.getRangeByIndex(rowIndex, colIdx, rowIndex + 1, colIdx + 1).merge();
        sheet.getRangeByIndex(rowIndex, colIdx).setText(prod);
        
        sheet.getRangeByIndex(rowIndex + 2, colIdx).setText('QTY');
        sheet.getRangeByIndex(rowIndex + 2, colIdx + 1).setText('AMT');
        
        colIdx += 2;
      }

      // Remaining headers
      sheet.getRangeByIndex(rowIndex, colIdx, rowIndex + 2, colIdx).merge();
      sheet.getRangeByIndex(rowIndex, colIdx).setText('Total Cash Collection Without VAT');

      sheet.getRangeByIndex(rowIndex, colIdx + 1, rowIndex + 2, colIdx + 1).merge();
      sheet.getRangeByIndex(rowIndex, colIdx + 1).setText('VAT Collected from Customer');

      sheet.getRangeByIndex(rowIndex, colIdx + 2, rowIndex + 2, colIdx + 2).merge();
      sheet.getRangeByIndex(rowIndex, colIdx + 2).setText('Round off');

      sheet.getRangeByIndex(rowIndex, colIdx + 3, rowIndex + 2, colIdx + 3).merge();
      sheet.getRangeByIndex(rowIndex, colIdx + 3).setText('Card Sale Qty from Salesman');

      sheet.getRangeByIndex(rowIndex, colIdx + 4, rowIndex + 2, colIdx + 4).merge();
      sheet.getRangeByIndex(rowIndex, colIdx + 4).setText('Total Cash Collection');

      sheet.getRangeByIndex(rowIndex, colIdx + 5, rowIndex + 2, colIdx + 5).merge();
      sheet.getRangeByIndex(rowIndex, colIdx + 5).setText('Liquid Cash from Salesman');

      sheet.getRangeByIndex(rowIndex, colIdx + 6, rowIndex + 2, colIdx + 6).merge();
      sheet.getRangeByIndex(rowIndex, colIdx + 6).setText('Excess and Short');

      // Apply style to all header cells
      for (int r = rowIndex; r <= rowIndex + 2; r++) {
        for (int c = 1; c <= totalCols; c++) {
          sheet.getRangeByIndex(r, c).cellStyle = headerStyle;
        }
      }

      rowIndex += 3;

      // ------------------ DATA ROWS ------------------
      for (int i = 0; i < dataRows.length; i++) {
        final row = dataRows[i];
        sheet.getRangeByIndex(rowIndex, 1).setText('${row['sl'] ?? ''}');
        sheet.getRangeByIndex(rowIndex, 2).setText(row['route'] ?? '');
        sheet.getRangeByIndex(rowIndex, 3).setText(row['name'] ?? '');
        _setRowNumber(sheet, rowIndex, row, productHeaders);
        for (int j = 1; j <= totalCols; j++) {
          sheet.getRangeByIndex(rowIndex, j).cellStyle = dataStyle;
        }
        rowIndex++;
      }

      // ------------------ TOTAL ROW ------------------
      sheet.getRangeByIndex(rowIndex, 1, rowIndex, 3).merge();
      sheet.getRangeByIndex(rowIndex, 1).setText('TOTAL');
      sheet.getRangeByIndex(rowIndex, 1).cellStyle = totalStyle;

      final totalKeys = [
        'CASH_SALE_QTY',
        'CASH_SALE_AMT',
        'CARD_SALE_QTY',
        'CARD_SALE_AMT',
        'CR_SALE_QTY',
        'CR_SALE_AMT',
        'FREE_QTY',
        'FREE_AMT',
        'M_FOC_QTY',
        'M_FOC_AMT',
        'COUPON_FOC_QTY',
        'COUPON_FOC_AMT',
        'COUPON_LEAF_QTY',
        'COUPON_LEAF_AMT',
        'TOTAL_BOTTLE',
        'TOTAL_5GLN_CASH',
        'BOTTLE_DEPOSIT',
        'LOSS_CHARGE',
      ];

      int footerCol = 4;
      for (var key in totalKeys) {
        sheet
            .getRangeByIndex(rowIndex, footerCol)
            .setNumber(columnTotals[key] ?? 0.0);
        footerCol++;
      }

      for (var prod in productHeaders) {
        sheet
            .getRangeByIndex(rowIndex, footerCol)
            .setNumber(columnTotals['${prod}_QTY'] ?? 0.0);
        footerCol++;
        sheet
            .getRangeByIndex(rowIndex, footerCol)
            .setNumber(columnTotals['${prod}_AMT'] ?? 0.0);
        footerCol++;
      }

      final endKeys = [
        'TOTAL_CASH_NO_VAT',
        'VAT_COLLECTED',
        'ROUND_OFF',
        'CARD_SALES',
        'TOTAL_CASH',
        'LIQUID_CASH',
        'EXCESS_SHORT'
      ];

      for (var key in endKeys) {
        sheet
            .getRangeByIndex(rowIndex, footerCol)
            .setNumber(columnTotals[key] ?? 0.0);
        footerCol++;
      }

      for (int j = 1; j <= totalCols; j++) {
        sheet.getRangeByIndex(rowIndex, j).cellStyle = totalStyle;
      }

      // ------------------ SAVE FILE ------------------
      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      final blob = html.Blob([bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.AnchorElement()
        ..href = url
        ..setAttribute("download", "Sales_By_Cash_Summary_$dateText.xlsx")
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error generating Sales By Cash Excel: $e");
    }
  }

  void _setRowNumber(
      xlsio.Worksheet sheet, int rowIndex, Map<String, dynamic> row, List<String> productHeaders) {
    final firstKeys = [
      'CASH_SALE_QTY',
      'CASH_SALE_AMT',
      'CARD_SALE_QTY',
      'CARD_SALE_AMT',
      'CR_SALE_QTY',
      'CR_SALE_AMT',
      'FREE_QTY',
      'FREE_AMT',
      'M_FOC_QTY',
      'M_FOC_AMT',
      'COUPON_FOC_QTY',
      'COUPON_FOC_AMT',
      'COUPON_LEAF_QTY',
      'COUPON_LEAF_AMT',
      'TOTAL_BOTTLE',
      'TOTAL_5GLN_CASH',
      'BOTTLE_DEPOSIT',
      'LOSS_CHARGE',
    ];

    int col = 4;
    for (var key in firstKeys) {
      if (row.containsKey(key)) {
        final val = row[key];
        if (val != null) {
          double numVal = 0.0;
          if (val is num) {
            numVal = val.toDouble();
          } else {
            numVal = double.tryParse(val.toString()) ?? 0.0;
          }
          sheet.getRangeByIndex(rowIndex, col).setNumber(numVal);
        }
      }
      col++;
    }

    for (var prod in productHeaders) {
      // QTY
      final qtyKey = '${prod}_QTY';
      if (row.containsKey(qtyKey)) {
        final val = row[qtyKey];
        if (val != null) {
          double numVal = 0.0;
          if (val is num) {
            numVal = val.toDouble();
          } else {
            numVal = double.tryParse(val.toString()) ?? 0.0;
          }
          sheet.getRangeByIndex(rowIndex, col).setNumber(numVal);
        }
      }
      col++;

      // AMT
      final amtKey = '${prod}_AMT';
      if (row.containsKey(amtKey)) {
        final val = row[amtKey];
        if (val != null) {
          double numVal = 0.0;
          if (val is num) {
            numVal = val.toDouble();
          } else {
            numVal = double.tryParse(val.toString()) ?? 0.0;
          }
          sheet.getRangeByIndex(rowIndex, col).setNumber(numVal);
        }
      }
      col++;
    }

    final endKeys = [
      'TOTAL_CASH_NO_VAT',
      'VAT_COLLECTED',
      'ROUND_OFF',
      'CARD_SALES',
      'TOTAL_CASH',
      'LIQUID_CASH',
      'EXCESS_SHORT'
    ];

    for (var key in endKeys) {
      if (row.containsKey(key)) {
        final val = row[key];
        if (val != null) {
          double numVal = 0.0;
          if (val is num) {
            numVal = val.toDouble();
          } else {
            numVal = double.tryParse(val.toString()) ?? 0.0;
          }
          sheet.getRangeByIndex(rowIndex, col).setNumber(numVal);
        }
      }
      col++;
    }
  }
}
