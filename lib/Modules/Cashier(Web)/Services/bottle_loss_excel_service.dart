import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

import '../../../Constants/my_functions.dart';

class BottleLossExcelService {
  static Future<void> exportBottleLossExcel({
    required List<Map<String, dynamic>> bottleLossList,
    String routeName = '',
    String staffName = '',
    String staffType = '',
    String countInfo = '0',
    String totalAmountInfo = '0',
  }) async {
    try {
      final xlsio.Workbook workbook = xlsio.Workbook();
      final xlsio.Worksheet sheet = workbook.worksheets[0];
      sheet.name = "Bottle Loss";

      // ------------------ STYLES ------------------
      final xlsio.Style titleStyle = workbook.styles.add('titleStyle');
      titleStyle.bold = true;
      titleStyle.fontSize = 16;
      titleStyle.hAlign = xlsio.HAlignType.center;
      titleStyle.vAlign = xlsio.VAlignType.center;

      final xlsio.Style subTitleStyle = workbook.styles.add('subTitleStyle');
      subTitleStyle.bold = true;
      subTitleStyle.fontSize = 11;
      subTitleStyle.hAlign = xlsio.HAlignType.left;

      final xlsio.Style headerStyle = workbook.styles.add('headerStyle');
      headerStyle.bold = true;
      headerStyle.backColor = '#4682B4'; // Steel Blue
      headerStyle.fontColor = '#FFFFFF';
      headerStyle.hAlign = xlsio.HAlignType.center;
      headerStyle.vAlign = xlsio.VAlignType.center;
      headerStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      final xlsio.Style dataStyle = workbook.styles.add('dataStyle');
      dataStyle.hAlign = xlsio.HAlignType.center;
      dataStyle.vAlign = xlsio.VAlignType.center;
      dataStyle.borders.all.lineStyle = xlsio.LineStyle.thin;
      dataStyle.wrapText = true;

      final xlsio.Style dataLeftStyle = workbook.styles.add('dataLeftStyle');
      dataLeftStyle.hAlign = xlsio.HAlignType.left;
      dataLeftStyle.vAlign = xlsio.VAlignType.center;
      dataLeftStyle.borders.all.lineStyle = xlsio.LineStyle.thin;
      dataLeftStyle.wrapText = true;

      final xlsio.Style totalStyle = workbook.styles.add('totalStyle');
      totalStyle.bold = true;
      totalStyle.backColor = '#E0E0E0';
      totalStyle.borders.all.lineStyle = xlsio.LineStyle.thin;
      totalStyle.hAlign = xlsio.HAlignType.center;
      totalStyle.vAlign = xlsio.VAlignType.center;

      // ------------------ TITLE ------------------
      sheet.getRangeByIndex(1, 1, 1, 10).merge();
      sheet.getRangeByIndex(1, 1).setText("BOTTLE LOSS REPORT");
      sheet.getRangeByIndex(1, 1).cellStyle = titleStyle;

      int currentRow = 3;

      // ------------------ METADATA ------------------
      if (routeName.isNotEmpty) {
        sheet.getRangeByIndex(currentRow, 1).setText("Route: $routeName");
        sheet.getRangeByIndex(currentRow, 1).cellStyle = subTitleStyle;
        currentRow++;
      }
      if (staffName.isNotEmpty) {
        final label = staffType.isNotEmpty ? staffType : 'Staff';
        sheet.getRangeByIndex(currentRow, 1).setText("$label: $staffName");
        sheet.getRangeByIndex(currentRow, 1).cellStyle = subTitleStyle;
        currentRow++;
      }

      sheet
          .getRangeByIndex(currentRow, 1)
          .setText("Total Count: $countInfo | Total Payments: $totalAmountInfo AED");
      sheet.getRangeByIndex(currentRow, 1).cellStyle = subTitleStyle;
      currentRow += 2;

      // ------------------ TABLE HEADERS ------------------
      final headers = [
        'SL No.',
        'Customer Name',
        'Route',
        'Mobile Number',
        'Customer Code',
        'Product',
        'Quantity',
        'Price',
        'Amount',
        'Time'
      ];

      for (int i = 0; i < headers.length; i++) {
        final range = sheet.getRangeByIndex(currentRow, i + 1);
        range.setText(headers[i]);
        range.cellStyle = headerStyle;
      }
      sheet.setRowHeightInPixels(currentRow, 25);
      currentRow++;

      // ------------------ DATA ROWS ------------------
      double grandTotalAmount = 0.0;

      for (int i = 0; i < bottleLossList.length; i++) {
        final row = bottleLossList[i];

        List<Map<String, dynamic>> productList = [];
        if (row['products'] != null && row['products'] is List) {
          productList = List<Map<String, dynamic>>.from(row['products']);
        }
        if (productList.isEmpty) {
          productList.add({'productName': '-', 'qty': 0, 'price': 0.0});
        }

        final double totalAmt = (row['totalAmount'] as num?)?.toDouble() ?? 0.0;
        grandTotalAmount += totalAmt;

        final productNamesStr = productList
            .map((p) => (p['productName'] ?? '-').toString())
            .join('\n');
        final qtysStr = productList.map((p) {
          final q = p['qty'] ?? 0;
          return (q is double) ? q.toStringAsFixed(0) : q.toString();
        }).join('\n');
        final pricesStr = productList.map((p) {
          final pr = (p['price'] ?? 0).toDouble();
          return '${pr.toStringAsFixed(2)} AED';
        }).join('\n');

        final String timeText = _formatTime(row['time']);

        sheet.getRangeByIndex(currentRow, 1).setText('${i + 1}');
        sheet.getRangeByIndex(currentRow, 1).cellStyle = dataStyle;

        sheet
            .getRangeByIndex(currentRow, 2)
            .setText((row['customer name'] ?? '').toString());
        sheet.getRangeByIndex(currentRow, 2).cellStyle = dataLeftStyle;

        sheet
            .getRangeByIndex(currentRow, 3)
            .setText((row['route'] ?? '').toString());
        sheet.getRangeByIndex(currentRow, 3).cellStyle = dataStyle;

        sheet
            .getRangeByIndex(currentRow, 4)
            .setText((row['customer phone'] ?? '').toString());
        sheet.getRangeByIndex(currentRow, 4).cellStyle = dataStyle;

        sheet
            .getRangeByIndex(currentRow, 5)
            .setText((row['customer code'] ?? row['CUSTOMER_CODE'] ?? row['customer id'] ?? '').toString());
        sheet.getRangeByIndex(currentRow, 5).cellStyle = dataStyle;

        sheet.getRangeByIndex(currentRow, 6).setText(productNamesStr);
        sheet.getRangeByIndex(currentRow, 6).cellStyle = dataLeftStyle;

        sheet.getRangeByIndex(currentRow, 7).setText(qtysStr);
        sheet.getRangeByIndex(currentRow, 7).cellStyle = dataStyle;

        sheet.getRangeByIndex(currentRow, 8).setText(pricesStr);
        sheet.getRangeByIndex(currentRow, 8).cellStyle = dataStyle;

        sheet.getRangeByIndex(currentRow, 9).setNumber(totalAmt);
        sheet.getRangeByIndex(currentRow, 9).numberFormat = '#,##0.00';
        sheet.getRangeByIndex(currentRow, 9).cellStyle = dataStyle;

        sheet.getRangeByIndex(currentRow, 10).setText(timeText);
        sheet.getRangeByIndex(currentRow, 10).cellStyle = dataStyle;

        currentRow++;
      }

      // ------------------ TOTAL ROW ------------------
      sheet.getRangeByIndex(currentRow, 1, currentRow, 8).merge();
      sheet.getRangeByIndex(currentRow, 1).setText("TOTAL");
      sheet.getRangeByIndex(currentRow, 1).cellStyle = totalStyle;
      for (int col = 1; col <= 8; col++) {
        sheet.getRangeByIndex(currentRow, col).cellStyle = totalStyle;
      }

      sheet.getRangeByIndex(currentRow, 9).setNumber(grandTotalAmount);
      sheet.getRangeByIndex(currentRow, 9).numberFormat = '#,##0.00';
      sheet.getRangeByIndex(currentRow, 9).cellStyle = totalStyle;

      sheet.getRangeByIndex(currentRow, 10).setText("");
      sheet.getRangeByIndex(currentRow, 10).cellStyle = totalStyle;

      // Auto-fit columns
      for (int col = 1; col <= 10; col++) {
        sheet.autoFitColumn(col);
      }

      // ------------------ SAVE FILE ------------------
      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      final blob = html.Blob([bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final String nowStr = DateFormat('dd_MMM_yyyy').format(DateTime.now());
      html.AnchorElement()
        ..href = url
        ..setAttribute("download", "Bottle_Loss_$nowStr.xlsx")
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error generating Bottle Loss Excel: $e");
    }
  }

  static String _formatTime(dynamic timeVal) {
    if (timeVal == null) return '';
    if (timeVal is DateTime) {
      return outputTimeFormat.format(timeVal);
    }
    if (timeVal.runtimeType.toString() == 'Timestamp') {
      try {
        return outputTimeFormat.format((timeVal as dynamic).toDate());
      } catch (_) {}
    }
    if (timeVal is String) {
      if (timeVal.isEmpty) return '';
      final parsed = DateTime.tryParse(timeVal);
      if (parsed != null) {
        return outputTimeFormat.format(parsed);
      }
      return timeVal;
    }
    return timeVal.toString();
  }
}
