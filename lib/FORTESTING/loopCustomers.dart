import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../Models/productModel.dart';

class ExcelToJson {


  Future<String?> convert() async {
    FilePickerResult? file = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
      withData: true,
    );

    if (file != null && file.files.isNotEmpty && file.files.single.bytes != null) {
      try {
        var bytes = file.files.single.bytes!;

        // Add null safety check for bytes
        if (bytes.isEmpty) {
          print("File is empty");
          return null;
        }

        // Try to decode with error handling
        Excel excel;
        try {
          excel = Excel.decodeBytes(bytes);
        } catch (e) {
          print("Failed to decode Excel file: $e");
          // Try alternative approach or return null
          return null;
        }

        List<Map<String, dynamic>> jsonList = [];

        for (var tableName in excel.tables.keys) {
          final sheet = excel.tables[tableName];
          if (sheet == null) {
            print("Sheet $tableName is null, skipping");
            continue;
          }

          if (sheet.rows.isEmpty) {
            print("Sheet $tableName is empty, skipping");
            continue;
          }

          List<String> headers = [];
          bool headersSet = false;

          for (int rowIndex = 6; rowIndex < sheet.rows.length; rowIndex++) {
            var row = sheet.rows[rowIndex];

            // Skip completely null rows
            if (row == null) {
              print("Row $rowIndex is null, skipping");
              continue;
            }

            if (!headersSet) {
              // Extract headers from first non-null row
              headers = row.map((cell) {
                if (cell?.value != null) {
                  return cell!.value.toString().trim();
                }
                return '';
              }).toList();

              // Remove empty headers from the end
              while (headers.isNotEmpty && headers.last.isEmpty) {
                headers.removeLast();
              }

              if (headers.isEmpty) {
                print("No valid headers found in row $rowIndex");
                continue;
              }

              headersSet = true;
              print("Headers set: $headers");
              continue;
            }

            // Process data rows
            Map<String, dynamic> rowData = {};
            bool hasData = false;

            for (int colIndex = 0; colIndex < headers.length; colIndex++) {
              String key = headers[colIndex].isNotEmpty ? headers[colIndex] : 'column_$colIndex';

              dynamic cellValue = '';
              if (colIndex < row.length && row[colIndex]?.value != null) {
                cellValue = row[colIndex]!.value;
                hasData = true;
              }

              rowData[key] = cellValue;
            }

            // Only add row if it has some data
            if (hasData) {
              jsonList.add(rowData);
            }
          }
        }

        if (jsonList.isEmpty) {
          print("No data found in Excel file");
          return null;
        }

        return jsonEncode(jsonList);

      } catch (e, stacktrace) {
        print("Error reading Excel: $e");
        print("Stack trace: $stacktrace");
        return null;
      }
    } else {
      print("No file selected or file data is not available.");
      return null;
    }
  }

// Updated test function with better error handling
  void loopTestCollections(String? jsonString) async {
    if (jsonString == null) {
      print("No JSON data to process");
      return;
    }

    try {
      List<dynamic> dataList = jsonDecode(jsonString);

      for (var data in dataList) {
        if (data is! Map<String, dynamic>) {
          print("Invalid data format, skipping");
          continue;
        }

        HashMap<String, Object> excelData = HashMap();

        // Safe access with null checks
        excelData['district'] = (data['district'] ?? '').toString();
        excelData['panchayath'] = (data['panchayath'] ?? '').toString();
        excelData['wardname'] = (data['wardname'] ?? '').toString();

        String logMessage = "${excelData['district']}_${excelData['panchayath']}_${excelData['wardname']} EXCEL DATA";
        print(logMessage);
      }
    } catch (e) {
      print("Error processing JSON data: $e");
    }
  }


}

class FileConverter {
  String? pickedFileName;
  FirebaseFirestore db = FirebaseFirestore.instance;

  Future<String?> convertFile() async {
    print("=== File Converter (CSV & XLSX) ===");
    print("Please select your file...");

    FilePickerResult? file = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv', 'xlsx', 'xls'],
      withData: true,
    );

    if (file == null || file.files.isEmpty || file.files.single.bytes == null) {
      print("❌ No file selected");
      return null;
    }

    var bytes = file.files.single.bytes!;
    String fileName = file.files.single.name;
    pickedFileName = file.files.single.name;
    String fileExtension = fileName.toLowerCase().split('.').last;

    print("📄 Processing file: $fileName");
    print("📊 File size: ${bytes.length} bytes");
    print("📋 File type: ${fileExtension.toUpperCase()}");

