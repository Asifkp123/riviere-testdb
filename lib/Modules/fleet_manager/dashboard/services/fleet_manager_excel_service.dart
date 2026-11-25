import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_html/html.dart' as html;
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/widgets/fleet_manager_route_table.dart';

/// Helper definition for checklist columns in Excel export.
class _ChecklistColumn {
  final String title;
  final String? itemId;

  const _ChecklistColumn({required this.title, this.itemId});
}

/// Service responsible for generating and downloading Route Checklist Excel reports.
class FleetManagerExcelService {
  /// Internal mutex to prevent simultaneous duplicate downloads.
  static bool _isExporting = false;

  /// The 18 standard checklist items in exact requested order.
  static const List<String> default18ChecklistTitles = [
    'Tires including Spare Tires',
    'Hydraulic systems',
    'Lights',
    'Doors and windows / Mirrors',
    'Vehicle Hygiene condition',
    'Dashboard control panel',
    'Horn',
    'Vehicle reverse alarm',
    'Seat belts for all passengers',
    'Steering',
    'Parking brake and Foot brake',
    'Clutch and gearshift',
    'Engine Oil level',
    'Fluid level',
    'Emergency tools',
    'First aid kit',
    'Contact Sticker',
    'Fire Extinguisher',
  ];

  /// Normalize strings for loose matching of titles.
  static String _normalize(String input) {
    return input.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  /// Format raw status string to 'Pass', 'Fail', or 'Pending'.
  static String _formatStatusValue(String raw) {
    final lower = raw.trim().toLowerCase();
    if (lower == 'pass' || lower == 'passed' || lower == 'ok' || lower == 'yes') {
      return 'Pass';
    }
    if (lower == 'fail' ||
        lower == 'failed' ||
        lower == 'defect' ||
        lower == 'defective' ||
        lower == 'not ok' ||
        lower == 'no') {
      return 'Fail';
    }
    if (lower == 'fixed') {
      return 'Fixed';
    }
    if (lower == 'pending') {
      return 'Pending';
    }
    if (raw.trim().isNotEmpty) {
      return raw.trim();
    }
    return 'Pending';
  }

  /// Resolve status for a specific checklist column in a given inspection record.
  static String _resolveChecklistStatus(
    RouteChecklistItem item,
    _ChecklistColumn col,
    DailyRouteInspectionModel? model,
  ) {
    final normColTitle = _normalize(col.title);

    // 1. Check raw fleetCheckItems from DailyRouteInspectionModel if available
    if (model != null && model.fleetCheckItems.isNotEmpty) {
      // First priority: match by ITEM_ID
      if (col.itemId != null && col.itemId!.isNotEmpty) {
        for (final check in model.fleetCheckItems) {
          if (check.itemId.isNotEmpty && check.itemId == col.itemId) {
            if (check.status.trim().isNotEmpty) {
              return _formatStatusValue(check.status);
            }
            if (check.isFixed) return 'Fixed';
          }
        }
      }

      // Second priority: match by normalized title
      for (final check in model.fleetCheckItems) {
        final checkTitle = check.title.trim();
        if (checkTitle.isNotEmpty && _normalize(checkTitle) == normColTitle) {
          if (check.status.trim().isNotEmpty) {
            return _formatStatusValue(check.status);
          }
          if (check.isFixed) return 'Fixed';
        }
      }
    }

    // 2. Check item.inspectionItems from RouteChecklistItem
    final inspectionItems = item.inspectionItems;
    if (inspectionItems != null && inspectionItems.isNotEmpty) {
      // Match by itemId
      if (col.itemId != null && col.itemId!.isNotEmpty) {
        for (final insp in inspectionItems) {
          if (insp.itemId != null && insp.itemId == col.itemId) {
            if (insp.secondaryStatus != null &&
                insp.secondaryStatus!.trim().isNotEmpty) {
              return _formatStatusValue(insp.secondaryStatus!);
            }
            if (insp.isFixed) return 'Fixed';
            return insp.isPass ? 'Pass' : 'Fail';
          }
        }
      }

      // Match by normalized title
      for (final insp in inspectionItems) {
        final inspTitle = insp.title.trim();
        if (inspTitle.isNotEmpty && _normalize(inspTitle) == normColTitle) {
          if (insp.secondaryStatus != null &&
              insp.secondaryStatus!.trim().isNotEmpty) {
            return _formatStatusValue(insp.secondaryStatus!);
          }
          if (insp.isFixed) return 'Fixed';
          return insp.isPass ? 'Pass' : 'Fail';
        }
      }
    }

    // If inspection is incomplete/pending and item has no status
    final isCompleted = item.status.trim().toLowerCase() == 'completed' ||
        item.status.trim().toLowerCase() == 'fixed';
    if (!isCompleted) {
      return 'Pending';
    }

    return 'Pending';
  }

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
      // Fetch master checklist items from FLEET_CHECKLIST_ITEMS to resolve item IDs
      final Map<String, String> masterByNormalizedTitle = {};
      try {
        final snapshot = await FirebaseFirestore.instance
            .collection('FLEET_CHECKLIST_ITEMS')
            .get();
        for (final doc in snapshot.docs) {
          final data = doc.data();
          final title = (data['TITLE'] ?? data['title'] ?? '').toString().trim();
          final itemId = (data['ITEM_ID'] ?? data['itemId'] ?? doc.id).toString().trim();
          if (title.isNotEmpty && itemId.isNotEmpty) {
            masterByNormalizedTitle[_normalize(title)] = itemId;
          }
        }
      } catch (e) {
        debugPrint('Note: Could not query FLEET_CHECKLIST_ITEMS collection: $e');
      }

      // Build the 18 checklist columns
      final List<_ChecklistColumn> checklistColumns = default18ChecklistTitles.map((title) {
        final itemId = masterByNormalizedTitle[_normalize(title)];
        return _ChecklistColumn(title: title, itemId: itemId);
      }).toList();

      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];

