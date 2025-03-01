// import 'dart:collection';
// import 'dart:convert';
// import 'dart:math';
//
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:csv/csv.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
//
// Future<void> bulkAddEnquiriesToFirestore(
//     BuildContext context,
//     List<Map<String, dynamic>> enquiriesData,
//     String route,
//     String region,
//     String regionId,
//     String userName,
//     String userId,
//     String userPhone,
//     String loginUserType) async {
//
//   // Show a loading indicator
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (BuildContext context) {
//       return Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             CircularProgressIndicator(),
//             SizedBox(height: 16),
//             Text('Adding enquiries: 0/${enquiriesData.length}',
//                 style: TextStyle(color: Colors.white)),
//           ],
//         ),
//       );
//     },
//   );
//
//   int successCount = 0;
//   int failureCount = 0;
//   List<String> failedIds = [];
//
//   // Processing batch size - Firebase recommends 500 or fewer
//   const int batchSize = 100;
//   int currentBatch = 0;
//
//   try {
//     // Process in batches to avoid overloading Firestore
//     while (currentBatch * batchSize < enquiriesData.length) {
//       int startIndex = currentBatch * batchSize;
//       int endIndex = min((currentBatch + 1) * batchSize, enquiriesData.length);
//       List<Map<String, dynamic>> currentBatchData =
//       enquiriesData.sublist(startIndex, endIndex);
//
//       List<Future> futures = [];
//
//       for (int i = 0; i < currentBatchData.length; i++) {
//         int overallIndex = startIndex + i;
//         Map<String, dynamic> data = currentBatchData[i];
//
//         // Update progress dialog
//         if (context.mounted) {
//           Navigator.of(context).pop();
//           showDialog(
//             context: context,
//             barrierDismissible: false,
//             builder: (BuildContext context) {
//               return Center(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     CircularProgressIndicator(),
//                     SizedBox(height: 16),
//                     Text('Adding enquiries: $overallIndex/${enquiriesData.length}',
//                         style: TextStyle(color: Colors.white)),
//                   ],
//                 ),
//               );
//             },
//           );
//         }
//
//         // Generate document ID for new entries
//         String docId = await generateNewEnquiryId(region);
//
//         // Add to Firestore
//         futures.add(
//             addSingleEnquiry(
//               context,
//               route,
//               region,
//               regionId,
//               userName,
//               userId,
//               userPhone,
//               docId,
//               "Save",
//               "NEW",
//               loginUserType,
//               data,
//             ).then((_) {
//               successCount++;
//             }).catchError((error) {
//               failureCount++;
//               failedIds.add(docId);
//               print("Error adding enquiry $docId: $error");
//             })
//         );
//       }
//
//       // Wait for the current batch to complete
//       await Future.wait(futures);
//       currentBatch++;
//     }
//   } catch (e) {
//     print("Error in batch processing: $e");
//   } finally {
//     // Close the progress dialog
//     if (context.mounted) {
//       Navigator.of(context).pop();
//     }
//
//     // Show completion message
//     if (context.mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Bulk upload completed: $successCount added, $failureCount failed'),
//           backgroundColor: successCount > 0 ? Colors.green : Colors.red,
//           duration: Duration(seconds: 5),
//         ),
//       );
//
//       if (failureCount > 0) {
//         // Show a dialog with failed IDs for debugging
//         showDialog(
//           context: context,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               title: Text('Failed Entries'),
//               content: Container(
//                 width: double.maxFinite,
//                 height: 200,
//                 child: ListView(
//                   children: failedIds.map((id) => Text(id)).toList(),
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.of(context).pop(),
//                   child: Text('OK'),
//                 ),
//               ],
//             );
//           },
//         );
//       }
//     }
//   }
// }
//
// // Function to generate a new enquiry ID
// Future<String> generateNewEnquiryId(String region) async {
//   QuerySnapshot snapshot = await FirebaseFirestore.instance
//       .collection("ENQUIRIES")
//       .orderBy("ENQUIRY_ID", descending: true)
//       .limit(1)
//       .get();
//
//   String newId = "EN0001";
//
//   if (snapshot.docs.isNotEmpty) {
//     // Get the latest enquiry ID and increment
//     String lastId = snapshot.docs.first["ENQUIRY_ID"] ?? "EN0000";
//     String numPart = lastId.substring(2); // Extract the numeric part
//     int numValue = int.parse(numPart) + 1;
//     newId = "EN${numValue.toString().padLeft(4, '0')}";
//   }
//
//   return newId;
// }
//
// // Modified version of the original addEnquiry function to handle a data map input
// Future<void> addSingleEnquiry(
//     BuildContext context,
//     String route,
//     String region,
//     String regionId,
//     String userName,
//     String userId,
//     String userPhone,
//     String docId,
//     String addedType,
//     String fromWhere,
//     String loginUserType,
//     Map<String, dynamic> enquiryData) async {
//
//   print("entered to add enquiry: $docId");
//   HashMap<String, Object> enquiryMap = HashMap();
//   HashMap<String, Object> customerMap = HashMap();
//   DateTime now = DateTime.now();
//   String enquiryId = docId;
//   String customerId = "CT${docId.replaceFirst("EN", "")}";
//
//   // Convert the data map keys to match your original function's map
//   // Mapping from CSV/JSON format to your Firestore format
//   enquiryMap["NAME"] = enquiryData["name"] ?? "";
//   enquiryMap["PHONE"] = enquiryData["phone"] ?? "";
//   enquiryMap["EMAIL_ID"] = enquiryData["email"] ?? "";
//
//   // Handle boolean conversions
//   bool isBachelor = enquiryData["is_bachelor"] == "YES" || enquiryData["is_bachelor"] == true;
//   bool isExistingCustomer = enquiryData["is_existing_customer"] == "YES" || enquiryData["is_existing_customer"] == true;
//   bool isSameAsMobile = enquiryData["same_as_mobile"] == "YES" || enquiryData["same_as_mobile"] == true;
//   bool dndStatus = enquiryData["dnd_status"] == "YES" || enquiryData["dnd_status"] == true;
//
//   enquiryMap["CUSTOMER_BACHELOR"] = isBachelor ? "YES" : "NO";
//   enquiryMap["CUSTOMER_EXISTING_CUSTOMER"] = isExistingCustomer ? "YES" : "NO";
//   enquiryMap["SAME_AS_MOBILE"] = isSameAsMobile;
//
//   if (isSameAsMobile) {
//     enquiryMap["WHATSAPP_NUMBER"] = enquiryData["phone"] ?? "";
//   } else {
//     enquiryMap["WHATSAPP_NUMBER"] = enquiryData["whatsapp_number"] ?? "";
//   }
//
//   // Location information
//   enquiryMap["REGION"] = region;
//   enquiryMap["REGION_ID"] = regionId;
//   enquiryMap["ROUTE"] = route;
//   enquiryMap["STREET_NAME"] = enquiryData["street_name"] ?? "";
//   enquiryMap["MAIN_ROAD"] = enquiryData["main_road"] ?? "";
//   enquiryMap["LAND_MARK"] = enquiryData["landmark"] ?? "";
//   enquiryMap["BUILDING_NAME"] = enquiryData["building_name"] ?? "";
//   enquiryMap["BUILDING_NUMBER"] = enquiryData["building_number"] ?? "";
//
//   // Parse numeric values with fallbacks
//   enquiryMap["REQUIRED_BOTTLES"] = int.tryParse(enquiryData["required_bottles"]?.toString() ?? "0") ?? 0;
//   enquiryMap["FLOOR"] = enquiryData["floor"] ?? "";
//   enquiryMap["ROOM_NUMBER"] = enquiryData["room_number"] ?? "";
//   enquiryMap["NUMBER_OF_DISPENSER"] = int.tryParse(enquiryData["number_of_dispenser"]?.toString() ?? "0") ?? 0;
//
//   enquiryMap["DND_STATUS"] = dndStatus ? "YES" : "NO";
//   enquiryMap["REMARKS"] = enquiryData["remarks"] ?? "";
//   enquiryMap["DELIVERY_DAY"] = enquiryData["delivery_day"] ?? "";
//   enquiryMap["LOCATION"] = enquiryData["location"] ?? "";
//   enquiryMap["BOTTLE_PRIZE"] = double.tryParse(enquiryData["bottle_price"]?.toString() ?? "6.5") ?? 6.5;
//
//   enquiryMap["CURRENT_WEEKLY_CONSUMPTION"] = double.tryParse(enquiryData["current_weekly_consumption"]?.toString() ?? "0") ?? 0;
//   enquiryMap["CURRENT_PRIZE"] = double.tryParse(enquiryData["current_price"]?.toString() ?? "0") ?? 0;
//
//   // Location coordinates
//   enquiryMap["LATITUDE"] = double.tryParse(enquiryData["latitude"]?.toString() ?? "0") ?? 0;
//   enquiryMap["LONGITUDE"] = double.tryParse(enquiryData["longitude"]?.toString() ?? "0") ?? 0;
//   enquiryMap["BUILDING_LOCATION"] = enquiryData["building_location"] ?? "";
//   enquiryMap["CURRENT_SUPPLIER"] = enquiryData["current_supplier"] ?? "";
//
//   // Handle dates
//   DateTime followUpDate;
//   if (enquiryData["follow_up_date"] != null) {
//     try {
//       followUpDate = DateTime.parse(enquiryData["follow_up_date"]);
//     } catch (e) {
//       followUpDate = DateTime.now().add(Duration(days: 7)); // Default to a week from now
//     }
//   } else {
//     followUpDate = DateTime.now().add(Duration(days: 7));
//   }
//
//   enquiryMap["FOLLOW_UP_DATE"] = followUpDate;
//   enquiryMap["FOLLOW_UP_DATE_MILLIS"] = followUpDate.millisecondsSinceEpoch;
//
//   String customerCategory = enquiryData["customer_category"] ?? "Individual Customer";
//   enquiryMap["CUSTOMER_CATEGORY"] = customerCategory;
//
//   // Default fields for a new entry
//   enquiryMap["ENQUIRY_DATE"] = now;
//   enquiryMap["ENQUIRY_STATUS"] = "SAVED";
//   enquiryMap["FOLLOWUP_STATUS"] = "NOT_VIEWED";
//   enquiryMap["ENQUIRY_ID"] = enquiryId;
//   enquiryMap["CUSTOMER_ID"] = customerId;
//   enquiryMap["ADDED_DATE"] = now;
//   enquiryMap["ADDED_BY_ID"] = userId;
//   enquiryMap["ADDED_BY_NAME"] = userName;
//   enquiryMap["ADDED_BY_PHONE"] = userPhone;
//   enquiryMap["ADDED_ADMIN_TYPE"] = loginUserType;
//   enquiryMap["ADDED_BY_DATE"] = now;
//   enquiryMap["ADDED_BY_DATE_MILLIS"] = now.millisecondsSinceEpoch;
//
//   // Create followup history entry
//   Map<String, dynamic> newFollowUp = {
//     "ADDED_DATE_MILLI": now.millisecondsSinceEpoch,
//     "ADDED_DATE": now,
//     "DATE": followUpDate,
//     "DATE_MILLI": followUpDate.millisecondsSinceEpoch,
//     "REMARKS": enquiryData["remarks"] ?? "",
//   };
//   enquiryMap["FOLLOWUP_HISTORY"] = FieldValue.arrayUnion([newFollowUp]);
//
//   // Handle customer category specific fields
//   switch (customerCategory) {
//     case "Corporate Customer":
//       enquiryMap["AUTHORITY_NAME"] = enquiryData["authority_name"] ?? "";
//       enquiryMap["DESIGNATION"] = enquiryData["designation"] ?? "";
//       enquiryMap["STAFF_PHONE"] = enquiryData["staff_phone"] ?? "";
//       enquiryMap["CREDIT_LIMIT"] = enquiryData["credit_limit"] ?? "";
//       enquiryMap["PAYMENT_MODE"] = enquiryData["payment_mode"] ?? "Cash";
//       enquiryMap["PAYMENT_TERM"] = enquiryData["payment_term"] ?? "Immediate";
//       break;
//     case "Shop":
//       enquiryMap["AUTHORITY_NAME"] = enquiryData["authority_name"] ?? "";
//       enquiryMap["DESIGNATION"] = enquiryData["designation"] ?? "";
//       enquiryMap["STAFF_PHONE"] = enquiryData["staff_phone"] ?? "";
//       break;
//     default:
//       break;
//   }
//
//   // Customer map creation (similar to enquiry map but with a few differences)
//   customerMap["NAME"] = enquiryData["name"] ?? "";
//   customerMap["NAME_SEARCH"] = (enquiryData["name"] ?? "").toLowerCase();
//   customerMap["PHONE"] = enquiryData["phone"] ?? "";
//   customerMap["EMAIL_ID"] = enquiryData["email"] ?? "";
//   customerMap["BACHELOR"] = isBachelor ? "YES" : "NO";
//   customerMap["EXISTING_CUSTOMER"] = isExistingCustomer ? "YES" : "NO";
//   customerMap["SAME_AS_MOBILE"] = isSameAsMobile;
//
//   if (isSameAsMobile) {
//     customerMap["WHATSAPP_NUMBER"] = enquiryData["phone"] ?? "";
//   } else {
//     customerMap["WHATSAPP_NUMBER"] = enquiryData["whatsapp_number"] ?? "";
//   }
//
//   customerMap["REGION"] = region;
//   customerMap["REGION_ID"] = regionId;
//   customerMap["ROUTE"] = route;
//   customerMap["STREET_NAME"] = enquiryData["street_name"] ?? "";
//   customerMap["MAIN_ROAD"] = enquiryData["main_road"] ?? "";
//   customerMap["LAND_MARK"] = enquiryData["landmark"] ?? "";
//   customerMap["BUILDING_NAME"] = enquiryData["building_name"] ?? "";
//   customerMap["BUILDING_NAME_SEARCH"] = (enquiryData["building_name"] ?? "").toLowerCase();
//   customerMap["BUILDING_NUMBER"] = enquiryData["building_number"] ?? "";
//   customerMap["REQUIRED_BOTTLES"] = int.tryParse(enquiryData["required_bottles"]?.toString() ?? "0") ?? 0;
//   customerMap["FLOOR"] = enquiryData["floor"] ?? "";
//   customerMap["ROOM_NUMBER"] = enquiryData["room_number"] ?? "";
//   customerMap["NUMBER_OF_DISPENSER"] = int.tryParse(enquiryData["number_of_dispenser"]?.toString() ?? "0") ?? 0;
//   customerMap["DND_STATUS"] = dndStatus ? "YES" : "NO";
//   customerMap["REMARKS"] = enquiryData["remarks"] ?? "";
//   customerMap["DELIVERY_DAY"] = enquiryData["delivery_day"] ?? "";
//   customerMap["LOCATION"] = enquiryData["location"] ?? "";
//   customerMap["BOTTLE_PRIZE"] = double.tryParse(enquiryData["bottle_price"]?.toString() ?? "6.5") ?? 6.5;
//   customerMap["CURRENT_WEEKLY_CONSUMPTION"] = double.tryParse(enquiryData["current_weekly_consumption"]?.toString() ?? "0") ?? 0;
//   customerMap["CURRENT_PRIZE"] = double.tryParse(enquiryData["current_price"]?.toString() ?? "0") ?? 0;
//   customerMap["LATITUDE"] = double.tryParse(enquiryData["latitude"]?.toString() ?? "0") ?? 0;
//   customerMap["LONGITUDE"] = double.tryParse(enquiryData["longitude"]?.toString() ?? "0") ?? 0;
//   customerMap["BUILDING_LOCATION"] = enquiryData["building_location"] ?? "";
//   customerMap["CURRENT_SUPPLIER"] = enquiryData["current_supplier"] ?? "";
//   customerMap["FOLLOW_UP_DATE"] = followUpDate;
//   customerMap["FOLLOW_UP_DATE_MILLIS"] = followUpDate.millisecondsSinceEpoch;
//   customerMap["CUSTOMER_CATEGORY"] = customerCategory;
//
//   // Customer-specific fields
//   customerMap["ENQUIRY_ID"] = enquiryId;
//   customerMap["ENQUIRY_DATE"] = now;
//   customerMap["CUSTOMER_STATUS"] = "ACTIVE";
//   customerMap["CUSTOMER_ID"] = customerId;
//   customerMap["ADDED_DATE"] = now;
//   customerMap["ADDED_BY_ID"] = userId;
//   customerMap["ADDED_BY_NAME"] = userName;
//   customerMap["ADDED_BY_PHONE"] = userPhone;
//   customerMap["ADDED_ADMIN_TYPE"] = loginUserType;
//   customerMap["ADDED_BY_DATE"] = now;
//   customerMap["ADDED_BY_DATE_MILLIS"] = now.millisecondsSinceEpoch;
//
//   // Write to Firestore
//   final db = FirebaseFirestore.instance;
//   await db.collection("CUSTOMERS").doc(customerId).set(customerMap, SetOptions(merge: true));
//   await db.collection("ENQUIRIES").doc(enquiryId).set(enquiryMap, SetOptions(merge: true));
// }
//
// // Sample usage to import data from CSV
// Future<void> importFromCsv(
//     BuildContext context,
//     String route,
//     String region,
//     String regionId,
//     String userName,
//     String userId,
//     String userPhone,
//     String loginUserType) async {
//
//   try {
//     // Pick file
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['csv'],
//     );
//
//     if (result == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('No file selected')),
//       );
//       return;
//     }
//
//     // Read file
//     final input = result.files.single.bytes!;
//     final csv = utf8.decode(input);
//
//     // Parse CSV
//     List<List<dynamic>> rowsAsListOfValues =
//     const CsvToListConverter().convert(csv);
//
//     // Get headers from first row
//     List<String> headers = rowsAsListOfValues[0].map((header) => header.toString()).toList();
//
//     // Convert to List of Maps
//     List<Map<String, dynamic>> data = [];
//     for (int i = 1; i < rowsAsListOfValues.length; i++) {
//       Map<String, dynamic> rowData = {};
//       for (int j = 0; j < headers.length; j++) {
//         if (j < rowsAsListOfValues[i].length) {
//           rowData[headers[j]] = rowsAsListOfValues[i][j];
//         }
//       }
//       data.add(rowData);
//     }
//
//     // Upload to Firestore
//     await bulkAddEnquiriesToFirestore(
//       context,
//       data,
//       route,
//       region,
//       regionId,
//       userName,
//       userId,
//       userPhone,
//       loginUserType,
//     );
//
//   } catch (e) {
//     print("Error importing CSV: $e");
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Error importing CSV: $e')),
//     );
//   }
// }
//
// // Sample usage for importing from JSON
// Future<void> importFromJson(
//     BuildContext context,
//     String route,
//     String region,
//     String regionId,
//     String userName,
//     String userId,
//     String userPhone,
//     String loginUserType) async {
//
//   try {
//     // Pick file
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['json'],
//     );
//
//     if (result == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('No file selected')),
//       );
//       return;
//     }
//
//     // Read file
//     final input = result.files.single.bytes!;
//     final jsonString = utf8.decode(input);
//
//     // Parse JSON
//     List<dynamic> jsonData = jsonDecode(jsonString);
//     List<Map<String, dynamic>> data =
//     jsonData.map((item) => Map<String, dynamic>.from(item)).toList();
//
//     // Upload to Firestore
//     await bulkAddEnquiriesToFirestore(
//       context,
//       data,
//       route,
//       region,
//       regionId,
//       userName,
//       userId,
//       userPhone,
//       loginUserType,
//     );
//
//   } catch (e) {
//     print("Error importing JSON: $e");
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Error importing JSON: $e')),
//     );
//   }
// }
//
// // UI for bulk import feature
// class BulkImportScreen extends StatelessWidget {
//   final String route;
//   final String region;
//   final String regionId;
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String loginUserType;
//
//   const BulkImportScreen({
//     Key? key,
//     required this.route,
//     required this.region,
//     required this.regionId,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.loginUserType,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Bulk Import Data'),
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 'Import data from CSV or JSON file',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 32),
//               ElevatedButton.icon(
//                 icon: Icon(Icons.file_upload),
//                 label: Text('Import from CSV'),
//                 onPressed: () {
//                   importFromCsv(
//                     context,
//                     route,
//                     region,
//                     regionId,
//                     userName,
//                     userId,
//                     userPhone,
//                     loginUserType,
//                   );
//                 },
//               ),
//               SizedBox(height: 16),
//               ElevatedButton.icon(
//                 icon: Icon(Icons.file_upload),
//                 label: Text('Import from JSON'),
//                 onPressed: () {
//                   importFromJson(
//                     context,
//                     route,
//                     region,
//                     regionId,
//                     userName,
//                     userId,
//                     userPhone,
//                     loginUserType,
//                   );
//                 },
//               ),
//               SizedBox(height: 32),
//               Text(
//                 'CSV/JSON Format Requirements:',
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               Text(
//                 '• Column names should match the field names used in the app\n'
//                     '• Required fields: name, phone, building_name, required_bottles\n'
//                     '• Boolean fields should use "YES"/"NO" values',
//                 style: TextStyle(fontSize: 12),
//               ),
//               SizedBox(height: 32),
//               TextButton(
//                 onPressed: () {
//                   // Generate sample CSV template
//                   generateAndDownloadTemplate(context);
//                 },
//                 child: Text('Download Sample Template'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void generateAndDownloadTemplate(BuildContext context) {
//     // Generate sample template data
//     final headers = [
//       'name', 'phone', 'email', 'is_bachelor', 'is_existing_customer',
//       'same_as_mobile', 'whatsapp_number', 'street_name', 'main_road',
//       'landmark', 'building_name', 'building_number', 'required_bottles',
//       'floor', 'room_number', 'number_of_dispenser', 'dnd_status',
//       'remarks', 'delivery_day', 'location', 'bottle_price',
//       'current_weekly_consumption', 'current_price', 'current_supplier',
//       'customer_category'
//     ];
//
//     final sample = [
//       'John Doe', '1234567890', 'john@example.com', 'NO', 'NO',
//       'YES', '', 'Main Street', 'Highway 1', 'Near Park', 'Building A',
//       '101', '5', '3', '301', '1', 'NO', 'New customer', 'Monday',
//       'Downtown', '6.5', '10', '7', 'ABC Supplier', 'Individual Customer'
//     ];
//
//     // Convert to CSV
//     String csv = const ListToCsvConverter().convert([headers, sample]);
//
//     // Save file (this is a web-only implementation - for mobile you'd need to use a different approach)
//     if (kIsWeb) {
//       final bytes = utf8.encode(csv);
//       final blob = html.Blob([bytes]);
//       final url = html.Url.createObjectUrlFromBlob(blob);
//       final anchor = html.AnchorElement(href: url)
//         ..setAttribute('download', 'enquiry_template.csv')
//         ..click();
//       html.Url.revokeObjectUrl(url);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Template download only available on web platform')),
//       );
//     }
//   }
// }