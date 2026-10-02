import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/storeReportScreen.dart';
import 'package:universal_html/html.dart' as html;
import 'package:flutter/foundation.dart';

import 'package:excel/excel.dart';
import 'package:intl/intl.dart';

import '../../controllers/admin_web_controller.dart';
import 'package:flutter/material.dart';


class StoreReportExcelDownloader {

  /// Main function to download Excel based on selected filter
  static Future<void> downloadStoreReportAsExcel({
    required String filterType,
    required List<List<String>> rows,
    String? fromDate,
    String? toDate,
    String? selectedProduct,
    String? selectedRoute,
    String? selectedExecutive,
  }) async {
    final excel = Excel.createExcel();
    final sheet = excel['Sheet1'];

    // Add title based on filter type
    String title = _getReportTitle(filterType);
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value = title;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).cellStyle = CellStyle(
      bold: true,
      fontSize: 16,
    );

    // Add date range if available
    int currentRow = 1;
    if (fromDate != null && toDate != null) {
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow)).value =
      'Period: $fromDate to $toDate';
      currentRow++;
    }

    // Add filter information
    if (selectedProduct != null && selectedProduct.isNotEmpty) {
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow)).value =
      'Product: $selectedProduct';
      currentRow++;
    }
    if (selectedRoute != null && selectedRoute.isNotEmpty) {
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow)).value =
      'Route: $selectedRoute';
      currentRow++;
    }
    if (selectedExecutive != null && selectedExecutive.isNotEmpty) {
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow)).value =
      'Executive: $selectedExecutive';
      currentRow++;
    }

    currentRow++; // Empty row before headers

    // Get headers based on filter type
    List<String> headers = _getHeaders(filterType);

    // Add headers
    for (var i = 0; i < headers.length; i++) {
      var cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: currentRow));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
        backgroundColorHex: "#3F9DE0",
        fontColorHex: "#FFFFFF",
      );
      sheet.setColAutoFit(i);
    }

    currentRow++;

    // Add data rows
    int serialNumber = 1;
    for (var rowData in rows) {
      // Add serial number
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow)).value = serialNumber;

      // Add row data
      for (var i = 0; i < rowData.length && i < headers.length - 1; i++) {
        var cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i + 1, rowIndex: currentRow));
        String rawVal = rowData[i];
        if (rawVal.contains('|||')) {
          final parts = rawVal.split('|||');
          final name = parts[0];
          final ranges = parts.length > 1 ? parts[1] : '';
          cell.value = ranges.isNotEmpty ? '$name ($ranges)' : name;
        } else {
          cell.value = rawVal;
        }

        // Center align certain columns
        if (i >= 3) { // Numeric columns
          cell.cellStyle = CellStyle(
            horizontalAlign: HorizontalAlign.Center,
          );
        }
      }

      serialNumber++;
      currentRow++;
    }

    // Add summary/totals if applicable
    _addSummaryRows(sheet, filterType, rows, currentRow);

    // Save and download
    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final fileName = _getFileName(filterType);
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);

        debugPrint('✅ Excel downloaded successfully: $fileName');
      }
    } catch (e) {
      debugPrint('❌ Error generating Excel: $e');
    }
  }

  /// Get report title based on filter type
  static String _getReportTitle(String filterType) {
    switch (filterType) {
      case 'Inventory In':
        return 'Store Report - Inventory In';
      case 'Inventory Out':
        return 'Store Report - Inventory Out';
      case 'Route':
        return 'Store Report - Route Transfer';
      case 'SalesExecutive':
        return 'Store Report - Sales Executive Transfer';
      case 'Warehouse':
        return 'Store Report - Warehouse Transfer';
      case 'All':
        return 'Store Report - All Transactions';
      default:
        return 'Store Report';
    }
  }

  /// Get headers based on filter type
  static List<String> _getHeaders(String filterType) {
    switch (filterType) {
      case 'Inventory In':
        return ['SL', 'Date', 'Time', 'Particulars', 'Products', 'Count'];
      case 'Inventory Out':
        return ['SL', 'Date', 'Time', 'Particulars', 'Products', 'Count'];
      case 'Route':
        return ['SL', 'Date', 'Time', 'Routes', 'Products', 'Loaded', 'Unloaded'];
      case 'SalesExecutive':
        return ['SL', 'Date', 'Time', 'Executive', 'Products', 'Loaded', 'Unloaded'];
      case 'Warehouse':
        return ['SL', 'Date', 'Time', 'Particulars', 'Products', 'Loaded', 'Unloaded'];
      case 'All':
        return ['SL', 'Date', 'Time', 'Particulars', 'Inventory In', 'Inventory Out'];
      default:
        return ['SL', 'Date', 'Time', 'Particulars', 'Details'];
    }
  }

  /// Get filename based on filter type and current date
  static String _getFileName(String filterType) {
    final dateStr = DateFormat('ddMMyyyy_HHmmss').format(DateTime.now());
    final filterName = filterType.toLowerCase().replaceAll(' ', '_');
    return 'store_report_${filterName}_$dateStr.xlsx';
  }

  /// Add summary rows (totals) if applicable
  static void _addSummaryRows(Sheet sheet, String filterType, List<List<String>> rows, int startRow) {
    if (rows.isEmpty) return;

    startRow++; // Empty row before summary

    switch (filterType) {
      case 'Inventory In':
      case 'Inventory Out':
      // Calculate total count
        int totalCount = 0;
        for (var row in rows) {
          if (row.length > 4 && row[4].isNotEmpty) {
            totalCount += int.tryParse(row[4]) ?? 0;
          }
        }

        var cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: startRow));
        cell.value = 'Total Count:';
        cell.cellStyle = CellStyle(bold: true);

        var countCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        countCell.value = totalCount;
        countCell.cellStyle = CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;

      case 'Route':
      case 'SalesExecutive':
      case 'Warehouse':
      // Calculate total loaded and unloaded
        int totalLoaded = 0;
        int totalUnloaded = 0;

        for (var row in rows) {
          if (row.length > 4 && row[4].isNotEmpty) {
            totalLoaded += int.tryParse(row[4]) ?? 0;
          }
          if (row.length > 5 && row[5].isNotEmpty) {
            totalUnloaded += int.tryParse(row[5]) ?? 0;
          }
        }

        var labelCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: startRow));
        labelCell.value = 'Total:';
        labelCell.cellStyle = CellStyle(bold: true);

        var loadedCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        loadedCell.value = totalLoaded;
        loadedCell.cellStyle = CellStyle(bold: true, backgroundColorHex: "#FFFACD");

        var unloadedCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: startRow));
        unloadedCell.value = totalUnloaded;
        unloadedCell.cellStyle = CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;

      case 'All':
      // Calculate total inventory in and out
        int totalIn = 0;
        int totalOut = 0;

        for (var row in rows) {
          if (row.length > 3 && row[3].isNotEmpty) {
            totalIn += int.tryParse(row[3]) ?? 0;
          }
          if (row.length > 4 && row[4].isNotEmpty) {
            totalOut += int.tryParse(row[4]) ?? 0;
          }
        }

        var labelCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: startRow));
        labelCell.value = 'Total:';
        labelCell.cellStyle = CellStyle(bold: true);

        var inCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: startRow));
        inCell.value = totalIn;
        inCell.cellStyle = CellStyle(bold: true, backgroundColorHex: "#FFFACD");

        var outCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        outCell.value = totalOut;
        outCell.cellStyle = CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;
    }
  }
}

