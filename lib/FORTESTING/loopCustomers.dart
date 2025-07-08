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
      } else if (fileExtension == 'xlsx' || fileExtension == 'xls') {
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

      for (int i = 1; i < lines.length; i++) {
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

      // Convert all rows to string lists
      for (int rowIndex = 5; rowIndex < sheet.maxRows; rowIndex++) {
        List<String> rowData = [];

        // Get the row data
        List<Data?> row = sheet.row(rowIndex);

        for (int colIndex = 1; colIndex < row.length; colIndex++) {
          String cellValue = '';
          if (row[colIndex] != null && row[colIndex]!.value != null) {
            cellValue = row[colIndex]!.value.toString().trim();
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

      print("📌 Headers found: $headers");

      // Process data rows
      List<Map<String, dynamic>> jsonList = [];
      int successfulRows = 0;
      int skippedRows = 0;

      for (int i = 1; i < allRows.length; i++) {
        try {
          List<String> values = allRows[i];

          // Check if row has any meaningful data
          if (values.take(headers.length).every((v) => v.trim().isEmpty)) {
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
      print("❌ Error processing Excel content: $e");
      print("💡 Make sure the Excel file is not password protected");
      return null;
    }
  }

  Map<String, dynamic> _createRowData(List<String> headers, List<String> values, int rowIndex, String fileName) {
    Map<String, dynamic> rowData = {};

    for (int j = 0; j < headers.length; j++) {
      String key = headers[j].isNotEmpty ? headers[j] : 'column_$j';
      String value = j < values.length ? values[j].trim() : '';
      rowData[key] = value;
    }

    // Add row metadata
    rowData['_row_number'] = rowIndex;
    rowData['_source_file'] = fileName;

    return rowData;
  }

  String? _finalizeConversion(List<Map<String, dynamic>> jsonList, int successfulRows, int skippedRows, String fileName) {
    // Validate required columns
    if (jsonList.isNotEmpty) {
      _validateRequiredColumns(jsonList[0].keys.toList());
    }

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


// Future<void> importCustomerData2(BuildContext context) async {
//   // Show loading dialog
//   final db = FirebaseFirestore.instance;
//
//   FileConverter converter = FileConverter();
//
// // Convert any supported file type
//   String? jsonResult = await converter.convertFile();
//
//
//   if (jsonResult != null) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => const Center(child: CircularProgressIndicator()),
//     );
//     try {
//       List<dynamic> dataList = jsonDecode(jsonResult);
//       int i = 1;
//       for (var data in dataList) {
//         i++;
//         if (data is! Map<String, dynamic>) {
//           print("Invalid data format, skipping");
//           continue;
//         }
//
//         Map<String, dynamic> excelData={};
//         Map<String, dynamic> productsMap = {};
//         String timestamp =( DateTime.now().millisecondsSinceEpoch + i).toString();
//         String? route = (data['ROUTE'] ?? '').toString();
//         String? code = (data['CODE'] ?? '').toString();
//         String? customerName = (data['CUST.NAME'] ?? '').toString();
//         String? customerPhone = (data['MOBILE #'] ?? '').toString();
//         String? buildingNumber = (data['BLD.NO'] ?? '').toString();
//         String? floor = (data['FLR'] ?? '').toString();
//         String? room = (data['ROOM#'] ?? '').toString();
//         int? dsrBottle = (data['BT'] ?? 0);
//         int? depositBottle = (data['BD'] ?? 0);
//         int? facilityBottle = (data['BN'] ?? 0);
//
//         int? minidispensorDeposit = (data['DD'] ?? 0);
//         int? minidispensorFacility = (data['DN'] ?? 0);
//
//         int? coolerDeposit = (data['CD'] ?? 0);
//         int? coolerFacility = (data['CN'] ?? 0);
//
//         int? pumbDeposit = (data['PD'] ?? 0);
//         int? pumbFacility = (data['PN'] ?? 0);
//
//
//   //       List<ProductModel>dispensorList=[];
//   //       if(minidispensorDeposit!=0){
//   //         dispensorList.add( ProductModel("1747819536664",'','Fresh Mini Water Dispenser',
//   //             350,minidispensorDeposit!,false,'Sale','Accessories',0,0,'Dubai',
//   //             TextEditingController.fromValue(0),
//   //
//   //
//   //
//   //
//   //
//   //
//   //
//   //
//   //         ));
//   //       }
//   //       if(minidispensorFacility!=0){
//   //         dispensorList.add( ProductModel("1747819536664",'','Fresh Mini Water Dispenser',
//   //             350,minidispensorFacility!,false,'Facility','Accessories',0,0,'Dubai'));
//   //       }
//   //
//   //       List<ProductModel>coolerList=[];
//   //       if(coolerFacility!=0){
//   //         coolerList.add( ProductModel("1747819277742",'','Fresh Hot & Cool Dispenser',
//   //             30,coolerDeposit!,false,'Facility','Accessories',0,0,'Dubai'));
//   //       }
//   //       if(coolerDeposit!=0){
//   //         coolerList.add( ProductModel("1747819277742",'','Fresh Hot & Cool Dispenser',
//   //             30,coolerDeposit!,false,'Sale','Accessories',0,0,'Dubai'));
//   //       }
//   //       List<ProductModel>pumbList=[];
//   //
//   //       if(pumbDeposit!=0){
//   //         pumbList.add( ProductModel("1747819407171",'',' Fresh Manual Pump',
//   //             15,minidispensorFacility!,false,'Sale','Accessories',0,0,'Dubai'));
//   //       }
//   //
//   //       if(pumbFacility!=0){
//   //         pumbList.add( ProductModel("1747819407171",'',' Fresh Manual Pump',
//   //             15,minidispensorFacility!,false,'Facility','Accessories',0,0,'Dubai'));
//   //       }
//   //
//   //       List<ProductModel>productsList=dispensorList+coolerList+pumbList;
//   //
//   //       for (var item in productsList) {
//   //         productsMap[item.productName] = {
//   //           'PRODUCT_ID': item.productId,
//   //           'NAME': item.productName,
//   //           'PRICE': item.price,
//   //           'IMAGE_URL': item.productImage,
//   //           'QUANTITY': item.salesCount,
//   //           'PLAN': item.plans,
//   //           'CATEGORY': item.productCategory,
//   //         };
//   //       }
//   //
//   //
//   //       String? location = (data['LOCAT.'] ?? '');
//   //       String? buildingName =i % 2 == 0 ? "ABC" : "XYZ" ;
//   //       String? buildingId =i % 2 == 0 ? "BgqoM5nnHoPTjP1d3B6rP" : "Bif8KdzxZB3QjIfk28Rtj" ;
//   //       double totalFiveGallonPrice=depositBottle!*20+facilityBottle!*6.5;
//   //
//   //
//   //
//   //       excelData={
//   //         "CUSTOMER_ID": "CT$timestamp",
//   //         "CUSTOMER_NAME": customerName,
//   //         "CUSTOMER_PHONE":customerPhone,
//   //         "EMAIL": "user$i@example.com",
//   //         "BACHELOR": i % 2 == 0 ? "YES" : "NO",
//   //         "SECTION": i % 2 == 0 ? "Section A" : "Section B",
//   //         "EXISTING_CUSTOMER": "NO",
//   //         "SAME_AS_MOBILE": i % 2 == 0 ? "YES" : "NO",
//   //         "DND_STATUS": i % 2 == 0 ? "YES" : "NO",
//   //         'DSR_BOTTLES': dsrBottle,
//   //         'BUILDING_NAME': buildingName,
//   //         'BUILDING_ID': buildingId,
//   //         "BUILDING_NUMBER":buildingNumber,
//   //         "LOCATION": location,
//   //         "REQUIRED_BOTTLES": dsrBottle,  // Store as integer// Store as integer
//   //         "FLOOR": floor,
//   //         "ROOM_NUMBER": room,
//   //         "ROUTE_NUMBER":'101',
//   //         "REGION":'Dubai',
//   //         "REGION_ID":'1739871714485000',
//   //         "FOLLOWUP_STATUS": 'NOT_VIEWED',
//   //         "RECENTLY_ADDED": 'YES',
//   //         "VACATION_STATUS": 'YES',
//   //         "CUSTOMER_STATUS": 'ACTIVE',
//   //         "CUSTOMER_PRICE": 6.5,
//   //         "REMARKS": i % 3 == 0 ? "Existing customer" : "New customer",
//   //         "DELIVERY_DAY": ["Monday", "Tuesday", "Wednesday", "Friday","Thursday", "Saturday","Sunday"][i % 5],
//   //         "CUSTOMER_CATEGORY": ["Residence Customer", "Watchman", "Corporate Customer", "Shop"][i % 4], // Fixed index
//   //      "FIVE_GALLON_BOTTLE":{
//   //      "DEPOSIT":depositBottle,
//   //      "FACILITY":facilityBottle,
//   //      "TOTAL_PRICE":totalFiveGallonPrice,
//   //       "TOTAL_COUNT":depositBottle+facilityBottle,
//   //     "DEPOSIT_PRICE":20,
//   //     "FACILITY_PRICE":6.5,
//   // },
//   //         "PRODUCTS":productsMap,
//   //       };
//   //
//   //       db.collection("TEST_CUST").doc(timestamp).set(excelData);
//   //
//   //       print("code:   $code");
//   //       print("route:   $route");
//   //
//   //     }
//   //   } catch (e) {
//   //     print("Error processing JSON data: $e");
//   //   }
//   // } else {
//   //   print("File picking canceled.");
//   // }
//
//   // Dismiss loading dialog
//   Navigator.of(context, rootNavigator: true).pop();
// }
//
// // Future<void> importCustomerData(BuildContext context) async {
// //   final db = FirebaseFirestore.instance;
// //   FileConverter converter = FileConverter();
// //
// //   String? jsonResult = await converter.convertFile();
// //
// //   if (jsonResult != null) {
// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (context) => const Center(child: CircularProgressIndicator()),
// //     );
// //
// //     try {
// //       List<dynamic> dataList = jsonDecode(jsonResult);
// //       int i = 1;
// //
// //       for (var data in dataList) {
// //         i++;
// //         if (data is! Map<String, dynamic>) {
// //           print("Invalid data format, skipping");
// //           continue;
// //         }
// //
// //         Map<String, dynamic> excelData = {};
// //         Map<String, dynamic> productsMap = {};
// //
// //         String timestamp = (DateTime.now().millisecondsSinceEpoch + i).toString();
// //         String? route = (data['ROUTE'] ?? '').toString();
// //         String? code = (data['CODE'] ?? '').toString();
// //         String? customerName = (data['CUST.NAME'] ?? '').toString();
// //         String? customerPhone = (data['MOBILE #'] ?? '').toString();
// //         String? buildingNumber = (data['BLD.NO'] ?? '').toString();
// //         String? floor = (data['FLR'] ?? '').toString();
// //         String? room = (data['ROOM#'] ?? '').toString();
// //
// //         // int depositBottle = (data['BD'] ?? 0).toInt();
// //         // int facilityBottle = (data['BN'] ?? 0).toInt();
// //         // int dsrBottle = (data['BT'] ?? 0).toInt();
// //         //
// //         // int minidispensorDeposit = (data['DD'] ?? 0).toInt();
// //         // int minidispensorFacility = (data['DN'] ?? 0).toInt();
// //         // int coolerDeposit = (data['CD'] ?? 0).toInt();
// //         // int coolerFacility = (data['CN'] ?? 0).toInt();
// //         // int pumbDeposit = (data['PD'] ?? 0).toInt();
// //         // int pumbFacility = (data['PN'] ?? 0).toInt();
// //
// //
// //         int depositBottle = int.tryParse(data['BD'].toString()) ?? 0;
// //         int facilityBottle = int.tryParse(data['BN'].toString()) ?? 0;
// //         int dsrBottle = int.tryParse(data['BT'].toString()) ?? 0;
// //
// //         int minidispensorDeposit = int.tryParse(data['DD'].toString()) ?? 0;
// //         int minidispensorFacility = int.tryParse(data['DN'].toString()) ?? 0;
// //         int coolerDeposit = int.tryParse(data['CD'].toString()) ?? 0;
// //         int coolerFacility = int.tryParse(data['CN'].toString()) ?? 0;
// //         int pumbDeposit = int.tryParse(data['PD'].toString()) ?? 0;
// //         int pumbFacility = int.tryParse(data['PN'].toString()) ?? 0;
// //
// //         List<ProductModel> productsList = [];
// //
// //         if (minidispensorDeposit != 0) {
// //           productsList.add(ProductModel(
// //               "1747819536664", '', 'Fresh Mini Water Dispenser',
// //               350, minidispensorDeposit, false, 'Sale', 'Accessories', 0, 0, 'Dubai'));
// //         }
// //         if (minidispensorFacility != 0) {
// //           productsList.add(ProductModel(
// //               "1747819536664", '', 'Fresh Mini Water Dispenser',
// //               350, minidispensorFacility, false, 'Facility', 'Accessories', 0, 0, 'Dubai'));
// //         }
// //
// //         if (coolerDeposit != 0) {
// //           productsList.add(ProductModel(
// //               "1747819277742", '', 'Fresh Hot & Cool Dispenser',
// //               30, coolerDeposit, false, 'Sale', 'Accessories', 0, 0, 'Dubai'));
// //         }
// //         if (coolerFacility != 0) {
// //           productsList.add(ProductModel(
// //               "1747819277742", '', 'Fresh Hot & Cool Dispenser',
// //               30, coolerFacility, false, 'Facility', 'Accessories', 0, 0, 'Dubai'));
// //         }
// //
// //         if (pumbDeposit != 0) {
// //           productsList.add(ProductModel(
// //               "1747819407171", '', ' Fresh Manual Pump',
// //               15, pumbDeposit, false, 'Sale', 'Accessories', 0, 0, 'Dubai'));
// //         }
// //         if (pumbFacility != 0) {
// //           productsList.add(ProductModel(
// //               "1747819407171", '', ' Fresh Manual Pump',
// //               15, pumbFacility, false, 'Facility', 'Accessories', 0, 0, 'Dubai'));
// //         }
// //
// //         for (var item in productsList) {
// //           productsMap[item.productName] = {
// //             'PRODUCT_ID': item.productId,
// //             'NAME': item.productName,
// //             'PRICE': item.price,
// //             'IMAGE_URL': item.productImage,
// //             'QUANTITY': item.salesCount,
// //             'PLAN': item.plans,
// //             'CATEGORY': item.productCategory,
// //           };
// //         }
// //
// //         String? location = data['LOCAT.'] ?? '';
// //         String? salesman = data['SUPR'] ?? '';
// //         String buildingName ="";
// //         String buildingId ="";
// //         String section ="";
// //         double totalFiveGallonPrice = depositBottle * 20 + facilityBottle * 6.5;
// //
// //
// //         if (salesman == "MUHAMMED NASEEM C") {
// //           List<Map<String, String>> naseemBuildings = [
// //             {"name": "ABC", "id": "BgqoM5nnHoPTjP1d3B6rP", },
// //             {"name": "DEF", "id": "BdqoP2nnHoPTjP1d3B6rY", },
// //             {"name": "GHI", "id": "BfqoX7nnHoPTjP1d3B6rZ", },
// //             {"name": "JKL", "id": "BzqoM4nnHoPTjP1d3B6rT", },
// //             {"name": "MNO", "id": "BxqoQ8nnHoPTjP1d3B6rW", },
// //           ];
// //
// //           var selected = naseemBuildings[i % 5];
// //           buildingName = selected["name"]!;
// //           buildingId = selected["id"]!;
// //           section = "Section A";
// //         } else {
// //           List<Map<String, String>> buildingOptions = [
// //             {"name": "Sunset Residency", "id": "B001"},
// //             {"name": "Moonlight Towers", "id": "B002"},
// //             {"name": "Palm Heights", "id": "B003"},
// //             {"name": "Ocean View", "id": "B004"},
// //             {"name": "Golden Sands", "id": "B005"},
// //           ];
// //
// //           var selected = buildingOptions[i % 5];
// //           buildingName = selected["name"]!;
// //           buildingId = selected["id"]!;
// //           section = "Section B";
// //         }
// //
// //
// //
// //
// //         excelData = {
// //           "CUSTOMER_ID": "CT$timestamp",
// //           "CUSTOMER_NAME": customerName,
// //           "CUSTOMER_PHONE": customerPhone,
// //           "EMAIL": "user$i@example.com",
// //           "BACHELOR": i % 2 == 0 ? "YES" : "NO",
// //           "SECTION":section,
// //           "EXISTING_CUSTOMER": "NO",
// //           "SAME_AS_MOBILE": i % 2 == 0 ? "YES" : "NO",
// //           "DND_STATUS": i % 2 == 0 ? "YES" : "NO",
// //           "DSR_BOTTLES": dsrBottle,
// //           "BUILDING_NAME": buildingName,
// //           "BUILDING_ID": buildingId,
// //           "BUILDING_NUMBER": buildingNumber,
// //           "LOCATION": location,
// //           "REQUIRED_BOTTLES": dsrBottle,
// //           "FLOOR": floor,
// //           "ROOM_NUMBER": room,
// //           "ROUTE_NUMBER": '8181',
// //           "REGION": 'Dubai',
// //           "REGION_ID": '1739871714485000',
// //           "FOLLOWUP_STATUS": 'NOT_VIEWED',
// //           "RECENTLY_ADDED": 'YES',
// //           "VACATION_STATUS": 'YES',
// //           "CUSTOMER_STATUS": 'ACTIVE',
// //           "CUSTOMER_PRICE": 6.5,
// //           "REMARKS": i % 3 == 0 ? "Existing customer" : "New customer",
// //           // "DELIVERY_DAY": ["Monday", "Tuesday", "Wednesday", "Friday", "Thursday", "Saturday", "Sunday"][i % 5],
// //           "DELIVERY_DAY": 'Monday',
// //           "CUSTOMER_CATEGORY": ["Residence Customer", "Watchman", "Corporate Customer", "Shop"][i % 4],
// //           "FIVE_GALLON_BOTTLE": {
// //             "DEPOSIT": depositBottle,
// //             "FACILITY": facilityBottle,
// //             "TOTAL_PRICE": totalFiveGallonPrice,
// //             "TOTAL_COUNT": depositBottle + facilityBottle,
// //             "DEPOSIT_PRICE": 20,
// //             "FACILITY_PRICE": 6.5,
// //           },
// //           "PRODUCTS": productsMap,
// //           "LOOP_TYPE": "EXCEL",
// //           "LOOP_NUMBER": 4,
// //         };
// //
// //         await db.collection("CUSTOMERS").doc("CT$timestamp").set(excelData);
// //         print("code:   $code");
// //         print("route:   $route");
// //       }
// //     } catch (e) {
// //       print("Error processing JSON data: $e");
// //     } finally {
// //       Navigator.of(context, rootNavigator: true).pop(); // Dismiss dialog in both success/failure
// //     }
// //   } else {
// //     print("File picking canceled.");
// //   }
// // }
//
//
// Future<void> updateCustomerPhoneNumbersWithMerge() async {
//   final firestore = FirebaseFirestore.instance;
//
//   try {
//     // Fetch all customer documents
//     final snapshot = await firestore.collection('CUSTOMERS').get();
//
//     for (var doc in snapshot.docs) {
//       final docRef = doc.reference;
//
//       final customerPhone = doc.data().toString().contains('CUSTOMER_PHONE')
//           ? doc.get('CUSTOMER_PHONE')
//           : null;
//
//       if (customerPhone != null && customerPhone.toString().isNotEmpty) {
//         // Set the CUSTOMER_PHONE_NUMBERS array using merge to avoid overwriting other fields
//         await docRef.set({
//           'CUSTOMER_PHONE_NUMBERS': [customerPhone.toString()],
//         }, SetOptions(merge: true));
//
//         print('✅ Updatedddddddddddd ${doc.id}');
//       } else {
//         print('⏭️ Skipped ${doc.id} - CUSTOMER_PHONE missing');
//       }
//     }
//
//     print('🎉 All customer documents updated with merge.');
//   } catch (e) {
//     print('❌ Error: $e');
//   }
// }
//
// loopToChangeDeliveryDay(){
//   final db = FirebaseFirestore.instance;
//   db.collection("CUSTOMERS").where("LOOP_NUMBER", isEqualTo: 2).get().then((value) {
//     for (var doc in value.docs) {
//       Map<String, dynamic> data = doc.data();
//       String? deliveryDay = data["DELIVERY_DAY"];
//       if (deliveryDay != null && deliveryDay.isNotEmpty) {
//         // Update the delivery day to a new value
//         db.collection("CUSTOMERS").doc(doc.id).update({
//           "DELIVERY_DAY": "Wednesday" // Change to your desired day
//         }).then((_) {
//           print("Updated delivery day for ${data['CUSTOMER_NAME']} to Wednesday");
//         }).catchError((error) {
//           print("Failed to update delivery day: $error");
//         });
//       }
//     }
//   }).catchError((error) {
//     print("Failed to fetch customers: $error");
//   });
//
// }
//
//
// loopToChangeCorporateCustomerStatus(){
//   final db = FirebaseFirestore.instance;
//   db.collection("CUSTOMERS").where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer').get().then((value) {
//     for (var doc in value.docs) {
//       Map<String, dynamic> data = doc.data();
//       String? deliveryDay = data["DELIVERY_DAY"];
//       if (deliveryDay != null && deliveryDay.isNotEmpty) {
//         // Update the delivery day to a new value
//         db.collection("CUSTOMERS").doc(doc.id).update({
//           "CREDIT_CUSTOMER": "YES" // Change to your desired day
//         }).then((_) {
//           print("Updated delivery day for ${data['CUSTOMER_NAME']} to Wednesday");
//         }).catchError((error) {
//           print("Failed to update delivery day: $error");
//         });
//       }
//     }
//   }).catchError((error) {
//     print("Failed to fetch customers: $error");
//   });
//
// }