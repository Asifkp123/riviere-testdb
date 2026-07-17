import 'package:excel/excel.dart';
import 'package:universal_html/html.dart' as html;

class HeadCashierHomeDetailsExcelService {
  Future<void> generateHeadCashierHomeDetailsExcel({
    required String dateText,
    required List<String> priceHeaders,
    required List<String> couponHeaders,
    required List<String> couponBookHeaders,
    required List<String> focHeaders,
    required List<String> productHeaders,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
  }) async {
    try {
      var excel = Excel.createExcel();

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

      CellStyle boldStyle = CellStyle(bold: true);

      int colIndex = 0;

      // ================= HEADER ROW 1 & 2 =================

      // SL NO
      sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
      var slCell = sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0));
      slCell.value = 'SL NO';
      slCell.cellStyle = headerStyle;
      colIndex++;

      // ROUTE / STAFF (single column)
      sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
      var routeStaffCell = sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0));
      routeStaffCell.value = 'Route / Staff';
      routeStaffCell.cellStyle = headerStyle;
      colIndex++;

      // ----------- 5 GALLON SALES -----------
      if (priceHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + (priceHeaders.length * 2) - 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var fiveGalCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        fiveGalCell.value = '5 GALLON SALES';
        fiveGalCell.cellStyle = headerStyle;

        for (var h in priceHeaders) {
          // QTY sub-header
          var qtyCell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          qtyCell.value = '$h QTY';
          qtyCell.cellStyle = subHeaderStyle;
          colIndex++;
          // AMT sub-header
          var amtCell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          amtCell.value = '$h AMT';
          amtCell.cellStyle = subHeaderStyle;
          colIndex++;
        }
      }

      // ----------- SALES BY COUPON LEAVES -----------
      if (couponHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + (couponHeaders.length * 2) - 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var couponCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        couponCell.value = 'SALES BY COUPON LEAVES';
        couponCell.cellStyle = headerStyle;

        for (var h in couponHeaders) {
          String label = h.isNotEmpty ? h[0].toUpperCase() : h;
          var qtyCell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          qtyCell.value = '$label QTY';
          qtyCell.cellStyle = subHeaderStyle;
          colIndex++;
          var amtCell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          amtCell.value = '$label AMT';
          amtCell.cellStyle = subHeaderStyle;
          colIndex++;
        }
      }

      // ----------- SALES BY COUPON BOOK -----------
      if (couponBookHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + (couponBookHeaders.length * 2) - 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var cbCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        cbCell.value = 'COUPON BOOKS';
        cbCell.cellStyle = headerStyle;

        for (var h in couponBookHeaders) {
          var qtyCell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          qtyCell.value = '$h QTY';
          qtyCell.cellStyle = subHeaderStyle;
          colIndex++;
          var amtCell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          amtCell.value = '$h AMT';
          amtCell.cellStyle = subHeaderStyle;
          colIndex++;
        }
      }

      // ----------- SALES BY FOC -----------
      if (focHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + focHeaders.length - 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var focCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        focCell.value = 'SALES BY FOC';
        focCell.cellStyle = headerStyle;

        for (var h in focHeaders) {
          var cell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          cell.value = h;
          cell.cellStyle = subHeaderStyle;
          colIndex++;
        }
      }

      // ----------- OTHER PRODUCTS -----------
      if (productHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + (productHeaders.length * 2) - 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var prodCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        prodCell.value = 'OTHER PRODUCTS';
        prodCell.cellStyle = headerStyle;

        for (var h in productHeaders) {
          var qtyCell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          qtyCell.value = '$h QTY';
          qtyCell.cellStyle = subHeaderStyle;
          colIndex++;
          var amtCell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          amtCell.value = '$h AMT';
          amtCell.cellStyle = subHeaderStyle;
          colIndex++;
        }
      }

      // ----------- BOTTLE DEPOSIT -----------
      {
        int start = colIndex;
        int end = colIndex + 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var depCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        depCell.value = 'BOTTLE DEPOSIT';
        depCell.cellStyle = headerStyle;

        var qtyCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
        qtyCell.value = 'QTY';
        qtyCell.cellStyle = subHeaderStyle;
        colIndex++;

        var amntCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
        amntCell.value = 'AMNT';
        amntCell.cellStyle = subHeaderStyle;
        colIndex++;
      }

      // ----------- LOSS CHARGES -----------
      {
        int start = colIndex;
        int end = colIndex + 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var lossCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        lossCell.value = 'LOSS CHARGES';
        lossCell.cellStyle = headerStyle;

        var qtyCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
        qtyCell.value = 'QTY';
        qtyCell.cellStyle = subHeaderStyle;
        colIndex++;

        var amntCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
        amntCell.value = 'AMNT';
        amntCell.cellStyle = subHeaderStyle;
        colIndex++;
      }

      // ----------- TOTAL SALES -----------
      sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
      var totalCell = sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0));
      totalCell.value = 'TOTAL SALES';
      totalCell.cellStyle = headerStyle;
      colIndex++;

      // ================= DATA ROWS =================
      int rowIndex = 2;

      for (int i = 0; i < dataRows.length; i++) {
        var row = dataRows[i];
        int currentCol = 0;

        // SL NO
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = i + 1;

        // Route / Staff (single column)
        var nameCell = sheet.cell(CellIndex.indexByColumnRow(
            columnIndex: currentCol++, rowIndex: rowIndex));
        nameCell.value = row['name'] ?? '';
        if (row['isBold'] == true) {
          nameCell.cellStyle = boldStyle;
        }


        // 5 GALLON prices (QTY + AMT)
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

        // COUPON LEAVES (QTY + AMT)
        for (var h in couponHeaders) {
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

        // COUPON BOOKS (QTY + AMT)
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

        // FOC
        for (var h in focHeaders) {
          var val = row[h] ?? 0;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = val == 0 ? '' : val;
        }

        // OTHER PRODUCTS (QTY + AMT)
        for (var h in productHeaders) {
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
            .value =
            (row['DEPOSIT_AMNT'] ?? 0) == 0 ? '' : row['DEPOSIT_AMNT'];

        // LOSS CHARGES
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['LOSS_QTY'] ?? 0) == 0 ? '' : row['LOSS_QTY'];
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['LOSS_AMNT'] ?? 0) == 0 ? '' : row['LOSS_AMNT'];

        // TOTAL SALES
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['TOTAL_SALES'] ?? 0) == 0 ? '' : row['TOTAL_SALES'];

        rowIndex++;
      }

      // ================= FOOTER =================
      int footerCol = 1;

      var totalLabelCell = sheet.cell(CellIndex.indexByColumnRow(
          columnIndex: footerCol, rowIndex: rowIndex));
      totalLabelCell.value = 'TOTAL';
      totalLabelCell.cellStyle = boldStyle;
      footerCol += 1; // skip Route / Staff

      // 5 GALLON totals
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

      // COUPON LEAVES totals
      for (var h in couponHeaders) {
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

      // COUPON BOOKS totals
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

      // FOC totals
      for (var h in focHeaders) {
        var val = columnTotals[h] ?? 0;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = val == 0 ? '' : val;
      }

      // OTHER PRODUCTS totals
      for (var h in productHeaders) {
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

      // DEPOSIT totals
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

      // LOSS CHARGES totals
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

      // TOTAL SALES total
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['TOTAL_SALES'] ?? 0) == 0
              ? ''
              : columnTotals['TOTAL_SALES'];

      // ================= SAVE FILE =================
      final fileBytes = excel.save();
      if (fileBytes == null) return;

      final blob = html.Blob([fileBytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.AnchorElement(href: url)
        ..setAttribute("download",
            "Head_Cashier_Total_Sales_${dateText.replaceAll('/', '-')}.xlsx")
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error generating Head Cashier Excel: $e");
    }
  }
}
