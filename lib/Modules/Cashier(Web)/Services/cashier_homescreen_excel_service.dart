import 'package:excel/excel.dart';
import 'package:universal_html/html.dart' as html;

class CashierHomeScreenExcelService {
  Future<void> generateCashierHomeExcel({
    required String dateText,
    required List<String> priceHeaders,
    required List<String> couponHeaders,
    required List<String> couponBookHeaders,
    required List<String> focHeaders,
    required List<String> productHeaders,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
    String? staffName,
    String? fromWhere,
  }) async {
    try {
      var excel = Excel.createExcel();

      // ✅ Use default sheet (DO NOT RENAME)
      final String sheetName = excel.getDefaultSheet()!;
      Sheet sheet = excel[sheetName];

      // ------------------ STYLES ------------------
      CellStyle headerStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
      );

      CellStyle subHeaderStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
      );

      int headerRowOffset =
          (fromWhere == "SALES_EXECUTIVE" && staffName != null) ? 1 : 0;

      if (headerRowOffset > 0) {
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: 0));
        var staffCell =
            sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0));
        staffCell.value = 'Sales Executive : $staffName';
        staffCell.cellStyle = headerStyle;
      }

      int colIndex = 0;

      // ================= HEADER ROW 0, 1 & 2 =================

      // SL NO (spans 3 rows: 0 to 2)
      sheet.merge(
          CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 0 + headerRowOffset),
          CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
      var slCell = sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex, rowIndex: 0 + headerRowOffset));
      slCell.value = 'SL NO';
      slCell.cellStyle = headerStyle;
      colIndex++;

      // SALESMAN (spans 3 rows: 0 to 2)
      sheet.merge(
          CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 0 + headerRowOffset),
          CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
      var salesmanCell = sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex, rowIndex: 0 + headerRowOffset));
      salesmanCell.value = 'SALESMAN';
      salesmanCell.cellStyle = headerStyle;
      colIndex++;

      // ----------- 5 GALLON SALES -----------
      if (priceHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + (priceHeaders.length * 2) - 1;
        sheet.merge(
            CellIndex.indexByColumnRow(
                columnIndex: start, rowIndex: 0 + headerRowOffset),
            CellIndex.indexByColumnRow(
                columnIndex: end, rowIndex: 0 + headerRowOffset));
        var fiveGalCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: start, rowIndex: 0 + headerRowOffset));
        fiveGalCell.value = '5 GALLON SALES';
        fiveGalCell.cellStyle = headerStyle;

        for (var h in priceHeaders) {
          sheet.merge(
              CellIndex.indexByColumnRow(
                  columnIndex: colIndex, rowIndex: 1 + headerRowOffset),
              CellIndex.indexByColumnRow(
                  columnIndex: colIndex + 1, rowIndex: 1 + headerRowOffset));
          var cell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 1 + headerRowOffset));
          cell.value = h;
          cell.cellStyle = subHeaderStyle;

          var qtyCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
          qtyCell.value = 'QTY';
          qtyCell.cellStyle = subHeaderStyle;

          var amtCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex + 1, rowIndex: 2 + headerRowOffset));
          amtCell.value = 'AMT';
          amtCell.cellStyle = subHeaderStyle;

          colIndex += 2;
        }
      }

      // ----------- SALES BY COUPON LEAVES -----------
      if (couponHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + (couponHeaders.length * 2) - 1;
        sheet.merge(
            CellIndex.indexByColumnRow(
                columnIndex: start, rowIndex: 0 + headerRowOffset),
            CellIndex.indexByColumnRow(
                columnIndex: end, rowIndex: 0 + headerRowOffset));
        var couponCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: start, rowIndex: 0 + headerRowOffset));
        couponCell.value = 'SALES BY COUPON LEAVES';
        couponCell.cellStyle = headerStyle;

        for (var h in couponHeaders) {
          sheet.merge(
              CellIndex.indexByColumnRow(
                  columnIndex: colIndex, rowIndex: 1 + headerRowOffset),
              CellIndex.indexByColumnRow(
                  columnIndex: colIndex + 1, rowIndex: 1 + headerRowOffset));
          var cell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 1 + headerRowOffset));
          cell.value = h;
          cell.cellStyle = subHeaderStyle;

          var qtyCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
          qtyCell.value = 'QTY';
          qtyCell.cellStyle = subHeaderStyle;

          var amtCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex + 1, rowIndex: 2 + headerRowOffset));
          amtCell.value = 'AMT';
          amtCell.cellStyle = subHeaderStyle;

          colIndex += 2;
        }
      }

      // ----------- SALES BY FOC -----------
      if (focHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + focHeaders.length - 1;
        sheet.merge(
            CellIndex.indexByColumnRow(
                columnIndex: start, rowIndex: 0 + headerRowOffset),
            CellIndex.indexByColumnRow(
                columnIndex: end, rowIndex: 0 + headerRowOffset));
        var focCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: start, rowIndex: 0 + headerRowOffset));
        focCell.value = 'SALES BY FOC';
        focCell.cellStyle = headerStyle;

        for (var h in focHeaders) {
          var cell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 1 + headerRowOffset));
          cell.value = h;
          cell.cellStyle = subHeaderStyle;

          var qtyCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
          qtyCell.value = 'QTY';
          qtyCell.cellStyle = subHeaderStyle;

          colIndex++;
        }
      }

      // ----------- SALES BY COUPON BOOK -----------
      if (couponBookHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + (couponBookHeaders.length * 2) - 1;
        sheet.merge(
            CellIndex.indexByColumnRow(
                columnIndex: start, rowIndex: 0 + headerRowOffset),
            CellIndex.indexByColumnRow(
                columnIndex: end, rowIndex: 0 + headerRowOffset));
        var cbCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: start, rowIndex: 0 + headerRowOffset));
        cbCell.value = 'COUPON BOOK SALE';
        cbCell.cellStyle = headerStyle;

        for (var h in couponBookHeaders) {
          sheet.merge(
              CellIndex.indexByColumnRow(
                  columnIndex: colIndex, rowIndex: 1 + headerRowOffset),
              CellIndex.indexByColumnRow(
                  columnIndex: colIndex + 1, rowIndex: 1 + headerRowOffset));
          var cell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 1 + headerRowOffset));
          cell.value = h;
          cell.cellStyle = subHeaderStyle;

          var qtyCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
          qtyCell.value = 'QTY';
          qtyCell.cellStyle = subHeaderStyle;

          var amtCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex + 1, rowIndex: 2 + headerRowOffset));
          amtCell.value = 'AMT';
          amtCell.cellStyle = subHeaderStyle;

          colIndex += 2;
        }
      }

      // ----------- BOTTLE DEPOSIT -----------
      {
        int start = colIndex;
        int end = colIndex + 1; // QTY + AMNT
        sheet.merge(
            CellIndex.indexByColumnRow(
                columnIndex: start, rowIndex: 0 + headerRowOffset),
            CellIndex.indexByColumnRow(
                columnIndex: end, rowIndex: 1 + headerRowOffset));
        var depCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: start, rowIndex: 0 + headerRowOffset));
        depCell.value = 'BOTTLE DEPOSIT';
        depCell.cellStyle = headerStyle;

        var qtyCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
        qtyCell.value = 'QTY';
        qtyCell.cellStyle = subHeaderStyle;
        colIndex++;

        var amntCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
        amntCell.value = 'AMT';
        amntCell.cellStyle = subHeaderStyle;
        colIndex++;
      }

      // ----------- LOSS CHARGES -----------
      {
        int start = colIndex;
        int end = colIndex + 1; // QTY + AMNT
        sheet.merge(
            CellIndex.indexByColumnRow(
                columnIndex: start, rowIndex: 0 + headerRowOffset),
            CellIndex.indexByColumnRow(
                columnIndex: end, rowIndex: 1 + headerRowOffset));
        var lossCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: start, rowIndex: 0 + headerRowOffset));
        lossCell.value = 'LOSS CHARGES';
        lossCell.cellStyle = headerStyle;

        var qtyCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
        qtyCell.value = 'QTY';
        qtyCell.cellStyle = subHeaderStyle;
        colIndex++;

        var amntCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
        amntCell.value = 'AMT';
        amntCell.cellStyle = subHeaderStyle;
        colIndex++;
      }

      // ----------- PRODUCTS -----------
      Set<int> spacerCols = {};
      if (productHeaders.isNotEmpty) {
        for (var p in productHeaders) {
          int start = colIndex;
          sheet.merge(
              CellIndex.indexByColumnRow(
                  columnIndex: start, rowIndex: 0 + headerRowOffset),
              CellIndex.indexByColumnRow(
                  columnIndex: start + 1, rowIndex: 1 + headerRowOffset));
          var cell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: start, rowIndex: 0 + headerRowOffset));
          cell.value = p;
          cell.cellStyle = headerStyle;

          var qtyCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
          qtyCell.value = 'QTY';
          qtyCell.cellStyle = subHeaderStyle;
          colIndex++;

          var amtCell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
          amtCell.value = 'AMT';
          amtCell.cellStyle = subHeaderStyle;
          colIndex++;

          // Add spacer column after each product column pair
          spacerCols.add(colIndex);
          colIndex++;
        }
      }

      // TOTAL SALES
      sheet.merge(
          CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 0 + headerRowOffset),
          CellIndex.indexByColumnRow(
              columnIndex: colIndex, rowIndex: 2 + headerRowOffset));
      var totalCell = sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: colIndex, rowIndex: 0 + headerRowOffset));
      totalCell.value = 'TOTAL SALES';
      totalCell.cellStyle = headerStyle;
      colIndex++;

      // ================= DATA ROWS =================
      int rowIndex = 3 + headerRowOffset;

      for (int i = 0; i < dataRows.length; i++) {
        var row = dataRows[i];
        int currentCol = 0;

        // SL NO
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = i + 1;

        // SALESMAN
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = row['staffName'] ?? '';

        // 5 GALLON
        for (var h in priceHeaders) {
          var qty = row['${h}_QTY'] ?? 0;
          var amt = row['${h}_AMT'] ?? 0;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = qty == 0 ? '' : qty;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = amt == 0 ? '' : amt;
        }

        // COUPON LEAVES
        for (var h in couponHeaders) {
          var qty = row['${h}_QTY'] ?? 0;
          var amt = row['${h}_AMT'] ?? 0;
          var formattedQty = qty is num ? double.parse(qty.toStringAsFixed(4)) : qty;
          var formattedAmt = amt is num ? double.parse(amt.toStringAsFixed(4)) : amt;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = formattedQty == 0 ? '' : formattedQty;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = formattedAmt == 0 ? '' : formattedAmt;
        }

        // FOC
        for (var h in focHeaders) {
          var val = row[h] ?? 0;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = val == 0 ? '' : val;
        }

        // COUPON BOOKS
        for (var h in couponBookHeaders) {
          var qty = row['${h}_QTY'] ?? 0;
          var amt = row['${h}_AMT'] ?? 0;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = qty == 0 ? '' : qty;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = amt == 0 ? '' : amt;
        }

        // DEPOSIT
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['DEPOSIT_QTY'] ?? 0) == 0 ? '' : row['DEPOSIT_QTY'];
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['DEPOSIT_AMNT'] ?? 0) == 0 ? '' : row['DEPOSIT_AMNT'];

        // LOSS CHARGES
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['LOSS_QTY'] ?? 0) == 0 ? '' : row['LOSS_QTY'];
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['LOSS_AMNT'] ?? 0) == 0 ? '' : row['LOSS_AMNT'];

        // PRODUCTS
        for (var p in productHeaders) {
          var qty = row['${p}_QTY'] ?? 0;
          var amt = row['${p}_AMT'] ?? 0;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = qty == 0 ? '' : qty;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = amt == 0 ? '' : amt;
          // Skip spacer column
          currentCol++;
        }

        // TOTAL SALES
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['TOTAL_SALES'] ?? 0) == 0 ? '' : row['TOTAL_SALES'];

        rowIndex++;
      }

      // ================= FOOTER =================
      int footerCol = 1;

      sheet
          .cell(CellIndex.indexByColumnRow(
              columnIndex: footerCol, rowIndex: rowIndex))
          .value = 'TOTAL';
      sheet
          .cell(CellIndex.indexByColumnRow(
              columnIndex: footerCol, rowIndex: rowIndex))
          .cellStyle = CellStyle(bold: true);
      footerCol++;

      // 5 GALLON
      for (var h in priceHeaders) {
        var qty = columnTotals['${h}_QTY'] ?? 0;
        var amt = columnTotals['${h}_AMT'] ?? 0;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = qty == 0 ? '' : qty;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = amt == 0 ? '' : amt;
      }

      // COUPON LEAVES
      for (var h in couponHeaders) {
        var qty = columnTotals['${h}_QTY'] ?? 0;
        var amt = columnTotals['${h}_AMT'] ?? 0;
        var formattedQty = double.parse(qty.toStringAsFixed(4));
        var formattedAmt = double.parse(amt.toStringAsFixed(4));
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = formattedQty == 0 ? '' : formattedQty;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = formattedAmt == 0 ? '' : formattedAmt;
      }

      // FOC
      for (var h in focHeaders) {
        var val = columnTotals[h] ?? 0;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = val == 0 ? '' : val;
      }

      // COUPON BOOKS
      for (var h in couponBookHeaders) {
        var qty = columnTotals['${h}_QTY'] ?? 0;
        var amt = columnTotals['${h}_AMT'] ?? 0;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = qty == 0 ? '' : qty;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = amt == 0 ? '' : amt;
      }

      // DEPOSIT
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['DEPOSIT_QTY'] ?? 0) == 0
              ? ''
              : columnTotals['DEPOSIT_QTY'];
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['DEPOSIT_AMNT'] ?? 0) == 0
              ? ''
              : columnTotals['DEPOSIT_AMNT'];

      // LOSS CHARGES
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['LOSS_QTY'] ?? 0) == 0 ? '' : columnTotals['LOSS_QTY'];
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['LOSS_AMNT'] ?? 0) == 0
              ? ''
              : columnTotals['LOSS_AMNT'];

      // PRODUCTS
      for (var p in productHeaders) {
        var qty = columnTotals['${p}_QTY'] ?? 0;
        var amt = columnTotals['${p}_AMT'] ?? 0;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = qty == 0 ? '' : qty;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = amt == 0 ? '' : amt;
        // Skip spacer column
        footerCol++;
      }

      // TOTAL SALES
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['TOTAL_SALES'] ?? 0) == 0
              ? ''
              : columnTotals['TOTAL_SALES'];

      // Set column widths to give spacing between product columns
      sheet.setColWidth(0, 8); // SL NO
      sheet.setColWidth(1, 25); // SALESMAN
      for (int i = 2; i < colIndex; i++) {
        if (spacerCols.contains(i)) {
          sheet.setColWidth(i, 3);
        } else {
          sheet.setColWidth(i, 18);
        }
      }

      // ================= SAVE FILE =================
      final fileBytes = excel.save();
      if (fileBytes == null) return;

      final blob = html.Blob(
        [fileBytes],
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      );

      final url = html.Url.createObjectUrlFromBlob(blob);

      html.AnchorElement(href: url)
        ..setAttribute(
            "download",
            "Total Sales Report${dateText.replaceAll('/', '-')}.xlsx")
        ..click();

      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error generating Excel: $e");
    }
  }
}
