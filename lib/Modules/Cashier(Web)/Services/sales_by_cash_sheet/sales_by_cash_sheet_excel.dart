import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

class SalesByCashSheetExcelService {
  Future<void> generateSalesByCashExcel({
    required String dateText,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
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

      // ------------------ TITLE & HEADER ------------------
      if (headerRowOffset > 0) {
        sheet.getRangeByName('A1:Z1').merge();
        sheet.getRangeByIndex(1, 1).setText('Sales Executive : $staffName');
        sheet.getRangeByIndex(1, 1).cellStyle = headerStyle;
      }

      sheet
          .getRangeByIndex(1 + headerRowOffset, 1, 1 + headerRowOffset, 26)
          .merge();
      sheet
          .getRangeByIndex(1 + headerRowOffset, 1)
          .setText('SALES BY CASH SUMMARY REPORT');
      sheet.getRangeByIndex(1 + headerRowOffset, 1).cellStyle = titleStyle;

      sheet.getRangeByIndex(2 + headerRowOffset, 1).setText('Date: $dateText');
      sheet.getRangeByIndex(2 + headerRowOffset, 1).cellStyle.bold = true;

      // ------------------ HEADERS (26 Cols: 1-26) ------------------
      int rowIndex = 4 + headerRowOffset;
      sheet.getRangeByIndex(rowIndex, 1).setText('SL NO');
      sheet.getRangeByIndex(rowIndex, 2).setText('Route No');
      sheet.getRangeByIndex(rowIndex, 3).setText('SALESMAN');

      // 5 GALLON Group
      sheet.getRangeByIndex(rowIndex, 4, rowIndex, 11).merge();
      sheet.getRangeByIndex(rowIndex, 4).setText('5 GALLON');
      sheet.getRangeByIndex(rowIndex, 4).cellStyle = headerStyle;

      sheet.getRangeByIndex(rowIndex + 1, 4).setText('CASH SALE Qty');
      sheet.getRangeByIndex(rowIndex + 1, 5).setText('CARD SALE Qty');
      sheet.getRangeByIndex(rowIndex + 1, 6).setText('CR. SALE Qty');
      sheet.getRangeByIndex(rowIndex + 1, 7).setText('Free');
      sheet.getRangeByIndex(rowIndex + 1, 8).setText('M-FOC');
      sheet.getRangeByIndex(rowIndex + 1, 9).setText('Coupon FOC');
      sheet.getRangeByIndex(rowIndex + 1, 10).setText('Coupon Leaf');
      sheet.getRangeByIndex(rowIndex + 1, 11).setText('TOTAL BOTTLE');

      sheet.getRangeByIndex(rowIndex, 12).setText('Total 5 Gln Cash');
      sheet.getRangeByIndex(rowIndex, 13).setText('Bottle Deposit');
      sheet.getRangeByIndex(rowIndex, 14).setText('Loss Charge');
      sheet.getRangeByIndex(rowIndex, 15).setText('Cooler Sale');
      sheet.getRangeByIndex(rowIndex, 16).setText('Manual Pump');
      sheet.getRangeByIndex(rowIndex, 17).setText('Dispenser');
      sheet.getRangeByIndex(rowIndex, 18).setText('Coupon Book Sale');
      sheet.getRangeByIndex(rowIndex, 19).setText('Carton Sale / Tissue');
      sheet
          .getRangeByIndex(rowIndex, 20)
          .setText('Total Cash Collection Without VAT');
      sheet
          .getRangeByIndex(rowIndex, 21)
          .setText('VAT Collected from Customer');
      sheet.getRangeByIndex(rowIndex, 22).setText('Round off');
      sheet
          .getRangeByIndex(rowIndex, 23)
          .setText('Card Sale Qty from Salesman');
      sheet.getRangeByIndex(rowIndex, 24).setText('Total Cash Collection');
      sheet.getRangeByIndex(rowIndex, 25).setText('Liquid Cash from Salesman');
      sheet.getRangeByIndex(rowIndex, 26).setText('Excess and Short');

      // Apply style to top headers
      for (int i = 1; i <= 26; i++) {
        sheet.getRangeByIndex(rowIndex, i).cellStyle = headerStyle;
        if (i < 4 || i > 11) {
          sheet.getRangeByIndex(rowIndex, i, rowIndex + 1, i).merge();
        } else {
          sheet.getRangeByIndex(rowIndex + 1, i).cellStyle = headerStyle;
        }
      }

      rowIndex += 2;

      // ------------------ DATA ROWS ------------------
      for (int i = 0; i < dataRows.length; i++) {
        final row = dataRows[i];
        sheet.getRangeByIndex(rowIndex, 1).setText('${row['sl'] ?? ''}');
        sheet.getRangeByIndex(rowIndex, 2).setText(row['route'] ?? '');
        sheet.getRangeByIndex(rowIndex, 3).setText(row['name'] ?? '');
        _setRowNumber(sheet, rowIndex, row);
        for (int j = 1; j <= 26; j++) {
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
        'CARD_SALE_QTY',
        'CR_SALE_QTY',
        'FREE',
        'M_FOC',
        'COUPON_FOC',
        'COUPON_LEAF',
        'TOTAL_BOTTLE',
        'TOTAL_5GLN_CASH',
        'BOTTLE_DEPOSIT',
        'LOSS_CHARGE',
        'COOLER_SALE',
        'PUMP_AMNT',
        'DISPENSER_AMNT',
        'COUPON_BOOK_SALE',
        'PET_TISSUE_AMNT',
        'TOTAL_CASH_NO_VAT',
        'VAT_COLLECTED',
        'ROUND_OFF',
        'CARD_SALES',
        'TOTAL_CASH',
        'LIQUID_CASH',
        'EXCESS_SHORT'
      ];

      for (int k = 0; k < totalKeys.length; k++) {
        sheet
            .getRangeByIndex(rowIndex, 4 + k)
            .setNumber(columnTotals[totalKeys[k]] ?? 0.0);
      }

      for (int j = 1; j <= 26; j++) {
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
      xlsio.Worksheet sheet, int rowIndex, Map<String, dynamic> row) {
    final keys = [
      'CASH_SALE_QTY',
      'CARD_SALE_QTY',
      'CR_SALE_QTY',
      'FREE',
      'M_FOC',
      'COUPON_FOC',
      'COUPON_LEAF',
      'TOTAL_BOTTLE',
      'TOTAL_5GLN_CASH',
      'BOTTLE_DEPOSIT',
      'LOSS_CHARGE',
      'COOLER_SALE',
      'PUMP_AMNT',
      'DISPENSER_AMNT',
      'COUPON_BOOK_SALE',
      'PET_TISSUE_AMNT',
      'TOTAL_CASH_NO_VAT',
      'VAT_COLLECTED',
      'ROUND_OFF',
      'CARD_SALES',
      'TOTAL_CASH',
      'LIQUID_CASH',
      'EXCESS_SHORT'
    ];
    for (int col = 4; col <= 26; col++) {
      final key = keys[col - 4];
      if (row.containsKey(key)) {
        final val = row[key];
        if (val != null) {
          sheet
              .getRangeByIndex(rowIndex, col)
              .setNumber((val as num).toDouble());
        }
      }
    }
  }
}
