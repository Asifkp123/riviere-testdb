import 'package:excel/excel.dart';
import 'package:universal_html/html.dart' as html;

class RegionSalesReportExcelService {
  Future<void> generateRegionSalesReportExcel({
    required String dateText,
    required List<String> priceHeaders,
    required List<String> couponHeaders,
    required List<String> couponBookHeaders,
    required List<String> focHeaders,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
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

      int colIndex = 0;

      // ================= HEADER ROW 1 & 2 (Merged for some) =================

      // SL NO
      sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
      var slCell = sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0));
      slCell.value = 'SL NO';
      slCell.cellStyle = headerStyle;
      colIndex++;

      // ROUTE NUMBER
      sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
      var routeCell = sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0));
      routeCell.value = 'Route Number';
      routeCell.cellStyle = headerStyle;
      colIndex++;

      // ----------- 5 GALLON SALES -----------
      if (priceHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + priceHeaders.length - 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var fiveGalCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        fiveGalCell.value = '5 GALLON SALES';
        fiveGalCell.cellStyle = headerStyle;

        for (var h in priceHeaders) {
          var cell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          cell.value = h;
          cell.cellStyle = subHeaderStyle;
          colIndex++;
        }
      }

      // ----------- SALES BY COUPON LEAVES -----------
      if (couponHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + couponHeaders.length - 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var couponCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        couponCell.value = 'SALES BY COUPON LEAVES';
        couponCell.cellStyle = headerStyle;

        for (var h in couponHeaders) {
          var cell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          cell.value = h.isNotEmpty ? h[0].toUpperCase() : '';
          cell.cellStyle = subHeaderStyle;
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

      // ----------- SALES BY COUPON BOOK -----------
      if (couponBookHeaders.isNotEmpty) {
        int start = colIndex;
        int end = colIndex + couponBookHeaders.length - 1;
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var cbCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        cbCell.value = 'COUPON BOOKS';
        cbCell.cellStyle = headerStyle;

        for (var h in couponBookHeaders) {
          var cell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
          cell.value = h;
          cell.cellStyle = subHeaderStyle;
          colIndex++;
        }
      }

      // ----------- BOTTLE DEPOSIT -----------
      {
        int start = colIndex;
        int end = colIndex + 1; // QTY + AMNT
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
        int end = colIndex + 1; // QTY + AMNT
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

      // ----------- COOLER SALE -----------
      {
        int start = colIndex;
        int end = colIndex + 1; // QTY + AMNT
        sheet.merge(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0),
            CellIndex.indexByColumnRow(columnIndex: end, rowIndex: 0));
        var coolerCell = sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: start, rowIndex: 0));
        coolerCell.value = 'COOLER SALE';
        coolerCell.cellStyle = headerStyle;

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

      // ----------- OTHER COLUMNS (Single) -----------
      // PUMP
      sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
      var pumpCell = sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0));
      pumpCell.value = 'PUMP';
      pumpCell.cellStyle = headerStyle;
      colIndex++;

      // DISPENSER
      sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
      var dispCell = sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0));
      dispCell.value = 'DISPENSER';
      dispCell.cellStyle = headerStyle;
      colIndex++;

      // PET & TISSUE
      sheet.merge(
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 1));
      var petCell = sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: colIndex, rowIndex: 0));
      petCell.value = 'PET & TISSUE';
      petCell.cellStyle = headerStyle;
      colIndex++;

      // TOTAL SALES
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

        // ROUTE NUMBER
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = row['routeNumber'] ?? '';

        // 5 GALLON
        for (var h in priceHeaders) {
          var val = row[h] ?? 0;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = val == 0 ? '' : val;
        }

        // COUPON LEAVES
        for (var h in couponHeaders) {
          var val = row[h] ?? 0;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = val == 0 ? '' : val;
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
          var val = row[h] ?? 0;
          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: currentCol++, rowIndex: rowIndex))
              .value = val == 0 ? '' : val;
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

        // COOLER
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['COOLER_QTY'] ?? 0) == 0 ? '' : row['COOLER_QTY'];
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['COOLER_AMNT'] ?? 0) == 0 ? '' : row['COOLER_AMNT'];

        // PUMP
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['PUMP_AMNT'] ?? 0) == 0 ? '' : row['PUMP_AMNT'];

        // DISPENSER
        sheet
                .cell(CellIndex.indexByColumnRow(
                    columnIndex: currentCol++, rowIndex: rowIndex))
                .value =
            (row['DISPENSER_AMNT'] ?? 0) == 0 ? '' : row['DISPENSER_AMNT'];

        // PET & TISSUE
        sheet
                .cell(CellIndex.indexByColumnRow(
                    columnIndex: currentCol++, rowIndex: rowIndex))
                .value =
            (row['PET_TISSUE_AMNT'] ?? 0) == 0 ? '' : row['PET_TISSUE_AMNT'];

        // TOTAL SALES
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: currentCol++, rowIndex: rowIndex))
            .value = (row['TOTAL_SALES'] ?? 0) == 0 ? '' : row['TOTAL_SALES'];

        rowIndex++;
      }

      // Add Executive Staff Rows at the end of the table
      int globalSlNo = dataRows.length + 1;
      final Set<String> addedStaffNames = {};
      for (var row in dataRows) {
        final staffName = row['name']?.toString().trim() ?? '';
        if (staffName.isNotEmpty && !addedStaffNames.contains(staffName)) {
          addedStaffNames.add(staffName);

          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: 0, rowIndex: rowIndex))
              .value = globalSlNo++;

          sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: 1, rowIndex: rowIndex))
              .value = staffName;

          for (int col = 2; col < colIndex; col++) {
            sheet
                .cell(CellIndex.indexByColumnRow(
                    columnIndex: col, rowIndex: rowIndex))
                .value = '';
          }
          rowIndex++;
        }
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
        var val = columnTotals[h] ?? 0;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = val == 0 ? '' : val;
      }

      // COUPON LEAVES
      for (var h in couponHeaders) {
        var val = columnTotals[h] ?? 0;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = val == 0 ? '' : val;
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
        var val = columnTotals[h] ?? 0;
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: footerCol++, rowIndex: rowIndex))
            .value = val == 0 ? '' : val;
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

      // COOLER
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['COOLER_QTY'] ?? 0) == 0
              ? ''
              : columnTotals['COOLER_QTY'];
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['COOLER_AMNT'] ?? 0) == 0
              ? ''
              : columnTotals['COOLER_AMNT'];

      // PUMP
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['PUMP_AMNT'] ?? 0) == 0
              ? ''
              : columnTotals['PUMP_AMNT'];

      // DISPENSER
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['DISPENSER_AMNT'] ?? 0) == 0
              ? ''
              : columnTotals['DISPENSER_AMNT'];

      // PET & TISSUE
      sheet
              .cell(CellIndex.indexByColumnRow(
                  columnIndex: footerCol++, rowIndex: rowIndex))
              .value =
          (columnTotals['PET_TISSUE_AMNT'] ?? 0) == 0
              ? ''
              : columnTotals['PET_TISSUE_AMNT'];

      // TOTAL SALES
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
            "Region_Sales_Report_${dateText.replaceAll('/', '-')}.xlsx")
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error generating Region Excel: $e");
    }
  }
}
