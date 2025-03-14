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
        "DSR_BOTTLES": i % 5 + 1,  // Store as integer
        "FLOOR": (i % 2 + 1).toString(),
        "ROOM_NUMBER": "$i" + "01",
        "ENQUIRY_STATUS": 'SAVED',
        "FOLLOWUP_STATUS": 'NOT_VIEWED',
          "RECENTLY_ADDED": 'YES',
          "VACATION_STATUS": 'YES',
        "CUSTOMER_PRICE": 6.5,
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
  
  deleteCustomers(){
    final firestore = FirebaseFirestore.instance;
    WriteBatch batch = firestore.batch();
    print("entered to ");
    DateTime today = DateTime.now();
    DateTime startOfDay = DateTime(today.year, today.month, today.day);
    DateTime endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);
    firestore.collection("CUSTOMERS").where('SALE_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('SALE_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay)).get().then((value) async {
      if(value.docs.isNotEmpty){
        for(var element in value.docs){
          print("dddddddddddddddddd");
          // customers_test
         await  firestore.collection("customers_test").doc(element.id).delete();
        }

      }

    });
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
              // onPressed: deleteCustomers,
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
      print('Processing enquiry: ${enquiry['NAME']}'); // Debug log

      // Calculate five gallon bottle data
      int depositQuantity = Random().nextInt(3) + 1; // Random deposit quantity (1-3)
      int facilityQuantity = enquiry['REQUIRED_BOTTLES'] as int; // Use required bottles as facility quantity
      double fiveGallonBottlePrice = 40.0; // Deposit price
      double waterPrice = 6.5; // Facility price (water price)
      double totalFiveGallonPrice = (depositQuantity * fiveGallonBottlePrice) + (facilityQuantity * waterPrice);

      // Create products map with sample data
      Map<String, dynamic> productsMap = {};

      // Add some Pet Bottles  (simulating the selected ones)
      if (Random().nextBool()) {
        productsMap["500ml Water Bottle"] = {
          'NAME': "500ml Water Bottle",
          'PRICE': 1.5,
          'QUANTITY': Random().nextInt(10) + 1,
          'PLAN': "Regular",
          'CATEGORY': "Pet Bottles",
        };
      }

      if (Random().nextBool()) {
        productsMap["1L Water Bottle"] = {
          'NAME': "1L Water Bottle",
          'PRICE': 2.5,
          'QUANTITY': Random().nextInt(8) + 1,
          'PLAN': "Regular",
          'CATEGORY': "Pet Bottles",
        };
      }

      // Add some accessories (simulating the selected ones)
      if (Random().nextBool()) {
        productsMap["Mini Water Dispenser"] = {
          'NAME': "Mini Water Dispenser",
          'PRODUCT_ID': "1741511666858",
          'PRICE': 75.0,
          'QUANTITY': 1,
          'PLAN': "Sale",
          'CATEGORY': "Accessories",
        };
      }

      if (Random().nextBool()) {
        productsMap["Manual Pump"] = {
          'NAME': "Manual Pump",
          'PRODUCT_ID': "1741511612486",
          'PRICE': 15.0,
          'QUANTITY': Random().nextInt(2) + 1,
          'PLAN': "Sale",
          'CATEGORY': "Accessories",
        };
      }
      if (Random().nextBool()) {
        productsMap["Hot & Cool Dispenser"] = {
          'NAME': "Hot & Cool Dispenser",
          'PRODUCT_ID': "1739006945144",
          'PRICE': 15.0,
          'QUANTITY': Random().nextInt(2) + 1,
          'PLAN': "Sale",
          'CATEGORY': "Accessories",
        };
      }
      // Create coupons map with sample data
      Map<String, dynamic> couponMap = {};
      List<Map<String, dynamic>> simulatedCoupons = [];

      // Add some coupons (simulating the selected ones)
      if (Random().nextBool()) {
        simulatedCoupons.add({
          'COUPON_ID': "CP${1000 + Random().nextInt(1000)}",
          'NAME': "5L Free Water",
          'PRICE': 25.0,
          'OFFER_PRICE': 20.0,
          'REGION': currentRegion,
          'SYMBOL': "%",
          'OFFER': "20% OFF",
          'OFFER_PERCENTAGE': 20.0,
          'isSelected': true,
        });
      }

      if (Random().nextBool()) {
        simulatedCoupons.add({
          'COUPON_ID': "CP${2000 + Random().nextInt(1000)}",
          'NAME': "Buy 3 Get 1 Free",
          'PRICE': 30.0,
          'OFFER_PRICE': 30.0,
          'REGION': currentRegion,
          'SYMBOL': "FREE",
          'OFFER': "1 FREE",
          'OFFER_PERCENTAGE': 0.0,
          'isSelected': true,
        });
      }

      // Process selected coupons
      for (var coupon in simulatedCoupons) {
        couponMap[coupon['NAME']] = {
          'COUPON_ID': coupon['COUPON_ID'],
          'NAME': coupon['NAME'],
          'PRICE': coupon['PRICE'],
          'OFFER_PRICE': coupon['OFFER_PRICE'],
          'REGION': coupon['REGION'],
          'SYMBOL': coupon['SYMBOL'],
          'OFFER': coupon['OFFER'],
          'OFFER_PERCENTAGE': coupon['OFFER_PERCENTAGE'].toString(),
        };
      }

      // Calculate coupon totals
      double couponsTotal = simulatedCoupons
          .map((item) => item['PRICE'] as double)
          .fold(0.0, (total, price) => total + price);

      // Add all the calculated data to the enquiry map
      Map<String, dynamic> updatedEnquiry = {
        ...enquiry,
        "FIVE_GALLON_BOTTLE": {
          "DEPOSIT": depositQuantity,
          "FACILITY": facilityQuantity,
          "TOTAL_PRICE": totalFiveGallonPrice,
          "TOTAL_COUNT": facilityQuantity + depositQuantity,
          "DEPOSIT_PRICE": fiveGallonBottlePrice,
          "FACILITY_PRICE": waterPrice,
        },
        "COUPON_PURCHASED": simulatedCoupons.isNotEmpty ? "YES" : "NO",
        "COUPON_AMOUNT": couponsTotal,
        "COUPON_COUNT": simulatedCoupons.length,
        "COUPONS": couponMap,
        "PRODUCTS": productsMap,
      };

      // Create a new document reference with an auto-generated ID
      final docRef = firestore.collection('enquiries_test').doc();

      // For customers collection, use the CUSTOMER_ID as the document ID
      final customerRef = firestore.collection('customers_test').doc(enquiry['CUSTOMER_ID']);

      // Add data to the batch
      batch.set(docRef, {
        ...updatedEnquiry, // Spread the updated enquiry data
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
        ...updatedEnquiry, // Spread the updated enquiry data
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