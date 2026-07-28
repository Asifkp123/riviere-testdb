import 'package:excel/excel.dart';
import 'package:universal_html/html.dart' as html;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class RegionSalesReportCashSheetExcelService {
  Future<void> generateRegionSalesReportCashSheetExcel({
    required String dateText,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
  }) async {
    var excel = Excel.createExcel();
    var sheetObject = excel['Sales_By_Cash_Sheet'];
    excel.setDefaultSheet('Sales_By_Cash_Sheet');

    // Define Styles
    CellStyle titleStyle = CellStyle(
      fontFamily: getFontFamily(FontFamily.Calibri),
      fontSize: 16,
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );
    CellStyle headerStyle = CellStyle(
      fontFamily: getFontFamily(FontFamily.Calibri),
      fontSize: 10,
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
      textWrapping: TextWrapping.WrapText,
    );
    CellStyle subHeaderStyle = CellStyle(
      fontFamily: getFontFamily(FontFamily.Calibri),
      fontSize: 9,
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
      textWrapping: TextWrapping.WrapText,
    );
    CellStyle dataStyle = CellStyle(
      fontFamily: getFontFamily(FontFamily.Calibri),
      fontSize: 10,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
      textWrapping: TextWrapping.WrapText,
    );
    CellStyle boldDataStyle = CellStyle(
      fontFamily: getFontFamily(FontFamily.Calibri),
      fontSize: 10,
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );
    CellStyle totalStyle = CellStyle(
      fontFamily: getFontFamily(FontFamily.Calibri),
      fontSize: 10,
      bold: true,
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    // Add Title
    sheetObject.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("G1"),
      customValue: "REGION SALES REPORT CASH SHEET REPORT",
    );
    sheetObject.cell(CellIndex.indexByString("A1")).cellStyle = titleStyle;

    sheetObject.merge(
      CellIndex.indexByString("A2"),
      CellIndex.indexByString("G2"),
      customValue: "Date: $dateText",
    );

    sheetObject.appendRow(['']);

    // Headers List
    List<String> topHeaders = [
      'SL NO',
      'Route Number',
      '5 GALLON',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      'Total 5 Gln Cash',
      'Bottle Deposit',
      'Loss Charge',
      'Cooler Sale',
      'Manual Pump',
      'Dispenser',
      'Coupon Book Sale',
      'Carton Sale / Tissue',
      'Total Cash Collection Without VAT',
      'VAT Collected from Customer',
      'Round off',
      'Card Sale Qty from Salesman',
      'Total Cash Collection',
      'Liquid Cash from Salesman',
      'Excess',
      'Shortage',
    ];

    List<String> subHeaders = [
      '',
      '',
      'CASH SALE Qty',
      'CARD SALE Qty',
      'CR. SALE Qty',
      'Free',
      'M-FOC',
      'Coupon FOC',
      'Coupon Leaf',
      'TOTAL BOTTLE',
    ];

    // Padding empty strings for remaining columns
    subHeaders.addAll(List.generate(16, (index) => ''));

    sheetObject.appendRow(topHeaders);
    var topHeaderRowIdx = sheetObject.maxRows - 1;
    sheetObject.appendRow(subHeaders);
    var subHeaderRowIdx = sheetObject.maxRows - 1;

    // Merge Cells for Headers
    sheetObject.merge(
      CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: topHeaderRowIdx),
      CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: subHeaderRowIdx),
    ); // SL NO
    sheetObject.merge(
      CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: topHeaderRowIdx),
      CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: subHeaderRowIdx),
    ); // Route No & Executive Staff

    // Merge 5 GALLON Group Header
    sheetObject.merge(
      CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: topHeaderRowIdx),
      CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: topHeaderRowIdx),
    );

    for (int col = 10; col < topHeaders.length; col++) {
      sheetObject.merge(
        CellIndex.indexByColumnRow(columnIndex: col, rowIndex: topHeaderRowIdx),
        CellIndex.indexByColumnRow(columnIndex: col, rowIndex: subHeaderRowIdx),
      );
    }

    // Apply header styles
    for (int col = 0; col < topHeaders.length; col++) {
      sheetObject
              .cell(
                CellIndex.indexByColumnRow(
                  columnIndex: col,
                  rowIndex: topHeaderRowIdx,
                ),
              )
              .cellStyle =
          headerStyle;
      sheetObject
              .cell(
                CellIndex.indexByColumnRow(
                  columnIndex: col,
                  rowIndex: subHeaderRowIdx,
                ),
              )
              .cellStyle =
          subHeaderStyle;
    }

    // Add Data Rows
    int globalSlNo = 1;
    for (var row in dataRows) {
      List<dynamic> rowData = [
        globalSlNo++,
        "${row['route'] ?? ''}",
        _format(row['CASH_SALE_QTY']),
        _format(row['CARD_SALE_QTY']),
        _format(row['CR_SALE_QTY']),
        _format(row['FREE']),
        _format(row['M_FOC']),
        _format(row['COUPON_FOC']),
        _format(row['COUPON_LEAF']),
        _format(row['TOTAL_BOTTLE']),
        _format(row['TOTAL_5GLN_CASH']),
        _format(row['BOTTLE_DEPOSIT']),
        _format(row['LOSS_CHARGE']),
        _format(row['COOLER_SALE']),
        _format(row['PUMP_AMNT']),
        _format(row['DISPENSER_AMNT']),
        _format(row['COUPON_BOOK_SALE']),
        _format(row['PET_TISSUE_AMNT']),
        _format(row['TOTAL_CASH_NO_VAT']),
        _format(row['VAT_COLLECTED']),
        _format(row['ROUND_OFF']),
        _format(row['CARD_SALES']),
        _format(row['TOTAL_CASH']),
        _format(row['LIQUID_CASH']),
        _format(row['EXCESS']),
        _format(row['SHORTAGE']),
      ];
      sheetObject.appendRow(rowData);
      var currentRowIdx = sheetObject.maxRows - 1;

      for (int i = 0; i < rowData.length; i++) {
        var cell = sheetObject.cell(
          CellIndex.indexByColumnRow(columnIndex: i, rowIndex: currentRowIdx),
        );
        if (i == 1) {
          cell.cellStyle = dataStyle.copyWith(
            textWrappingVal: TextWrapping.WrapText,
          );
        } else if (i == 23) {
          // Liquid cash
          cell.cellStyle = boldDataStyle;
        } else {
          cell.cellStyle = dataStyle;
        }
      }
    }

    // Add Executive Staff Rows at the end of the table with aggregated data
    final Map<String, Map<String, dynamic>> executiveAggregates = {};
    for (var row in dataRows) {
      final String name = row['name']?.toString().trim() ?? '';
      if (name.isEmpty) continue;
      if (!executiveAggregates.containsKey(name)) {
        executiveAggregates[name] = {
          'name': name,
          'CASH_SALE_QTY': 0.0,
          'CARD_SALE_QTY': 0.0,
          'CR_SALE_QTY': 0.0,
          'FREE': 0.0,
          'M_FOC': 0.0,
          'COUPON_FOC': 0.0,
          'COUPON_LEAF': 0.0,
          'TOTAL_BOTTLE': 0.0,
          'TOTAL_5GLN_CASH': 0.0,
          'BOTTLE_DEPOSIT': 0.0,
          'LOSS_CHARGE': 0.0,
          'COOLER_SALE': 0.0,
          'PUMP_AMNT': 0.0,
          'DISPENSER_AMNT': 0.0,
          'COUPON_BOOK_SALE': 0.0,
          'PET_TISSUE_AMNT': 0.0,
          'TOTAL_CASH_NO_VAT': 0.0,
          'VAT_COLLECTED': 0.0,
          'ROUND_OFF': 0.0,
          'CARD_SALES': 0.0,
          'TOTAL_CASH': 0.0,
          'LIQUID_CASH': 0.0,
          'EXCESS': 0.0,
          'SHORTAGE': 0.0,
        };
      }
      final agg = executiveAggregates[name]!;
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
        'EXCESS',
        'SHORTAGE',
      ];
      for (var key in keys) {
        agg[key] = (agg[key] as double) + ((row[key] ?? 0.0) as num).toDouble();
      }
    }

    final List<String> sortedExecutiveNames = executiveAggregates.keys.toList()
      ..sort();
    for (var name in sortedExecutiveNames) {
      final agg = executiveAggregates[name]!;
      List<dynamic> nameRowData = [
        globalSlNo++,
        name,
        _format(agg['CASH_SALE_QTY']),
        _format(agg['CARD_SALE_QTY']),
        _format(agg['CR_SALE_QTY']),
        _format(agg['FREE']),
        _format(agg['M_FOC']),
        _format(agg['COUPON_FOC']),
        _format(agg['COUPON_LEAF']),
        _format(agg['TOTAL_BOTTLE']),
        _format(agg['TOTAL_5GLN_CASH']),
        _format(agg['BOTTLE_DEPOSIT']),
        _format(agg['LOSS_CHARGE']),
        _format(agg['COOLER_SALE']),
        _format(agg['PUMP_AMNT']),
        _format(agg['DISPENSER_AMNT']),
        _format(agg['COUPON_BOOK_SALE']),
        _format(agg['PET_TISSUE_AMNT']),
        _format(agg['TOTAL_CASH_NO_VAT']),
        _format(agg['VAT_COLLECTED']),
        _format(agg['ROUND_OFF']),
        _format(agg['CARD_SALES']),
        _format(agg['TOTAL_CASH']),
        _format(agg['LIQUID_CASH']),
        _format(agg['EXCESS']),
        _format(agg['SHORTAGE']),
      ];

      sheetObject.appendRow(nameRowData);
      var currentRowIdx = sheetObject.maxRows - 1;

      for (int i = 0; i < nameRowData.length; i++) {
        var cell = sheetObject.cell(
          CellIndex.indexByColumnRow(columnIndex: i, rowIndex: currentRowIdx),
        );
        if (i == 1) {
          cell.cellStyle = dataStyle.copyWith(
            textWrappingVal: TextWrapping.WrapText,
          );
        } else if (i == 23) {
          cell.cellStyle = boldDataStyle;
        } else {
          cell.cellStyle = dataStyle;
        }
      }
    }

    // Add Total Row
    List<dynamic> totalRowData = [
      '',
      'TOTAL',
      _format(columnTotals['CASH_SALE_QTY']),
      _format(columnTotals['CARD_SALE_QTY']),
      _format(columnTotals['CR_SALE_QTY']),
      _format(columnTotals['FREE']),
      _format(columnTotals['M_FOC']),
      _format(columnTotals['COUPON_FOC']),
      _format(columnTotals['COUPON_LEAF']),
      _format(columnTotals['TOTAL_BOTTLE']),
      _format(columnTotals['TOTAL_5GLN_CASH']),
      _format(columnTotals['BOTTLE_DEPOSIT']),
      _format(columnTotals['LOSS_CHARGE']),
      _format(columnTotals['COOLER_SALE']),
      _format(columnTotals['PUMP_AMNT']),
      _format(columnTotals['DISPENSER_AMNT']),
      _format(columnTotals['COUPON_BOOK_SALE']),
      _format(columnTotals['PET_TISSUE_AMNT']),
      _format(columnTotals['TOTAL_CASH_NO_VAT']),
      _format(columnTotals['VAT_COLLECTED']),
      _format(columnTotals['ROUND_OFF']),
      _format(columnTotals['CARD_SALES']),
      _format(columnTotals['TOTAL_CASH']),
      _format(columnTotals['LIQUID_CASH']),
      _format(columnTotals['EXCESS']),
      _format(columnTotals['SHORTAGE']),
    ];

    sheetObject.appendRow(totalRowData);
    var totalRowIdx = sheetObject.maxRows - 1;

    for (int i = 0; i < totalRowData.length; i++) {
      sheetObject
              .cell(
                CellIndex.indexByColumnRow(
                  columnIndex: i,
                  rowIndex: totalRowIdx,
                ),
              )
              .cellStyle =
          totalStyle;
    }

    // Set Column Widths
    sheetObject.setColWidth(0, 8); // SL NO
    sheetObject.setColWidth(1, 40); // Route Number & Executive Staff
    for (int i = 2; i <= 9; i++)
      sheetObject.setColWidth(i, 12); // 5G sub columns
    for (int i = 10; i < topHeaders.length; i++)
      sheetObject.setColWidth(i, 18); // Other columns

    if (kIsWeb) {
      excel.save(fileName: "Region_Sales_Report_Cash_Sheet_$dateText.xlsx");
    } else {
      var fileBytes = excel.save();
      if (fileBytes != null) {
        final directory = await getApplicationDocumentsDirectory();
        final file = File(
          "${directory.path}/Region_Sales_Report_Cash_Sheet_$dateText.xlsx",
        );
        await file.writeAsBytes(fileBytes);
        print("Excel Saved at: ${file.path}");
      }
    }
  }

  dynamic _format(dynamic val) {
    if (val == null || val == 0) return '';
    if (val is int) return val;
    if (val is double) {
      if (val == val.toInt()) return val.toInt();
      return double.parse(val.toStringAsFixed(2));
    }
    return val;
  }
}
