import 'dart:math';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Constants/myColors.dart';

class LoopScreen extends StatefulWidget {
  const LoopScreen({super.key});

  @override
  State<LoopScreen> createState() => _LoopScreenState();
}

class _LoopScreenState extends State<LoopScreen> {
  @override

  late List<Map<String, dynamic>> enquiriesData;

  @override
  void initState() {
    super.initState();
    enquiriesData = generateBulkData(30); // Initialize here
  }

  List<Map<String, dynamic>> generateBulkData(int count) {
    List<Map<String, dynamic>> data = [];
    for (int i = 1; i <= count; i++) {
      int timestamp = DateTime.now().millisecondsSinceEpoch + i; // Ensure unique ID
      data.add({
        "ENQUIRY_ID": "EN$timestamp",
        "CUSTOMER_ID": "CT$timestamp",
        "NAME": "User $i",
        "PHONE": "12345678${i.toString().padLeft(2, '0')}",
        "EMAIL": "user$i@example.com",
        "BACHELOR": i % 2 == 0 ? "YES" : "NO",
        "EXISTING_CUSTOMER": i % 3 == 0 ? "YES" : "NO",
        "SAME_AS_MOBILE": i % 2 == 0 ? "YES" : "NO",
        "DND_STATUS": i % 2 == 0 ? "YES" : "NO",
        "BUILDING_NAME": "Building ${["A", "B", "C", "D", "E","F","G","H","I"][i % 5]}",
        // "BUILDING_NAME": "Building ${["C",]}",
        "BUILDING_NUMBER": "$i" + "01",
        "REQUIRED_BOTTLES": i % 5 + 1,  // Store as integer
        "FLOOR": (i % 2 + 1).toString(),
        "ROOM_NUMBER": "$i" + "01",
        "ENQUIRY_STATUS": 'SAVED',
        "FOLLOWUP_STATUS": 'NOT_VIEWED',
          "RECENTLY_ADDED": 'YES',
          "VACATION_STATUS": 'YES',
        "BOTTLE_PRICE": 6.5,
        "LOCATION": i % 2 == 0 ? "Downtown" : "Uptown",
        "REMARKS": i % 3 == 0 ? "Existing customer" : "New customer",
        "DELIVERY_DAY": ["Monday", "Tuesday", "Wednesday", "Thursday", "Saturday","Sunday"][i % 5],
        "CUSTOMER_CATEGORY": ["Residence Customer", "Watchman", "Corporate Customer", "Shop"][i % 4], // Fixed index
      });
    }
    return data;
  }


  void importPredefinedData() async {
    // Show a loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    try {
      await bulkAddEnquiriesToFirestore(
        context,
        enquiriesData,
        '106', // Pass your current route
        'Abu Dhabi', // Pass your current region
        '1739871723728000', // Pass your current region ID
        'Fasil', // Pass the logged-in user's name
        '1740480391667', // Pass the logged-in user's ID
        '8590022047', // Pass the logged-in user's phone
        'SALESMAN', // Replace with logged-in user's type
      );

      // Success message will be shown by the function itself
    } catch (e) {
      // Close loading indicator
      Navigator.of(context).pop();

      // Show error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error during bulk import: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: ElevatedButton(
              style: const ButtonStyle(
                backgroundColor:WidgetStatePropertyAll(Color(0xffFF0000))
              ),
              onPressed: importPredefinedData,
              child: const Text('Import Predefined Data',style: TextStyle(
                color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
              ),),
            ),
          )
        ],
      ),
    );
  }
}


Future<void> bulkAddEnquiriesToFirestore(
    BuildContext context,
    List<Map<String, dynamic>> enquiriesData,
    String currentRoute,
    String currentRegion,
    String currentRegionId,
    String loggedInUserName,
    String loggedInUserId,
    String loggedInUserPhone,
    String loggedInUserType,
    ) async {
  final firestore = FirebaseFirestore.instance;
  WriteBatch batch = firestore.batch();

  try {
    print('Starting bulk import...'); // Debug log

    for (var enquiry in enquiriesData) {
      print('Processing enquiry: ${enquiry['name']}'); // Debug log

      // Create a new document reference with an auto-generated ID
      final docRef = firestore.collection('enquiries_test').doc();
      final customerRef = firestore.collection('CUSTOMERS').doc(enquiry['CUSTOMER_ID']);


      // Add data to the batch
      batch.set(docRef, {
        ...enquiry, // Spread the enquiry data
        'ROUTE': currentRoute,
        'REGION': currentRegion,
        'REGION_ID': currentRegionId,
        'loggedInUserName': loggedInUserName,
        'loggedInUserId': loggedInUserId,
        'loggedInUserPhone': loggedInUserPhone,
        'loggedInUserType': loggedInUserType,
        'timestamp': FieldValue.serverTimestamp(), // Add a timestamp
      });

      batch.set(customerRef, {
        ...enquiry, // Spread the enquiry data
        'ROUTE': currentRoute,
        'REGION': currentRegion,
        'REGION_ID': currentRegionId,
        'loggedInUserName': loggedInUserName,
        'loggedInUserId': loggedInUserId,
        'loggedInUserPhone': loggedInUserPhone,
        'loggedInUserType': loggedInUserType,
        'timestamp': FieldValue.serverTimestamp(), // Add a timestamp
      });



    }

    // Commit the batch
    await batch.commit();
    print('Bulk import successful!'); // Debug log

    // Close the loading indicator
    Navigator.of(context).pop();

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Bulk import successful!'),
        backgroundColor: Colors.green,
      ),
    );
  } catch (e) {
    print('Error during bulk import: $e'); // Debug log

    // Close the loading indicator
    Navigator.of(context).pop();

    // Show error message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error during bulk import: $e'),
        backgroundColor: Colors.red,
      ),
    );
  }
}
