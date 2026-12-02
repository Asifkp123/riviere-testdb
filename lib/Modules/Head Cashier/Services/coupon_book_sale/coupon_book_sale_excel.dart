import 'dart:io';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../Sales Executive/models/salesReportModelForSe.dart';
import 'package:universal_html/html.dart' as html;

class CouponBookSaleExcelServiceHC {
  Future<void> generateCouponBookSaleExcel({
    required List<SalesReportModelForSe> reports,
    required String dateText,
    required String routeNumber,
  }) async {
    final summaries = _buildCouponSummaries(reports);

    final int totalCustomer = summaries.fold<int>(
      0,
      (sum, summary) => sum + summary.customerCount,
    );
    final double totalQuantity = summaries.fold<double>(
      0.0,
      (sum, summary) => sum + summary.totalQuantity,
    );
    final double totalAmountWithVat = summaries.fold<double>(
      0.0,
      (sum, summary) => sum + summary.totalAmount,
    );

    final excel = Excel.createExcel();
    final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
    final Sheet sheet = excel[sheetName];

    final boldStyle = CellStyle(bold: true);
    final centerBoldStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );
    final rightBoldStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Right,
      verticalAlign: VerticalAlign.Center,
    );
    final centerStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );
    final rightStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Right,
      verticalAlign: VerticalAlign.Center,
    );

    // Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
      ..value = 'Coupon Book Sale'
      ..cellStyle = CellStyle(bold: true, fontSize: 14);

    // Date & Route
    final String subtitle =
        routeNumber.trim().isNotEmpty && routeNumber.trim() != '-'
            ? 'Date: $dateText   Route: $routeNumber'
            : 'Date: $dateText';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1)).value =
        subtitle;

    // Overview Summary Row (matches top summary on screen)
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 2))
      ..value =
          'Total Customer: $totalCustomer   Book Count: ${_formatNumber(totalQuantity)}   Total Amount: ${amountFormat(totalAmountWithVat)} AED'
      ..cellStyle = boldStyle;

    // Summary Table Header (Row index 4)
    final summaryHeaders = [
      'SL No.',
      'Coupon Name',
      'Customers',
      'Total Quantity',
      'Payments',
    ];
    for (int c = 0; c < summaryHeaders.length; c++) {
      final CellStyle style = c == 1
          ? boldStyle
          : (c >= 3 ? rightBoldStyle : centerBoldStyle);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 4))
        ..value = summaryHeaders[c]
        ..cellStyle = style;
    }

    int rowIndex = 5;

    for (int i = 0; i < summaries.length; i++) {
      final summary = summaries[i];

      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
        ..value = '${i + 1}'
        ..cellStyle = centerBoldStyle;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
        ..value = summary.couponName
        ..cellStyle = boldStyle;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
        ..value = summary.customerCount
        ..cellStyle = centerBoldStyle;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
        ..value = _formatNumber(summary.totalQuantity)
        ..cellStyle = rightBoldStyle;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex))
        ..value = '${amountFormat(summary.totalAmount)} AED'
        ..cellStyle = rightBoldStyle;

      rowIndex++;

      if (summary.details.isNotEmpty) {
        final detailHeaders = [
          'Customer Name',
          'Customer Code',
          'Mobile number',
          'Quantity',
          'Amount',
          'Time',
        ];

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
            .value = '';
        for (int c = 0; c < detailHeaders.length; c++) {
          final CellStyle style = c == 0
              ? boldStyle
              : (c >= 4 ? rightBoldStyle : centerBoldStyle);
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: c + 1, rowIndex: rowIndex))
            ..value = detailHeaders[c]
            ..cellStyle = style;
        }
        rowIndex++;

        for (final detail in summary.details) {
          final String customerCode = detail.customerCode.isNotEmpty
              ? detail.customerCode
              : (detail.phone.isNotEmpty ? detail.phone : '-');
          final String mobile = detail.phone.isEmpty ? '-' : detail.phone;

          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: 0, rowIndex: rowIndex))
              .value = '';
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: 1, rowIndex: rowIndex))
              .value = detail.customerName;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 2, rowIndex: rowIndex))
            ..value = customerCode
            ..cellStyle = centerStyle;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 3, rowIndex: rowIndex))
            ..value = mobile
            ..cellStyle = centerStyle;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 4, rowIndex: rowIndex))
            ..value = _formatNumber(detail.quantity)
            ..cellStyle = centerStyle;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 5, rowIndex: rowIndex))
            ..value = '${amountFormat(detail.amount)} AED'
            ..cellStyle = rightStyle;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 6, rowIndex: rowIndex))
            ..value = outputTimeFormat.format(detail.saleDate)
            ..cellStyle = rightStyle;

          rowIndex++;
        }
      }

      rowIndex++;
    }

    // Grand Total Row
    if (summaries.isNotEmpty) {
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
        ..value = ''
        ..cellStyle = boldStyle;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
        ..value = 'Total'
        ..cellStyle = boldStyle;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
        ..value = totalCustomer
        ..cellStyle = centerBoldStyle;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
        ..value = _formatNumber(totalQuantity)
        ..cellStyle = rightBoldStyle;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex))
        ..value = '${amountFormat(totalAmountWithVat)} AED'
        ..cellStyle = rightBoldStyle;
    }

    sheet.setColWidth(0, 10);
    sheet.setColWidth(1, 30);
    sheet.setColWidth(2, 18);
    sheet.setColWidth(3, 18);
    sheet.setColWidth(4, 18);
    sheet.setColWidth(5, 18);
    sheet.setColWidth(6, 14);

    final fileBytes = excel.save();
    if (fileBytes == null) return;

    final String fileName =
        'Coupon_Book_Sale_HC_${dateText.replaceAll('/', '-')}.xlsx';

    if (kIsWeb) {
      final blob = html.Blob(
        [Uint8List.fromList(fileBytes)],
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      );

      final url = html.Url.createObjectUrlFromBlob(blob);

      final anchor = html.AnchorElement()
        ..href = url
        ..style.display = 'none'
        ..download = fileName;

      html.document.body?.children.add(anchor);
      anchor.click();
      html.document.body?.children.remove(anchor);
      html.Url.revokeObjectUrl(url);
    } else {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      await file.writeAsBytes(fileBytes);
    }
  }

  List<_CouponSummary> _buildCouponSummaries(
      List<SalesReportModelForSe> reports) {
    final Map<String, _CouponSummary> summaryMap = {};

    for (final report in reports) {
      if (report.couponData.isEmpty) continue;
      final couponMap = Map<String, dynamic>.from(report.couponData);

      final String taxCategory = report.taxCategory.toUpperCase();
      final bool isExcluding = taxCategory == 'EXCLUDING';
      const double vatRate = 0.05;

      for (final entry in couponMap.entries) {
        if (entry.value is! Map) continue;
        final couponData = Map<String, dynamic>.from(entry.value);
        final name = (couponData['NAME'] ?? '').toString();
        if (name.isEmpty) continue;

        final quantity = _toDouble(couponData['QUANTITY']);
        final price = _toDouble(couponData['PRICE']);
        final double lineAmount = quantity * price;

        double lineVat = 0;
        if (isExcluding && lineAmount > 0) {
          lineVat = lineAmount * vatRate;
        }
        final double lineTotal = lineAmount + lineVat;

        final summary = summaryMap.putIfAbsent(
            name, () => _CouponSummary(couponName: name));
        summary.customerCount += 1;
        summary.totalQuantity += quantity;
        summary.totalAmount += lineTotal;
        summary.details.add(
          _CouponSaleDetail(
            customerName: report.customerName,
            customerCode: report.customerCode.isNotEmpty
                ? report.customerCode
                : (report.phone.isNotEmpty ? report.phone : report.customerId),
            saleDate: report.saleDate,
            quantity: quantity,
            amount: lineTotal,
            phone: report.phone,
          ),
        );
      }
    }

    final list = summaryMap.values.toList()
      ..sort((a, b) => a.couponName.compareTo(b.couponName));
    return list;
  }

  double _toDouble(dynamic value) {
    if (value is int) return value.toDouble();
    if (value is double) return value;
    if (value is String) return double.tryParse(value) ?? 0;
    if (value is num) return value.toDouble();
    return 0;
  }

  String _formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(2);
  }
}

class _CouponSummary {
  _CouponSummary({required this.couponName});

  final String couponName;
  int customerCount = 0;
  double totalQuantity = 0;
  double totalAmount = 0;
  final List<_CouponSaleDetail> details = [];
}

class _CouponSaleDetail {
  _CouponSaleDetail({
    required this.customerName,
    this.customerCode = '',
    required this.saleDate,
    required this.quantity,
    required this.amount,
    required this.phone,
  });

  final String customerName;
  final String customerCode;
  final DateTime saleDate;
  final double quantity;
  final double amount;
  final String phone;
}
