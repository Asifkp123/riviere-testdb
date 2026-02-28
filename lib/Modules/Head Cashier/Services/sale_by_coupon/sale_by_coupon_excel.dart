import 'dart:io';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_html/html.dart' as html;
import '../../../Cashier(Web)/models/CouponReportModel.dart';

class SaleByCouponExcelService {
  Future<void> generateExcel({
    required Map<String, CouponReportModelNew> data,
    required String dateText,
    required String routeNumber,
  }) async {
    var excel = Excel.createExcel();

    String sheetName = excel.getDefaultSheet() ?? "Sheet1";
    Sheet sheetObject = excel[sheetName];

    CellStyle titleStyle = CellStyle(
      bold: true,
      fontSize: 18,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle subTitleStyle = CellStyle(
      bold: true,
      fontSize: 14,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle headerStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle boldStyle = CellStyle(
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle centerStyle = CellStyle(
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    sheetObject.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("E1"),
      customValue: "RIVIERE MINERAL WATER",
    );
    sheetObject.cell(CellIndex.indexByString("A1")).cellStyle = titleStyle;

    sheetObject.merge(
      CellIndex.indexByString("A2"),
      CellIndex.indexByString("E2"),
      customValue: "Coupon Sales Report (Leaf Wise)",
    );
    sheetObject.cell(CellIndex.indexByString("A2")).cellStyle = subTitleStyle;

    sheetObject.merge(
      CellIndex.indexByString("A3"),
      CellIndex.indexByString("E3"),
      customValue: "Date: $dateText - Route: $routeNumber",
    );
    sheetObject.cell(CellIndex.indexByString("A3")).cellStyle =
        CellStyle(bold: true, horizontalAlign: HorizontalAlign.Left);

    sheetObject.appendRow(['']); // Empty Row

    List<String> headers = [
      'Sl No',
      'Coupon Name',
      'Unit Price',
      'Qty',
      'Total'
    ];

    sheetObject.appendRow(headers);

    for (int i = 0; i < headers.length; i++) {
      var cell = sheetObject.cell(
        CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 4),
      );
      cell.cellStyle = headerStyle;
    }

    final List<CouponReportModelNew> reportList = data.values.toList();

    int totalQty = 0;
    double totalAmount = 0.0;

    for (int i = 0; i < reportList.length; i++) {
      var item = reportList[i];

      totalQty += item.couponCount;
      totalAmount += item.totalPrice;

      sheetObject.appendRow([
        (i + 1).toString(),
        item.couponName,
        item.unitPrice.toStringAsFixed(2),
        item.couponCount.toString(),
        item.totalPrice.toStringAsFixed(2),
      ]);

      int currentRow = 5 + i;

      for (int col = 0; col < 5; col++) {
        var cell = sheetObject.cell(
          CellIndex.indexByColumnRow(columnIndex: col, rowIndex: currentRow),
        );
        cell.cellStyle = centerStyle;
      }
    }

    sheetObject.appendRow([
      '',
      'Total',
      '',
      totalQty.toString(),
      totalAmount.toStringAsFixed(2),
    ]);

    int lastRowIndex = sheetObject.maxRows - 1;

    for (int i = 0; i < 5; i++) {
      var cell = sheetObject.cell(
        CellIndex.indexByColumnRow(columnIndex: i, rowIndex: lastRowIndex),
      );
      cell.cellStyle = boldStyle;
    }

    sheetObject.setColWidth(0, 8);
    sheetObject.setColWidth(1, 25);
    sheetObject.setColWidth(2, 15);
    sheetObject.setColWidth(3, 10);
    sheetObject.setColWidth(4, 15);

    var fileBytes = excel.save();

    if (fileBytes != null) {
      if (kIsWeb) {
        final blob = html.Blob(
          [fileBytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url = html.Url.createObjectUrlFromBlob(blob);

        html.AnchorElement(href: url)
          ..setAttribute("download", "Coupon_Sales_Report_$routeNumber.xlsx")
          ..click();

        html.Url.revokeObjectUrl(url);

        print("Excel Downloaded in Browser");
      } else {
        final directory = await getApplicationDocumentsDirectory();
        final file =
            File("${directory.path}/Coupon_Sales_Report_$routeNumber.xlsx");
        await file.writeAsBytes(fileBytes);
        print("Excel Saved at: ${file.path}");
      }
    }
  }
}