    try {
      if (fileExtension == 'csv') {
        String csvContent = utf8.decode(bytes);
        return await _processCsvContent(csvContent, fileName);
      }
      else if (fileExtension == 'xlsx' || fileExtension == 'xls') {
        return await _processExcelContent(bytes, fileName);
      } else {
        print("❌ Unsupported file format: $fileExtension");
        return null;
      }
    } catch (e) {
      print("❌ Error reading file: $e");
      print("💡 Make sure the file is properly formatted and not corrupted");
      return null;
    }
  }

  Future<String?> _processCsvContent(String csvContent, String fileName) async {
    try {
      // Clean up the CSV content
      csvContent = csvContent.trim();
      csvContent = csvContent.replaceAll('\r\n', '\n').replaceAll('\r', '\n');

      List<String> lines = csvContent.split('\n')
          .where((line) => line.trim().isNotEmpty)
          .toList();

      if (lines.isEmpty) {
        print("❌ CSV file appears to be empty");
        return null;
      }

      print("📋 Found ${lines.length} lines in CSV");

      // Parse headers
      List<String> headers = _parseCsvLine(lines[0]);
      headers = headers.map((h) => h.trim()).toList();

      print("📌 Headers found: $headers");

      // Process data rows
      List<Map<String, dynamic>> jsonList = [];
      int successfulRows = 0;
      int skippedRows = 0;

      for (int i = 0; i < lines.length; i++) {
        try {
          List<String> values = _parseCsvLine(lines[i]);

          // Check if row has any data
          if (values.every((v) => v.trim().isEmpty)) {
            skippedRows++;
            continue;
          }

          Map<String, dynamic> rowData = _createRowData(headers, values, i, fileName);
          jsonList.add(rowData);
          successfulRows++;

        } catch (e) {
          print("⚠️  Error processing row ${i + 1}: $e");
          skippedRows++;
        }
      }

      return _finalizeConversion(jsonList, successfulRows, skippedRows, fileName);

    } catch (e) {
      print("❌ Error processing CSV content: $e");
      return null;
    }
  }

  // Future<String?> _processExcelContent(Uint8List bytes, String fileName) async {
  //   try {
  //     var excel = Excel.decodeBytes(bytes);
  //
  //     if (excel.tables.isEmpty) {
  //       print("❌ No worksheets found in Excel file");
  //       return null;
  //     }
  //
  //     // Use the first sheet
  //     String sheetName = excel.tables.keys.first;
  //     Sheet sheet = excel.tables[sheetName]!;
  //
  //     print("📋 Processing worksheet: $sheetName");
  //     print("📊 Max rows: ${sheet.maxRows}");
  //
  //     List<List<String>> allRows = [];
  //
  //     // Convert all rows to string lists
  //     for (int rowIndex = 0; rowIndex < sheet.maxRows; rowIndex++) {
  //       List<String> rowData = [];
  //
  //       // Get the row data
  //       List<Data?> row = sheet.row(rowIndex);
  //
  //       for (int colIndex = 1; colIndex < row.length; colIndex++) {
  //         String cellValue = '';
  //         if (row[colIndex] != null && row[colIndex]!.value != null) {
  //           cellValue = row[colIndex]!.value.toString().trim();
  //         }
  //         rowData.add(cellValue);
  //       }
  //
  //       // Only add rows that have at least one non-empty cell
  //       if (rowData.any((cell) => cell.isNotEmpty)) {
  //         allRows.add(rowData);
  //       }
  //     }
  //
  //     if (allRows.isEmpty) {
  //       print("❌ Excel file appears to be empty");
  //       return null;
  //     }
  //
  //     print("📋 Found ${allRows.length} non-empty rows in Excel file");
  //
  //     // Get headers from first row
  //     List<String> headers = allRows[0].map((h) => h.trim()).toList();
  //
  //     // Remove empty headers from the end
  //     while (headers.isNotEmpty && headers.last.isEmpty) {
  //       headers.removeLast();
  //     }
  //
  //     print("📌 Headers found: $headers");
  //
  //     // Process data rows
  //     List<Map<String, dynamic>> jsonList = [];
  //     int successfulRows = 0;
  //     int skippedRows = 0;
  //
  //     for (int i = 1; i < allRows.length; i++) {
  //       try {
  //         List<String> values = allRows[i];
  //
  //         // Check if row has any meaningful data
  //         if (values.take(headers.length).every((v) => v.trim().isEmpty)) {
  //           skippedRows++;
  //           continue;
  //         }
  //
  //         Map<String, dynamic> rowData = _createRowData(headers, values, i, fileName);
  //         jsonList.add(rowData);
  //         successfulRows++;
  //
  //       } catch (e) {
  //         print("⚠️  Error processing row ${i + 1}: $e");
  //         skippedRows++;
  //       }
  //     }
  //
  //     return _finalizeConversion(jsonList, successfulRows, skippedRows, fileName);
  //
  //   } catch (e) {
  //     print("❌ Error processing Excel content: $e");
  //     print("💡 Make sure the Excel file is not password protected");
  //     return null;
  //   }
  // }
  Future<String?> _processExcelContent(Uint8List bytes, String fileName) async {
    try {
      var excel = Excel.decodeBytes(bytes);

      if (excel.tables.isEmpty) {
        print("❌ No worksheets found in Excel file");
        return null;
      }

      // Use the first sheet
      String sheetName = excel.tables.keys.first;
      Sheet sheet = excel.tables[sheetName]!;

      print("📋 Processing worksheet: $sheetName");
      print("📊 Max rows: ${sheet.maxRows}");

      List<List<String>> allRows = [];

      // Convert all rows to string lists - safer approach
      for (int rowIndex = 0; rowIndex < sheet.maxRows; rowIndex++) {
        List<String> rowData = [];

        // Get the row first to determine column count
        List<Data?> row = sheet.row(rowIndex);

        // Process each cell in the row
        for (int colIndex = 0; colIndex < row.length; colIndex++) {
          String cellValue = '';

          // Safely get cell data
          try {
            if (row[colIndex] != null && row[colIndex]!.value != null) {
              cellValue = row[colIndex]!.value.toString().trim();
            }
          } catch (e) {
            // If we can't read the cell, leave it empty
            print("⚠️  Could not read cell at row $rowIndex, col $colIndex: $e");
            cellValue = '';
          }

          rowData.add(cellValue);
        }

        // Only add rows that have at least one non-empty cell
        if (rowData.any((cell) => cell.isNotEmpty)) {
          allRows.add(rowData);
        }
      }

      if (allRows.isEmpty) {
        print("❌ Excel file appears to be empty");
        return null;
      }

      print("📋 Found ${allRows.length} non-empty rows in Excel file");

      // Get headers from first row
      List<String> headers = allRows[0].map((h) => h.trim()).toList();

      // Remove empty headers from the end
      while (headers.isNotEmpty && headers.last.isEmpty) {
        headers.removeLast();
      }

      // Also remove empty headers from the beginning if needed
      while (headers.isNotEmpty && headers.first.isEmpty) {
        headers.removeAt(0);
        // Also remove the first column from all rows
        for (int i = 0; i < allRows.length; i++) {
          if (allRows[i].isNotEmpty) {
            allRows[i].removeAt(0);
          }
        }
      }

      print("📌 Headers found: $headers");
      print("📌 Headers count: ${headers.length}");

      // Process data rows
      List<Map<String, dynamic>> jsonList = [];
      int successfulRows = 0;
      int skippedRows = 0;

      for (int i = 1; i < allRows.length; i++) {
        try {
          List<String> values = List<String>.from(allRows[i]);

          // Check if row has any meaningful data
          if (values.take(headers.length).every((v) => v.trim().isEmpty)) {
            skippedRows++;
            continue;
          }

          print("📝 Processing row ${i + 1}: values count = ${values.length}, headers count = ${headers.length}");

          // Ensure values list matches headers length EXACTLY
          if (values.length < headers.length) {
            // Add empty strings for missing values
            values.addAll(List.filled(headers.length - values.length, ''));
          } else if (values.length > headers.length) {
            // Trim excess values
            values = values.sublist(0, headers.length);
          }

          // Double-check the lengths match
          if (values.length != headers.length) {
            print("⚠️  Length mismatch after adjustment: values=${values.length}, headers=${headers.length}");
            skippedRows++;
            continue;
          }

          // Now it's safe to call _createRowData
          Map<String, dynamic> rowData = _createRowData(headers, values, i, fileName);
          jsonList.add(rowData);
          successfulRows++;

        } catch (e) {
          print("⚠️  Error processing row ${i + 1}: $e");
          print("⚠️  Stack trace: ${StackTrace.current}");
          skippedRows++;
        }
      }

      return _finalizeConversion(jsonList, successfulRows, skippedRows, fileName);

    } catch (e) {
      print("❌ Error processing Excel content: $e");
      print("❌ Stack trace: ${StackTrace.current}");
      print("💡 Make sure the Excel file is not password protected");
      return null;
    }
  }

  Map<String, dynamic> _createRowData(
      List<String> headers,
      List<String> values,
      int rowIndex,
      String fileName,
      ) {
    Map<String, dynamic> data = {};

    // Add explicit bounds checking with detailed error info
    if (headers.length != values.length) {
      print("❌ CRITICAL: Headers length (${headers.length}) != Values length (${values.length})");
      print("❌ Headers: $headers");
      print("❌ Values: $values");
      throw ArgumentError("Headers and values length mismatch");
    }

    for (int i = 0; i < headers.length; i++) {
      // This should now be safe since we verified lengths match
      String value = values[i];
      data[headers[i]] = value;
    }

    // Optionally add metadata
    data['rowIndex'] = rowIndex + 1;
    data['sourceFile'] = fileName;

    return data;
  }


  String? _finalizeConversion(List<Map<String, dynamic>> jsonList, int successfulRows, int skippedRows, String fileName) {
    // Validate required columns
    // if (jsonList.isNotEmpty) {
    //   _validateRequiredColumns(jsonList[0].keys.toList());
    // }

    print("✅ Successfully processed $successfulRows rows");
    if (skippedRows > 0) {
      print("⚠️  Skipped $skippedRows empty or invalid rows");
    }

    if (jsonList.isEmpty) {
      print("❌ No valid data rows found in file");
      return null;
    }

    String jsonResult = jsonEncode(jsonList);
    print("🎉 File conversion completed successfully!");
    print("📄 Generated JSON with ${jsonList.length} records");

    return jsonResult;
  }

  void _validateRequiredColumns(List<String> headers) {
    List<String> requiredColumns = ['district', 'panchayath', 'wardname'];
    List<String> missingColumns = [];

    for (String required in requiredColumns) {
      bool found = headers.any((h) => h.toLowerCase() == required.toLowerCase());
      if (!found) {
        missingColumns.add(required);
      }
    }

    if (missingColumns.isNotEmpty) {
      print("⚠️  Warning: Missing recommended columns: $missingColumns");
      print("📋 Available columns: $headers");
      print("💡 You can still proceed, but make sure your column names match your data needs");
    }
  }

  List<String> _parseCsvLine(String line) {
    List<String> result = [];
    bool inQuotes = false;
    String currentField = '';

    for (int i = 0; i < line.length; i++) {
      String char = line[i];

      if (char == '"') {
        if (inQuotes && i + 1 < line.length && line[i + 1] == '"') {
          // Escaped quote (double quote within quoted field)
          currentField += '"';
          i++; // Skip the next quote
        } else {
          // Toggle quote state
          inQuotes = !inQuotes;
        }
      } else if (char == ',' && !inQuotes) {
        // End of field
        result.add(currentField);
        currentField = '';
      } else {
        currentField += char;
      }
    }

    // Add the last field
    result.add(currentField);

    return result;
  }

  // Method to validate file structure before processing
  Future<bool> validateFileStructure() async {
    FilePickerResult? file = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv', 'xlsx', 'xls'],
      withData: true,
    );

    if (file == null || file.files.isEmpty || file.files.single.bytes == null) {
      return false;
    }

    try {
      var bytes = file.files.single.bytes!;
      String fileName = file.files.single.name;
      String fileExtension = fileName.toLowerCase().split('.').last;

      print("🔍 File Validation Results:");
      print("📄 File: $fileName");
      print("📋 File type: ${fileExtension.toUpperCase()}");

      List<String> headers = [];

      if (fileExtension == 'csv') {
        String csvContent = utf8.decode(bytes);
        List<String> lines = csvContent.split('\n');

        if (lines.isEmpty) return false;

        headers = _parseCsvLine(lines[0]);
        print("📊 Total lines: ${lines.length}");

      } else if (fileExtension == 'xlsx' || fileExtension == 'xls') {
        var excel = Excel.decodeBytes(bytes);

        if (excel.tables.isEmpty) return false;

        String sheetName = excel.tables.keys.first;
        Sheet sheet = excel.tables[sheetName]!;

        print("📋 Worksheet: $sheetName");
        print("📊 Max rows: ${sheet.maxRows}");

        // Get headers from first row
        if (sheet.maxRows > 0) {
          List<Data?> firstRow = sheet.row(0);
          for (int colIndex = 0; colIndex < firstRow.length; colIndex++) {
            String cellValue = '';
            if (firstRow[colIndex] != null && firstRow[colIndex]!.value != null) {
              cellValue = firstRow[colIndex]!.value.toString().trim();
            }
            headers.add(cellValue);
          }
        }

        // Remove empty headers from the end
        while (headers.isNotEmpty && headers.last.isEmpty) {
          headers.removeLast();
        }
      }

      print("📋 Headers: $headers");
      print("📏 Number of columns: ${headers.length}");

      // Check for required columns
      List<String> requiredColumns = ['district', 'panchayath', 'wardname'];
      for (String required in requiredColumns) {
        bool found = headers.any((h) => h.toLowerCase() == required.toLowerCase());
        print("${found ? '✅' : '❌'} $required: ${found ? 'Found' : 'Missing'}");
      }

      return true;
    } catch (e) {
      print("❌ Validation failed: $e");
      return false;
    }
  }

  // Legacy method for backward compatibility
  Future<String?> convertCsv() async {
    print("📢 Note: convertCsv() is deprecated. Use convertFile() for both CSV and Excel support.");
    return await convertFile();
  }
}


