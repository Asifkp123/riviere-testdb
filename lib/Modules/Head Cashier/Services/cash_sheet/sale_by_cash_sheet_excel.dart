import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class SaleByCashSheetExcelService {
  Future<void> generateSaleByCashSheetExcel({
    required String dateText,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
    required List<String> executiveStaffNames,
    String? customFileName,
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

      int totalCols = 32;

      // ------------------ TITLE & HEADER ------------------
      sheet.getRangeByIndex(1, 1, 1, totalCols).merge();
      sheet.getRangeByIndex(1, 1).setText('SALE BY CASH SHEET REPORT');
      sheet.getRangeByIndex(1, 1).cellStyle = titleStyle;

      sheet.getRangeByIndex(2, 1).setText('Date: $dateText');
      sheet.getRangeByIndex(2, 1).cellStyle.bold = true;

      // ------------------ HEADERS ------------------
      int rowIndex = 4;

      // SL NO
      sheet.getRangeByIndex(rowIndex, 1, rowIndex + 2, 1).merge();
      sheet.getRangeByIndex(rowIndex, 1).setText('SL NO');

      // Route No
      sheet.getRangeByIndex(rowIndex, 2, rowIndex + 2, 2).merge();
      sheet.getRangeByIndex(rowIndex, 2).setText('Route No');

      // 5 GALLON Group
      sheet.getRangeByIndex(rowIndex, 3, rowIndex, 17).merge();
      sheet.getRangeByIndex(rowIndex, 3).setText('5 GALLON');

      // CASH SALE
      sheet.getRangeByIndex(rowIndex + 1, 3, rowIndex + 1, 4).merge();
      sheet.getRangeByIndex(rowIndex + 1, 3).setText('CASH SALE');
      sheet.getRangeByIndex(rowIndex + 2, 3).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 4).setText('AMT');

      // CARD SALE
      sheet.getRangeByIndex(rowIndex + 1, 5, rowIndex + 1, 6).merge();
      sheet.getRangeByIndex(rowIndex + 1, 5).setText('CARD SALE');
      sheet.getRangeByIndex(rowIndex + 2, 5).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 6).setText('AMT');

      // CR. SALE
      sheet.getRangeByIndex(rowIndex + 1, 7, rowIndex + 1, 8).merge();
      sheet.getRangeByIndex(rowIndex + 1, 7).setText('CR. SALE');
      sheet.getRangeByIndex(rowIndex + 2, 7).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 8).setText('AMT');

      // Free
      sheet.getRangeByIndex(rowIndex + 1, 9, rowIndex + 1, 10).merge();
      sheet.getRangeByIndex(rowIndex + 1, 9).setText('Free');
      sheet.getRangeByIndex(rowIndex + 2, 9).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 10).setText('AMT');

      // M-FOC
      sheet.getRangeByIndex(rowIndex + 1, 11, rowIndex + 1, 12).merge();
      sheet.getRangeByIndex(rowIndex + 1, 11).setText('M-FOC');
      sheet.getRangeByIndex(rowIndex + 2, 11).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 12).setText('AMT');

      // Coupon FOC
      sheet.getRangeByIndex(rowIndex + 1, 13, rowIndex + 1, 14).merge();
      sheet.getRangeByIndex(rowIndex + 1, 13).setText('Coupon FOC');
      sheet.getRangeByIndex(rowIndex + 2, 13).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 14).setText('AMT');

      // Coupon Leaf
      sheet.getRangeByIndex(rowIndex + 1, 15, rowIndex + 1, 16).merge();
      sheet.getRangeByIndex(rowIndex + 1, 15).setText('Coupon Leaf');
      sheet.getRangeByIndex(rowIndex + 2, 15).setText('QTY');
      sheet.getRangeByIndex(rowIndex + 2, 16).setText('AMT');

      // TOTAL BOTTLE
      sheet.getRangeByIndex(rowIndex + 1, 17, rowIndex + 2, 17).merge();
      sheet.getRangeByIndex(rowIndex + 1, 17).setText('TOTAL BOTTLE');

      // Total 5 Gln Cash
      sheet.getRangeByIndex(rowIndex, 18, rowIndex + 2, 18).merge();
      sheet.getRangeByIndex(rowIndex, 18).setText('Total 5 Gln Cash');

      // Bottle Deposit
      sheet.getRangeByIndex(rowIndex, 19, rowIndex + 2, 19).merge();
      sheet.getRangeByIndex(rowIndex, 19).setText('Bottle Deposit');

      // Loss Charge
      sheet.getRangeByIndex(rowIndex, 20, rowIndex + 2, 20).merge();
      sheet.getRangeByIndex(rowIndex, 20).setText('Loss Charge');

      // Cooler Sale
      sheet.getRangeByIndex(rowIndex, 21, rowIndex + 2, 21).merge();
      sheet.getRangeByIndex(rowIndex, 21).setText('Cooler Sale');

      // Manual Pump
      sheet.getRangeByIndex(rowIndex, 22, rowIndex + 2, 22).merge();
      sheet.getRangeByIndex(rowIndex, 22).setText('Manual Pump');

      // Dispenser
      sheet.getRangeByIndex(rowIndex, 23, rowIndex + 2, 23).merge();
      sheet.getRangeByIndex(rowIndex, 23).setText('Dispenser');

      // Coupon Book Sale
      sheet.getRangeByIndex(rowIndex, 24, rowIndex + 2, 24).merge();
      sheet.getRangeByIndex(rowIndex, 24).setText('Coupon Book Sale');

      // Carton Sale / Tissue
      sheet.getRangeByIndex(rowIndex, 25, rowIndex + 2, 25).merge();
      sheet.getRangeByIndex(rowIndex, 25).setText('Carton Sale / Tissue');

      // Total Cash Collection Without VAT
      sheet.getRangeByIndex(rowIndex, 26, rowIndex + 2, 26).merge();
      sheet.getRangeByIndex(rowIndex, 26).setText('Total Cash Collection Without VAT');

      // VAT Collected from Customer
      sheet.getRangeByIndex(rowIndex, 27, rowIndex + 2, 27).merge();
      sheet.getRangeByIndex(rowIndex, 27).setText('VAT Collected from Customer');

      // Round off
      sheet.getRangeByIndex(rowIndex, 28, rowIndex + 2, 28).merge();
      sheet.getRangeByIndex(rowIndex, 28).setText('Round off');

      // Card Sale Qty from Salesman
      sheet.getRangeByIndex(rowIndex, 29, rowIndex + 2, 29).merge();
      sheet.getRangeByIndex(rowIndex, 29).setText('Card Sale Qty from Salesman');

      // Total Cash Collection
      sheet.getRangeByIndex(rowIndex, 30, rowIndex + 2, 30).merge();
      sheet.getRangeByIndex(rowIndex, 30).setText('Total Cash Collection');

      // Liquid Cash from Salesman
      sheet.getRangeByIndex(rowIndex, 31, rowIndex + 2, 31).merge();
      sheet.getRangeByIndex(rowIndex, 31).setText('Liquid Cash from Salesman');

      // Excess and Short
      sheet.getRangeByIndex(rowIndex, 32, rowIndex + 2, 32).merge();
      sheet.getRangeByIndex(rowIndex, 32).setText('Excess and Short');

      // Apply style to all header cells
      for (int r = rowIndex; r <= rowIndex + 2; r++) {
        for (int c = 1; c <= totalCols; c++) {
          sheet.getRangeByIndex(r, c).cellStyle = headerStyle;
        }
      }

      rowIndex += 3;

      int globalSlNo = 1;

      // ------------------ DATA ROWS (ROUTES) ------------------
      for (int i = 0; i < dataRows.length; i++) {
        final row = dataRows[i];
        sheet.getRangeByIndex(rowIndex, 1).setText('$globalSlNo');
        sheet.getRangeByIndex(rowIndex, 2).setText((row['route'] ?? '').toString());
        _setRowNumber(sheet, rowIndex, row);
        for (int j = 1; j <= totalCols; j++) {
          sheet.getRangeByIndex(rowIndex, j).cellStyle = dataStyle;
        }
        globalSlNo++;
        rowIndex++;
      }

      // ------------------ STAFF ROWS (SEPARATE SECTION AT BOTTOM) ------------------
      for (var staffRaw in executiveStaffNames) {
        final parts = staffRaw.split('|||');
        final staffName = parts.length > 1 ? parts[1] : parts[0];

        sheet.getRangeByIndex(rowIndex, 1).setText('$globalSlNo');
        sheet.getRangeByIndex(rowIndex, 2).setText(staffName);
        
        // Zero/Empty metrics for staff rows
        for (int j = 3; j <= totalCols; j++) {
          sheet.getRangeByIndex(rowIndex, j).setNumber(0.0);
        }
        
        for (int j = 1; j <= totalCols; j++) {
          sheet.getRangeByIndex(rowIndex, j).cellStyle = dataStyle;
        }
        globalSlNo++;
        rowIndex++;
      }

      // ------------------ TOTAL ROW ------------------
      sheet.getRangeByIndex(rowIndex, 1, rowIndex, 2).merge();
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
        'EXCESS_SHORT',
      ];

      int footerCol = 3;
      for (var key in totalKeys) {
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

      if (kIsWeb) {
        final blob = html.Blob([bytes],
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        html.AnchorElement()
          ..href = url
          ..setAttribute("download", customFileName ?? "Sale_By_Cash_Sheet_$dateText.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        final directory = await getApplicationDocumentsDirectory();
        final file = File(
          "${directory.path}/${customFileName ?? "Sale_By_Cash_Sheet_$dateText.xlsx"}",
        );
        await file.writeAsBytes(bytes);
        print("Excel Saved at: ${file.path}");
      }
    } catch (e) {
      print("Error generating Sales By Cash Excel: $e");
    }
  }

  void _setRowNumber(xlsio.Worksheet sheet, int rowIndex, Map<String, dynamic> row) {
    final keys = [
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
      'EXCESS_SHORT',
    ];

    int col = 3;
    for (var key in keys) {
      final val = row[key];
      if (val != null) {
        sheet.getRangeByIndex(rowIndex, col).setNumber((val as num).toDouble());
      } else {
        sheet.getRangeByIndex(rowIndex, col).setNumber(0.0);
      }
      col++;
    }
  }
}
