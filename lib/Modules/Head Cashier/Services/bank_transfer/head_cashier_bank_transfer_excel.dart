import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;
import 'package:riviere/Modules/Head Cashier/model/BankTransferModel.dart';

class HeadCashierBankTransferExcelService {
  static Future<void> exportBankTransfers({
    required List<BankTransferModel> records,
    required String status,
    String? region,
    String? route,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final xlsio.Workbook workbook = xlsio.Workbook();
    final xlsio.Worksheet sheet = workbook.worksheets[0];
    sheet.name = "Bank Transfers";

    // ------------------ STYLES ------------------
    final xlsio.Style titleStyle = workbook.styles.add('titleStyle');
    titleStyle.bold = true;
    titleStyle.fontSize = 15;
    titleStyle.hAlign = xlsio.HAlignType.center;
    titleStyle.vAlign = xlsio.VAlignType.center;

    final xlsio.Style subTitleStyle = workbook.styles.add('subTitleStyle');
    subTitleStyle.fontSize = 10;
    subTitleStyle.italic = true;
    subTitleStyle.hAlign = xlsio.HAlignType.left;
    subTitleStyle.vAlign = xlsio.VAlignType.center;

    final xlsio.Style headerStyle = workbook.styles.add('headerStyle');
    headerStyle.bold = true;
    headerStyle.backColor = '#2C4BA6';
    headerStyle.fontColor = '#FFFFFF';
    headerStyle.hAlign = xlsio.HAlignType.center;
    headerStyle.vAlign = xlsio.VAlignType.center;
    headerStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

    final xlsio.Style dataCenterStyle = workbook.styles.add('dataCenterStyle');
    dataCenterStyle.hAlign = xlsio.HAlignType.center;
    dataCenterStyle.vAlign = xlsio.VAlignType.center;
    dataCenterStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

    final xlsio.Style dataLeftStyle = workbook.styles.add('dataLeftStyle');
    dataLeftStyle.hAlign = xlsio.HAlignType.left;
    dataLeftStyle.vAlign = xlsio.VAlignType.center;
    dataLeftStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

    final xlsio.Style dataAmountStyle = workbook.styles.add('dataAmountStyle');
    dataAmountStyle.hAlign = xlsio.HAlignType.right;
    dataAmountStyle.vAlign = xlsio.VAlignType.center;
    dataAmountStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

    final xlsio.Style totalStyle = workbook.styles.add('totalStyle');
    totalStyle.bold = true;
    totalStyle.backColor = '#E8ECF8';
    totalStyle.borders.all.lineStyle = xlsio.LineStyle.thin;
    totalStyle.hAlign = xlsio.HAlignType.left;
    totalStyle.vAlign = xlsio.VAlignType.center;

    final xlsio.Style totalAmountStyle = workbook.styles.add('totalAmountStyle');
    totalAmountStyle.bold = true;
    totalAmountStyle.backColor = '#E8ECF8';
    totalAmountStyle.hAlign = xlsio.HAlignType.right;
    totalAmountStyle.vAlign = xlsio.VAlignType.center;
    totalAmountStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

    // ------------------ TITLE & METADATA ------------------
    sheet.getRangeByIndex(1, 1, 1, 9).merge();
    sheet.getRangeByIndex(1, 1).setText("RIVIERE MINERAL WATER - BANK TRANSFERS REPORT");
    sheet.getRangeByIndex(1, 1).cellStyle = titleStyle;

    final String dateRangeText = (startDate != null && endDate != null)
        ? "${DateFormat('dd-MM-yyyy').format(startDate)} to ${DateFormat('dd-MM-yyyy').format(endDate)}"
        : (startDate != null
            ? "From ${DateFormat('dd-MM-yyyy').format(startDate)}"
            : "All Dates");
    final String meta =
        "Status: $status | Region: ${region ?? 'All'} | Route: ${route ?? 'All'} | Date Range: $dateRangeText | Generated: ${DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now())}";
    sheet.getRangeByIndex(2, 1, 2, 9).merge();
    sheet.getRangeByIndex(2, 1).setText(meta);
    sheet.getRangeByIndex(2, 1).cellStyle = subTitleStyle;

    // ------------------ TABLE HEADERS ------------------
    final headers = [
      'SL No.',
      'Customer Name',
      'Code',
      'Phone Number',
      'Ref Code',
      'Route',
      'Date',
      'Amount (AED)',
      'Status',
    ];

    int headerRow = 4;
    for (int col = 0; col < headers.length; col++) {
      final cell = sheet.getRangeByIndex(headerRow, col + 1);
      cell.setText(headers[col]);
      cell.cellStyle = headerStyle;
    }

    // ------------------ DATA ROWS ------------------
    int currentRow = 5;
    double totalAmount = 0.0;

    for (int i = 0; i < records.length; i++) {
      final item = records[i];
      totalAmount += item.amount;

      // Col 1: SL No.
      sheet.getRangeByIndex(currentRow, 1).setNumber(i + 1);
      sheet.getRangeByIndex(currentRow, 1).cellStyle = dataCenterStyle;

      // Col 2: Customer Name
      sheet.getRangeByIndex(currentRow, 2).setText(item.customerName);
      sheet.getRangeByIndex(currentRow, 2).cellStyle = dataLeftStyle;

      // Col 3: Code
      final code = item.customerCode.isNotEmpty ? item.customerCode : item.customerId;
      sheet.getRangeByIndex(currentRow, 3).setText(code);
      sheet.getRangeByIndex(currentRow, 3).cellStyle = dataCenterStyle;

      // Col 4: Phone
      sheet.getRangeByIndex(currentRow, 4).setText(item.customerPhone);
      sheet.getRangeByIndex(currentRow, 4).cellStyle = dataCenterStyle;

      // Col 5: Ref Code
      final ref = item.referenceNo.isNotEmpty ? item.referenceNo : '-';
      sheet.getRangeByIndex(currentRow, 5).setText(ref);
      sheet.getRangeByIndex(currentRow, 5).cellStyle = dataCenterStyle;

      // Col 6: Route
      sheet.getRangeByIndex(currentRow, 6).setText(item.route);
      sheet.getRangeByIndex(currentRow, 6).cellStyle = dataCenterStyle;

      // Col 7: Date
      sheet.getRangeByIndex(currentRow, 7).setText(DateFormat('dd-MM-yyyy').format(item.date));
      sheet.getRangeByIndex(currentRow, 7).cellStyle = dataCenterStyle;

      // Col 8: Amount
      sheet.getRangeByIndex(currentRow, 8).setNumber(item.amount);
      sheet.getRangeByIndex(currentRow, 8).numberFormat = '#,##0.00';
      sheet.getRangeByIndex(currentRow, 8).cellStyle = dataAmountStyle;

      // Col 9: Status
      sheet.getRangeByIndex(currentRow, 9).setText(item.status);
      sheet.getRangeByIndex(currentRow, 9).cellStyle = dataCenterStyle;

      currentRow++;
    }

    // ------------------ TOTAL ROW ------------------
    // sheet.getRangeByIndex(currentRow, 1, currentRow, 7).merge();
    // sheet.getRangeByIndex(currentRow, 1).setText("TOTAL (${records.length} records)");
    // sheet.getRangeByIndex(currentRow, 1).cellStyle = totalStyle;
    // for (int col = 1; col <= 7; col++) {
    //   sheet.getRangeByIndex(currentRow, col).cellStyle = totalStyle;
    // }

    // sheet.getRangeByIndex(currentRow, 8).setNumber(totalAmount);
    // sheet.getRangeByIndex(currentRow, 8).numberFormat = '#,##0.00';
    // sheet.getRangeByIndex(currentRow, 8).cellStyle = totalAmountStyle;

    // sheet.getRangeByIndex(currentRow, 9).setText("");
    // sheet.getRangeByIndex(currentRow, 9).cellStyle = totalStyle;

    // ------------------ COLUMN WIDTHS ------------------
    sheet.setColumnWidthInPixels(1, 60);
    sheet.setColumnWidthInPixels(2, 220);
    sheet.setColumnWidthInPixels(3, 110);
    sheet.setColumnWidthInPixels(4, 130);
    sheet.setColumnWidthInPixels(5, 130);
    sheet.setColumnWidthInPixels(6, 90);
    sheet.setColumnWidthInPixels(7, 110);
    sheet.setColumnWidthInPixels(8, 120);
    sheet.setColumnWidthInPixels(9, 100);

    // ------------------ SAVE & DOWNLOAD ------------------
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();

    final String dateSuffix = DateFormat('dd_MMM_yyyy').format(DateTime.now());
    final String cleanStatus = status.replaceAll(' ', '_');
    final String fileName = "Bank_Transfers_${cleanStatus}_$dateSuffix.xlsx";

    if (kIsWeb) {
      final blob = html.Blob(
        [bytes],
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      );
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.AnchorElement()
        ..href = url
        ..setAttribute("download", fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final directory = await getApplicationDocumentsDirectory();
      final file = File("${directory.path}/$fileName");
      await file.writeAsBytes(bytes);
    }
  }
}
