import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

import '../../../Constants/my_functions.dart';

class SalesByCreditExcelService {
  static String resolveTaxCategory(dynamic value,
      [String fallback = 'INCLUDING']) {
    final str = (value ?? '').toString().trim();
    return (str.isNotEmpty ? str : fallback).toUpperCase();
  }

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  /// Calculates unit price for display, applying 5% VAT when item tax category is EXCLUDING.
  static double calculateDisplayPrice(
    Map<String, dynamic> product,
    String billTaxCategory,
  ) {
    final double basePrice = _toDouble(product['price']);
    final String itemTaxCategory =
        resolveTaxCategory(product['taxCategory'], billTaxCategory);
    return itemTaxCategory == 'EXCLUDING'
        ? basePrice + (basePrice * 0.05)
        : basePrice;
  }

  /// Calculates total row price using per-item tax category with fallback to bill tax category and row totalAmount.
  static double calculateRowTotalPrice(
    Map<String, dynamic> row,
    List<Map<String, dynamic>> productList,
  ) {
    final String billTaxCategory = resolveTaxCategory(row['taxCategory']);
    double totalPrice = 0.0;
    for (final prod in productList) {
      final double qty = _toDouble(prod['qty']);
      final double price = _toDouble(prod['price']);
      final String itemTaxCategory =
          resolveTaxCategory(prod['taxCategory'], billTaxCategory);
      final double itemSubtotal = qty * price;
      totalPrice += itemTaxCategory == 'EXCLUDING'
          ? itemSubtotal * 1.05
          : itemSubtotal;
    }

    if (totalPrice == 0.0 && row['totalAmount'] != null) {
      final double totalAmt = _toDouble(row['totalAmount']);
      if (totalAmt > 0) {
        totalPrice = totalAmt;
      }
    }
    return totalPrice;
  }

  static Future<void> exportSalesByCreditExcel({
    required List<Map<String, dynamic>> customersCreditList,
    String routeName = '',
    String staffName = '',
    String staffType = '',
    String countInfo = '0',
    String totalAmountInfo = '0',
  }) async {
    try {
      final xlsio.Workbook workbook = xlsio.Workbook();
      final xlsio.Worksheet sheet = workbook.worksheets[0];
      sheet.name = "Sales By Credit";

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
      sheet.getRangeByIndex(1, 1).setText("SALES BY CREDIT REPORT");
      sheet.getRangeByIndex(1, 1).cellStyle = titleStyle;

      int currentRow = 3;

      // ------------------ METADATA / SUMMARY ------------------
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
          .setText("Total Count: $countInfo | Total Amount: $totalAmountInfo");
      sheet.getRangeByIndex(currentRow, 1).cellStyle = subTitleStyle;
      currentRow += 2;

      // ------------------ TABLE HEADERS ------------------
      final headers = [
        'SL No.',
        'Customer Name',
        'Route',
        'Mobile number',
        'Customer Code',
        'Product',
        'Qty',
        'Price',
        'Total Price',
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
      double grandTotalPriceSum = 0.0;

      for (int i = 0; i < customersCreditList.length; i++) {
        final row = customersCreditList[i];
        final List<Map<String, dynamic>> productList =
            List<Map<String, dynamic>>.from(row['products'] ?? []);

        if (productList.isEmpty) {
          productList.add({
            'productName': 'No Products',
            'qty': 0,
            'price': 0,
          });
        }

        final String billTaxCategory = resolveTaxCategory(row['taxCategory']);
        final double totalPrice = calculateRowTotalPrice(row, productList);

        grandTotalPriceSum += totalPrice;

        final String timeText = _formatTime(row['time']);

        final productNamesStr = productList
            .map((p) => (p['productName'] ?? '-').toString())
            .join('\n');
        final qtysStr =
            productList.map((p) => (p['qty'] ?? 0).toString()).join('\n');
        final pricesStr = productList.map((p) {
          final double displayPrice =
              calculateDisplayPrice(p, billTaxCategory);
          return displayPrice.toStringAsFixed(2);
        }).join('\n');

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

        sheet.getRangeByIndex(currentRow, 9).setNumber(totalPrice);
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

      sheet.getRangeByIndex(currentRow, 9).setNumber(grandTotalPriceSum);
      sheet.getRangeByIndex(currentRow, 9).numberFormat = '#,##0.00';
      sheet.getRangeByIndex(currentRow, 9).cellStyle = totalStyle;

      sheet.getRangeByIndex(currentRow, 10).setText("");
      sheet.getRangeByIndex(currentRow, 10).cellStyle = totalStyle;

      // Auto-fit columns
      for (int col = 1; col <= 10; col++) {
        sheet.autoFitColumn(col);
      }

      // ------------------ SAVE & DOWNLOAD ------------------
      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      final blob = html.Blob([bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final String nowStr = DateFormat('dd_MMM_yyyy').format(DateTime.now());
      html.AnchorElement()
        ..href = url
        ..setAttribute("download", "Sales_By_Credit_$nowStr.xlsx")
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error generating Sales By Credit Excel: $e");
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