      // 1. Table Column Headers
      // Driver Note is included before Extra Comments.
      // Checklist Items appear after Failed Count.
      final basicHeaders = [
        'Sl No',
        'Inspection Date',
        'Day',
        'Region',
        'Route',
        'Staff Name',
        'Inspection Status',
        'Submitted Time',
        'Driver Note',
        'Extra Comments',
        'Passed Count',
        'Failed Count',
      ];

      final allHeaders = [
        ...basicHeaders,
        ...checklistColumns.map((c) => c.title),
      ];

      const int headerRowIndex = 0;
      for (int col = 0; col < allHeaders.length; col++) {
        final cell = sheet.cell(
          CellIndex.indexByColumnRow(columnIndex: col, rowIndex: headerRowIndex),
        );
        cell.value = allHeaders[col];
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
      sheet.setColWidth(8, 26.0); // Driver Note
      sheet.setColWidth(9, 30.0); // Extra Comments
      sheet.setColWidth(10, 14.0); // Passed Count
      sheet.setColWidth(11, 14.0); // Failed Count

      // Dynamic width for checklist columns (col 12 to col 29)
      for (int c = 0; c < checklistColumns.length; c++) {
        final title = checklistColumns[c].title;
        final colIndex = basicHeaders.length + c;
        sheet.setColWidth(colIndex, math.max(title.length + 4.0, 16.0));
      }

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

        final String driverNoteVal = (model != null &&
                model.driverNote.trim().isNotEmpty &&
                model.driverNote.trim() != '-')
            ? model.driverNote.trim()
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

        // Resolve status for each of the 18 checklist columns
        final List<String> checklistValues = checklistColumns.map((col) {
          return _resolveChecklistStatus(item, col, model);
        }).toList();

        // Basic inspection values (Sequential Sl No starting from 1 for each export)
        final rowValues = [
          i + 1, // Sl No (col 0)
          dateVal, // Inspection Date (col 1)
          item.day.isNotEmpty ? item.day : '-', // Day (col 2)
          item.region.isNotEmpty ? item.region : '-', // Region (col 3)
          item.routeNo.isNotEmpty ? item.routeNo : '-', // Route (col 4)
          staffNameVal, // Staff Name (col 5)
          item.status.isNotEmpty ? item.status : 'Pending', // Inspection Status (col 6)
          effectiveSubmittedTime, // Submitted Time (col 7)
          driverNoteVal, // Driver Note (col 8)
          extraCommentsVal, // Extra Comments (col 9)
          item.passedCount, // Passed Count (col 10)
          item.failedCount, // Failed Count (col 11)
          ...checklistValues, // 18 Checklist items (col 12..29)
        ];

        // Striped rows: every second row has a light grey fill (#F9FAFB)
        final String rowBgColor = (i % 2 == 1) ? '#F9FAFB' : 'none';

        for (int col = 0; col < rowValues.length; col++) {
          final cell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: col, rowIndex: currentRow),
          );
          cell.value = rowValues[col];

          if (col < basicHeaders.length) {
            // Basic Columns
            if (col == 0 ||
                col == 1 ||
                col == 2 ||
                col == 4 ||
                col == 7 ||
                col == 10 ||
                col == 11) {
              // Center-aligned: Sl No, Date, Day, Route, Submitted Time, Passed Count, Failed Count
              final isFailCount = col == 11 && item.failedCount > 0;
              cell.cellStyle = CellStyle(
                fontSize: 10,
                fontFamily: getFontFamily(FontFamily.Arial),
                backgroundColorHex: rowBgColor,
                horizontalAlign: HorizontalAlign.Center,
                verticalAlign: VerticalAlign.Center,
                fontColorHex: isFailCount ? '#DC2626' : '#475569',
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
              // Left-aligned text columns: Region (3), Staff Name (5), Driver Note (8), Extra Comments (9)
              cell.cellStyle = CellStyle(
                fontSize: 10,
                fontFamily: getFontFamily(FontFamily.Arial),
                backgroundColorHex: rowBgColor,
                horizontalAlign: HorizontalAlign.Left,
                verticalAlign: VerticalAlign.Center,
                fontColorHex: '#475569',
              );
            }
          } else {
            // Checklist Item Columns (Status: Pass, Fail, Pending, Fixed)
            final String statusVal = rowValues[col].toString().trim();
            final String lowerStatus = statusVal.toLowerCase();

            String statusColor = '#475569';
            bool isBold = false;

            if (lowerStatus == 'pass') {
              statusColor = '#059669'; // Green
              isBold = true;
            } else if (lowerStatus == 'fail') {
              statusColor = '#DC2626'; // Red
              isBold = true;
            } else if (lowerStatus == 'pending') {
              statusColor = '#D97706'; // Amber
              isBold = true;
            } else if (lowerStatus == 'fixed') {
              statusColor = '#2563EB'; // Blue
              isBold = true;
            }

            cell.cellStyle = CellStyle(
              fontSize: 10,
              fontFamily: getFontFamily(FontFamily.Arial),
              backgroundColorHex: rowBgColor,
              horizontalAlign: HorizontalAlign.Center,
              verticalAlign: VerticalAlign.Center,
              fontColorHex: statusColor,
              bold: isBold,
            );
          }
        }
        currentRow++;
      }

      // 3. Generate bytes and trigger download
      final fileBytes = excel.encode();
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
