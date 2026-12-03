import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

class ShortageExcessExcelService {
  static Future<void> exportShortageExcessExcel({
    required List<Map<String, dynamic>> shortageExcessList,
    String reportTitle = 'Shortage/Excess',
    String routeName = '',
    String staffName = '',
    String staffType = '',
    String countInfo = '0',
    String totalAmountInfo = '0',
  }) async {
    try {
      final xlsio.Workbook workbook = xlsio.Workbook();
      final xlsio.Worksheet sheet = workbook.worksheets[0];
      final String sanitizedSheetName =
          reportTitle.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
      sheet.name = sanitizedSheetName.length > 31
          ? sanitizedSheetName.substring(0, 31)
          : sanitizedSheetName;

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
      sheet.getRangeByIndex(1, 1, 1, 6).merge();
      sheet
          .getRangeByIndex(1, 1)
          .setText("${reportTitle.toUpperCase()} REPORT");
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
          .setText("Total Count: $countInfo | Total Amount: $totalAmountInfo AED");
      sheet.getRangeByIndex(currentRow, 1).cellStyle = subTitleStyle;
      currentRow += 2;

      // ------------------ TABLE HEADERS ------------------
      final headers = [
        'SL No.',
        'Route',
        'Product',
        'Quantity',
        'Amount',
        'Total Amount',
      ];

      for (int i = 0; i < headers.length; i++) {
        final range = sheet.getRangeByIndex(currentRow, i + 1);
        range.setText(headers[i]);
        range.cellStyle = headerStyle;
      }
      sheet.setRowHeightInPixels(currentRow, 25);
      currentRow++;

      // ------------------ DATA ROWS ------------------
      double grandTotalQty = 0.0;
      double grandTotalAmount = 0.0;

      for (int i = 0; i < shortageExcessList.length; i++) {
        final row = shortageExcessList[i];

        final double qty = ((row['quantity'] ?? 0) as num).toDouble();
        final double amount = ((row['price'] ?? 0) as num).toDouble();
        final double totalAmount = qty * amount;

        grandTotalQty += qty;
        grandTotalAmount += totalAmount;

        sheet.getRangeByIndex(currentRow, 1).setText('${i + 1}');
        sheet.getRangeByIndex(currentRow, 1).cellStyle = dataStyle;

        sheet
            .getRangeByIndex(currentRow, 2)
            .setText((row['route'] ?? '').toString());
        sheet.getRangeByIndex(currentRow, 2).cellStyle = dataStyle;

        sheet
            .getRangeByIndex(currentRow, 3)
            .setText((row['product_name'] ?? '').toString());
        sheet.getRangeByIndex(currentRow, 3).cellStyle = dataLeftStyle;

        sheet.getRangeByIndex(currentRow, 4).setNumber(qty);
        sheet.getRangeByIndex(currentRow, 4).numberFormat =
            qty % 1 == 0 ? '#,##0' : '#,##0.##';
        sheet.getRangeByIndex(currentRow, 4).cellStyle = dataStyle;

        sheet
            .getRangeByIndex(currentRow, 5)
            .setText('${amount.toStringAsFixed(2)} AED');
        sheet.getRangeByIndex(currentRow, 5).cellStyle = dataStyle;

        sheet
            .getRangeByIndex(currentRow, 6)
            .setText('${totalAmount.toStringAsFixed(2)} AED');
        sheet.getRangeByIndex(currentRow, 6).cellStyle = dataStyle;

        currentRow++;
      }

      // ------------------ TOTAL ROW ------------------
      sheet.getRangeByIndex(currentRow, 1, currentRow, 3).merge();
      sheet.getRangeByIndex(currentRow, 1).setText("TOTAL");
      for (int col = 1; col <= 3; col++) {
        sheet.getRangeByIndex(currentRow, col).cellStyle = totalStyle;
      }

      sheet.getRangeByIndex(currentRow, 4).setNumber(grandTotalQty);
      sheet.getRangeByIndex(currentRow, 4).numberFormat =
          grandTotalQty % 1 == 0 ? '#,##0' : '#,##0.##';
      sheet.getRangeByIndex(currentRow, 4).cellStyle = totalStyle;

      sheet.getRangeByIndex(currentRow, 5).setText("");
      sheet.getRangeByIndex(currentRow, 5).cellStyle = totalStyle;

      sheet
          .getRangeByIndex(currentRow, 6)
          .setText('${grandTotalAmount.toStringAsFixed(2)} AED');
      sheet.getRangeByIndex(currentRow, 6).cellStyle = totalStyle;

      // Auto-fit columns
      for (int col = 1; col <= 6; col++) {
        sheet.autoFitColumn(col);
      }

      // ------------------ SAVE FILE ------------------
      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      final blob = html.Blob([bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final String nowStr = DateFormat('dd_MMM_yyyy').format(DateTime.now());
      final String filePrefix =
          reportTitle.replaceAll('/', '_').replaceAll(' ', '_');
      html.AnchorElement()
        ..href = url
        ..setAttribute("download", "${filePrefix}_$nowStr.xlsx")
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error generating Shortage/Excess Excel: $e");
    }
  }
}
