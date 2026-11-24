import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_html/html.dart' as html;
import 'package:riviere/Modules/fleet_manager/dashboard/views/widgets/fleet_manager_route_table.dart';

/// Service responsible for generating and downloading Route Checklist Excel reports.
class FleetManagerExcelService {
  /// Exports all given [items] to an Excel (.xlsx) file, including filter metadata and all visible table columns.
  static Future<bool> exportRouteChecklistToExcel({
    required List<RouteChecklistItem> items,
    String? selectedRegion,
    DateTime? selectedDate,
    String? selectedStatusTab,
    String? searchQuery,
  }) async {
    if (items.isEmpty) return false;

    final excel = Excel.createExcel();
    final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
    final Sheet sheet = excel[sheetName];

    // 1. Report Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
      ..value = 'Fleet Manager - Route Checklist Report'
      ..cellStyle = CellStyle(
        bold: true,
        fontSize: 14,
        fontColorHex: '#111827',
      );

    // 2. Applied Filter Metadata
    final filterParts = <String>[];
    if (selectedRegion != null &&
        selectedRegion.trim().isNotEmpty &&
        selectedRegion != 'All') {
      filterParts.add('Region: ${selectedRegion.trim()}');
    } else {
      filterParts.add('Region: All Assigned');
    }

    if (selectedDate != null) {
      filterParts.add('Date: ${DateFormat('dd MMM, yyyy').format(selectedDate)}');
    } else {
      filterParts.add('Date: All Dates');
    }

    if (selectedStatusTab != null &&
        selectedStatusTab.trim().isNotEmpty &&
        selectedStatusTab != 'All') {
      filterParts.add('Status Filter: ${selectedStatusTab.trim()}');
    }

    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      filterParts.add('Search: "${searchQuery.trim()}"');
    }

    filterParts.add('Total Records: ${items.length}');
    filterParts.add('Generated: ${DateFormat('dd MMM, yyyy hh:mm a').format(DateTime.now())}');

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
      ..value = filterParts.join('   |   ')
      ..cellStyle = CellStyle(
        italic: true,
        fontSize: 10,
        fontColorHex: '#6B7280',
      );

    // 3. Table Column Headers
    final headers = [
      'Sl No',
      'Region',
      'Driver',
      'Route',
      'Vehicle',
      'Inspection Date',
      'Status',
      'Passed Count',
      'Failed Count',
      'SUBMITTED_TIME',
      'DRIVER_NOTE',
    ];

    const int headerRowIndex = 3;
    for (int col = 0; col < headers.length; col++) {
      final cell = sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: col, rowIndex: headerRowIndex),
      );
      cell.value = headers[col];
      cell.cellStyle = CellStyle(
        bold: true,
        fontSize: 11,
        fontColorHex: '#FFFFFF',
        backgroundColorHex: '#0077D7',
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
      );
      sheet.setColAutoFit(col);
    }

    // 4. Data Rows
    int currentRow = headerRowIndex + 1;
    for (int i = 0; i < items.length; i++) {
      final item = items[i];

      final values = [
        item.slNo,
        item.region.isNotEmpty ? item.region : '-',
        item.staff.isNotEmpty ? item.staff : '-',
        item.routeNo,
        item.vehicle.isNotEmpty ? item.vehicle : '-',
        item.date,
        item.status,
        item.passedCount,
        item.failedCount,
        item.submittedTime != null && item.submittedTime!.isNotEmpty
            ? item.submittedTime!
            : '-',
        item.hasExtraComments
            ? item.extraComments!
            : (item.driverNote != null && item.driverNote!.isNotEmpty
                ? item.driverNote!
                : '-'),
      ];

      for (int col = 0; col < values.length; col++) {
        final cell = sheet.cell(
          CellIndex.indexByColumnRow(columnIndex: col, rowIndex: currentRow),
        );
        cell.value = values[col];

        if (col == 0 || col == 4 || col == 5 || col == 7 || col == 8 || col == 9) {
          final isFailCount = col == 8 && item.failedCount > 0;
          cell.cellStyle = CellStyle(
            horizontalAlign: HorizontalAlign.Center,
            fontColorHex: isFailCount ? '#DC2626' : '#111827',
            bold: isFailCount,
          );
        } else if (col == 6) {
          final isCompleted =
              item.status.trim().toLowerCase() == 'completed';
          cell.cellStyle = CellStyle(
            bold: true,
            horizontalAlign: HorizontalAlign.Center,
            fontColorHex: isCompleted ? '#059669' : '#D97706',
          );
        }
      }
      currentRow++;
    }

    // 5. Generate bytes and trigger download
    try {
      final fileBytes = excel.save();
      if (fileBytes == null) return false;

      final dateStr = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
      final fileName = 'Route_Checklist_$dateStr.xlsx';

      if (kIsWeb) {
        final blob = html.Blob(
          [fileBytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        html.AnchorElement(href: url)
          ..setAttribute('download', fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
        return true;
      } else {
        final directory = await getApplicationDocumentsDirectory();
        final file = File('${directory.path}/$fileName');
        await file.writeAsBytes(fileBytes);
        return true;
      }
    } catch (e) {
      debugPrint('Error generating Route Checklist Excel: $e');
      return false;
    }
  }
}

