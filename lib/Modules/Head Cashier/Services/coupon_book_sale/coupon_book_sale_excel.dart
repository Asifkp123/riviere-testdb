import 'dart:typed_data';
import 'package:excel/excel.dart';
import 'package:riviere/Modules/Sales%20Executive/models/salesReportModelForSe.dart';
import 'package:universal_html/html.dart' as html;

class CouponBookSaleExcelServiceHC {
  Future<void> generateCouponBookSaleExcel({
    required List<SalesReportModelForSe> reports,
    required String dateText,
    required String routeNumber,
  }) async {
    // 1. Extract Unique Coupons and Process Data
    final Set<String> uniqueCoupons = {};
    final Map<String, Map<String, int>> staffData = {};

    for (var report in reports) {
      final staffName =
          report.addedByName.isNotEmpty ? report.addedByName : "-";

      staffData.putIfAbsent(staffName, () => {});

      if (report.couponData.isNotEmpty) {
        final couponMap = Map<String, dynamic>.from(report.couponData);

        for (var entry in couponMap.entries) {
          final data = Map<String, dynamic>.from(entry.value);
          final name = (data['NAME'] ?? '').toString();
          final quantity = _toInt(data['QUANTITY']);

          if (name.isNotEmpty) {
            uniqueCoupons.add(name);
            staffData[staffName]![name] =
                (staffData[staffName]![name] ?? 0) + quantity;
          }
        }
      }
    }

    final sortedCoupons = uniqueCoupons.toList()..sort();

    // 2. Calculate Column Totals
    final Map<String, int> columnTotals = {};
    for (var coupon in sortedCoupons) {
      columnTotals[coupon] = 0;
    }

    int grandTotal = 0;

    staffData.forEach((staff, coupons) {
      coupons.forEach((coupon, count) {
        columnTotals[coupon] = (columnTotals[coupon] ?? 0) + count;
        grandTotal += count;
      });
    });

    // 3. Create Excel
    final excel = Excel.createExcel();
    final sheet = excel['Coupon Sale'];

    final centerStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    int rowIndex = 0;

    // Header Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
      ..value = "RIVIERE MINERAL WATER"
      ..cellStyle = centerStyle;
    rowIndex++;

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
      ..value = "Date: $dateText - Route: $routeNumber"
      ..cellStyle = centerStyle;
    rowIndex += 2;

    // Table Header Row
    int colIndex = 0;

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex++, rowIndex: rowIndex))
      ..value = "Sl No"
      ..cellStyle = centerStyle;

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex++, rowIndex: rowIndex))
      ..value = "Staff Name"
      ..cellStyle = centerStyle;

    for (var coupon in sortedCoupons) {
      sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex++, rowIndex: rowIndex))
        ..value = _getInitials(coupon)
        ..cellStyle = centerStyle;
    }

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: rowIndex))
      ..value = "Total"
      ..cellStyle = centerStyle;

    rowIndex++;

    // 4. Data Rows
    int slNo = 1;

    for (var entry in staffData.entries) {
      colIndex = 0;
      final staffName = entry.key;
      final coupons = entry.value;
      int staffTotal = 0;

      sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex++, rowIndex: rowIndex))
        ..value = slNo++
        ..cellStyle = centerStyle;

      sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex++, rowIndex: rowIndex))
        ..value = staffName
        ..cellStyle = centerStyle;

      for (var coupon in sortedCoupons) {
        final count = coupons[coupon] ?? 0;
        staffTotal += count;

        sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: colIndex++, rowIndex: rowIndex))
          ..value = count == 0 ? "" : count
          ..cellStyle = centerStyle;
      }

      sheet.cell(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: rowIndex))
        ..value = staffTotal
        ..cellStyle = centerStyle;

      rowIndex++;
    }

    // 5. Footer Row (Totals)
    colIndex = 0;

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex++, rowIndex: rowIndex))
      ..value = ""
      ..cellStyle = centerStyle;

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex++, rowIndex: rowIndex))
      ..value = "Total Coupon"
      ..cellStyle = centerStyle;

    for (var coupon in sortedCoupons) {
      sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex++, rowIndex: rowIndex))
        ..value = columnTotals[coupon]
        ..cellStyle = centerStyle;
    }

    sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: rowIndex))
      ..value = grandTotal
      ..cellStyle = centerStyle;

    // 6. Save / Download (Web)
    final fileBytes = excel.save();

    final blob = html.Blob(
      [Uint8List.fromList(fileBytes!)],
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    );

    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement()
      ..href = url
      ..style.display = 'none'
      ..download = 'Coupon_Sale_HC_${dateText.replaceAll('/', '-')}.xlsx';

    html.document.body?.children.add(anchor);
    anchor.click();
    html.document.body?.children.remove(anchor);
    html.Url.revokeObjectUrl(url);
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  String _getInitials(String name) {
    if (name.trim().isEmpty) return "";
    return name.trim()[0].toUpperCase();
  }
}
