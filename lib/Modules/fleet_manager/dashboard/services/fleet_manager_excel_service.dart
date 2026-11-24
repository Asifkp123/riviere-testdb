import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_html/html.dart' as html;
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/widgets/fleet_manager_route_table.dart';

/// Service responsible for generating and downloading Route Checklist Excel reports.
class FleetManagerExcelService {
  /// Internal mutex to prevent simultaneous duplicate downloads.
  static bool _isExporting = false;

  /// Exports all given [items] to an Excel (.xlsx) file.
  static Future<bool> exportRouteChecklistToExcel({
    required List<RouteChecklistItem> items,
    String? selectedRegion,
    DateTime? selectedDate,
    String? selectedStatusTab,
    String? searchQuery,
  }) async {
    if (items.isEmpty) return false;

    // Prevent duplicate export calls
    if (_isExporting) {
      debugPrint('Export already in progress. Ignoring duplicate request.');
      return false;
    }
    _isExporting = true;

    try {
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];

      // 1. Table Column Headers
      final headers = [
        'Sl No',
        'Inspection Date',
        'Day',
        'Region',
        'Route',
        'Staff Name',
        'Inspection Status',
        'Submitted Time',
        'Extra Comments',
        'Passed Count',
        'Failed Count',
      ];

      const int headerRowIndex = 0;
      for (int col = 0; col < headers.length; col++) {
        final cell = sheet.cell(
          CellIndex.indexByColumnRow(columnIndex: col, rowIndex: headerRowIndex),
        );
        cell.value = headers[col];
        cell.cellStyle = CellStyle(
          bold: true,
          fontSize: 11,
          fontFamily: getFontFamily(FontFamily.Arial),
          fontColorHex: '#FFFFFF',
          backgroundColorHex: '#2C3F9D',
          horizontalAlign: HorizontalAlign.Center,
          verticalAlign: VerticalAlign.Center,
        );
      }

      // Column widths: adjust appropriately, especially Sl No
      sheet.setColWidth(0, 8.0); // Sl No
      sheet.setColWidth(1, 16.0); // Inspection Date
      sheet.setColWidth(2, 14.0); // Day
      sheet.setColWidth(3, 16.0); // Region
      sheet.setColWidth(4, 14.0); // Route
      sheet.setColWidth(5, 22.0); // Staff Name
      sheet.setColWidth(6, 18.0); // Inspection Status
      sheet.setColWidth(7, 16.0); // Submitted Time
      sheet.setColWidth(8, 30.0); // Extra Comments
      sheet.setColWidth(9, 14.0); // Passed Count
      sheet.setColWidth(10, 14.0); // Failed Count

      // 2. Data Rows (One inspection document = One Excel row)
      int currentRow = headerRowIndex + 1;
      for (int i = 0; i < items.length; i++) {
        final item = items[i];
        final model = DailyRouteInspectionModel.getById(item.id);

        final bool isCompleted =
            item.status.trim().toLowerCase() == 'completed' ||
            item.status.trim().toLowerCase() == 'fixed';

        // Do not display inspection time when staff has not completed inspection
        final String effectiveSubmittedTime = (isCompleted &&
                item.submittedTime != null &&
                item.submittedTime!.trim().isNotEmpty &&
                item.submittedTime!.trim() != '-')
            ? item.submittedTime!.trim()
            : '-';

        final String extraCommentsVal = (item.extraComments != null &&
                item.extraComments!.trim().isNotEmpty &&
                item.extraComments!.trim() != '-')
            ? item.extraComments!.trim()
            : (model != null && model.extraComments.trim().isNotEmpty
                ? model.extraComments.trim()
                : '-');

        final String dateVal = (model != null &&
                model.inspectionDate != null &&
                model.inspectionDate!.trim().isNotEmpty)
            ? model.inspectionDate!.trim()
            : (item.date.isNotEmpty ? item.date : '-');

        final String staffNameVal = (model != null &&
                model.staffName.trim().isNotEmpty &&
                model.staffName.trim() != '-')
            ? model.staffName.trim()
            : (item.staff.isNotEmpty ? item.staff : '-');

        // Basic inspection values (Sequential Sl No starting from 1 for each export)
        final rowValues = [
          i + 1, // Sl No
          dateVal, // Inspection Date
          item.day.isNotEmpty ? item.day : '-', // Day
          item.region.isNotEmpty ? item.region : '-', // Region
          item.routeNo.isNotEmpty ? item.routeNo : '-', // Route
          staffNameVal, // Staff Name
          item.status.isNotEmpty ? item.status : 'Pending', // Inspection Status
          effectiveSubmittedTime, // Submitted Time
          extraCommentsVal, // Extra Comments
          item.passedCount, // Passed Count
          item.failedCount, // Failed Count
        ];

        // Striped rows: every second row has a light grey fill (#F9FAFB)
        final String rowBgColor = (i % 2 == 1) ? '#F9FAFB' : 'none';

        for (int col = 0; col < rowValues.length; col++) {
          final cell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: col, rowIndex: currentRow),
          );
          cell.value = rowValues[col];

          // Center-aligned columns: Sl No, Inspection Date, Day, Route, Submitted Time, Passed Count, Failed Count
          if (col == 0 ||
              col == 1 ||
              col == 2 ||
              col == 4 ||
              col == 7 ||
              col == 9 ||
              col == 10) {
            final isFailCount = col == 10 && item.failedCount > 0;
            cell.cellStyle = CellStyle(
              fontSize: 10,
              fontFamily: getFontFamily(FontFamily.Arial),
              backgroundColorHex: rowBgColor,
              horizontalAlign: HorizontalAlign.Center,
              verticalAlign: VerticalAlign.Center,
              fontColorHex: isFailCount ? '#DC2626' : '#333333',
              bold: isFailCount,
            );
          } else if (col == 6) {
            // Inspection Status
            cell.cellStyle = CellStyle(
              fontSize: 10,
              fontFamily: getFontFamily(FontFamily.Arial),
              backgroundColorHex: rowBgColor,
              bold: true,
              horizontalAlign: HorizontalAlign.Center,
              verticalAlign: VerticalAlign.Center,
              fontColorHex: isCompleted ? '#059669' : '#D97706',
            );
          } else {
            // Left-aligned text columns: Region (col 3), Staff Name (col 5), Extra Comments (col 8)
            cell.cellStyle = CellStyle(
              fontSize: 10,
              fontFamily: getFontFamily(FontFamily.Arial),
              backgroundColorHex: rowBgColor,
              horizontalAlign: HorizontalAlign.Left,
              verticalAlign: VerticalAlign.Center,
              fontColorHex: '#333333',
            );
          }
        }
        currentRow++;
      }

      // 3. Generate bytes and trigger download
      final fileBytes = excel.save();
      if (fileBytes == null) return false;

      const fileName = 'Fleet Manager - Route Checklist Report.xlsx';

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
    } finally {
      _isExporting = false;
    }
  }
}