/// Extension method to add to your StoreReportScreen widget
extension StoreReportExcelExtension on StoreReportScreen {

  /// Call this method from your download button
  void handleDownloadExcel(BuildContext context) {
    final provider = Provider.of<AdminProviderTwo>(context, listen: false);
    final dateFormatter = DateFormat('dd/MM/yyyy');

    // Get the current filter and data
    String filterType = provider.selectedFilter;
    List<List<String>> rows = [];
    String? fromDate;
    String? toDate;
    String? selectedProduct;
    String? selectedRoute;
    String? selectedExecutive;

    // Get data based on filter type
    switch (filterType) {
      case 'Inventory In':
        rows = provider.inventoryInRows;
        fromDate = provider.fromDateCurrentReportInventoryIn != null
            ? dateFormatter.format(provider.fromDateCurrentReportInventoryIn!)
            : null;
        toDate = provider.toDateCurrentReportInventoryIn != null
            ? dateFormatter.format(provider.toDateCurrentReportInventoryIn!)
            : null;
        selectedProduct = provider.selectedProductInventoryIn;
        break;

      case 'Inventory Out':
        rows = provider.inventoryOutRows;
        fromDate = provider.fromDateCurrentReportInventoryOut != null
            ? dateFormatter.format(provider.fromDateCurrentReportInventoryOut!)
            : null;
        toDate = provider.toDateCurrentReportInventoryOut != null
            ? dateFormatter.format(provider.toDateCurrentReportInventoryOut!)
            : null;
        selectedProduct = provider.selectedProductInventoryOut;
        break;

      case 'Route':
        rows = provider.filteredRouteRows;
        fromDate = provider.fromDateCurrentReportRoute != null
            ? dateFormatter.format(provider.fromDateCurrentReportRoute!)
            : null;
        toDate = provider.toDateCurrentReportRoute != null
            ? dateFormatter.format(provider.toDateCurrentReportRoute!)
            : null;
        selectedProduct = provider.selectedRouteProduct;
        selectedRoute = provider.selectedForStock;
        break;

      case 'SalesExecutive':
        rows = provider.filteredExecutiveRows;
        fromDate = provider.fromDateExecutiveReport != null
            ? dateFormatter.format(provider.fromDateExecutiveReport!)
            : null;
        toDate = provider.toDateExecutiveReport != null
            ? dateFormatter.format(provider.toDateExecutiveReport!)
            : null;
        selectedProduct = provider.selectedSalesExecutiveProduct;
        selectedExecutive = provider.selectedExecutiveForCurrentReport;
        break;

      case 'Warehouse':
        rows = provider.wareHouseRow;
        fromDate = provider.fromDateCurrentReportWareHouse != null
            ? dateFormatter.format(provider.fromDateCurrentReportWareHouse!)
            : null;
        toDate = provider.toDateCurrentReportWareHouse != null
            ? dateFormatter.format(provider.toDateCurrentReportWareHouse!)
            : null;
        selectedProduct = provider.selectedWarehouseProduct;
        break;

      case 'All':
        rows = provider.allRows;
        fromDate = provider.transferAlReporFromDate != null
            ? dateFormatter.format(provider.transferAlReporFromDate!)
            : null;
        toDate = provider.transferAlReporToDate != null
            ? dateFormatter.format(provider.transferAlReporToDate!)
            : null;
        selectedProduct = provider.selectedProductAllTransfer;
        break;
    }

    // Check if there's data to download
    if (rows.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No data available to download'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Download the Excel file
    StoreReportExcelDownloader.downloadStoreReportAsExcel(
      filterType: filterType,
      rows: rows,
      fromDate: fromDate,
      toDate: toDate,
      selectedProduct: selectedProduct,
      selectedRoute: selectedRoute,
      selectedExecutive: selectedExecutive,
    );

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Excel file downloaded successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }
}