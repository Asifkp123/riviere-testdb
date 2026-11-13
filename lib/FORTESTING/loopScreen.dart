import 'dart:math';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/FORTESTING/ProviderForTest/TestProvider.dart';

import '../Modules/Admin(web)/controllers/admin_controllers.dart';
import '../Providers/MainProvider.dart';
import 'loopCustomers.dart';
import 'package:intl/intl.dart';
class LoopScreen extends StatefulWidget {
  const LoopScreen({super.key});

  @override
  State<LoopScreen> createState() => _LoopScreenState();
}

class _LoopScreenState extends State<LoopScreen> {
  @override


  late List<Map<String, dynamic>> enquiriesData;
  List<String> customerNames = [
   "Yusuf Masood", "Zainab Khalil"
  ];

  @override
  void initState() {
    super.initState();
    enquiriesData = generateBulkData(1); // Initialize here

  }
  Future<void> addDummyBuildingsToFirestore(int count) async {
    final db = FirebaseFirestore.instance;
    final batch = db.batch();
    List<String> dubaiLocations = [
      "Deira",
      "Bur Dubai",
      "Downtown Dubai",
      "Al Barsha",
      "Jumeirah",
      "Al Karama",
      "Al Qusais",
      "Al Nahda",
      "Al Quoz",
      "Al Satwa",
      "Al Twar",
      "Al Warqa",
      "Discovery Gardens",
      "Dubai Marina",
      "Dubai Silicon Oasis",
      "International City",
      "Jebel Ali",
      "Mirdif",
      "Oud Metha",
      "Port Rashid",
      "Ras Al Khor",
      "Al Garhoud",
      "Al Sufouh",
      "Business Bay",
      "DIFC (Dubai International Financial Centre)",
      "Dubai Healthcare City",
      "Dubai Hills",
      "Dubai Investment Park",
      "Dubai Sports City",
      "IMPZ (International Media Production Zone)",
      "Jumeirah Lakes Towers (JLT)",
      "Jumeirah Village Circle (JVC)",
      "Motor City",
      "Production City (IMPZ)",
      "Remraam",
      "The Greens",
      "The Springs",
      "The Villa",
      "Umm Ramool",
      "Umm Suqeim",
      "Warsan",
      "Za’abeel",
      "Al Hudaiba",
      "Al Manara",
      "Al Mizhar",
      "Al Rashidiya",
      "Al Safa",
      "Al Wasl",
      "Arabian Ranches",
      "Dubai Creek Harbour",
      "Dubai Festival City",
      "Dubai South",
      "Emirates Hills",
      "Liwan",
      "Mudon",
      "Nad Al Sheba",
      "Reem",
      "The Meadows",
      "The Lakes",
      "The Palm Jumeirah",
      "The World Islands",
      "Al Furjan",
      "Al Jaddaf",
      "Al Khawaneej",
      "Al Qudra",
      "Al Yalayis",
      "Bluewaters Island",
      "City Walk",
      "Damac Hills",
      "Dubai Harbour",
      "Dubai Industrial Park",
      "Dubai Production City",
      "Dubai Studio City",
      "Dubai Waterfront",
      "Jumeirah Beach Residence (JBR)",
      "Jumeirah Golf Estates",
      "Meydan City",
      "Mohammed Bin Rashid City (MBR City)",
      "Pearl Jumeirah",
      "Serena",
      "Sustainable City",
      "Town Square",
      "Al Barari",
      "Al Habtoor City",
      "Al Hebiah",
      "Al Kheeran",
      "Al Meydan",
      "Al Thanyah",
      "Dubai Design District (d3)",
      "Dubai Industrial City",
      "Dubai Science Park",
      "Dubai South Residential District",
      "Emaar South",
      "Jumeirah Park",
      "Mina Rashid",
      "Mirdif Hills",
      "Nad Al Hamar",
      "Sheikh Zayed Road",
      "Wadi Al Safa",
      "Al Bada’a",
      "Al Dhagaya",
      "Al Hamriya",
      "Al Kifaf",
      "Al Mankhool",
      "Al Murar",
      "Al Qouz Industrial Area",
      "Al Raffa",
      "Al Ras",
      "Al Rigga",
      "Al Sabkha",
      "Al Shindagha",
      "Al Souq Al Kabeer",
      "Al Tawun",
      "Hor Al Anz",
      "Naif",
      "Rigga Al Buteen",
      "Umm Hurair",
      "Umm Shief"
    ];
    for (int i = 0; i < count; i++) {
      final key = db.collection("BUILDINGS").doc().id;
      final now = DateTime.now();
      final location = [
        'Deira', 'Al jabal','Hilal city'
      ][i % 3];

      final addMap = {
        "BUILDING_ID": "B$key",
        "ADDED_BY": "AKHIL",
        "ADDED_BY_NAME":"AKHIL",
        "ADDED_BY_PHONE":"98585378${i.toString().padLeft(2, '0')}",
        "ADDED_BY_ID":customerNames[i],
        "ADDED_BY_TYPE": ["admin", "agent", "manager"][i % 3],
        "ADDED_DATE": now,
        "ADDED_DATE_MILLI": now.millisecondsSinceEpoch,
        "BUILDING_NAME": dubaiLocations[i],
        "BUILDING_NUMBER": (i + 1).toString(),
        "SECTION": ["Section A","Section B",][i % 2],
        "LOCATION": location,
        "REGION": "Dubai",
        "REGION_ID": "1739871714485000",
        "ROUTE_NUMBER": "8181",
        "FLOOR": (i % 20 + 1).toString(),
        "ROOM_NUMBER": "${(i % 10 + 1).toString().padLeft(2, '0')}${['A', 'B', 'C'][i % 3]}",
        "STREET_NAME": '',
        "LATITUDE": 25.1 + (i * 0.01),
        "LONGITUDE": 55.2 + (i * 0.01),
        "BUILDING_LOCATION": "$location, Dubai",
        "DELIVERY_DAY": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"][i % 5],
      };

      batch.set(db.collection("BUILDINGS").doc(key), addMap);
    }

    await batch.commit();
    print("✅ Successfully added $count dummy buildings!");
  }


  List<Map<String, dynamic>> generateBulkData(int count) {
    List<Map<String, dynamic>> data = [];

    for (int i = 1; i <= count; i++) {
      int timestamp = DateTime.now().millisecondsSinceEpoch + i; // Ensure unique ID
      data.add({
        "ENQUIRY_ID": "EN$timestamp",
        "CUSTOMER_ID": "CT$timestamp",
        "CUSTOMER_NAME": customerNames[i],
        "CUSTOMER_PHONE": "98262888${i.toString().padLeft(2, '0')}",
        "EMAIL": "user$i@example.com",
        "BACHELOR": i % 2 == 0 ? "YES" : "NO",
        "SECTION": i % 2 == 0 ? "Section A" : "Section B",
        "EXISTING_CUSTOMER": "NO",
        "SAME_AS_MOBILE": i % 2 == 0 ? "YES" : "NO",
        "DND_STATUS": i % 2 == 0 ? "YES" : "NO",
        'DSR_BOTTLES': 4,
        "BUILDING_NAME": [
          "Dubai Frame",
          "Sapphire Tower"][i % 5],
        "BUILDING_ID": [
          "B1743056515790809_109",
          "B1743056515790910_110"][i % 5],
        "BUILDING_NUMBER": "$i" "01",
        "REQUIRED_BOTTLES": i % 5 + 1,  // Store as integer// Store as integer
        "FLOOR": (i % 2 + 1).toString(),
        "ROOM_NUMBER": "$i" "01",
        "ENQUIRY_STATUS": 'SAVED',
        "ENQUIRY_DATE": DateTime.now(),
        "ROUTE_ID": 'SAVED',
        "FOLLOWUP_STATUS": 'NOT_VIEWED',
          "RECENTLY_ADDED": 'YES',
          "VACATION_STATUS": 'YES',
          "CUSTOMER_STATUS": 'ACTIVE',
        "CUSTOMER_PRICE": 6.5,
        "LOCATION": i % 2 == 0 ? "Downtown" : "Uptown",
        "REMARKS": i % 3 == 0 ? "Existing customer" : "New customer",
        "DELIVERY_DAY": "Saturday",
        // "DELIVERY_DAY": ["Monday", "Tuesday", "Wednesday", "Friday","Thursday", "Saturday","Sunday"][i % 5],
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
        '8181', // Pass your current route
        'Dubai', // Pass your current region
        '1739871714485000', // Pass your current region ID
        'testExe', // Pass the logged-in user's name
        '1750674498325', // Pass the logged-in user's ID
        '9846142142', // Pass the logged-in user's phone
        'Sales Executive', // Replace with logged-in user's type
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

  void deleteCustomers1() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    await firestore.collection('CUSTOMERS').where("LOOP_NUMBER_NEW", isEqualTo: 1).get().then((value) async {
      if(value.docs.isNotEmpty){
        for(var element in value.docs){
          print('element docs count');
           await firestore.collection('CUSTOMERS').doc(element.id).delete();
          
        }
      }
      
    });
  }

  void shuffleCustomers() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    await firestore.collection('CUSTOMERS').where("ROUTE_NUMBER", isEqualTo: "2211").get().then((value) async {
      if(value.docs.isNotEmpty){
        for(var element in value.docs){
          print('element docs count');
          Map<dynamic,dynamic>map=element.data();
          map["SECTION"]??"";
          map["DELIVERY_DAY"]??"";
           await firestore.collection('CUSTOMERS').doc(element.id).set({},);

        }
      }

    });
  }

  void addStaffToFirestore() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    await firestore.collection('STAFF_DETAILS').doc(timestamp).set({
      'STAFF_ID': timestamp,
      'STAFF_JOB_ROLE': 'Sales Executive',
      'STAFF_NAME': 'Yasar',
      'STAFF_PHONE_NUMBER': '8590022047',
      'STAFF_REGION': 'Dubai',
      'STAFF_REGION_ID': '1739338744262000',
      'STAFF_ROUTE': ['106'], // Since it's an array
    }).then((_) {
      print('Staff added successfully');
    }).catchError((error) {
      print('Failed to add staff: $error');
    });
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

          // customers_test
         await  firestore.collection("CUSTOMERS").doc(element.id).delete();
        }

      }

    });
  }

  Future<void> deleteCustomersWhereKottappadi() async {
    print("🔥 Deleting CUSTOMERS...");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("CUSTOMERS")
        .where("ROUTE_NUMBER", isEqualTo: "3633220")
        // .where("REGION", isEqualTo: "9048")
        .get();

    print("Total CUSTOMERS docs found: ${snap.docs.length}");

    WriteBatch batch = db.batch();
    int count = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      count++;
      totalDeleted++;

      if (count == 250) {
        await batch.commit();
        await Future.delayed(const Duration(milliseconds: 300));
        batch = db.batch();
        count = 0;
      }
    }

    if (count > 0) {
      await batch.commit();
    }

    print("✅ CUSTOMERS deleted: $totalDeleted");
  }
  Future<void> deleteCustomersWhereKottappadiService() async {
    print("🔥 Deleting SERVICE_AGREEMENTS...");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("SERVICE_AGREEMENTS")
        .where("ROUTE_NUMBER", isEqualTo: "225")
        .get();

    print("Total SERVICE docs found: ${snap.docs.length}");

    WriteBatch batch = db.batch();
    int count = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      count++;
      totalDeleted++;

      if (count == 250) {
        await batch.commit();
        await Future.delayed(const Duration(milliseconds: 300));
        batch = db.batch();
        count = 0;
      }
    }

    if (count > 0) {
      await batch.commit();
    }

    print("✅ SERVICE deleted: $totalDeleted");
  }

  Future<void> deleteCustomersWhereKwottappadiNew() async {
    print("🔥 Deleting CUSTOMERS...");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("CUSTOMERS")
        .where("ROUTE_NUMBER", isEqualTo: "9048")
        .get();

    print("Total CUSTOMERS docs found: ${snap.docs.length}");

    WriteBatch batch = db.batch();
    int count = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      count++;
      totalDeleted++;

      if (count == 250) {
        await batch.commit();
        await Future.delayed(const Duration(milliseconds: 300));
        batch = db.batch();
        count = 0;
      }
    }

    if (count > 0) {
      await batch.commit();
    }

    print("✅ CUSTOMERS deleted: $totalDeleted");
  }
  Future<void> deleteCustomersWhereKottappadiServiceNew() async {
    print("🔥 Deleting SERVICE_AGREEMENTS...");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("SERVICE_AGREEMENTS")
        .where("ROUTE_NUMBER", isEqualTo: "2030")
        .get();

    print("Total SERVICE docs found: ${snap.docs.length}");

    WriteBatch batch = db.batch();
    int count = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      count++;
      totalDeleted++;

      if (count == 250) {
        await batch.commit();
        await Future.delayed(const Duration(milliseconds: 300));
        batch = db.batch();
        count = 0;
      }
    }

    if (count > 0) {
      await batch.commit();
    }

    print("✅ SERVICE deleted: $totalDeleted");
  }



  Future<void> deleteCustomersWhereKottappadiSerive101() async {
    print("clicked");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("SERVICE_AGREEMENTS")
        .where("ROUTE_NUMBER", isEqualTo: "225")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      operationCount++;
      totalDeleted++;

      if (operationCount == 400) { // 👈 keep margin (NOT 500)
        await batch.commit();       // ✅ commit one by one
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100)); // optional throttle
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Deleted $totalDeleted customers service safely.");
  }
  Future<void> deleteCustomersWhereKottappadiSerive101Ser() async {
    print("clicked");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("CUSTOMERS")
        .where("ROUTE_NUMBER", isEqualTo: "225")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      operationCount++;
      totalDeleted++;

      if (operationCount == 400) { // 👈 keep margin (NOT 500)
        await batch.commit();       // ✅ commit one by one
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100)); // optional throttle
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Deleted $totalDeleted customers service safely.");
  }
  Future<void> deleteCustomersWhereKottappadiSerive303Ser() async {
    print("clicked");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("CUSTOMERS")
        .where("ROUTE_NUMBER", isEqualTo: "303")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      operationCount++;
      totalDeleted++;

      if (operationCount == 400) { // 👈 keep margin (NOT 500)
        await batch.commit();       // ✅ commit one by one
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100)); // optional throttle
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Deleted $totalDeleted customers service safely.");
  }
  Future<void> deleteCustomersWhereKottappadiSerive303Cus() async {
    print("clicked");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("SERVICE_AGREEMENTS")
        .where("ROUTE_NUMBER", isEqualTo: "303")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      operationCount++;
      totalDeleted++;

      if (operationCount == 400) { // 👈 keep margin (NOT 500)
        await batch.commit();       // ✅ commit one by one
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100)); // optional throttle
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Deleted $totalDeleted customers service safely.");
  }
  Future<void> deleteCustomersWhereKottappadiSerive3616Cus() async {
    print("clicked");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("SERVICE_AGREEMENTS")
        .where("ROUTE_NUMBER", isEqualTo: "616")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      operationCount++;
      totalDeleted++;

      if (operationCount == 400) { // 👈 keep margin (NOT 500)
        await batch.commit();       // ✅ commit one by one
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100)); // optional throttle
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Deleted $totalDeleted customers service safely.");
  }
  Future<void> deleteCustomersWhereKottappadiSerive616Cus() async {
    print("clicked");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("CUSTOMERS")
        .where("ROUTE_NUMBER", isEqualTo: "616")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      operationCount++;
      totalDeleted++;

      if (operationCount == 400) { // 👈 keep margin (NOT 500)
        await batch.commit();       // ✅ commit one by one
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100)); // optional throttle
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Deleted $totalDeleted customers service safely.");
  }
  Future<void> deleteCustomersWhereKottappadiSerive426Cus() async {
    print("clicked");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("CUSTOMERS")
        .where("ROUTE_NUMBER", isEqualTo: "616")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      operationCount++;
      totalDeleted++;

      if (operationCount == 400) { // 👈 keep margin (NOT 500)
        await batch.commit();       // ✅ commit one by one
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100)); // optional throttle
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Deleted $totalDeleted customers service safely.");
  }
  Future<void> deleteCustomersWhereKottappadiSerive426sERs() async {
    print("clicked");
    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("SERVICE_AGREEMENTS")
        .where("ROUTE_NUMBER", isEqualTo: "616")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
      operationCount++;
      totalDeleted++;

      if (operationCount == 400) { // 👈 keep margin (NOT 500)
        await batch.commit();       // ✅ commit one by one
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100)); // optional throttle
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Deleted $totalDeleted customers service safely.");
  }




  Future<void> updateNameSearchForRoute81() async {
    final db = FirebaseFirestore.instance;

    final snapshot = await db
        .collection('CUSTOMERS')
        .where("ROUTE_NUMBER", isEqualTo: "303")
        .get();

    WriteBatch batch = db.batch();
    int count = 0;

    for (final doc in snapshot.docs) {
      final data = doc.data();

      final customerName = (data['CUSTOMER_NAME'] ?? '').toString().trim();

      if (customerName.isEmpty) continue;

      batch.set(
        doc.reference,
        {
          "NAME_SEARCH": customerName.toLowerCase(),
        },
        SetOptions(merge: true), // ✅ MERGE TRUE
      );

      count++;

      // 🔹 Commit every 400 docs (safe limit)
      if (count % 400 == 0) {
        await batch.commit();
        batch = db.batch();
      }
    }

    // 🔹 Commit remaining
    await batch.commit();

    print("✅ NAME_SEARCH updated for ${snapshot.docs.length} customers");
  }



  Future<void> updateCustomerCategoryForRouteAndRegion() async {

    final db = FirebaseFirestore.instance;

    final snap = await db
        .collection("BILLS")
        .where("ROUTE_NUMBER", isEqualTo: "101")
        .where("REGION_ID", isEqualTo: "1739871723728000")
        .get();

    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalUpdated = 0;

    for (var doc in snap.docs) {
      print(doc.id);
      print("doc.id");
      final data = doc.data();
      final String? category = data["CUSTOMER_CATEGORY"];

      String? updatedCategory;

      if (category == "RESIDENCE") {
        updatedCategory = "Residence Customer";
      } else if (category == "OFFICE") {
        updatedCategory = "Corporate Customer";
      } else if (category == "WATCHMAN") {
        updatedCategory = "Watchman";
      } else if (category == "SHOP") {
        updatedCategory = "Shop";
      }

      // Skip if category doesn't match any condition
      if (updatedCategory == null) continue;

      batch.set(
        doc.reference,
        {
          "CUSTOMER_CATEGORY": updatedCategory,
        },
        SetOptions(merge: true),
      );

      operationCount++;
      totalUpdated++;

      // 🔹 Commit in chunks (safe margin)
      if (operationCount == 400) {
        await batch.commit();
        batch = db.batch();
        operationCount = 0;
        await Future.delayed(const Duration(milliseconds: 100));
      }
    }

    if (operationCount > 0) {
      await batch.commit();
    }

    print("✅ Updated $totalUpdated customer categories successfully.");
  }

  Future<void> deleteAccessoriesProducts() async {
    final firestore = FirebaseFirestore.instance;

    print("🔍 Starting deletion...");
    int totalDeleted = 0;

    // Get all STOCKS
    QuerySnapshot stocks = await firestore.collection('STOCKS').get();
    print("📦 Found ${stocks.docs.length} stocks");

    // Loop each stock
    for (var stock in stocks.docs) {
      print("\n📦 Stock: ${stock.id}");

      // Get Accessories only
      QuerySnapshot products = await firestore
          .collection('STOCKS')
          .doc(stock.id)
          .collection('PRODUCTS')
          .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Accessories')
          .get();

      print("   Found ${products.docs.length} Accessories");

      if (products.docs.isNotEmpty) {
        WriteBatch batch = firestore.batch();
        int count = 0;

        for (var doc in products.docs) {
          print("   ❌ Deleting: ${doc.id}");
          batch.delete(doc.reference);
          count++;

          if (count == 500) {
            await batch.commit();
            batch = firestore.batch();
            count = 0;
          }
        }

        if (count > 0) await batch.commit();
        totalDeleted += products.docs.length;
      }
    }

    print("\n✅ TOTAL DELETED: $totalDeleted");
  }

  Future<void> copyAccessoriesToStocks() async {
    final firestore = FirebaseFirestore.instance;

    print("🔍 Starting copy process...");
    int totalCopied = 0;

    QuerySnapshot accessoriesProducts = await firestore
        .collection('PRODUCTS')
        .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Accessories')
        .get();

    print("📦 Found ${accessoriesProducts.docs.length} Accessories in main PRODUCTS\n");

    QuerySnapshot stocks = await firestore.collection('STOCKS').get();
    print("📦 Found ${stocks.docs.length} stocks\n");

    for (var stock in stocks.docs) {
      print("${"=" * 60}");
      print("📦 Processing Stock: ${stock.id}");
      print("${"=" * 60}");

      WriteBatch batch = firestore.batch();
      int count = 0;

      for (var product in accessoriesProducts.docs) {
        var data = product.data() as Map<String, dynamic>;

        Map<String, dynamic> selectedData = {
          'PRODUCT_ID': data['PRODUCT_ID'],
          'NAME': data['PRODUCT_NAME'],
          'PRODUCT_CATEGORY_ID': data['PRODUCT_CATEGORY_ID'],
          'PRODUCT_CATEGORY_NAME': data['PRODUCT_CATEGORY_NAME'],
          'PRODUCT_IMAGE': data['PRODUCT_IMAGE'],
          "STOCK": 0,
          "MINIMUM_STOCK": 0,
          "TOTAL_STOCK": 0,
          "LAST_UPDATE": DateTime.now(),
        };

        print("   ✅ Adding Product:");
        print("      ID: ${selectedData['PRODUCT_ID']}");
        print("      NAME: ${selectedData['NAME']}");
        print("      CATEGORY: ${selectedData['PRODUCT_CATEGORY_NAME']}");
        print("      IMAGE: ${selectedData['PRODUCT_IMAGE']}");
        print("      STOCK: ${selectedData['STOCK']}");
        print("      MINIMUM_STOCK: ${selectedData['MINIMUM_STOCK']}");
        print("      TOTAL_STOCK: ${selectedData['TOTAL_STOCK']}");
        print("      LAST_UPDATE: ${selectedData['LAST_UPDATE']}");
        print("");

        DocumentReference docRef = firestore
            .collection('STOCKS')
            .doc(stock.id)
            .collection('PRODUCTS')
            .doc(data['PRODUCT_ID']);

        batch.set(docRef, selectedData);
        count++;

        if (count == 500) {
          await batch.commit();
          print("   💾 Batch committed (500 products)");
          batch = firestore.batch();
          count = 0;
        }
      }

      if (count > 0) {
        await batch.commit();
        print("   💾 Final batch committed ($count products)\n");
      }

      totalCopied += accessoriesProducts.docs.length;
    }

    print("\n${"=" * 60}");
    print("✅ COPY COMPLETE!");
    print("${"=" * 60}");
    print("Total Products Copied: $totalCopied");
    print("Products per Stock: ${accessoriesProducts.docs.length}");
    print("Total Stocks: ${stocks.docs.length}");
    print("${"=" * 60}");
  }


  // 1️⃣ DELETE FIVE GALLON FROM STOCKS
  Future<void> deleteFiveGallonProducts() async {
    final firestore = FirebaseFirestore.instance;

    print("🔍 Starting deletion...");
    int totalDeleted = 0;

    // Get all STOCKS
    QuerySnapshot stocks = await firestore.collection('STOCKS').get();
    print("📦 Found ${stocks.docs.length} stocks");

    // Loop each stock
    for (var stock in stocks.docs) {
      print("\n📦 Stock: ${stock.id}");

      // Get Five Gallon only (NAME field)
      QuerySnapshot products = await firestore
          .collection('STOCKS')
          .doc(stock.id)
          .collection('PRODUCTS')
          .where('NAME', isEqualTo: 'Filled Five Gallon Bottle')
          .get();

      print("   Found ${products.docs.length} Five Gallon products");

      if (products.docs.isNotEmpty) {
        WriteBatch batch = firestore.batch();
        int count = 0;

        for (var doc in products.docs) {
          print("   ❌ Deleting: ${doc.id} - ${doc['NAME']}");
          batch.delete(doc.reference);
          count++;

          if (count == 500) {
            await batch.commit();
            batch = firestore.batch();
            count = 0;
          }
        }

        if (count > 0) await batch.commit();
        totalDeleted += products.docs.length;
      }
    }

    print("\n✅ TOTAL DELETED: $totalDeleted");
  }

// 2️⃣ COPY FIVE GALLON TO STOCKS
  Future<void> copyFiveGallonToStocks() async {
    final firestore = FirebaseFirestore.instance;

    print("🔍 Starting copy process...");
    int totalCopied = 0;

    // Fetch from main PRODUCTS (PRODUCT_NAME field)
    QuerySnapshot fiveGallonProducts = await firestore
        .collection('PRODUCTS')
        .where('PRODUCT_NAME', isEqualTo: 'Filled Five Gallon Bottle')
        .get();

    print("📦 Found ${fiveGallonProducts.docs.length} Five Gallon in main PRODUCTS\n");

    QuerySnapshot stocks = await firestore.collection('STOCKS').get();
    print("📦 Found ${stocks.docs.length} stocks\n");

    for (var stock in stocks.docs) {
      print("${"=" * 60}");
      print("📦 Processing Stock: ${stock.id}");
      print("${"=" * 60}");

      WriteBatch batch = firestore.batch();
      int count = 0;

      for (var product in fiveGallonProducts.docs) {
        var data = product.data() as Map<String, dynamic>;

        Map<String, dynamic> selectedData = {
          'PRODUCT_ID': data['PRODUCT_ID'],
          'NAME': data['PRODUCT_NAME'],
          'PRODUCT_CATEGORY_ID': data['PRODUCT_CATEGORY_ID'],
          'PRODUCT_CATEGORY_NAME': data['PRODUCT_CATEGORY_NAME'],
          'PRODUCT_IMAGE': data['PRODUCT_IMAGE'],
          'PRODUCT_PRICE': data['PRODUCT_PRICE'],
          "STOCK": 0,
          "MINIMUM_STOCK": 0,
          "TOTAL_STOCK": 0,
          "LAST_UPDATE": DateTime.now(),
        };

        print("   ✅ Adding Product:");
        print("      ID: ${selectedData['PRODUCT_ID']}");
        print("      NAME: ${selectedData['NAME']}");
        print("      CATEGORY: ${selectedData['PRODUCT_CATEGORY_NAME']}");
        print("      IMAGE: ${selectedData['PRODUCT_IMAGE']}");
        print("      STOCK: ${selectedData['STOCK']}");
        print("      MINIMUM_STOCK: ${selectedData['MINIMUM_STOCK']}");
        print("      TOTAL_STOCK: ${selectedData['TOTAL_STOCK']}");
        print("      LAST_UPDATE: ${selectedData['LAST_UPDATE']}");
        print("");

        DocumentReference docRef = firestore
            .collection('STOCKS')
            .doc(stock.id)
            .collection('PRODUCTS')
            .doc(data['PRODUCT_ID']);

        batch.set(docRef, selectedData);
        count++;

        if (count == 500) {
          await batch.commit();
          print("   💾 Batch committed (500 products)");
          batch = firestore.batch();
          count = 0;
        }
      }

      if (count > 0) {
        await batch.commit();
        print("   💾 Final batch committed ($count products)\n");
      }

      totalCopied += fiveGallonProducts.docs.length;
    }

    print("\n${"=" * 60}");
    print("✅ COPY COMPLETE!");
    print("${"=" * 60}");
    print("Total Products Copied: $totalCopied");
    print("Products per Stock: ${fiveGallonProducts.docs.length}");
    print("Total Stocks: ${stocks.docs.length}");
    print("${"=" * 60}");
  }
  Future<void> addDocIdToAllProducts(BuildContext context) async {
    try {
      // Show loading indicator
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              CircularProgressIndicator(color: Colors.white),
              SizedBox(width: 16),
              Text('Adding DOC_ID to all products...'),
            ],
          ),
          duration: Duration(minutes: 5),
          backgroundColor: Colors.blue,
        ),
      );
      final db = FirebaseFirestore.instance;
      // Fetch all documents from PRODUCTS collection
      QuerySnapshot productsSnapshot = await db.collection("PRODUCTS").get();

      WriteBatch batch = db.batch();
      int count = 0;

      // Loop through each document
      for (var doc in productsSnapshot.docs) {
        String documentId = doc.id; // Get document ID

        // Add DOC_ID field to the document
        batch.set(
          db.collection("PRODUCTS").doc(documentId),
          {
            "DOC_ID": documentId,
          },
          SetOptions(merge: true),
        );

        count++;
        print("✅ Queued DOC_ID for document: $documentId");

        // Commit batch every 500 documents (Firestore limit)
        if (count % 500 == 0) {
          await batch.commit();
          batch = db.batch();
          print("📦 Committed batch of $count documents");
        }
      }

      // Commit remaining documents
      if (count % 500 != 0) {
        await batch.commit();
      }

      print("✅ Successfully added DOC_ID to $count products");

      // Show success message
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Successfully added DOC_ID to $count products!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e, stackTrace) {
      print("❌ Error adding DOC_ID to products: $e");
      print("Stack trace: $stackTrace");

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Error: $e'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> addRegionForAllProducts(String newRegionName) async {
    try {
      final db = FirebaseFirestore.instance;

      Map<String, dynamic> newRegionData = {
        "OFFER_PRICE": 9,
        "OFF_PRICE": 10,
        "PRICE": 10,
      };

      final querySnapshot = await db.collection("PRODUCTS").get();

      for (var doc in querySnapshot.docs) {
        await db.collection("PRODUCTS").doc(doc.id).update({
          "PRODUCT_PRICE.$newRegionName": newRegionData,
        });
      }

      print("✅ Region $newRegionName added for ALL products");
    } catch (e) {
      print("❌ Error: $e");
    }
  }

  Future<void> addDummyRooms(List<String> dubaiBuildings,) async {
    WriteBatch batch = FirebaseFirestore.instance.batch();
    Random random = Random();

    for (int i = 0; i < 50; i++) {
      String floorId = "${DateTime.now().microsecondsSinceEpoch}_$i";
      String buildingName = dubaiBuildings[random.nextInt(dubaiBuildings.length)];
      Map<String, dynamic> floorData = {
        "ADDED_BY": "DummyUser$i",
        "ADDED_BY_NAME": "User Name $i",
        "ADDED_BY_PHONE": "987654321$i",
        "ADDED_BY_ID": "USER_ID_$i",
        "ADDED_BY_TYPE": "SALES_EXECUTIVE",
        "ADDED_DATE": Timestamp.now(),
        "ADDED_DATE_MILLI": DateTime.now().microsecondsSinceEpoch,
        "BUILDING_NAME": buildingName,
        "BUILDING_NUMBER": "${random.nextInt(200) + 1}",
        "REGION": "Dubai",
        "REGION_ID": "1739871714485000",
        "ROUTE_NUMBER": "8181",
        "FLOOR": "${random.nextInt(10) + 1}",
        "FLOOR_ID": floorId,
        "ROOM_NUMBER": "${random.nextInt(500) + 1}",
      };

      DocumentReference docRef =
      FirebaseFirestore.instance.collection("FLOOR_NUMBERS").doc(floorId);
      batch.set(docRef, floorData);
    }

    try {
      await batch.commit();
      print("$count dummy floors added successfully!");
    } catch (e) {
      print("Error adding dummy data: $e");
    }
  }

  Future<void> deleteDummyBuildings() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("BUILDINGS")
        .where("REGION_ID", isEqualTo: "R1739871714485000")
        .get();

    WriteBatch batch = FirebaseFirestore.instance.batch();

    for (var doc in querySnapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
    print("Old dummy building data deleted successfully!");
  }

  Future<void> addDubaiBuildingsDummyData(List<String> dubaiBuildings, int count) async {
    WriteBatch batch = FirebaseFirestore.instance.batch();
    Random random = Random();

    for (int i = 0; i < count; i++) {
      String key = "B${DateTime.now().microsecondsSinceEpoch}_$i";
      String buildingName = dubaiBuildings[random.nextInt(dubaiBuildings.length)];

      Map<String, dynamic> addMap = {
        "BUILDING_ID": key,
        "ADDED_BY": "DummyUser$i",
        "ADDED_BY_NAME": "User Name $i",
        "ADDED_BY_PHONE": "987654321$i",
        "ADDED_BY_ID": "USER_ID_$i",
        "ADDED_BY_TYPE": "SALES_EXECUTIVE",
        "ADDED_DATE": Timestamp.now(),
        "ADDED_DATE_MILLI": DateTime.now().microsecondsSinceEpoch,
        "BUILDING_NAME": buildingName, // Using real Dubai building names
        "BUILDING_NUMBER": "${random.nextInt(200) + 1}",
        "REGION": "Dubai",
        "REGION_ID": "1739871714485000",
        "ROUTE_NUMBER": "8181",
        "FLOOR": "Floor-${random.nextInt(10) + 1}",
        "ROOM_NUMBER": "${random.nextInt(500) + 1}",
        "STREET_NAME": "Street ${random.nextInt(50) + 1}",
        "LATITUDE": 25.2048 + random.nextDouble() * 0.1, // Dubai lat range
        "LONGITUDE": 55.2708 + random.nextDouble() * 0.1, // Dubai lon range
        "BUILDING_LOCATION": "Location ${random.nextInt(100) + 1}",
        "DELIVERY_DAY": "Day ${random.nextInt(7) + 1}",
      };

      DocumentReference docRef = FirebaseFirestore.instance.collection("BUILDINGS").doc(key);
      batch.set(docRef, addMap);
    }

    try {
      await batch.commit();
      print("$count Dubai building records added successfully!");
    } catch (e) {
      print("Error adding dummy data: $e");
    }
  }
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Generate exactly 20 service agreement documents with five gallon bottle and products data
  List<List<dynamic>> generateFixedServiceAgreements() {
    final random = Random();
    final List<List<dynamic>> dummyData = [];

    // Lists for generating random data
    final agreementTypes = ['Premium', 'Standard', 'Basic', 'Enterprise', 'Custom'];
    final salesTypes = ['New', 'Renewal', 'Upgrade', 'Cross-sell', 'Referral'];
    final adminTypes = ['Super Admin', 'Manager', 'Sales Rep', 'Support Team'];
    final routes = ['City Center', 'Suburban Area', 'Business District', 'Industrial Zone', 'Residential Area'];
    final landmarks = ['Near Park', 'Next to Mall', 'Opposite Hospital', 'Behind School', 'Near Bus Station'];

    // Lists for generating accessories products
    final productNames = ['Hot & Cool Dispenser', 'Manual Pump', 'Mini Water Dispenser',];
    final productCategories = ['Dispensers', 'Filters', 'Accessories', 'Equipment', 'Maintenance'];
    final productPlans = ['Monthly', 'Sale','Facility' 'Yearly', 'One-time'];

    // Generate random timestamp within last year
    int getRandomTimestamp() {
      final now = DateTime.now();
      final randomDays = random.nextInt(365);
      final randomHours = random.nextInt(24);
      final randomMinutes = random.nextInt(60);

      final randomDate = now.subtract(Duration(
        days: randomDays,
        hours: randomHours,
        minutes: randomMinutes,
      ));

      return randomDate.millisecondsSinceEpoch;
    }

    for (int i = 1; i <= 20; i++) {
      // Fixed customer ID format based on timestamp
      final customerId = 'CT${1741929388721 + i}';
      final timestamp = getRandomTimestamp();
      final date = DateTime.fromMillisecondsSinceEpoch(timestamp);
      final formattedDate = '${date.day}/${date.month}/${date.year}';

      // Generate bottle data
      final depositQuantity = random.nextInt(5) + 1;  // 1-5 bottles
      final facilityQuantity = random.nextInt(10) + 5; // 5-14 bottles
      final fiveGallonBottlePrice = 20.0; // Fixed price per deposit bottle
      final waterPrice = 8.0; // Fixed price per facility bottle
      final totalFiveGallonPrice = (depositQuantity * fiveGallonBottlePrice) + (facilityQuantity * waterPrice);

      // Generate random accessories products (2-4 products per customer)
      final numProducts = random.nextInt(3) + 2; // 2-4 products
      List<Map<String, dynamic>> accessoriesProducts = [];

      for (int j = 0; j < numProducts; j++) {
        final productName = productNames[random.nextInt(productNames.length)];
        final productId = 'P${100000 + random.nextInt(900000)}';
        final price = (50 + random.nextInt(200)).toDouble();
        final quantity = random.nextInt(3) + 1; // 1-3 items
        final category = productCategories[random.nextInt(productCategories.length)];
        final plan = productPlans[random.nextInt(productPlans.length)];

        accessoriesProducts.add({
          'productId': productId,
          'productName': productName,
          'price': price,
          'salesCount': quantity,
          'plans': plan,
          'productCategory': category,
          'isSelected': true
        });
      }

      // Calculate total price including accessories
      double accessoriesTotal = 0;
      for (var product in accessoriesProducts) {
        accessoriesTotal += (product['price'] as double) * (product['salesCount'] as int);
      }

      final totalPrice = totalFiveGallonPrice + accessoriesTotal + (500 + random.nextInt(500)).toDouble();

      // Create the row with all required fields
      final row = [
        agreementTypes[random.nextInt(agreementTypes.length)],  // AGREEMENT_TYPE
        customerId,                                            // CUSTOMER_ID
        'User ${i}',                                           // CUSTOMER_NAME
        'SA-${200000 + i}',                                   // AGREEMENT_ID
        'user${i}@example.com',                               // CUSTOMER_EMAIL
        '${random.nextInt(999) + 1} Main St',                 // CUSTOMER_ADDRESS
        'User ${i} Full Name',                                // CUSTOMER_NAME_FULL
        landmarks[random.nextInt(landmarks.length)],          // CUSTOMER_LANDMARK
        'Building ${String.fromCharCode(65 + random.nextInt(26))}', // CUSTOMER_BUILDING_NAME
        'B-${random.nextInt(100) + 1}',                       // CUSTOMER_BUILDING_NUMBER
        routes[random.nextInt(routes.length)],                // CUSTOMER_ROUTE
        salesTypes[random.nextInt(salesTypes.length)],        // SALES_TYPE
        '1740480391667',                                      // ADDED_BY_ID (fixed as per your example)
        'Admin User',                                         // ADDED_BY_NAME
        '+1${random.nextInt(900) + 100}${random.nextInt(900) + 100}${random.nextInt(9000) + 1000}', // ADDED_BY_PHONE
        formattedDate,                                        // ADDED_BY_DATE
        adminTypes[random.nextInt(adminTypes.length)],        // ADDED_ADMIN_TYPE
        timestamp,                                            // ADDED_BY_DATE_MILLIS
        totalPrice,                                           // TOTAL_PRICE
        // Additional fields for bottle data
        depositQuantity,                                      // DEPOSIT_QUANTITY
        facilityQuantity,                                     // FACILITY_QUANTITY
        fiveGallonBottlePrice,                                // DEPOSIT_PRICE
        waterPrice,                                           // FACILITY_PRICE
        totalFiveGallonPrice,                                 // BOTTLE_TOTAL_PRICE
        accessoriesProducts,                                  // ACCESSORIES_PRODUCTS
      ];

      dummyData.add(row);
    }

    return dummyData;
  }

  /// Function to Bulk Upload the 20 Service Agreement Documents to Firestore
  Future<void> bulkUploadFixedServiceAgreements() async {
    WriteBatch batch = _firestore.batch();
    final dataList = generateFixedServiceAgreements();

    int count = 0;
    for (var row in dataList) {
      String docId = row[1]; // Using CUSTOMER_ID as document ID

      // Create reference to Firestore collection
      DocumentReference docRef = _firestore.collection("SERVICE_AGREEMENTS").doc(docId);

      // Create the five gallon bottle map
      Map<String, dynamic> fiveGallonBottleMap = {
        "DEPOSIT": row[19],                  // depositQuantity
        "FACILITY": row[20],                 // facilityQuantity
        "TOTAL_PRICE": row[22],              // totalFiveGallonPrice
        "TOTAL_COUNT": row[19] + row[20],    // facilityQuantity + depositQuantity
        "DEPOSIT_PRICE": row[21],            // fiveGallonBottlePrice
        "FACILITY_PRICE": row[23],           // waterPrice
      };

      // Create the products map from accessories
      Map<String, dynamic> productsMap = {};
      for (var accessory in row[24]) {
        productsMap[accessory['productName']] = {
          'PRODUCT_ID': accessory['productId'],
          'NAME': accessory['productName'],
          'PRICE': accessory['price'],
          'QUANTITY': accessory['salesCount'],
          'PLAN': accessory['plans'],
          'CATEGORY': accessory['productCategory'],
        };
      }

      // Add document data
      batch.set(docRef, {
        "AGREEMENT_TYPE": row[0],
        "CUSTOMER_ID": row[1],
        "CUSTOMER_NAME": row[2],
        "AGREEMENT_ID": row[3],
        "CUSTOMER_EMAIL": row[4],
        "EMAIL_ID": row[4],
        "CUSTOMER_ADDRESS": row[5],
        "CUSTOMER_NAME_FULL": row[6],
        "CUSTOMER_LANDMARK": row[7],
        "CUSTOMER_BUILDING_NAME": row[8],
        "CUSTOMER_BUILDING_NUMBER": row[9],
        "CUSTOMER_ROUTE": row[10],
        "SALES_TYPE": row[11],
        "ADDED_BY_ID": row[12],
        "ADDED_BY_NAME": row[13],
        "ADDED_BY_PHONE": row[14],
        "ADDED_BY_DATE": row[15],
        "ADDED_ADMIN_TYPE": row[16],
        "ADDED_BY_DATE_MILLIS": row[17],
        "TOTAL_PRICE": row[18],
        "FIVE_GALLON_BOTTLE": fiveGallonBottleMap,
        "PRODUCTS": productsMap,
      });
      count++;
    }

    // Commit batch
    try {
      await batch.commit();
      print("✅ All $count service agreement documents uploaded successfully!");
    } catch (e) {
      print("⚠️ Error uploading data: $e");
    }
  }

  /// Example usage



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
              // onPressed: deleteCustomers1,
              // onPressed: (){
              //   List<String> dubaiBuildings = [
              //     "Burj Khalifa",
              //     "Burj Al Arab",
              //     "Cayan Tower",
              //     "Princess Tower",
              //     "The Torch",
              //     "Marina Pinnacle",
              //     "Almas Tower",
              //     "The Address Downtown",
              //     "Jumeirah Beach Hotel",
              //     "Dubai Frame",
              //     "One Za'abeel",
              //     "Sky Gardens",
              //     "Emirates Towers",
              //     "DAMAC Maison Mall Street",
              //     "Dubai Opera",
              //     "Jumeirah Emirates Towers",
              //     "The Index Tower",
              //     "JW Marriott Marquis Dubai",
              //     "Rose Rayhaan by Rotana",
              //     "The Opus by Omniyat",
              //     "Ocean Heights",
              //     "DAMAC Heights",
              //     "Dubai Festival City Tower",
              //     "Bay Square",
              //     "SLS Dubai Hotel & Residences",
              //     "The Palm Tower",
              //     "Al Habtoor City",
              //     "The Vision Tower",
              //     "World Trade Centre",
              //     "Gevora Hotel"
              //   ];
              //
              //   // addDubaiBuildingsDummyData(dubaiBuildings, 100);
              //   addDummyRooms(dubaiBuildings,);
              // },
              // onPressed:() async {
              //   await bulkUploadFixedServiceAgreements();
              // },
              child: const Text('Import Predefined Data',style: TextStyle(
                color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
              ),),
            ),
          ),
          SizedBox(height: 20,),
          InkWell(onTap: (){
            final provider = Provider.of<AdminProvider>(context, listen: false);
            // provider.uploadBase64Images();
            // updateCouponId();
            addCouponsToDb();
            // newRegion();
          },
            child: Container(height:
              50,width: 150,
            color: Colors.red,
              child: Text('Loop Base 64'),
            ),
          ),
          SizedBox(height: 20,),
          InkWell(onTap: (){
            addDummyBuildingsToFirestore(15);
          },
            child: Container(
              alignment: Alignment.center,
              height: 50,width: 150,
            color: Colors.red,
              child: Text('Loop dummy building'),
            ),
          ),
          SizedBox(height: 20,),
          Consumer<ForTestProvider>(
            builder: (context15,testPro,child) {
              return Center(
                child: ElevatedButton(
                  style: const ButtonStyle(
                      backgroundColor:WidgetStatePropertyAll(Color(0xff2BC500))
                  ),
                  onPressed: (){
                    // testPro.importCustomerData(context);
                    // loopProductImage();
                    // loopToChangeDeliveryDay();
                    // testPro.updateProductImagesInFirestore();
                    // deleteExcelCustomers();
                    // resetAllStockValues();
                    // syncStaffFirstNameToStocks();
                    // deleteTestRegionRoute8086Staff();
                    // deleteStocksAndTheirProducts();
                    // deleteRegionData("SHARJAH - AJMAN");
                    // deleteStockTransferByRegionAll("1775292903137000",'1775292905165');
                    // clearStockForCouponProducts("1775292905165");
                    // clearStockForRoleProductsByRegion("1739871714485000");
                    // clearStockForRoleProductsByRegion("1739871723728000");
                    // clearStockForRoleProductsByRegion("1739871736669000");
                    // clearStockForRoleProductsByRegion("1743741803209000");
                    // clearStockForRoleProductsByRegion("1775298145794000");
                    // clearStockForRoleProductsByRegion("1775292903137000");
                    // deleteUserCouponData("1757320361836");
                    // clearAllSalesExecutiveAndRouteStocksAll();
                    // deleteYesterdayPendingDailyClosing();
                    // countStocksAndSubs();
                    // deleteRegionData("1785473927406");
                    // updateStocksWithBottleIds();
                    deleteDuplicateTissueFromStocks(dryRun: true);
                  },
                  child: const Text('Import cASDASDustomer Datasaa',style: TextStyle(
                      color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
                  ),),
                ),
              );
            }
          ),
          SizedBox(height: 20,),
          Consumer<ForTestProvider>(
              builder: (context15,testPro,child) {
                return Center(
                  child: ElevatedButton(
                    style: const ButtonStyle(
                        backgroundColor:WidgetStatePropertyAll(Colors.amber)
                    ),
                    onPressed: (){
                      print("cliked...............");
                      // resetAllStockValues();
                      // updateAbuDhabiCoupons();
                      // deleteAllCouponsByRegions("1778920044187",);
                      // deleteAllCouponsStaffs("1757396838949");
                      // deleteCouponProductsAllnew();
                       // deleteStaffCouponProducts("1757396838949");

                      // onAbuDhabiButtonClick();
                      // onDubaiButtonClick();
                      // onSharjahButtonClick();
                      // onAlAinButtonClick();
                      // onAjmanButtonClick();
                      // onAlbarshaButtonClick();
                      // onTestRegionButtonClick();
                      // onAlTestRegionButtonClick();
                      // onAlFujairaRegionButtonClick();




                      // syncCouponsToRegions("1764238712236000");

                      // clearStockById("1757395406033");
                      // syncCouponsToProducts("1757318619480000");
                      // syncCouponsToStaffProducts("1739871714485000","1775884288277");
                      // syncCouponsToAllStaffInRegion("1739871723728000",);
                      // addStockForExistingStaff(context);
                      // deleteCouponsFromAllStaffInRegion("1739871741817000");
                      // deleteCustomers1();

                      // saveFullSettlementLoop();
                      // addFiveCustomersOnly();
                      // clearStockById("");
                      // clearStockById("1752644562358");
                      // deleteProduct("1752650742112");
                      // deleteUnwantedRoutes();
                      // deleteBillsByRoute("101");
                      // deleteAllTransfersDirect("1739871736669000");
                      // addRegionForAllProducts("Al Test Region");
                      // deleteFiveGallonProducts();
                      // copyFiveGallonToStocks();
                      // copyFiveGallonToStocks();
                      // copyFiveGallonToStocks();

                       // deleteCustomersWhereKottappadi();
                      // cleanupTestRegionCouponTransfers();
                      // storeClearance();
                       // deleteCustomersWhereKottappadiService();
                       //
                       //
                       // deleteCustomersWhereKwottappadiNew();
                       // deleteCustomersWhereKottappadiServiceNew();
                       // deleteCustomersWhereKottappadiSerive();
                       // //
                       // deleteCustomersWhereKottappadiSerive101();
                       // deleteCustomersWhereKottappadiSerive101Ser();

                       // deleteCustomersWhereKottappadiSerive303Ser();
                       // deleteCustomersWhereKottappadiSerive303Cus();
                       //
                       // deleteCustomersWhereKottappadiSerive3616Cus();
                       // deleteCustomersWhereKottappadiSerive616Cus();
                       //
                       // deleteCustomersWhereKottappadiSerive426Cus();
                       // deleteCustomersWhereKottappadiSerive426sERs();
                      // addStockForExistingStaff(context);

                      // addDocIdToAllProducts(context);
                      // addRegionForAllProducts("SHARJAH - AJMAN");
                      // syncStockProductsAndCoupons();
                    },
                    child: const Text('Reset All Stocksasifsss',style: TextStyle(
                        color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
                    ),),
                  ),
                );
              }
          ),
          Consumer<MainProvider>(
              builder: (context15,testPro,child) {
                return Center(
                  child: ElevatedButton(
                    style: const ButtonStyle(
                        backgroundColor:WidgetStatePropertyAll(Colors.blueAccent)
                    ),
                    onPressed: (){
                      print("cliked...............");
                      // resetAllStockValues();
                      // clearStockById("Route1755322966011");
                      // clearStockById("1749710106477");
                      // clearStockById("1749710106477");
                      // deleteProduct("1752650742112");
                      // testPro.addProductsToStocksSubcollection();
                      onAlFujairaRegionButtonClick();
                      // deleteBillsByRoute("8181");
                      // addRegionForAllProducts("Test Region");

                    },
                    child: const Text('Clear all stock one click',style: TextStyle(
                        color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
                    ),),
                  ),
                );
              }
          ),

          SizedBox(height: 20,),
          Consumer<ForTestProvider>(
              builder: (context15,testPro,child) {
                return Center(
                  child: ElevatedButton(
                    style: const ButtonStyle(
                        backgroundColor:WidgetStatePropertyAll(Color(0xff2C3F9D))
                    ),
                    onPressed: (){
                //     testPro.importBulkFixedOtp([
                // "501501501501","502502502502","503503503503","504504504504"
                //     ]);
                      deleteCustomersWhereKwottappadiNew();
                    },
                    child: const Text('Import Fixed Otpss',style: TextStyle(
                        color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
                    ),),
                  ),
                );
              }
          ),
          SizedBox(height: 20,),
          Consumer<MainProvider>(
              builder: (context15,testPro,child) {
                return Center(
                  child: ElevatedButton(
                    style: const ButtonStyle(
                        backgroundColor:WidgetStatePropertyAll(Colors.purple)
                    ),
                    onPressed: (){
                      print("cliked...............");
                      // addCouponsToDbLatest();
                      onAbuDhabiButtonClick();

                    },
                    child: const Text(' Import Coupons ',style: TextStyle(
                        color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
                    ),),
                  ),
                );
              }
          ),
          SizedBox(height: 20,),
          Consumer<ForTestProvider>(
              builder: (context15,testPro,child) {
                return Center(
                  child: ElevatedButton(
                    style: const ButtonStyle(
                        backgroundColor:WidgetStatePropertyAll(Colors.amber)
                    ),
                    onPressed: (){
                      // resetAllStockValues();
                      // clearStockById("Route1757319805607");
                      // saveFullSettlementLoop();
                      // addFiveCustomersOnly();
                      // clearStockById("");
                      // clearStockById("1752644562358");
                      // deleteProduct("1752650742112");
                      // deleteUnwantedRoutes();
                      // deleteBillsByRoute("9048");
                      // deleteAllTransfersDirect("1739871736669000");
                      // addRegionForAllProducts("Al Test Region");
                      // deleteExcelCustomers();
                      // updateNameSearchForRoute81();
                      // updateCustomerCategoryForRouteAndRegion();
                    },
                    child: const Text('Delete loop customer',style: TextStyle(
                        color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
                    ),),
                  ),
                );
              }
          ),
          SizedBox(height: 20,),
          Consumer<ForTestProvider>(
              builder: (context15,testPro,child) {
                return Center(
                  child: ElevatedButton(
                    style: const ButtonStyle(
                        backgroundColor:WidgetStatePropertyAll(Colors.amber)
                    ),
                    onPressed: (){
                      // resetAllStockValues();
                      // clearStockById("Route1757319805607");
                      // saveFullSettlementLoop();
                      // addFiveCustomersOnly();
                      // clearStockById("");
                      // clearStockById("1752644562358");
                      // deleteProduct("1752650742112");
                      // deleteUnwantedRoutes();
                      // deleteCustomers1();
                      deleteCustomersWhereKottappadi();
                      // deleteAllTransfersDirect("1739871736669000");
                      // addRegionForAllProducts("Al Test Region");
                      // deleteExcelCustomers();
                      // updateNameSearchForRoute81();
                      // updateCustomerCategoryForRouteAndRegion();
                    },
                    child: const Text('Delete 9048 loop customer',style: TextStyle(
                        color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
                    ),),
                  ),
                );
              }
          ),
          SizedBox(height: 20,),

          Consumer<ForTestProvider>(
              builder: (context15,testPro,child) {
                return Center(
                  child: ElevatedButton(
                    style: const ButtonStyle(
                        backgroundColor:WidgetStatePropertyAll(Colors.red)
                    ),
                    onPressed: (){
                      // resetAllStockValues();
                      // clearStockById("Route1757319805607");
                      // saveFullSettlementLoop();
                      // addFiveCustomersOnly();
                      // clearStockById("");
                      // clearStockById("1752644562358");
                      // deleteProduct("1752650742112");
                      // deleteUnwantedRoutes();
                      // deleteCustomers1();
                      // deleteCustomersWhereKottappadi();
                      // deleteAllTransfersDirect("1739871736669000");
                      // addRegionForAllProducts("Al Test Region");
                      // deleteExcelCustomers();
                      // updateNameSearchForRoute81();
                      // updateCustomerCategoryForRouteAndRegion();
                      // testPro.deleteDubaiSalesExecutives();
                    },
                    child: const Text('Delete Dubai Executive',style: TextStyle(
                        color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
                    ),),
                  ),
                );
              }
          ),


        ],
      ),
    );
  }
}

Future<void> removePhoneOrders() async {
  try {
    final db = FirebaseFirestore.instance;
    // Query to find documents where ORDER_TYPE is "PHONE"
    final querySnapshot = await db
        .collection("CUSTOMER_CARE_LOGS")
        .where("CALL_TYPE", isEqualTo: "PHONEORDER")
        .get();

    // Create a batch to delete all matching documents
    final batch = db.batch();
    for (var doc in querySnapshot.docs) {
      batch.delete(doc.reference);
    }

    // Commit the batch
    await batch.commit();
    print("Successfully deleted ${querySnapshot.docs.length} phone orders");
  } catch (error) {
    print("Error deleting phone orders: $error");
    // Optionally, rethrow or handle the error as needed
    // throw error;
  }
}

Future<void> resetAllStockValues() async {
  try {
    print("Reseting started ...................... 0");

    final db = FirebaseFirestore.instance;
    QuerySnapshot stocksSnapshot = await db.collection('STOCKS').get();
    WriteBatch batch = db.batch();

    for (QueryDocumentSnapshot doc in stocksSnapshot.docs) {
      print("Resetting STOCK document ID: ${doc.id}");

      Map<String, dynamic> resetData = {
        'TOTAL_FILLED_STOCK': 0,
        'EMPTY_FIVE_GALLON_BOTTLE_STOCK': 0,
        'FILLED_FIVE_GALLON_BOTTLE_STOCK': 0,
      };

      batch.update(doc.reference, resetData);
      await handleSubCollectionProducts(doc.reference, batch);
    }

    await batch.commit();

    print('All stock values reset to 0 successfully.');

  } catch (e) {
    print('Error: $e');
    throw e;
  }
}

Future<void> saveFullSettlementLoop() async {
  try {
    // Your route list (dynamic changing items)
    List<Map<String, dynamic>> routeList = [
      {
        "ROUTE_NO": "9048",
        "ROUTE_ID": "Route1761994471396",
      },
      {
        "ROUTE_NO": "3333",
        "ROUTE_ID": "Route1760352174562",
      },
      {
        "ROUTE_NO": "009",
        "ROUTE_ID": "Route1760352210872",
      },
    ];

    for (var route in routeList) {
      String docId = DateTime.now().millisecondsSinceEpoch.toString();
      DateTime now = DateTime.now();

      await FirebaseFirestore.instance
          .collection("CASHIER_SETTLEMENT")
          .doc(docId)
          .set({
        "ADDED_BY": "Salesman",
        "ADDED_BY_DATE": now,
        "ADDED_DATE": now,
        "ADDED_TIME": "${now.hour}:${now.minute} ${now.hour > 12 ? "PM" : "AM"}",

        "CASHIER": "alCashier ",
        "CASHIER_ID": "1759215527596",
        "CASHIER_PHONE": "9048888888",

        "CASH_RECEIVED": 100,

        "COMPANY_ADJUSTMENT": 0,

        "CORPORATE_CUSTOMER_AMOUNT": 151,
        "CORPORATE_CUSTOMER_COUNT": 2,

        "COUPON_BOOK_SALE_AMOUNT": 41.5,
        "COUPON_BOOK_SALE_COUNT": 3,

        "CREATED_AT": now,

        "CREDIT": 0,
        "CREDIT_CUSTOMER_AMOUNT": 91.5,
        "CREDIT_CUSTOMER_COUNT": 1,
        "CREDIT_LIMIT": 1000,
        "CREDIT_SETTLEMENT_WITH_PAYMENT_STATUS": "NO",

        "DATE": "${now.day}/${now.month}/${now.year}",

        "DEPOSIT_RETURNED_AMOUNT": 5,
        "DEPOSIT_RETURNED_COUNT": 1,

        "DOC_ID": docId,

        "MAINTENANCE_CHARGE_AMOUNT": 0,
        "MAINTENANCE_CHARGE_COUNT": 0,

        "PENALTY": 140,
        "PENALTY_COUNT": 8,

        "PENDING_AMOUNT": 186,
        "RECEIVABLE_AMOUNT": 286,

        "REGION": "Al Barsha",
        "REGION_ID": "1757318619480000",

        // ROUTE dynamic
        "ROUTE_NO": route["ROUTE_NO"],
        "ROUTE_NUMBER": [route["ROUTE_NO"]],
        "ROUTE_ID": route["ROUTE_ID"],

        "SALES_BY_CARD": 10,
        "SALES_BY_CARD_COUNT": 1,

        "SALES_BY_CASH": 291,
        "SALES_BY_CASH_COUNT": 10,

        "SALES_BY_COUPON_AMOUNT": 52,
        "SALES_BY_COUPON_COUNT": 0,

        "SALES_BY_CREDIT": 151,
        "SALES_BY_CREDIT_COUNT": 2,

        "SALES_BY_OFFLINE_COUPON": 0,
        "SALES_BY_OFFLINE_COUPON_COUNT": 0,

        "SALES_BY_ONLINE_COUPON": 0,
        "SALES_BY_ONLINE_COUPON_COUNT": 0,

        "SEARCH_TYPE": "ROUTE",

        "SHORTAGE_AMOUNT": 0,
        "SHORTAGE_COUNT": 0,

        "STAFF_ID": "1757320361836",
        "STAFF_JOB_ROLE": "Salesman",
        "STAFF_NAME": "al salesMan",
        "STAFF_PHONE": "9048555555",

        "STATUS": "Closed",

        "TOTAL_SALES_AMOUNT": 212.5,
      });

      await Future.delayed(Duration(milliseconds: 2)); // generate next doc ID
    }

    print("FULL DATA INSERTED SUCCESSFULLY");

  } catch (e) {
    print("ERROR: $e");
  }
}




Future<void> handleSubCollectionProducts(DocumentReference parentDoc, WriteBatch batch) async {
  try {
    print("Checking PRODUCTS for document ID: ${parentDoc.id}");

    QuerySnapshot productsSnapshot = await parentDoc.collection('PRODUCTS').get();

    for (QueryDocumentSnapshot productDoc in productsSnapshot.docs) {
      print("Resetting PRODUCT ID: ${productDoc.id} under STOCK ID: ${parentDoc.id}");

      Map<String, dynamic> productResetData = {
        'STOCK': 0,
        'TOTAL_STOCK': 0,
      };

      batch.update(productDoc.reference, productResetData);
    }
  } catch (e) {
    print('Sub collection error in PRODUCTS of ${parentDoc.id}: $e');
  }
}


Future<void> clearStockById(String documentId) async {
  try {
    print("Clearing stock for document ID: $documentId");

    final db = FirebaseFirestore.instance;
    DocumentReference stockDoc = db.collection('STOCKS').doc(documentId);

    // Check if document exists
    DocumentSnapshot docSnapshot = await stockDoc.get();
    if (!docSnapshot.exists) {
      print("Document with ID $documentId does not exist");
      return;
    }

    WriteBatch batch = db.batch();

    print("Clearing STOCK document ID: $documentId");

    Map<String, dynamic> resetData = {
      'TOTAL_FILLED_STOCK': 0,
      'EMPTY_FIVE_GALLON_BOTTLE_STOCK': 0,
      'FILLED_FIVE_GALLON_BOTTLE_STOCK': 0,
    };

    batch.update(stockDoc, resetData);
    await handleSubCollectionProductsById(stockDoc, batch);

    await batch.commit();

    print('Stock values reset to 0 successfully for document ID: $documentId');

  } catch (e) {
    print('Error clearing stock for document $documentId: $e');
    throw e;
  }
}

Future<void> deleteBillsByRoute(String routeNumber) async {
  try {
  //   final querySnapshot = await FirebaseFirestore.instance
  //   // .collection('BILLS')
  //   //     .collection('CUSTOMERS')
  //   //     .collection('CREDIT_SETTLEMENT')
  //   // .collection('SERVICE_AGREEMENTS')
  //   //  .collection('CUSTOMER_CARE_LOGS')
  //    .collection('STOCK_TRANSFER')
  //   // .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
  //   // .where('SALES_EXECUTIVE_NAME', isEqualTo: routeNumber)
  //   // .where('ADDED_BY_NAME', isEqualTo: routeNumber)
  //   // .where('ADDED_BY_NAME', isEqualTo: routeNumber)
  //       .where('ROUTE_NUMBER', isEqualTo: routeNumber)
  //   //     .where('INVENTORY_STATUS', isEqualTo: "Inventory In")
  //       // .where('REGION_ID', isEqualTo: routeNumber)
  //   // .where('DELIVERY_DAY', isEqualTo: "Tuesday")
  //   // .where('CUSTOMER_NAME', isEqualTo: "Ali")
  //       .get();
  //
  //   for (final doc in querySnapshot.docs) {
  //     await FirebaseFirestore.instance
  //     // .collection('BILLS')
  //     //     .collection('CREDIT_SETTLEMENT')
  //     // .collection('CUSTOMERS')
  //     .collection('STOCK_TRANSFER')
  //     // .collection('CUSTOMER_CARE_LOGS')
  //     // .collection('SERVICE_AGREEMENTS')
  //         .doc(doc.id)
  //         .delete();
  //
  //     debugPrint('Deleted doc ID: ${doc.id}');
  //   }
  //
  //   debugPrint('✅ All matching BILLS documents deleted for route $routeNumber');
  // } catch (e) {
  //   debugPrint('❌ Error deleting bills for route $routeNumber: $e');
  // }

        // Get today's start and end
        final now = DateTime.now();
        final startOfDay = DateTime(now.year, now.month, now.day);
        final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

        final querySnapshot = await FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .get();

        for (final doc in querySnapshot.docs) {
          await FirebaseFirestore.instance
              .collection('STOCK_TRANSFER')
              .doc(doc.id)
              .delete();

          debugPrint('Deleted doc ID: ${doc.id}');
        }

        debugPrint('✅ Deleted today’s documents for route $routeNumber');
      } catch (e) {
        debugPrint('❌ Error deleting bills: $e');
      }

}

Future<void> deleteCouponsByRegion(String regionId) async {
  try {
    final firestore = FirebaseFirestore.instance;

    // Store unique coupon IDs
    Set<String> couponIds = {};

    // 1. Fetch staff based on region
    final staffSnapshot = await firestore
        .collection('STAFF_DETAILS')
        .where('STAFF_REGION_ID', isEqualTo: regionId)
        .get();

    print("👥 Total staff found: ${staffSnapshot.docs.length}");

    // 2. Loop through each staff
    for (var staffDoc in staffSnapshot.docs) {
      final staffId = staffDoc.id;

      print("➡️ Processing staff: $staffId");

      // Fetch PRODUCTS under STOCKS/{staffId}
      final productsSnapshot = await firestore
          .collection('STOCKS')
          .doc(staffId)
          .collection('PRODUCTS')
          .get();

      WriteBatch batch = firestore.batch();
      int batchCount = 0;

      for (var productDoc in productsSnapshot.docs) {
        final data = productDoc.data();

        final couponId = data['COUPON_ID'];

        // Check COUPON_ID not empty
        if (couponId != null && couponId.toString().isNotEmpty) {
          couponIds.add(couponId.toString());

          batch.delete(productDoc.reference);
          batchCount++;

          // Firestore batch limit safety
          if (batchCount >= 400) {
            await batch.commit();
            batch = firestore.batch();
            batchCount = 0;
          }
        }
      }

      // Commit remaining deletes
      if (batchCount > 0) {
        await batch.commit();
      }

      print("🗑 Deleted products for staff: $staffId");
    }

    print("🎯 Total unique coupons collected: ${couponIds.length}");

    // 3. Delete from COUPONS using REGION_ID + COUPON_ID
    WriteBatch couponBatch = firestore.batch();
    int deleteCount = 0;

    for (String couponId in couponIds) {
      final querySnapshot = await firestore
          .collection('COUPONS')
          .where('COUPON_ID', isEqualTo: couponId)
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      for (var doc in querySnapshot.docs) {
        couponBatch.delete(doc.reference);
        deleteCount++;

        if (deleteCount >= 400) {
          await couponBatch.commit();
          couponBatch = firestore.batch();
          deleteCount = 0;
        }
      }
    }

    if (deleteCount > 0) {
      await couponBatch.commit();
    }

    print("✅ Coupons deleted successfully for region: $regionId");

  } catch (e) {
    print("❌ Error in deletion: $e");
  }
}

Future<void> deleteAllTransfersDirect(String passedRegionId) async {
  final firestore = FirebaseFirestore.instance;

  print("🚀 Direct Delete Started for REGION_ID = $passedRegionId");

  // ------------------------------------------------------
  // 1️⃣ MAIN COLLECTION: STOCK_TRANSFER
  // ------------------------------------------------------
  final mainQuery = await firestore
      .collection('STOCK_TRANSFER')
      .where('REGION_ID', isEqualTo: passedRegionId)
      .get();

  for (var doc in mainQuery.docs) {
    await doc.reference.delete();
    print("🗑 Deleted MAIN STOCK_TRANSFER doc: ${doc.id}");
  }

  // ------------------------------------------------------
  // 2️⃣ SUBCOLLECTION: STOCKS/{doc}/STOCK_TRANSFER
  // ------------------------------------------------------
  final stocksSnapshot = await firestore.collection('STOCKS').get();

  for (var stockDoc in stocksSnapshot.docs) {
    final subQuery = await firestore
        .collection('STOCKS')
        .doc(stockDoc.id)
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: passedRegionId)
        .get();

    for (var subDoc in subQuery.docs) {
      await subDoc.reference.delete();
      print("🗑 Deleted SUB STOCK_TRANSFER doc: ${subDoc.id} (STOCKS/${stockDoc.id})");
    }
  }

  print("🔥 Direct Delete FINISHED for REGION_ID = $passedRegionId");
}



Future<void> addFiveCustomersOnly() async {
  final firestore = FirebaseFirestore.instance;

  CollectionReference customersRef =
  firestore.collection("CUSTOMERS");

  // ---- CUSTOMER LISTS ----
  List<String> customerNames = [
    "Customer One",
    "Customer Two",
    "Customer Three",
    "Customer Four",
    "Customer Five",
  ];

  List<String> customerIds = [
    "CT1763610150001",
    "CT1763610150002",
    "CT1763610150003",
    "CT1763610150004",
    "CT1763610150005",
  ];

  // FIVE GALLON MAP
  Map<String, dynamic> fiveGallonMap = {
    "DEPOSIT": 4,
    "DEPOSIT_PRICE": 20,
    "FACILITY": 2,
    "FACILITY_PRICE": 6.5,
    "TOTAL_COUNT": 6,
    "TOTAL_PRICE": 93,
  };

  // PRODUCTS MAP
  Map<String, dynamic> productsMap = {
    "16 Bottle Rack": {
      "AGREEMENT_TYPE": "NEW",
      "CATEGORY": "Accessories",
      "IMAGE_URL":
      "https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819874900.jpg?alt=media&token=8a925540-2e9e-4438-ad28-cdc70b49d40f",
      "NAME": " 16 Bottle Rack",
      "PLAN": "Facility",
      "PRICE": 10,
      "PRODUCT_ID": "1747819878577",
      "QUANTITY": 1,
      "RETURN_PRODUCT_ID": ""
    },
    "Fresh Mini Water Dispenser": {
      "AGREEMENT_TYPE": "NEW",
      "CATEGORY": "Accessories",
      "IMAGE_URL":
      "https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819533143.jpg?alt=media&token=b9740ac2-1ccb-447f-890b-2ba793d77d93",
      "NAME": " Fresh Mini Water Dispenser",
      "PLAN": "Facility",
      "PRICE": 10,
      "PRODUCT_ID": "1747819536664",
      "QUANTITY": 1,
      "RETURN_PRODUCT_ID": "1747819518679"
    },
    "Used Manual Pump": {
      "AGREEMENT_TYPE": "NEW",
      "CATEGORY": "Accessories",
      "IMAGE_URL":
      "https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819378717.jpg?alt=media&token=78a1ebf7-77dc-4194-b4a3-0bfd7d338e0c",
      "NAME": " Used Manual Pump",
      "PLAN": "Facility",
      "PRICE": 10,
      "PRODUCT_ID": "1747819381960",
      "QUANTITY": 1,
      "RETURN_PRODUCT_ID": "1747819381960"
    },
    "6 Bottle Rack": {
      "AGREEMENT_TYPE": "NEW",
      "CATEGORY": "Accessories",
      "IMAGE_URL":
      "https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819754271.jpg?alt=media&token=c81f2b9c-c8c0-4c83-9a2b-df820c96dcf3",
      "NAME": "6 Bottle Rack",
      "PLAN": "Facility",
      "PRICE": 10,
      "PRODUCT_ID": "1747819758306",
      "QUANTITY": 1,
      "RETURN_PRODUCT_ID": ""
    }
  };

  // LOOP TO ADD 5 CUSTOMERS
  for (int i = 0; i < 5; i++) {
    // DOC ID FORMAT → CCE + Timestamp
    String uniqueId =
        "CCE${DateTime.now().millisecondsSinceEpoch}";

    Map<String, dynamic> data = {
      // ✨ REQUIRED FIELDS
      "CUSTOMER_NAME": customerNames[i],
      "CUSTOMER_ID": customerIds[i],
      "CUSTOMER_PHONE": "68686865",
      "CUSTOMER_CATEGORY": "Residence Customer",
      "CUSTOMER_STATUS": "ACTIVE",
      "CUSTOMER_PRICE": 6.5,

      // ⭐ EXACT DELIVERY DAY FIELD
      "DELIVERY_DAY": "Tuesday",

      "AGREEMENT_TYPE": "NEW",
      "AGREEMENT_ID": "Nw$uniqueId",

      "REGION": "Al Barsha",
      "REGION_ID": "1757318619480000",

      "ROUTE_NUMBER": "9048",

      "BUILDING_ID": "1763445716224",
      "BUILDING_NAME": "Mct building ",
      "BUILDING_LOCATION": "Dicupula, Angola",
      "BUILDING_NUMBER": "h",
      "ROOM_NUMBER": "HX",
      "FLOOR": "YX",

      "FILLED_FIVE_GALLON_BOTTLE": 6,
      "DSR_BOTTLES": 6,
      "RETURN_BOTTLES": 0,

      "TOTAL_PRICE": 119,
      "GRAND_TOTAL": 119,
      "TOTAL_FIVE_GALLON_BOTTLE_PRICE": 39,
      "TAXABLE_TOTAL": 39,

      "CASH": 119,
      "CREDIT": 0,
      "COUPON": 0,
      "COUPON_AMOUNT": 0,
      "DEPOSIT_TOTAL": 80,
      "VAT_AMOUNT": 0,

      "LAST_SERVICE_DATE": Timestamp.now(),
      "LAST_SERVICE_QUANTITY": 6,

      "PAYMENT_TYPE": ["CASH"],

      // 🔥 FULL MAPS
      "PRODUCTS": productsMap,
      "FIVE_GALLON_BOTTLE": fiveGallonMap,

      "SEARCHABLE_FIELD": [
        customerNames[i].toLowerCase(),
        "68686865",
        customerIds[i].toLowerCase()
      ],
    };

    // ADD TO CUSTOMERS COLLECTION
    await customersRef.doc(uniqueId).set(data);
  }
}





// Future<void> deleteBillsByRoute(String routeNumber) async {
//   try {
//     final querySnapshot = await FirebaseFirestore.instance
//         .collection('CUSTOMERS')
//         .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//         .get();
//
//     if (querySnapshot.docs.isEmpty) {
//       debugPrint('🔍 No documents found for route $routeNumber');
//       return;
//     }
//
//     // Method 1: Batch Delete (Most Efficient - up to 500 operations per batch)
//     WriteBatch batch = FirebaseFirestore.instance.batch();
//     int operationCount = 0;
//     int totalDeleted = 0;
//
//     for (final doc in querySnapshot.docs) {
//       batch.delete(doc.reference);
//       operationCount++;
//       totalDeleted++;
//
//       // Execute batch when it reaches 500 operations (Firestore limit)
//       if (operationCount == 500) {
//         await batch.commit();
//         debugPrint('🗑️ Batch deleted $operationCount documents');
//
//         // Create NEW batch for remaining operations
//         batch = FirebaseFirestore.instance.batch(); // Fixed: assign to same variable
//         operationCount = 0;
//       }
//     }
//
//     // Execute remaining operations in the batch
//     if (operationCount > 0) {
//       await batch.commit();
//       debugPrint('🗑️ Final batch deleted $operationCount documents');
//     }
//
//     debugPrint('✅ Successfully deleted $totalDeleted documents for route $routeNumber');
//
//   } catch (e) {
//     debugPrint('❌ Error deleting documents for route $routeNumber: $e');
//     rethrow; // Re-throw to handle error in calling function if needed
//   }
// }
//
// // Alternative Method 2: Parallel Delete (Use only for smaller datasets < 100 docs)
// Future<void> deleteBillsByRouteParallel(String routeNumber) async {
//   try {
//     final querySnapshot = await FirebaseFirestore.instance
//         .collection('CUSTOMERS')
//         .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//         .get();
//
//     if (querySnapshot.docs.isEmpty) {
//       debugPrint('🔍 No documents found for route $routeNumber');
//       return;
//     }
//
//     // Create list of delete futures
//     final deleteFutures = querySnapshot.docs.map((doc) =>
//         FirebaseFirestore.instance
//             .collection('CUSTOMERS')
//             .doc(doc.id)
//             .delete()
//     ).toList();
//
//     // Execute all deletes in parallel
//     await Future.wait(deleteFutures);
//
//     debugPrint('✅ Parallel deleted ${querySnapshot.docs.length} documents for route $routeNumber');
//
//   } catch (e) {
//     debugPrint('❌ Error in parallel delete for route $routeNumber: $e');
//     rethrow;
//   }
// }
//
// // Method 3: Chunked Batch Delete (Best for very large datasets)
// Future<void> deleteBillsByRouteChunked(String routeNumber, {int chunkSize = 500}) async {
//   try {
//     bool hasMore = true;
//     int totalDeleted = 0;
//
//     while (hasMore) {
//       // Get documents in chunks
//       final querySnapshot = await FirebaseFirestore.instance
//           .collection('CUSTOMERS')
//           .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//           .limit(chunkSize)
//           .get();
//
//       if (querySnapshot.docs.isEmpty) {
//         hasMore = false;
//         break;
//       }
//
//       // Batch delete current chunk
//       final batch = FirebaseFirestore.instance.batch();
//       for (final doc in querySnapshot.docs) {
//         batch.delete(doc.reference);
//       }
//
//       await batch.commit();
//       totalDeleted += querySnapshot.docs.length;
//
//       debugPrint('🗑️ Deleted chunk of ${querySnapshot.docs.length} documents');
//
//       // If we got less than chunk size, we're done
//       if (querySnapshot.docs.length < chunkSize) {
//         hasMore = false;
//       }
//     }
//
//     debugPrint('✅ Total deleted $totalDeleted documents for route $routeNumber');
//
//   } catch (e) {
//     debugPrint('❌ Error in chunked delete for route $routeNumber: $e');
//     rethrow;
//   }
// }


Future<void> handleSubCollectionProductsById(DocumentReference parentDoc, WriteBatch batch) async {
  try {
    print("Checking PRODUCTS for document ID: ${parentDoc.id}");

    QuerySnapshot productsSnapshot = await parentDoc.collection('PRODUCTS').get();

    for (QueryDocumentSnapshot productDoc in productsSnapshot.docs) {
      print("Clearing PRODUCT ID: ${productDoc.id} under STOCK ID: ${parentDoc.id}");

      Map<String, dynamic> productResetData = {
        'STOCK': 0,
        'TOTAL_STOCK': 0,
      };

      batch.update(productDoc.reference, productResetData);
    }
  } catch (e) {
    print('Sub collection error in PRODUCTS of ${parentDoc.id}: $e');
  }
}

Future<void> deleteProduct(String productId) async {
  try {
    print("1. Function started - productId: $productId");

    print("2. Fetching STOCKS collection...");
    QuerySnapshot stockSnapshot = await FirebaseFirestore.instance
        .collection('STOCKS')
        .get();

    print("3. STOCKS fetched successfully. Count: ${stockSnapshot.docs.length}");

    WriteBatch batch = FirebaseFirestore.instance.batch();
    int batchCount = 0;
    const int batchLimit = 500;
    bool productFound = false;

    for (var stockDoc in stockSnapshot.docs) {
      print("4. Checking stock: ${stockDoc.id}");

      QuerySnapshot productQuery = await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(stockDoc.id)
          .collection('PRODUCTS')
          .where('PRODUCT_ID', isEqualTo: productId)
          .get();

      print("5. Found ${productQuery.docs.length} products in ${stockDoc.id}");

      for (var productDoc in productQuery.docs) {
        batch.delete(productDoc.reference);
        productFound = true;
        batchCount++;
        print('Product $productId will be deleted from stock ${stockDoc.id}');

        if (batchCount == batchLimit) {
          await batch.commit();
          batch = FirebaseFirestore.instance.batch();
          batchCount = 0;
        }
      }
    }

    if (productFound) {
      if (batchCount > 0) {
        await batch.commit();
      }
      print('All products with ID $productId deleted successfully');
    } else {
      print('Product with ID $productId not found in any stock');
    }
  } catch (e, stack) {
    print('Error deleting product: $e');
    print('Stack: $stack');
  }
}

final List<String> keepRoutes = ["001", "9977", "9966", "9955", "9944","9048","4070","8086"];

Future<void> deleteUnwantedRoutes() async {
  try {
    CollectionReference routesRef = FirebaseFirestore.instance.collection('ROUTES');

    QuerySnapshot snapshot = await routesRef.get();
    for (var doc in snapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      String routeNo = data['ROUTE_NO'] ?? '';

      if (!keepRoutes.contains(routeNo)) {
        await doc.reference.delete();
        print('Deleted Route: $routeNo');
      }
    }

    print('Delete completed!');

  } catch (e) {
    print('Error: $e');
  }
}




bool _isClearing = false;
String _message = '';

bool get isClearing => _isClearing;
String get message => _message;



// Future<void> setSearchNeededFiedld() async {
//
//
//
//   try {
//     final db = FirebaseFirestore.instance;
//     db.collection("CUSTOMERS").get().then((value) async {
//       if(value.docs.isNotEmpty){
//         for(var element in value.docs){
//
//
//
//           db.collection("CUSTOMERS").doc(element.id).set({"SEARCH_NEEDED":true},SetOptions(merge: true));
//         }
//       }
//     })
//   }
//
//
//   catch (e) {
//     print("Error setting search needed field: $e");
//   }
//
// }
Future<void> updateStocksWithBottleIds() async {
  try {
    final db = FirebaseFirestore.instance;
    WriteBatch batch = db.batch();
    final QuerySnapshot<Map<String, dynamic>> stocksSnapshot =
    await db.collection("STOCKS").get();

    for (var doc in stocksSnapshot.docs) {
      batch.set(
        db.collection("STOCKS").doc(doc.id),
        {
          'FILLED_FIVE_GALLON_BOTTLE_ID': '1747818474929',
          'EMPTY_FIVE_GALLON_BOTTLE_ID': '1747818651623',
        },
        SetOptions(merge: true),
      );
    }
    await batch.commit();
    print("All STOCKS documents updated successfully with bottle IDs");
  } catch (e) {
    print("Error updating STOCKS documents: $e");
  }
}








addCouponsToDb(){
  final db = FirebaseFirestore.instance;

  List<double> couponPrices = [320, 160, 65, 425];
  List<double> couponOfferPrices = [377, 182, 71.5, 0];
  List<String> descriptions = ["58 Bottles", "28 Bottles", "11 Bottles", "28 Bottles + Cooler"];

  for (int i = 0; i < couponPrices.length; i++) {
    Map<String, dynamic> couponsMap = {
      "COUPON_IMAGE": "https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/coupen_Img.png?alt=media&token=d793df20-4c5a-4ef4-9a39-9e959b398575",
      "COUPON_PRICE": couponPrices[i],
      "COUPON_OFFER_PRICE": couponOfferPrices[i],
      "DESCRIPTION": descriptions[i],
      "SYMBOL": "AED",
      "REGION": "Test Region",
      "REGION_ID": "1756891204994000",
    };

    db.collection("COUPONS").add(couponsMap);
  }

}

// Function with region parameters
addCouponsToDbLatest({required String regionName, required String regionId,})
async {
  final db = FirebaseFirestore.instance;

  Map<String, Map<String, int>> regionalPrices = {
    "Abu Dhabi": {
      "A": 65, "B": 160, "C": 320, "J": 425, "J": 375,
      "K": 60, "L": 150, "M": 320, "R": 70, "S": 175,
      "T": 350, "N": 250, "P": 500, "U": 290, "V": 100,
      "W": 160, "G": 50, "Q": 100, "X": 175, "Y": 350
    },
    "Dubai": {
      "A": 70, "B": 175, "C": 350, "J": 425, "J": 375,
      "K": 60, "L": 150, "M": 320, "R": 70, "S": 175,
      "T": 350, "N": 250, "P": 500, "U": 290, "V": 100,
      "W": 160, "G": 50, "Q": 0, "X": 175, "Y": 350
    },
    "Sharjah": {
      "A": 70, "B": 175, "C": 350, "J": 425, "J": 375,
      "K": 60, "L": 150, "M": 320, "R": 70, "S": 175,
      "T": 350, "N": 250, "P": 500, "U": 290, "V": 100,
      "W": 160, "G": 50, "Q": 0, "X": 175, "Y": 350
    },
    "Al Ain": {
      "A": 60, "B": 150, "C": 300, "J": 425, "J": 375,
      "K": 0, "L": 0, "M": 0, "R": 0, "S": 0,
      "T": 0, "N": 250, "P": 500, "U": 0, "V": 100,
      "W": 0, "G": 0, "Q": 0, "X": 0, "Y": 0
    },
    "Ajman": {
      "A": 65, "B": 155, "C": 0, "J": 425, "J": 0,
      "K": 0, "L": 0, "M": 0, "R": 0, "S": 0,
      "T": 0, "N": 250, "P": 500, "U": 0, "V": 100,
      "W": 0, "G": 0, "Q": 0, "X": 0, "Y": 0
    },
  "Al Barsha": {
      "A": 65, "B": 155, "C": 0, "J": 425, "J": 375,
      "K": 54, "L": 76, "M": 0, "R": 3, "S": 0,
      "T": 0, "N": 250, "P": 500, "U": 0, "V": 100,
      "W": 7, "G": 4, "Q": 89, "X": 9, "Y": 0
    },
  "Test Region": {
      "A": 65, "B": 155, "C": 0, "J": 425, "J": 0,
      "K": 54, "L": 76, "M": 0, "R": 3, "S": 0,
      "T": 0, "N": 250, "P": 500, "U": 0, "V": 100,
      "W": 7, "G": 4, "Q": 89, "X": 9, "Y": 0
    },

  "Al Test Region": {
      "A": 65, "B": 155, "C": 0, "J": 425, "J": 0,
      "K": 54, "L": 76, "M": 0, "R": 3, "S": 0,
      "T": 0, "N": 250, "P": 500, "U": 0, "V": 100,
      "W": 7, "G": 4, "Q": 89, "X": 9, "Y": 0
    },
    "Fujairah": {
      "A": 65, "B": 155, "C": 0, "J": 425, "J": 0,
      "K": 54, "L": 76, "M": 0, "R": 3, "S": 0,
      "T": 0, "N": 250, "P": 500, "U": 0, "V": 100,
      "W": 7, "G": 4, "Q": 89, "X": 9, "Y": 0
    },
  };

  // List<Map<String, dynamic>> coupons = [
  //   {
  //     "SERIAL_NUMBER": 'A',
  //     "NAME": "A Coupon 10+1",
  //     "DESCRIPTION": "A Coupon 10+1",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'B',
  //     "NAME": "B Coupon 25+3",
  //     "DESCRIPTION": "B Coupon 25+3",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'C',
  //     "NAME": "C Coupon 50+8",
  //     "DESCRIPTION": "C Coupon 50+8",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'J',
  //     "NAME": "J Coupon- 28+Cooler (AED 425)",
  //     "DESCRIPTION": "28 Bottles + Cooler",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'J',
  //     "NAME": "J Coupon- 28+Cooler (AED 375)",
  //     "DESCRIPTION": "28 Bottles + Cooler",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'K',
  //     "NAME": "K Coupon 10+2",
  //     "DESCRIPTION": "K Coupon 10+2",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'L',
  //     "NAME": "L Coupon 25+6",
  //     "DESCRIPTION": "L Coupon 25+6",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'M',
  //     "NAME": "M Coupon 50+15",
  //     "DESCRIPTION": "M Coupon 50+15",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'R',
  //     "NAME": "R Coupon 10+2",
  //     "DESCRIPTION": "R Coupon 10+2",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'S',
  //     "NAME": "S Coupon 25+6",
  //     "DESCRIPTION": "S Coupon 25+6",
  //     "BOTTLE_COUNT": 31,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'T',
  //     "NAME": "T Coupon 50+15",
  //     "DESCRIPTION": "T Coupon 50+15",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'N',
  //     "NAME": "N Coupon 50 leafs",
  //     "DESCRIPTION": "N Coupon 50 leafs",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'P',
  //     "NAME": "P Coupon 100 leafs",
  //     "DESCRIPTION": "P Coupon 100 leafs",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'U',
  //     "NAME": "U Coupon Cooler - 11",
  //     "DESCRIPTION": "11 Bottles + Cooler",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'V',
  //     "NAME": "20 Leafs Coupon V",
  //     "DESCRIPTION": "20 Leafs Coupon V",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'W',
  //     "NAME": "W Coupon 25+5",
  //     "DESCRIPTION": "W Coupon 25+5",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'G',
  //     "NAME": "G Coupon 10 Leafs",
  //     "DESCRIPTION": "G Coupon 10 Leafs",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'Q',
  //     "NAME": "20 Leafs Coupon Q",
  //     "DESCRIPTION": "20 Leafs Coupon Q",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'X',
  //     "NAME": "X Coupon 25+10",
  //     "DESCRIPTION": "X Coupon 25+10",
  //     "BOTTLE_COUNT": 0,
  //   },
  //   {
  //     "SERIAL_NUMBER": 'Y',
  //     "NAME": "Y Coupon 50+25",
  //     "DESCRIPTION": "Y Coupon 50+25",
  //     "BOTTLE_COUNT": 0,
  //   },
  // ];
  List<Map<String, dynamic>> coupons = [
    {
      "SERIAL_NUMBER": 'A',
      "NAME": "A Coupon 10+1",
      "DESCRIPTION": "A Coupon 10+1",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 11,
    },
    {
      "SERIAL_NUMBER": 'B',
      "NAME": "B Coupon 25+3",
      "DESCRIPTION": "B Coupon 25+3",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 28,
    },
    {
      "SERIAL_NUMBER": 'C',
      "NAME": "C Coupon 50+8",
      "DESCRIPTION": "C Coupon 50+8",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 58,
    },
    {
      "SERIAL_NUMBER": 'J',
      "NAME": "J Coupon- 28+Cooler (AED 425)",
      "DESCRIPTION": "28 Bottles + Cooler",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 28,
    },
    {
      "SERIAL_NUMBER": 'J',
      "NAME": "J Coupon- 28+Cooler (AED 375)",
      "DESCRIPTION": "28 Bottles + Cooler",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 28,
    },
    {
      "SERIAL_NUMBER": 'K',
      "NAME": "K Coupon 10+2",
      "DESCRIPTION": "K Coupon 10+2",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 12,
    },
    {
      "SERIAL_NUMBER": 'L',
      "NAME": "L Coupon 25+6",
      "DESCRIPTION": "L Coupon 25+6",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 31,
    },
    {
      "SERIAL_NUMBER": 'M',
      "NAME": "M Coupon 50+15",
      "DESCRIPTION": "M Coupon 50+15",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 65,
    },
    {
      "SERIAL_NUMBER": 'R',
      "NAME": "R Coupon 10+2",
      "DESCRIPTION": "R Coupon 10+2",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 12,
    },
    {
      "SERIAL_NUMBER": 'S',
      "NAME": "S Coupon 25+6",
      "DESCRIPTION": "S Coupon 25+6",
      "BOTTLE_COUNT": 31,
      "LEAF_COUNT": 31,
    },
    {
      "SERIAL_NUMBER": 'T',
      "NAME": "T Coupon 50+15",
      "DESCRIPTION": "T Coupon 50+15",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 65,
    },
    {
      "SERIAL_NUMBER": 'N',
      "NAME": "N Coupon 50 leafs",
      "DESCRIPTION": "N Coupon 50 leafs",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 50,
    },
    {
      "SERIAL_NUMBER": 'P',
      "NAME": "P Coupon 100 leafs",
      "DESCRIPTION": "P Coupon 100 leafs",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 100,
    },
    {
      "SERIAL_NUMBER": 'U',
      "NAME": "U Coupon Cooler - 11",
      "DESCRIPTION": "11 Bottles + Cooler",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 11,
    },
    {
      "SERIAL_NUMBER": 'V',
      "NAME": "20 Leafs Coupon V",
      "DESCRIPTION": "20 Leafs Coupon V",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 20,
    },
    {
      "SERIAL_NUMBER": 'W',
      "NAME": "W Coupon 25+5",
      "DESCRIPTION": "W Coupon 25+5",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 25,
    },
    {
      "SERIAL_NUMBER": 'G',
      "NAME": "G Coupon 10 Leafs",
      "DESCRIPTION": "G Coupon 10 Leafs",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 10,
    },
    {
      "SERIAL_NUMBER": 'Q',
      "NAME": "20 Leafs Coupon Q",
      "DESCRIPTION": "20 Leafs Coupon Q",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 20,
    },
    {
      "SERIAL_NUMBER": 'X',
      "NAME": "X Coupon 25+10",
      "DESCRIPTION": "X Coupon 25+10",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 35,
    },
    {
      "SERIAL_NUMBER": 'Y',
      "NAME": "Y Coupon 50+25",
      "DESCRIPTION": "Y Coupon 50+25",
      "BOTTLE_COUNT": 0,
      "LEAF_COUNT": 75,
    },
  ];

  Map<String, int> pricesForRegion = regionalPrices[regionName] ?? {};
  for (var coupon in coupons) {
    String serialNumber = coupon["SERIAL_NUMBER"];
    int price = pricesForRegion[serialNumber] ?? 0;

    String docId = DateTime.now().millisecondsSinceEpoch.toString();

    await Future.delayed(Duration(milliseconds: 2));
    Map<String, dynamic> couponData = {
      "BOTTLE_COUNT": coupon["BOTTLE_COUNT"],
      "LEAF_COUNT": coupon["LEAF_COUNT"],
      "COUPON_ID": docId,
      "COUPON_IMAGE": "https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/coupen_Img.png?alt=media&token=d793df20-4c5a-4ef4-9a39-9e959b398575",
      "COUPON_PRICE": price,
      "COUPON_LEAF_CALCULATION_PRICE": (coupon["NAME"] == "J Coupon- 28+Cooler (AED 425)" || coupon["NAME"] == "J Coupon- 28+Cooler (AED 375)") ? 205.8 : price,
      "DESCRIPTION": coupon["DESCRIPTION"],
      "NAME": coupon["NAME"],
      "REGION": regionName,
      "REGION_ID": regionId,
      "SERIAL_NUMBER": serialNumber,
      "SYMBOL": "AED",
    };

    await db.collection("COUPONS").doc(docId).set(couponData);

    print("✅ Added: ${coupon["NAME"]} | Region: $regionName | Price: $price AED");
  }

  print("🎉 All coupons added successfully to $regionName!");
}

Future<void> deleteAllCoupons() async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  try {
    // 1. Get ALL documents from the "COUPONS" collection
    final querySnapshot = await firestore.collection('COUPONS').get();

    if (querySnapshot.docs.isEmpty) {
      print("The collection is already empty.");
      return;
    }

    // 2. Start a WriteBatch
    WriteBatch batch = firestore.batch();

    for (var doc in querySnapshot.docs) {
      // Log the data you are about to lose (Optional)
      print("Deleting Coupon: ${doc.get('NAME')} | ID: ${doc.get('COUPON_ID')}");

      // 3. Add each document reference to the batch for deletion
      batch.delete(doc.reference);
    }

    // 4. Commit the batch to the server
    await batch.commit();
    print("Successfully deleted all ${querySnapshot.docs.length} coupons.");

  } catch (e) {
    print("Error during mass deletion: $e");
  }
}
Future<void> deleteAllCouponsByRegions(String couponId) async {
  final firestore = FirebaseFirestore.instance;
  try {
    print(">>> START: couponId=$couponId");

    final stockQuery = await firestore
        .collection('STOCKS')
        .where('REGION_NAME', isEqualTo: "Abu Dhabi")
        .get();

    print(">>> STOCKS found: ${stockQuery.docs.length}");

    WriteBatch batch = firestore.batch();
    int totalDeleted = 0;

    for (var stockDoc in stockQuery.docs) {
      print(">>> Checking stock: ${stockDoc.id}");

      final matchingProducts = await stockDoc.reference
          .collection('PRODUCTS')
          .where('COUPON_ID', isEqualTo: couponId)
          .get();

      print(">>> Matching PRODUCTS in ${stockDoc.id}: ${matchingProducts.docs.length}");

      for (var productDoc in matchingProducts.docs) {
        print(">>> Deleting: ${productDoc.id}");
        batch.delete(productDoc.reference);
        totalDeleted++;
      }

      if (totalDeleted >= 400) {
        print(">>> Batch limit hit — committing...");
        await batch.commit();
        batch = firestore.batch();
        totalDeleted = 0;
        print(">>> Batch reset.");
      }
    }

    if (totalDeleted > 0) {
      print(">>> Final commit: $totalDeleted docs");
      await batch.commit();
      print(">>> DONE. Total deleted: $totalDeleted");
    } else {
      print(">>> No matching docs found for couponId=$couponId");
    }

  } catch (e) {
    print(">>> ERROR: $e");
  }
}
Future<void> deleteAllCouponsStaffs(String staffId) async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  try {
    // 1. Find the document in STOCKS where TYPE_ID matches
    final stockQuery = await firestore
        .collection('STOCKS')
        .where('TYPE_ID', isEqualTo: staffId)
        .get();

    if (stockQuery.docs.isEmpty) {
      print("No stock document found with TYPE_ID: $staffId");
      return;
    }

    WriteBatch batch = firestore.batch();
    int totalDeleted = 0;

    // 2. Loop through the matching stock documents (usually just one)
    for (var stockDoc in stockQuery.docs) {

      // 3. Get the PRODUCTS sub-collection for this specific stock
      final productsSnapshot = await stockDoc.reference
          .collection('PRODUCTS')
          .get();

      for (var productDoc in productsSnapshot.docs) {
        final data = productDoc.data();

        // 4. Check if it is a Coupon and NOT a bottle/warehouse item
        if (data.containsKey('COUPON_ID')) {
          batch.delete(productDoc.reference);
          totalDeleted++;
        }
      }
    }

    // 5. Commit the deletions
    if (totalDeleted > 0) {
      await batch.commit();
      print("Success: Deleted $totalDeleted coupons for TYPE_ID: $staffId");
    } else {
      print("No coupons found to delete.");
    }

  } catch (e) {
    print("Error during deletion: $e");
  }
}
Future<void> updateAbuDhabiCoupons() async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  try {
    print("--- Starting updateAbuDhabiCoupons Process ---");

    // 1. Fetch STOCKS documents where REGION_NAME is 'Abu Dhabi' and TYPE is either 'Sales Executive', 'Driver' or 'Salesman'
    final stockQuery = await firestore
        .collection('STOCKS')
        .where('REGION_NAME', isEqualTo: 'Abu Dhabi')
        .where('TYPE', whereIn: ['Sales Executive', 'Driver', "Salesman"])
        .get();

    // DEBUG: Log how many parent STOCKS documents were fetched
    print("Fetched ${stockQuery.docs.length} matching documents from STOCKS collection.");

    if (stockQuery.docs.isEmpty) {
      print("No stock documents found for Sales Executive, Driver, or Salesman in Abu Dhabi.");
      return;
    }

    WriteBatch batch = firestore.batch();
    int totalUpdated = 0;
    int parentDocCounter = 0;

    // 2. Loop through each matching stock document
    for (var stockDoc in stockQuery.docs) {
      parentDocCounter++;
      String stockId = stockDoc.id;
      var stockData = stockDoc.data();

      print("Processing STOCKS Doc #$parentDocCounter | ID: $stockId | TYPE: ${stockData['TYPE']}");

      // 3. Fetch only the specific document in the PRODUCTS sub-collection that matches the COUPON_ID
      final productsSnapshot = await stockDoc.reference
          .collection('PRODUCTS')
          .where('COUPON_ID', isEqualTo: '1780635495122')
          .get();

      // DEBUG: Log how many matching products were found inside this sub-collection
      if (productsSnapshot.docs.isEmpty) {
        print("  -> No product with COUPON_ID '1780635495122' found in this stock doc.");
      } else {
        print("  -> Found ${productsSnapshot.docs.length} matching product(s) in sub-collection.");
      }

      for (var productDoc in productsSnapshot.docs) {
        // 4. Define the fixed amount data to update
        final updateData = {
          'COUPON_LEAF_CALCULATION_PRICE': 205.80,
        };

        // As requested, using batch.set with SetOptions(merge: true) instead of batch.update
        batch.set(
            productDoc.reference,
            updateData,
            SetOptions(merge: true)
        );

        totalUpdated++;
        print("  [Added to Batch] Product Doc ID: ${productDoc.id} prepared for update.");
      }
    }

    print("--- Loop Complete. Total operations queued in batch: $totalUpdated ---");

    // 5. Commit the batch updates to Firestore
    if (totalUpdated > 0) {
      print("Committing batch to Firestore... Please wait.");
      await batch.commit();
      print("Success: Updated $totalUpdated coupons successfully (Amount: 205.80).");
    } else {
      print("No matching coupons were found across any documents, nothing to update.");
    }

  } catch (e) {
    print("Error during update execution: $e");
  }
}
Future<void> deleteCouponProductsAllnew() async {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  print('====================================');
  print('🔍 Checking STOCKS collection...');
  print('====================================');

  try {
    final QuerySnapshot stocksSnapshot =
    await db.collection('STOCKS').get();

    if (stocksSnapshot.docs.isEmpty) {
      print('❌ STOCKS collection is empty!');
      return;
    }

    print('✅ Found ${stocksSnapshot.docs.length} STOCKS documents\n');

    int totalDeleted = 0;

    for (final stockDoc in stocksSnapshot.docs) {
      print('------------------------------------');
      print('📦 STOCK ID: ${stockDoc.id}');
      print('------------------------------------');

      final QuerySnapshot productsSnapshot = await db
          .collection('STOCKS')
          .doc(stockDoc.id)
          .collection('PRODUCTS')
          .get();

      if (productsSnapshot.docs.isEmpty) {
        print('   ⚠️  No PRODUCTS found - skipping\n');
        continue;
      }

      print('   📋 Found ${productsSnapshot.docs.length} PRODUCTS');

      for (final productDoc in productsSnapshot.docs) {
        final Map<String, dynamic> data =
        productDoc.data() as Map<String, dynamic>;

        if (data.containsKey('COUPON_ID')) {
          print('\n   🗑️  DELETING COUPON PRODUCT:');
          print('   -------------------------');
          print('   PRODUCT DOC ID  : ${productDoc.id}');
          print('   COUPON_ID       : ${data['COUPON_ID'] ?? 'N/A'}');
          print('   NAME            : ${data['NAME'] ?? 'N/A'}');
          print('   DESCRIPTION     : ${data['DESCRIPTION'] ?? 'N/A'}');
          print('   REGION          : ${data['REGION'] ?? 'N/A'}');
          print('   REGION_ID       : ${data['REGION_ID'] ?? 'N/A'}');
          print('   SERIAL_NUMBER   : ${data['SERIAL_NUMBER'] ?? 'N/A'}');
          print('   COUPON_PRICE    : ${data['COUPON_PRICE'] ?? 'N/A'}');
          print('   BOTTLE_COUNT    : ${data['BOTTLE_COUNT'] ?? 'N/A'}');
          print('   LEAF_COUNT      : ${data['LEAF_COUNT'] ?? 'N/A'}');
          print('   COUPON_IMAGE    : ${data['COUPON_IMAGE'] ?? 'N/A'}');
          print('   LAST_UPDATE     : ${data['LAST_UPDATE'] ?? 'N/A'}');
          print('   -------------------------');

          await productDoc.reference.delete();

          totalDeleted++;
          print('   ✅ DELETED SUCCESSFULLY! (Total deleted so far: $totalDeleted)');
        } else {
          print('\n   🟢 KEEPING: ${productDoc.id} - Not a coupon, skipping');
        }
      }

      print('');
    }

    print('====================================');
    print('🎉 ALL DONE!');
    print('✅ Total Coupon Products Deleted : $totalDeleted');
    print('🟢 Other Products are safe - not touched!');
    print('====================================');
  } catch (e) {
    print('❌ ERROR: $e');
  }
}




void onAbuDhabiButtonClick() {
  addCouponsToDbLatest(
    regionName: "Abu Dhabi",
    regionId: "1739871723728000",
  );
}

void onDubaiButtonClick() {
  addCouponsToDbLatest(
    regionName: "Dubai",
    regionId: "1739871714485000",
  );
}

void onSharjahButtonClick() {
  addCouponsToDbLatest(
    regionName: "Sharjah",
    regionId: "1739871741817000",
  );
}

void onAlAinButtonClick() {
  addCouponsToDbLatest(
    regionName: "Al Ain",
    regionId: "1739871736669000",
  );
}

void onAjmanButtonClick() {
  addCouponsToDbLatest(
    regionName: "Ajman",
    regionId: "1743741803209000",
  );
}

void onAlbarshaButtonClick() {
  addCouponsToDbLatest(
    regionName: "Al Barsha",
    regionId: "1757318619480000",
  );
}
void onTestRegionButtonClick() {
  addCouponsToDbLatest(
      regionName: "Test Region",
      regionId: "1756891204994000"
  );
}

void onAlTestRegionButtonClick() {
  addCouponsToDbLatest(
      regionName: "Al Test Region",
      regionId: "1764238712236000"
  );
}
void onAlFujairaRegionButtonClick() {
  addCouponsToDbLatest(
      regionName: "Fujairah",
      regionId: "1767778309532000"
  );
}




newRegion() async {
  final db = FirebaseFirestore.instance;
  final query=await db.collection("REGIONS").get();
  if(query.docs.isNotEmpty){
    for(var ele in query.docs){
      Map<String,dynamic>map =ele.data();
      await db.collection("WEB_REGIONS").doc(ele.id).set(map);
      
    }
  }
  
}

updateCouponId() async {
  final db = FirebaseFirestore.instance;
 final query=await db.collection("COUPONS").get();
 for(var eee in query.docs){
   db.collection("COUPONS").doc(eee.id).set({"NAME":eee.get('DESCRIPTION')},SetOptions(merge: true));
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
      double fiveGallonBottlePrice = 20.0; // Deposit price
      double waterPrice = 6.5; // Facility price (water price)

      double totalFiveGallonPrice = (depositQuantity * fiveGallonBottlePrice) + (facilityQuantity * waterPrice);

      // Create products map with sample data
      Map<String, dynamic> productsMap = {};

      // Add some Pet Bottles  (simulating the selected ones)
      if (Random().nextBool()) {
        productsMap["330 ML x 24 Pcs"] = {
          'NAME': "330 ML x 24 Pcs",
          'PRODUCT_ID': "1744691094342",
          'PRICE': 10,
          'QUANTITY': Random().nextInt(10) + 1,
          'PLAN': "Sale",
          'CATEGORY': "Pet Bottles",
        };
      }

      if (Random().nextBool()) {
        productsMap["220 ml x 1 CARTON"] = {
          'NAME': "220 ml x 1 CARTON",
          'PRODUCT_ID': "1744691424788",
          'PRICE': 10,
          'QUANTITY': Random().nextInt(8) + 1,
          'PLAN': "Sale",
          'CATEGORY': "Pet Bottles",
        };
      }

      // Add some accessories (simulating the selected ones)
      if (Random().nextBool()) {
        productsMap["Used Hot & Cool Dispenser"] = {
          'NAME': "Used Hot & Cool Dispenser",
          'PRODUCT_ID': "1747819226933",
          'PRICE': 350,
          'QUANTITY': Random().nextInt(5) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }
      if (Random().nextBool()) {
        productsMap["Fresh Hot & Cool Dispenser"] = {
          'NAME': " Fresh Hot & Cool Dispenser",
          'PRODUCT_ID': "1747819226933",
          'PRICE': 350,
          'QUANTITY': Random().nextInt(5) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }

      if (Random().nextBool()) {
        productsMap["Used Manual Pump"] = {
          'NAME': "Used Manual Pump",
          'PRODUCT_ID': "1747819381960",
          'PRICE': 15.0,
          'QUANTITY': Random().nextInt(3) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }
      if (Random().nextBool()) {
        productsMap["Fresh Manual Pump"] = {
          'NAME': "Fresh Manual Pump",
          'PRODUCT_ID': "1747819407171",
          'PRICE': 30,
          'QUANTITY': Random().nextInt(2) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }
      if (Random().nextBool()) {
        productsMap["Used Mini Water Dispenser"] = {
          'NAME': "Used Mini Water Dispenser",
          'PRODUCT_ID': "1747819518679",
          'PRICE': 30,
          'QUANTITY': Random().nextInt(2) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }
      if (Random().nextBool()) {
        productsMap["Fresh Mini Water Dispenser"] = {
          'NAME': "Used Mini Water Dispenser",
          'PRODUCT_ID': "1747819536664",
          'PRICE': 30,
          'QUANTITY': Random().nextInt(2) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }
      if (Random().nextBool()) {
        productsMap["4 Bottle Rack"] = {
          'NAME':"4 Bottle Rack",
          'PRODUCT_ID': "1747819689018",
          'PRICE': 30,
          'QUANTITY': Random().nextInt(2) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }
      if (Random().nextBool()) {
        productsMap["6 Bottle Rac"] = {
          'NAME':"6 Bottle Rac",
          'PRODUCT_ID': "1739006945144",
          'PRICE': 30,
          'QUANTITY': Random().nextInt(2) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }
      // Create coupons map with sample data
      // Map<String, dynamic> couponMap = {};
      // List<Map<String, dynamic>> simulatedCoupons = [];
      //
      // // Add some coupons (simulating the selected ones)
      // if (Random().nextBool()) {
      //   simulatedCoupons.add({
      //     'COUPON_ID': "CP${1000 + Random().nextInt(1000)}",
      //     'NAME': "5L Free Water",
      //     'PRICE': 25.0,
      //     'OFFER_PRICE': 20.0,
      //     'REGION': currentRegion,
      //     'SYMBOL': "%",
      //     'OFFER': "20% OFF",
      //     'OFFER_PERCENTAGE': 20.0,
      //     'isSelected': true,
      //   });
      // }
      //
      // if (Random().nextBool()) {
      //   simulatedCoupons.add({
      //     'COUPON_ID': "CP${2000 + Random().nextInt(1000)}",
      //     'NAME': "Buy 3 Get 1 Free",
      //     'PRICE': 30.0,
      //     'OFFER_PRICE': 30.0,
      //     'REGION': currentRegion,
      //     'SYMBOL': "FREE",
      //     'OFFER': "1 FREE",
      //     'OFFER_PERCENTAGE': 0.0,
      //     'isSelected': true,
      //   });
      // }
      //
      // // Process selected coupons
      // for (var coupon in simulatedCoupons) {
      //   couponMap[coupon['NAME']] = {
      //     'COUPON_ID': coupon['COUPON_ID'],
      //     'NAME': coupon['NAME'],
      //     'PRICE': coupon['PRICE'],
      //     'OFFER_PRICE': coupon['OFFER_PRICE'],
      //     'REGION': coupon['REGION'],
      //     'SYMBOL': coupon['SYMBOL'],
      //     'OFFER': coupon['OFFER'],
      //     'OFFER_PERCENTAGE': coupon['OFFER_PERCENTAGE'].toString(),
      //   };
      // }
      //
      // // Calculate coupon totals
      // double couponsTotal = simulatedCoupons
      //     .map((item) => item['PRICE'] as double)
      //     .fold(0.0, (total, price) => total + price);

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
        // "COUPON_PURCHASED": simulatedCoupons.isNotEmpty ? "YES" : "NO",
        // "COUPON_AMOUNT": couponsTotal,
        // "COUPON_COUNT": simulatedCoupons.length,
        // "COUPONS": couponMap,
        "PRODUCTS": productsMap,
      };

      // Create a new document reference with an auto-generated ID
      final docRef = firestore.collection('ENQUIRIES').doc();

      // For customers collection, use the CUSTOMER_ID as the document ID
      // final customerRef = firestore.collection('CUSTOMERS').doc(enquiry['CUSTOMER_ID']);
print("2333333333333333 : ${depositQuantity+facilityQuantity}");
  // Add data to the batch
      batch.set(docRef, {
        ...updatedEnquiry, // Spread the updated enquiry data
        'ROUTE_NUMBER': currentRoute,
        'REGION': currentRegion,
        'REGION_ID': currentRegionId,
        'loggedInUserName': loggedInUserName,
        'loggedInUserId': loggedInUserId,
        'ADDED_BY_ID': loggedInUserId,
        'loggedInUserPhone': loggedInUserPhone,
        'loggedInUserType': loggedInUserType,
        'timestamp': FieldValue.serverTimestamp(), // Add a timestamp
      });
      //
      // batch.set(customerRef, {
      //   ...updatedEnquiry, // Spread the updated enquiry data
      //   'ROUTE_NUMBER': currentRoute,
      //   'REGION': currentRegion,
      //   'REGION_ID': currentRegionId,
      //   'loggedInUserName': loggedInUserName,
      //   'loggedInUserId': loggedInUserId,
      //   'loggedInUserPhone': loggedInUserPhone,
      //   'loggedInUserType': loggedInUserType,
      //   'timestamp': FieldValue.serverTimestamp(), // Add a timestamp
      // });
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





Future<void> deleteExcelCustomers() async {
  final firestore = FirebaseFirestore.instance;

  // Delete CUSTOMERS
  final customerSnapshot = await firestore
      .collection("CUSTOMERS")
        .where("ROUTE_NUMBER", isEqualTo: "2021")
      .get();

  if (customerSnapshot.docs.isNotEmpty) {
    print("Deleting ${customerSnapshot.docs.length} CUSTOMERS...");
    await Future.wait(
      customerSnapshot.docs.map((doc) async {
        return firestore.collection("CUSTOMERS").doc(doc.id).delete();
      }),
    );
  }

  // Delete SERVICE_AGREEMENTS
  final agreementSnapshot = await firestore
      .collection("SERVICE_AGREEMENTS")
      .where("ROUTE_NUMBER", isEqualTo: "2021")
      .get();

  if (agreementSnapshot.docs.isNotEmpty) {
    print("Deleting ${agreementSnapshot.docs.length} SERVICE_AGREEMENTS...");
    await Future.wait(
      agreementSnapshot.docs.map((doc) async {
        return firestore.collection("SERVICE_AGREEMENTS").doc(doc.id).delete();
      }),
    );
  }

  print("Deletion complete.");
}


loopProductImage(){
  final firestore = FirebaseFirestore.instance;
  firestore.collection("STOCKS").get().then((value) {
    if(value.docs.isNotEmpty){
      for(var element in value.docs){
        firestore.collection("STOCKS").doc(element.id).collection("PRODUCTS").where("NAME",isEqualTo: "500 ml (24 Pcs)").get(). then((value) async {
          if(value.docs.isNotEmpty){
            for(var product in value.docs){
             await firestore.collection("STOCKS").doc(element.id).collection("PRODUCTS").doc(product.id).set({
                "PRODUCT_IMAGE": "https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819106417.jpg?alt=media&token=1809ed3b-30ca-4064-9de8-1cc635462732",
                "PRODUCT_IMAGE_BASE64":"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"
              },SetOptions(merge: true));
            }
          }
        });

      }
    }
  });


}




Future<void> syncCouponsToRegions(String regionId) async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  try {
    print("--- Starting Sync Process ---");
    print("Target Region ID: $regionId");

    // 1. Fetch coupons matching the region ID
    QuerySnapshot couponSnapshot = await firestore
        .collection('COUPONS')
        .where('REGION_ID', isEqualTo: regionId)  // ✅ Now using ID
        .get();

    if (couponSnapshot.docs.isEmpty) {
      print("No coupons found for this region ID: $regionId");
      return;
    }

    print("Fetched ${couponSnapshot.docs.length} coupons:");
    for (var doc in couponSnapshot.docs) {
      print("Fetched Coupon: ${doc['NAME']} (ID: ${doc.id})");
    }

    // 2. Find the correct Stock document for this region
    QuerySnapshot stockSnapshot = await firestore
        .collection('STOCKS')
        .where('REGION_ID', isEqualTo: regionId)  // ✅ Now using ID
        .where('TYPE', isEqualTo: 'WAREHOUSE')    // ✅ Added TYPE filter for safety
        .get();

    if (stockSnapshot.docs.isEmpty) {
      print("Error: No matching STOCKS document found for region ID: $regionId");
      return;
    }

    String stockDocId = stockSnapshot.docs.first.id;
    print("Found STOCKS document: $stockDocId");

    CollectionReference productsSubCollection = firestore
        .collection('STOCKS')
        .doc(stockDocId)
        .collection('PRODUCTS');

    // 3. Use WriteBatch to add coupons
    WriteBatch batch = firestore.batch();
    int count = 0;

    for (var couponDoc in couponSnapshot.docs) {
      Map<String, dynamic> couponData = couponDoc.data() as Map<String, dynamic>;

      // Add STOCK field with initial value 0
      couponData['STOCK'] = 0;
      couponData['LAST_UPDATED'] = FieldValue.serverTimestamp();  // ✅ Added timestamp

      DocumentReference productRef = productsSubCollection.doc(couponDoc.id);

      batch.set(productRef, couponData, SetOptions(merge: true));

      count++;
      print("[$count] Preparing to add/update: ${couponData['NAME']} with STOCK: 0");
    }

    // Commit the batch
    await batch.commit();

    print("--- Process Complete ---");
    print("Successfully synced $count coupons to STOCKS -> PRODUCTS");

  } catch (e, stackTrace) {
    print("Critical Error during sync: $e");
    print("Stack trace: $stackTrace");
  }
}

Future<void> syncCouponsToSinlgeStaff(String regionId, String staffId) async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  try {
    print("--- Starting Staff Coupon Sync ---");
    print("Region ID: $regionId | Staff ID: $staffId");

    QuerySnapshot couponSnapshot = await firestore
        .collection('COUPONS')
        .where('REGION_ID', isEqualTo: regionId)
        .get();

    if (couponSnapshot.docs.isEmpty) {
      print("No coupons found to sync for region: $regionId");
      return;
    }

    QuerySnapshot staffStockSnapshot = await firestore
        .collection('STOCKS')
        .where('TYPE_ID', isEqualTo: staffId)
        .where('REGION_ID', isEqualTo: regionId)
        .get();

    if (staffStockSnapshot.docs.isEmpty) {
      print("Error: No STOCKS document found for Staff ID: $staffId");
      return;
    }

    String staffDocId = staffStockSnapshot.docs.first.id;
    print("Found Staff STOCKS document: $staffDocId");

    CollectionReference staffProductsSubCollection = firestore
        .collection('STOCKS')
        .doc(staffDocId)
        .collection('PRODUCTS');

    WriteBatch batch = firestore.batch();
    int count = 0;

    for (var couponDoc in couponSnapshot.docs) {
      Map<String, dynamic> couponData = couponDoc.data() as Map<String, dynamic>;

      couponData['STOCK'] = 0;
      couponData['LAST_UPDATED'] = FieldValue.serverTimestamp();

      DocumentReference productRef = staffProductsSubCollection.doc(couponDoc.id);

      batch.set(productRef, couponData, SetOptions(merge: true));
      count++;
    }

    await batch.commit();

    print("--- Sync Complete ---");
    print("Successfully added $count coupons to Staff ($staffId) stock.");

  } catch (e, stackTrace) {
    print("Error during staff coupon sync: $e");
    print("Stack trace: $stackTrace");
  }
}

Future<void> syncCouponsToAllStaffInRegion(String regionId) async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  try {
    print("🔄 ============================================");
    print("🔄 Starting Region-Wide Coupon Sync");
    print("📍 Region ID: $regionId");
    print("🔄 ============================================\n");

    // Step 1: Fetch Coupons
    final QuerySnapshot couponSnapshot = await firestore
        .collection('COUPONS')
        .where('REGION_ID', isEqualTo: regionId)
        .get();

    if (couponSnapshot.docs.isEmpty) {
      print("⚠️ No coupons found for region: $regionId");
      return;
    }

    print("✅ Found ${couponSnapshot.docs.length} coupons in region\n");

    // Step 2: Fetch Staff
    final QuerySnapshot staffStockSnapshot = await firestore
        .collection('STOCKS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('TYPE', whereIn: ['Salesman', 'Driver', 'Sales Executive',"Cashier"])
        .get();

    if (staffStockSnapshot.docs.isEmpty) {
      print("⚠️ No staff found in region: $regionId");
      return;
    }

    print("✅ Found ${staffStockSnapshot.docs.length} staff members\n");
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n");

    int totalOperations = 0;
    int staffCounter = 0;

    // Step 3: Loop each staff ONE BY ONE with their OWN fresh batch
    for (var staffDoc in staffStockSnapshot.docs) {
      staffCounter++;
      final String staffDocId = staffDoc.id;
      final Map<String, dynamic> staffData =
      staffDoc.data() as Map<String, dynamic>;
      final String staffType = staffData['TYPE'] ?? 'Unknown';
      final String staffName = staffData['TYPE_NAME'] ?? 'Unknown';

      print("👤 Staff #$staffCounter:");
      print("   Name        : $staffName");
      print("   Type        : $staffType");
      print("   Doc ID      : $staffDocId");
      print("   Coupons     : ${couponSnapshot.docs.length} to sync");
      print("");

      final CollectionReference staffProductsRef = firestore
          .collection('STOCKS')
          .doc(staffDocId)
          .collection('PRODUCTS');

      // ✅ Fresh batch for EVERY staff - no mixing between staff
      WriteBatch batch = firestore.batch();
      int batchCount = 0;
      int staffOperations = 0;

      for (var couponDoc in couponSnapshot.docs) {
        final Map<String, dynamic> couponData =
        Map<String, dynamic>.from(couponDoc.data() as Map<String, dynamic>);

        couponData['STOCK'] = 0;

        final DocumentReference productRef =
        staffProductsRef.doc(couponDoc.id);

        print("   🎟️  Queuing Coupon:");
        print("       COUPON_ID     : ${couponData['COUPON_ID'] ?? 'N/A'}");
        print("       NAME          : ${couponData['NAME'] ?? 'N/A'}");
        print("       SERIAL_NUMBER : ${couponData['SERIAL_NUMBER'] ?? 'N/A'}");
        print("       REGION        : ${couponData['REGION'] ?? 'N/A'}");
        print("       COUPON_PRICE  : ${couponData['COUPON_PRICE'] ?? 'N/A'}");
        print("       LEAF_COUNT    : ${couponData['LEAF_COUNT'] ?? 'N/A'}");
        print("       BOTTLE_COUNT  : ${couponData['BOTTLE_COUNT'] ?? 'N/A'}");
        print("       STOCK set to  : 0");

        batch.set(productRef, couponData, SetOptions(merge: true));
        batchCount++;
        staffOperations++;
        totalOperations++;

        // ✅ Commit and fresh batch if hitting 450 limit
        if (batchCount >= 450) {
          await batch.commit();
          print(
              "\n   💾 Mid-Batch committed: $batchCount ops for $staffName | Total so far: $totalOperations\n");
          batch = firestore.batch();
          batchCount = 0;
        }
      }

      // ✅ Commit remaining for this staff
      if (batchCount > 0) {
        await batch.commit();
        print("");
        print(
            "   💾 Final batch committed for $staffName: $staffOperations coupons synced");
      }

      print("   ✅ DONE for $staffName ($staffType)");
      print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n");
    }

    // Final Summary
    print("✅ ============================================");
    print("✅ SYNC COMPLETE!");
    print("✅ ============================================");
    print("📊 Summary:");
    print("   • Total Staff Synced  : ${staffStockSnapshot.docs.length}");
    print("   • Coupons per Staff   : ${couponSnapshot.docs.length}");
    print("   • Total Operations    : $totalOperations");
    print("✅ ============================================\n");
  } catch (e, stackTrace) {
    print("❌ ============================================");
    print("❌ ERROR DURING SYNC");
    print("❌ ============================================");
    print("Error: $e");
    print("Stack trace: $stackTrace");
    print("❌ ============================================\n");
  }
}

Future<void> deleteCouponsFromAllStaffInRegion(String regionId) async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  try {
    print("🗑️ ============================================");
    print("🗑️ Starting Region-Wide Coupon DELETE");
    print("📍 Region ID: $regionId");
    print("🗑️ ============================================\n");

    // Step 1: STOCKS → Region + Type filter
    final QuerySnapshot staffStockSnapshot = await firestore
        .collection('STOCKS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('TYPE', whereIn: ['Salesman', 'Driver', 'Sales Executive',"Cashier"])
        .get();

    if (staffStockSnapshot.docs.isEmpty) {
      print("⚠️ No staff found in region: $regionId");
      return;
    }

    print("✅ Found ${staffStockSnapshot.docs.length} staff members\n");
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n");

    int totalDeleted = 0;
    int staffCounter = 0;

    for (var staffDoc in staffStockSnapshot.docs) {
      staffCounter++;
      final String staffDocId = staffDoc.id;
      final Map<String, dynamic> staffData =
      staffDoc.data() as Map<String, dynamic>;
      final String staffType = staffData['TYPE'] ?? 'Unknown';
      final String staffName = staffData['TYPE_NAME'] ?? 'Unknown';

      print("👤 Staff #$staffCounter:");
      print("   Name   : $staffName");
      print("   Type   : $staffType");
      print("   Doc ID : $staffDocId");

      final QuerySnapshot productsSnapshot = await firestore
          .collection('STOCKS')
          .doc(staffDocId)
          .collection('PRODUCTS')
          .get();

      if (productsSnapshot.docs.isEmpty) {
        print("   ⚠️ No PRODUCTS found - skipping\n");
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n");
        continue;
      }

      print("   📋 Found ${productsSnapshot.docs.length} PRODUCTS\n");

      WriteBatch batch = firestore.batch();
      int batchCount = 0;
      int staffDeleted = 0;

      for (var productDoc in productsSnapshot.docs) {
        final Map<String, dynamic> data =
        productDoc.data() as Map<String, dynamic>;


        if (data.containsKey('COUPON_ID')) {
          print("   🗑️  DELETING COUPON:");
          print("       PRODUCT DOC ID  : ${productDoc.id}");
          print("       COUPON_ID       : ${data['COUPON_ID'] ?? 'N/A'}");
          print("       NAME            : ${data['NAME'] ?? 'N/A'}");
          print("       SERIAL_NUMBER   : ${data['SERIAL_NUMBER'] ?? 'N/A'}");
          print("       REGION          : ${data['REGION'] ?? 'N/A'}");
          print("       COUPON_PRICE    : ${data['COUPON_PRICE'] ?? 'N/A'}");
          print("       LEAF_COUNT      : ${data['LEAF_COUNT'] ?? 'N/A'}");
          print("       BOTTLE_COUNT    : ${data['BOTTLE_COUNT'] ?? 'N/A'}");

          batch.delete(productDoc.reference);
          batchCount++;
          staffDeleted++;
          totalDeleted++;

          if (batchCount >= 450) {
            await batch.commit();
            print("\n   💾 Mid-Batch committed: $batchCount ops | Total: $totalDeleted\n");
            batch = firestore.batch();
            batchCount = 0;
          }
        } else {
          print("   🟢 KEEPING: ${productDoc.id} - Not a coupon, skipping");
        }
      }


      if (batchCount > 0) {
        await batch.commit();
        print("\n   💾 Final batch committed for $staffName");
      }

      print("   ✅ DONE - Deleted $staffDeleted coupons from $staffName ($staffType)");
      print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n");
    }

    print("✅ ============================================");
    print("✅ DELETE COMPLETE!");
    print("✅ ============================================");
    print("📊 Summary:");
    print("   • Total Staff Processed : ${staffStockSnapshot.docs.length}");
    print("   • Total Coupons Deleted : $totalDeleted");
    print("   • Other Products        : SAFE - Not touched!");
    print("✅ ============================================\n");

  } catch (e, stackTrace) {
    print("❌ ============================================");
    print("❌ ERROR DURING DELETE");
    print("❌ ============================================");
    print("Error: $e");
    print("Stack trace: $stackTrace");
    print("❌ ============================================\n");
  }
}



Future<void> addStockForExistingStaff(BuildContext context) async {
  try {

    final FirebaseFirestore db = FirebaseFirestore.instance;
    // ✅ Fixed values from your staff data
      const String staffId = "1768207340591139";
    const String staffName = "ALI SHAFEEQ AWF";
    const String staffJobRole = "Salesman";
    const String regionId = "1767778309532000";
    const String regionName =
        "Fujairah";
    const List<String> routes = ["805"];
    const List<String> routeIds = ["Route1767778413196"];

    final now = DateTime.now();
    final timestampNow = Timestamp.fromDate(now);

    final results = await Future.wait([
      db.collection('PRODUCTS').get(),
      db.collection('COUPONS').where('REGION_ID', isEqualTo: regionId).get(),
    ]);

    final QuerySnapshot<Map<String, dynamic>> productsSnapshot =
    results[0] as QuerySnapshot<Map<String, dynamic>>;

    final QuerySnapshot<Map<String, dynamic>> couponsSnapshot =
    results[1] as QuerySnapshot<Map<String, dynamic>>;

    String filledBottleId = '';
    String emptyBottleId = '';
    for (var doc in productsSnapshot.docs) {
      final p = doc.data();
      final name = p['PRODUCT_NAME']?.toString() ?? '';
      if (name == 'Filled Five Gallon Bottle') filledBottleId = p['PRODUCT_ID'] ?? '';
      if (name == 'Empty Five Gallon Bottle') emptyBottleId = p['PRODUCT_ID'] ?? '';
    }

    final Map<String, dynamic> stockData = {
      "TYPE": staffJobRole,
      "TYPE_NAME": staffName,
      "TYPE_ID": staffId,
      "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
      "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
      "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
      "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
      "TOTAL_FILLED_STOCK": 0,
      "REGION_NAME": regionName,
      "REGION_ID": regionId,
      "ROUTE": routes,
      "ROUTE_ID": routeIds,
      "ADDED_TIME": timestampNow,
    };


    final stockDocRef = db.collection("STOCKS").doc(staffId);
    WriteBatch currentBatch = db.batch();
    List<WriteBatch> batches = [currentBatch];
    int currentOps = 0;
    const int batchLimit = 450;


    currentBatch.set(stockDocRef, stockData, SetOptions(merge: true));
    currentOps++;

    for (var doc in productsSnapshot.docs) {
      final p = doc.data();
      final productId = p['PRODUCT_ID']?.toString() ?? '';
      if (productId.isEmpty) continue;

      if (currentOps >= batchLimit) {
        currentBatch = db.batch();
        batches.add(currentBatch);
        currentOps = 0;
      }

      final productDocRef = stockDocRef.collection('PRODUCTS').doc(productId);
      currentBatch.set(
        productDocRef,
        {
          ...p,
          "STOCK": 0,
          "MINIMUM_STOCK": 0,
          "TOTAL_STOCK": 0,
          "LAST_UPDATE": timestampNow,
        },
        SetOptions(merge: true),
      );
      currentOps++;
    }

    // ✅ Add COUPONS to PRODUCTS subcollection
    for (var doc in couponsSnapshot.docs) {
      if (currentOps >= batchLimit) {
        currentBatch = db.batch();
        batches.add(currentBatch);
        currentOps = 0;
      }

      final couponId = doc.id;
      final couponMap = doc.data();

      final couponDocRef = stockDocRef.collection('PRODUCTS').doc(couponId);
      currentBatch.set(
        couponDocRef,
        {
          ...couponMap,
          "STOCK": 0,
          "LAST_UPDATE": timestampNow,
        },
        SetOptions(merge: true),
      );
      currentOps++;
    }

    // ✅ Commit all batches
    for (var b in batches) {
      await b.commit();
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Stock added successfully for "UMMAR FAROOQ MECHEERI"!'),
        backgroundColor: Colors.green,
      ),
    );

    print("✅ Stock created for staffId: $staffId");
  } catch (e, st) {
    print("❌ Error adding stock: $e\n$st");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error: $e'),
        backgroundColor: Colors.red,
      ),
    );
  } finally {

  }
}




Future<void> syncStockProductsAndCoupons() async {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  const String targetRegionId = "1775298145794000";
  const String targetType = "WAREHOUSE";

  try {
    final QuerySnapshot stocksQuery = await db
        .collection('STOCKS')
        .where('REGION_ID', isEqualTo: targetRegionId)
        .where('TYPE', isEqualTo: targetType)
        .limit(1)
        .get();

    if (stocksQuery.docs.isEmpty) {
      print('STOCKS doc not get');
      return;
    }

    final DocumentReference warehouseDocRef =
        stocksQuery.docs.first.reference;

    // ════════════════════════════════════════════════════════════
    // LOOP 1 — PRODUCTS subcollection  DELETE
    // ════════════════════════════════════════════════════════════
    // final QuerySnapshot existingProducts = await warehouseDocRef
    //     .collection('PRODUCTS')
    //     .get();
    //
    // if (existingProducts.docs.isNotEmpty) {
    //   WriteBatch deleteBatch = db.batch();
    //   int deleteCount = 0;
    //
    //   for (final doc in existingProducts.docs) {
    //     deleteBatch.delete(doc.reference);
    //     deleteCount++;
    //
    //     if (deleteCount % 500 == 0) {
    //       await deleteBatch.commit();
    //       deleteBatch = db.batch();
    //     }
    //   }
    //   await deleteBatch.commit();
    //   print('Loop 1 complete — ${existingProducts.docs.length} docs deleted');
    // }
    //
    // // ════════════════════════════════════════════════════════════
    // // LOOP 2A — Main PRODUCTS → STOCKS/PRODUCTS subcollection ADD
    // // ════════════════════════════════════════════════════════════
    // final QuerySnapshot allProducts =
    // await db.collection('PRODUCTS').get();
    //
    // if (allProducts.docs.isNotEmpty) {
    //   WriteBatch productBatch = db.batch();
    //   int productCount = 0;
    //
    //   for (final productDoc in allProducts.docs) {
    //     final Map<String, dynamic> productData =
    //     productDoc.data() as Map<String, dynamic>;
    //
    //     final String productId =
    //         productData['PRODUCT_ID'] ?? productDoc.id;
    //
    //     final DocumentReference targetRef = warehouseDocRef
    //         .collection('PRODUCTS')
    //         .doc(productId);
    //
    //     productBatch.set(targetRef, productData, SetOptions(merge: false));
    //     productCount++;
    //
    //     if (productCount % 500 == 0) {
    //       await productBatch.commit();
    //       productBatch = db.batch();
    //     }
    //     productBatch.set(targetRef, {
    //       ...productData,
    //       'STOCK': 0,
    //     }, SetOptions(merge: false));
    //   }
    //   await productBatch.commit();
    //   print('Loop 2A complete — ${allProducts.docs.length} products added');
    // }

    // ════════════════════════════════════════════════════════════
    // LOOP 2B — COUPONS (same REGION_ID) → STOCKS/COUPONS subcollection ADD
    // ════════════════════════════════════════════════════════════
    final QuerySnapshot regionCoupons = await db
        .collection('COUPONS')
        .where('REGION_ID', isEqualTo: targetRegionId)
        .get();

    if (regionCoupons.docs.isNotEmpty) {
      WriteBatch couponBatch = db.batch();
      int couponCount = 0;

      for (final couponDoc in regionCoupons.docs) {
        final Map<String, dynamic> couponData =
        couponDoc.data() as Map<String, dynamic>;

        final String couponId =
            couponData['COUPON_ID'] ?? couponDoc.id;

        final Map<String, dynamic> couponDataWithStock = {
          ...couponData,
          'STOCK': 0,
        };

        final DocumentReference couponRef = warehouseDocRef
            .collection('PRODUCTS')
            .doc(couponId);

        couponBatch.set(couponRef, couponDataWithStock,
            SetOptions(merge: false));
        couponCount++;

        if (couponCount % 500 == 0) {
          await couponBatch.commit();
          couponBatch = db.batch();
        }
      }
      await couponBatch.commit();
      print('Loop 2B complete — ${regionCoupons.docs.length} coupons added');
    }

    print('✅  successfully sync');
  } catch (e) {
    print('❌ Error: $e');
    rethrow;
  }
}

Future<void> syncCouponsToStaffProducts(String regionId, String staffId) async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  try {
    print("--- Starting Staff Coupon Sync ---");
    print("Region ID: $regionId | Staff ID: $staffId");

    QuerySnapshot couponSnapshot = await firestore
        .collection('COUPONS')
        .where('REGION_ID', isEqualTo: regionId)
        .get();

    if (couponSnapshot.docs.isEmpty) {
      print("No coupons found to sync for region: $regionId");
      return;
    }

    QuerySnapshot staffStockSnapshot = await firestore
        .collection('STOCKS')
        .where('TYPE_ID', isEqualTo: staffId)
        .where('REGION_ID', isEqualTo: regionId)
        .get();

    if (staffStockSnapshot.docs.isEmpty) {
      print("Error: No STOCKS document found for Staff ID: $staffId");
      return;
    }

    String staffDocId = staffStockSnapshot.docs.first.id;
    print("Found Staff STOCKS document: $staffDocId");

    CollectionReference staffProductsSubCollection = firestore
        .collection('STOCKS')
        .doc(staffDocId)
        .collection('PRODUCTS');

    WriteBatch batch = firestore.batch();
    int count = 0;

    for (var couponDoc in couponSnapshot.docs) {
      Map<String, dynamic> couponData = couponDoc.data() as Map<String, dynamic>;

      couponData['STOCK'] = 0;
      couponData['LAST_UPDATED'] = FieldValue.serverTimestamp();

      DocumentReference productRef = staffProductsSubCollection.doc(couponDoc.id);

      batch.set(productRef, couponData, SetOptions(merge: true));
      count++;
    }

    await batch.commit();

    print("--- Sync Complete ---");
    print("Successfully added $count coupons to Staff ($staffId) stock.");

  } catch (e, stackTrace) {
    print("Error during staff coupon sync: $e");
    print("Stack trace: $stackTrace");
  }
}



Future<void> cleanupTestRegionCouponTransfers() async {
  final firestore = FirebaseFirestore.instance;
  final staffTypes = ['Salesman', 'Driver', 'Cashier', 'Sales Executive'];

  // ====================== 1. MAIN COLLECTION - STOCK_TRANFER ======================
  print('🧹 Deleting from STOCK_TRANFER (Test Region + COUPON_TRANSFER)...');

  final mainSnap = await firestore
      .collection('STOCK_TRANFER')
      .where('REGION_NAME', isEqualTo: 'Test Region')
      .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
      .get();

  for (final doc in mainSnap.docs) {
    await doc.reference.delete();
  }
  print('✅ STOCK_TRANFER-ൽ നിന്ന് ${mainSnap.docs.length} documents delete ചെയ്തു.');

  // ====================== 2. STOCKS COLLECTION ======================
  print('🧹 Processing STOCKS collection...');

  final stocksSnap = await firestore
      .collection('STOCKS')
      .where('TYPE', whereIn: staffTypes)
      .where('REGION_NAME', isEqualTo: 'Test Region')
      .get();

  int totalTransfersDeleted = 0;
  int totalStocksReset = 0;

  for (final staffDoc in stocksSnap.docs) {
    final staffId = staffDoc.id;
    final staffType = staffDoc.data()['TYPE'] ?? 'Unknown';

    // 2a. STOCK_TRANSFER sub-collection → delete COUPON_TRANSFER
    final subTransferSnap = await staffDoc.reference
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
        .get();

    for (final t in subTransferSnap.docs) {
      await t.reference.delete();
      totalTransfersDeleted++;
    }


    final productsSnap = await staffDoc.reference
        .collection('PRODUCTS')
        .get();

    for (final p in productsSnap.docs) {
      final data = p.data();


      if (data.containsKey('COUPON_ID') && data['COUPON_ID'] != null) {
        await p.reference.update({'STOCK': 0});
        totalStocksReset++;
      }
    }

    print('   → $staffId ($staffType) : ${subTransferSnap.docs.length} transfers deleted, $totalStocksReset coupons reset');
  }

  print('\n🎉 Cleanup Completed!');
  print('   Total Transfers Deleted : $totalTransfersDeleted');
  print('   Total Coupon Stocks Reset to 0 : $totalStocksReset');
}



/// Store Clearance - INVENTORY + WAREHOUSE Cleanup
Future<void> storeClearance() async {
  final firestore = FirebaseFirestore.instance;

  print('🚀 Starting Store Clearance for Test Region...');

  // ====================== 1. INVENTORY CLEARANCE ======================
  final inventorySnap = await firestore
      .collection('STOCK_TRANSFER')
      .where('REGION_NAME', isEqualTo: 'Test Region')
      .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
      .get();

  int inventoryDeleted = 0;

  for (final invDoc in inventorySnap.docs) {
    final data = invDoc.data();
    final coupons = data['COUPONS'] as List<dynamic>?;


    if (coupons != null && coupons.isNotEmpty) {
      await invDoc.reference.delete();
      inventoryDeleted++;
    }
  }
  print('✅ INVENTORY (Inventory In + has COUPONS) deleted: $inventoryDeleted');

  // ====================== 2. WAREHOUSE STOCK RESET ======================
  final warehouseSnap = await firestore
      .collection('STOCKS')
      .where('TYPE', isEqualTo: 'WAREHOUSE')
      .where('REGION_NAME', isEqualTo: 'Test Region')
      .get();

  int warehouseStocksReset = 0;

  for (final whDoc in warehouseSnap.docs) {
    final productsSnap = await whDoc.reference.collection('PRODUCTS').get();

    for (final p in productsSnap.docs) {
      final data = p.data();

      // COUPON_ID ഉള്ള documents മാത്രം
      if (data.containsKey('COUPON_ID') && data['COUPON_ID'] != null) {
        await p.reference.update({'STOCK': 0});
        warehouseStocksReset++;
      }
    }
  }
  print('✅ WAREHOUSE STOCKS reset to 0: $warehouseStocksReset');

  // ====================== SUMMARY ======================
  print('\n🎉 Store Clearance Finished Successfully!');
  print('   Inventory Documents Deleted : $inventoryDeleted');
  print('   Warehouse Stocks Reset      : $warehouseStocksReset');
}

Future<void> syncStaffFirstNameToStocks() async {
  final db = FirebaseFirestore.instance;

  print("========== SYNC START ==========");

  try {
    // STEP 1: Fetch all Sales Executive staff from STAFF_DETAILS
    print("Step 1: Fetching STAFF_DETAILS where STAFF_JOB_ROLE = 'Sales Executive'...");

    QuerySnapshot staffSnapshot = await db
        .collection("STAFF_DETAILS")
        .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
        .get();

    print("Staff docs found: ${staffSnapshot.docs.length}");

    if (staffSnapshot.docs.isEmpty) {
      print("No staff found with role 'Sales Executive'. Aborting sync.");
      print("========== SYNC END ==========");
      return;
    }

    // STEP 2: Build a map of STAFF_ID -> FIRST_NAME
    Map<String, String> staffIdToFirstName = {};

    for (var staffDoc in staffSnapshot.docs) {
      try {
        Map<String, dynamic> staffData = staffDoc.data() as Map<String, dynamic>;

        String staffId = staffData['STAFF_ID']?.toString() ?? '';
        String firstName = staffData['FIRST_NAME']?.toString() ?? '';

        if (staffId.isEmpty || firstName.isEmpty) {
          print("Skipping staff doc ${staffDoc.id} -> missing STAFF_ID or FIRST_NAME");
          continue;
        }

        staffIdToFirstName[staffId] = firstName;
        print("Mapped -> STAFF_ID: $staffId | FIRST_NAME: $firstName");
      } catch (e) {
        print("Error reading staff doc ${staffDoc.id}: $e");
        continue;
      }
    }

    print("Total valid staff mapped: ${staffIdToFirstName.length}");

    if (staffIdToFirstName.isEmpty) {
      print("No valid staff mappings built. Aborting sync.");
      print("========== SYNC END ==========");
      return;
    }

    // STEP 3: Fetch all STOCKS docs where TYPE = 'Sales Executive'
    print("Step 2: Fetching STOCKS where TYPE = 'Sales Executive'...");

    QuerySnapshot stocksSnapshot = await db
        .collection("STOCKS")
        .where('TYPE', isEqualTo: 'Sales Executive')
        .get();

    print("Stock docs found: ${stocksSnapshot.docs.length}");

    if (stocksSnapshot.docs.isEmpty) {
      print("No STOCKS docs found for 'Sales Executive'. Nothing to update.");
      print("========== SYNC END ==========");
      return;
    }

    // STEP 4: Match TYPE_ID with STAFF_ID and prepare batch update
    int matchedCount = 0;
    int skippedCount = 0;
    int alreadyCorrectCount = 0;

    // Firestore batch limit is 500 writes, so we chunk if needed
    List<WriteBatch> batches = [];
    WriteBatch currentBatch = db.batch();
    int opsInCurrentBatch = 0;

    for (var stockDoc in stocksSnapshot.docs) {
      try {
        Map<String, dynamic> stockData = stockDoc.data() as Map<String, dynamic>;

        String typeId = stockData['TYPE_ID']?.toString() ?? '';
        String currentTypeName = stockData['TYPE_NAME']?.toString() ?? '';

        if (typeId.isEmpty) {
          print("Skipping STOCKS doc ${stockDoc.id} -> TYPE_ID missing");
          skippedCount++;
          continue;
        }

        if (!staffIdToFirstName.containsKey(typeId)) {
          print("Skipping STOCKS doc ${stockDoc.id} -> No matching staff for TYPE_ID: $typeId");
          skippedCount++;
          continue;
        }

        String correctFirstName = staffIdToFirstName[typeId]!;

        if (currentTypeName == correctFirstName) {
          print("Already correct -> STOCKS doc ${stockDoc.id} | TYPE_ID: $typeId | TYPE_NAME: $currentTypeName (no update needed)");
          alreadyCorrectCount++;
          continue;
        }

        print("MATCH -> STOCKS doc ${stockDoc.id}");
        print("   TYPE_ID: $typeId");
        print("   OLD TYPE_NAME: $currentTypeName");
        print("   NEW TYPE_NAME: $correctFirstName");

        // Only update TYPE_NAME field, nothing else, merge true = no other fields touched
        currentBatch.set(
          stockDoc.reference,
          {'TYPE_NAME': correctFirstName},
          SetOptions(merge: true),
        );

        opsInCurrentBatch++;
        matchedCount++;

        // Firestore batch max = 500 operations
        if (opsInCurrentBatch >= 450) {
          batches.add(currentBatch);
          currentBatch = db.batch();
          opsInCurrentBatch = 0;
        }
      } catch (e) {
        print("Error processing STOCKS doc ${stockDoc.id}: $e");
        skippedCount++;
        continue;
      }
    }

    // Add the last batch if it has pending operations
    if (opsInCurrentBatch > 0) {
      batches.add(currentBatch);
    }

    print("---------------------------------");
    print("Matched & queued for update: $matchedCount");
    print("Already correct (skipped): $alreadyCorrectCount");
    print("Skipped (no match/error): $skippedCount");
    print("Total batches to commit: ${batches.length}");
    print("---------------------------------");

    if (batches.isEmpty) {
      print("No updates needed. Nothing was changed.");
      print("========== SYNC END ==========");
      return;
    }

    // STEP 5: Commit all batches
    for (int i = 0; i < batches.length; i++) {
      print("Committing batch ${i + 1} of ${batches.length}...");
      await batches[i].commit();
      print("Batch ${i + 1} committed successfully.");
    }

    print("========== SYNC COMPLETE ==========");
    print("Total STOCKS docs updated: $matchedCount");
  } catch (e, stackTrace) {
    print("SYNC ERROR: $e");
    print("StackTrace: $stackTrace");
  }
}

Future<void> deleteTestRegionRoute8086Staff() async {
  try {

    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection('STAFF_DETAILS')
        .where('STAFF_REGION', isEqualTo: 'Test Region')
        .where('STAFF_ROUTE', arrayContains: '8086')
        .get();

    if (querySnapshot.docs.isEmpty) {
      print('Matching documents onnum illa.');
      return;
    }


    WriteBatch batch = FirebaseFirestore.instance.batch();

    for (DocumentSnapshot doc in querySnapshot.docs) {
      batch.delete(doc.reference);
    }

    // Step 3: batch commit cheyyumbol maathrame delete nadakku
    await batch.commit();

    print('${querySnapshot.docs.length} documents delete cheythu.');
  } catch (e) {
    print('Error: $e');
  }
}

Future<void> deleteStocksAndTheirProducts() async {
  try {
    int totalProductsDeleted = 0;
    int totalStocksDeleted = 0;

    // Step 1: STOCKS main collection-il NAME == "1"
    // aayittulla documents query cheyyunnu
    QuerySnapshot stocksSnapshot = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where('NAME', isEqualTo: '1')
        .get();

    if (stocksSnapshot.docs.isEmpty) {
      print('STOCKS-il NAME = "1" aayi onnum illa.');
      return;
    }

    print('${stocksSnapshot.docs.length} matching STOCKS doc(s) kandethi. Process thudangunnu...');

    // Step 2: Ella matching STOCKS doc-um loop cheyyunnu
    for (DocumentSnapshot stockDoc in stocksSnapshot.docs) {
      String stockId = stockDoc.id;

      // Step 2a: Ee STOCKS doc inte PRODUCTS sub-collection full ayi edukkunnu
      QuerySnapshot productsSnapshot = await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(stockId)
          .collection('PRODUCTS')
          .get();

      if (productsSnapshot.docs.isNotEmpty) {
        // Step 2b: PRODUCTS sub-docs okke batch delete cheyyunnu (500 limit chunk cheythu)
        List<DocumentSnapshot> productDocs = productsSnapshot.docs;
        for (int i = 0; i < productDocs.length; i += 500) {
          WriteBatch batch = FirebaseFirestore.instance.batch();
          List<DocumentSnapshot> chunk = productDocs.sublist(
            i,
            (i + 500 > productDocs.length) ? productDocs.length : i + 500,
          );
          for (DocumentSnapshot doc in chunk) {
            batch.delete(doc.reference);
          }
          await batch.commit();
          totalProductsDeleted += chunk.length;
        }
        print('STOCKS ID: $stockId -> ${productsSnapshot.docs.length} PRODUCTS document(s) delete cheythu.');
      } else {
        print('STOCKS ID: $stockId -> PRODUCTS sub-collection onnum illa.');
      }

      // Step 3: PRODUCTS okke delete kazhinjatinu shesham main STOCKS document delete cheyyunnu
      await FirebaseFirestore.instance.collection('STOCKS').doc(stockId).delete();
      totalStocksDeleted++;
      print('STOCKS ID: $stockId -> STOCKS document delete cheythu.');
    }

    // Step 4: Final summary
    print('--------- FINAL SUMMARY ---------');
    print('Total STOCKS deleted   : $totalStocksDeleted');
    print('Total PRODUCTS deleted : $totalProductsDeleted');
    print('----------------------------------');
  } catch (e) {
    print('Error: $e');
  }
}



final FirebaseFirestore _firestore = FirebaseFirestore.instance;

/// ============================================================
/// ONE SINGLE FUNCTION - Region based delete + stock reset
/// ============================================================
/// [regionName] - REGION_NAME (REQUIRED). Empty aayal onnum
/// delete/update cheyyilla, function safe ayi return cheyyum.
///
/// FLOW:
///   1) STOCK_TRANSFER -> INVENTORY_STATUS == "Inventory In" -> DELETE
///   2) STOCK_TRANSFER -> INVENTORY_STATUS == "OUT"           -> DELETE
///   3) STOCK_TRANSFER -> TYPE == "wareHouse"                 -> DELETE
///   4) STOCKS (REGION_NAME + TYPE=="WAREHOUSE") kandethum.
///      ⚠️ STOCKS PARENT DOC DELETE CHEYYILLA.
///      Athinte kezhil ulla "STOCK_TRANSFER" subcollection docs
///      maathram (in/out/etc) DELETE cheyyum.
///   5) STOCKS (REGION_NAME match) -> kezhil "PRODUCTS" subcollection
///      -> ella product doc-inteyum "STOCK" field -> 0 (int) SET.
/// ============================================================
Future<void> deleteRegionData(String regionName) async {
  final firestore = FirebaseFirestore.instance;
  final region = regionName.trim();
  const int batchLimit = 400; // Firestore max 500 -> safe margin

  // ---------- SAFETY CHECK (MUST HAVE) ----------
  if (region.isEmpty) {
    print('❌ STOP: REGION_NAME empty aanu / kodukkiyittilla. '
        'Onnum delete/update cheyyunnilla. Function exit cheyyunnu.');
    return;
  }

  print('==============================================');
  print('🚀 START -> REGION_NAME: "$region"');
  print('==============================================');

  try {
    // ---------------------------------------------------------
    // STEP 1, 2, 3 -> STOCK_TRANSFER collection nere delete
    // (field, value pairs loop cheythu ella condition um handle cheyyum)
    // ---------------------------------------------------------
    final stockTransferConditions = [
      {'field': 'INVENTORY_STATUS', 'value': 'Inventory In', 'label': 'STOCK_TRANSFER (Inventory In)'},
      {'field': 'INVENTORY_STATUS', 'value': 'OUT', 'label': 'STOCK_TRANSFER (OUT)'},
      {'field': 'TYPE', 'value': 'wareHouse', 'label': 'STOCK_TRANSFER (TYPE=wareHouse)'},
    ];

    for (final cond in stockTransferConditions) {
      final label = cond['label']!;
      int totalDeleted = 0;

      print('🔎 $label -> query start cheyyunnu...');

      while (true) {
        final snapshot = await firestore
            .collection('STOCK_TRANSFER')
            .where('REGION_NAME', isEqualTo: region)
            .where(cond['field']!, isEqualTo: cond['value'])
            .limit(batchLimit)
            .get();

        if (snapshot.docs.isEmpty) break;

        final batch = firestore.batch();
        for (final doc in snapshot.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();

        totalDeleted += snapshot.docs.length;
        print('🗑️ $label -> ${snapshot.docs.length} docs delete cheythu '
            '(total: $totalDeleted)');

        if (snapshot.docs.length < batchLimit) break;
      }

      if (totalDeleted == 0) {
        print('ℹ️ $label -> delete cheyyan docs onnum kandilla.');
      } else {
        print('✅ $label -> total $totalDeleted docs delete cheythu.');
      }
    }

    // ---------------------------------------------------------
    // STEP 4 -> STOCKS (region + WAREHOUSE) kandethi, athinte
    // kezhil ulla STOCK_TRANSFER subcollection docs maathram delete.
    // STOCKS PARENT DOC ORIKKALUM DELETE CHEYYUNNILLA.
    // ---------------------------------------------------------
    print('🔎 STOCKS (WAREHOUSE) -> query start cheyyunnu...');
    int stocksFound = 0;
    int subDocsDeleted = 0;

    while (true) {
      final snapshot = await firestore
          .collection('STOCKS')
          .where('REGION_NAME', isEqualTo: region)
          .where('TYPE', isEqualTo: 'WAREHOUSE')
          .limit(batchLimit)
          .get();

      if (snapshot.docs.isEmpty) break;

      for (final stockDoc in snapshot.docs) {
        stocksFound++;

        // STOCKS doc-inte kezhil ulla STOCK_TRANSFER subcollection
        // docs maathram delete cheyyum (parent doc safe)
        while (true) {
          final subSnapshot = await stockDoc.reference
              .collection('STOCK_TRANSFER')
              .limit(batchLimit)
              .get();

          if (subSnapshot.docs.isEmpty) break;

          final subBatch = firestore.batch();
          for (final subDoc in subSnapshot.docs) {
            subBatch.delete(subDoc.reference);
          }
          await subBatch.commit();

          subDocsDeleted += subSnapshot.docs.length;
          print('   ↳ 🗑️ STOCKS/${stockDoc.id}/STOCK_TRANSFER -> '
              '${subSnapshot.docs.length} docs delete cheythu');

          if (subSnapshot.docs.length < batchLimit) break;
        }

        // ⚠️ IVIDE stockDoc.reference.delete() CALL CHEYYUNNILLA.
        // STOCKS parent document SAFE aayi nilanilkkum.
      }

      if (snapshot.docs.length < batchLimit) break;
    }

    if (stocksFound == 0) {
      print('ℹ️ STOCKS (WAREHOUSE) -> match aavunna docs onnum kandilla.');
    } else {
      print('✅ STOCKS (WAREHOUSE) -> $stocksFound STOCKS docs check cheythu, '
          'total $subDocsDeleted STOCK_TRANSFER sub-docs delete cheythu. '
          '(STOCKS parent docs ellam SAFE aanu)');
    }

    // ---------------------------------------------------------
    // STEP 5 -> STOCKS (region match) -> PRODUCTS subcollection
    // -> ella product doc-inteyum STOCK field -> 0 (int) set
    // ---------------------------------------------------------
    print('🔎 PRODUCTS (STOCK reset) -> STOCKS docs query cheyyunnu...');

    // final allStocksSnapshot = await firestore
    //     .collection('STOCKS')
    //     .where('REGION_NAME', isEqualTo: region)
    //     .get();
    //
    // int productsUpdated = 0;
    //
    // for (final stockDoc in allStocksSnapshot.docs) {
    //   while (true) {
    //     final productsSnapshot = await stockDoc.reference
    //         .collection('PRODUCTS')
    //         .limit(batchLimit)
    //         .get();
    //
    //     if (productsSnapshot.docs.isEmpty) break;
    //
    //     final updateBatch = firestore.batch();
    //     for (final productDoc in productsSnapshot.docs) {
    //       updateBatch.update(productDoc.reference, {'STOCK': 0});
    //     }
    //     await updateBatch.commit();
    //
    //     productsUpdated += productsSnapshot.docs.length;
    //     print('   ↳ 🔄 STOCKS/${stockDoc.id}/PRODUCTS -> '
    //         '${productsSnapshot.docs.length} docs "STOCK" = 0 set cheythu');
    //
    //     if (productsSnapshot.docs.length < batchLimit) break;
    //   }
    // }
    //
    // if (productsUpdated == 0) {
    //   print('ℹ️ PRODUCTS (STOCK reset) -> update cheyyan docs onnum kandilla.');
    // } else {
    //   print('✅ PRODUCTS (STOCK reset) -> total $productsUpdated product docs '
    //       '"STOCK" field 0 ayi set cheythu.');
    // }

    print('==============================================');
    print('✅ SUCCESS: Ella step um complete aayi -> REGION_NAME: "$region"');
    print('==============================================');
  } catch (e, st) {
    print('🔥 ERROR: Process cheyyumbol issue vannu -> $e');
    print(st);
  }
}





Future<void> deleteStockTransferByRegion(String regionId) async {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final CollectionReference stockTransferRef = db.collection("STOCK_TRANSFER");

  print("🚀 Starting deletion for REGION_ID: $regionId");

  try {

    final futures = await Future.wait([
      // Inventory In
      stockTransferRef
          .where("REGION_ID", isEqualTo: regionId)
          .where("INVENTORY_STATUS", isEqualTo: "Inventory In")
          .get(),

      // OUT
      stockTransferRef
          .where("REGION_ID", isEqualTo: regionId)
          .where("INVENTORY_STATUS", isEqualTo: "OUT")
          .get(),

      // Approved + LOADED + wareHouse (from this region)
      stockTransferRef
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TYPE", isEqualTo: "LOADED")
          .where("TYPE", isEqualTo: "wareHouse")
          .get(),

      // Approved + LOADED + wareHouse (to this region)
      stockTransferRef
          .where("TRANSFER_TO_ID", isEqualTo: regionId)
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TYPE", isEqualTo: "LOADED")
          .where("TYPE", isEqualTo: "wareHouse")
          .get(),

      // Approved + LOADED + Store Operator/Manager → Route/Sales Executive
      stockTransferRef
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TYPE", isEqualTo: "LOADED")
          .where("ADDED_BY_TYPE", whereIn: ["Store Operator", "Store Manager"])
          .where("TRANSFER_TO", whereIn: ["Route", "Sales Executive"])
          .get(),

      // Approved + UNLOADED + Store Operator/Manager → Route/Sales Executive
      stockTransferRef
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TYPE", isEqualTo: "UNLOADED")
          .where("ADDED_BY_TYPE", whereIn: ["Store Operator", "Store Manager"])
          .where("TRANSFER_TO", whereIn: ["Route", "Sales Executive"])
          .get(),

      // DAMAGE
      stockTransferRef
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_TYPE", isEqualTo: "DAMAGE")
          .get(),
    ]);


    final Set<String> docIdsToDelete = {};

    for (var i = 0; i < futures.length; i++) {
      final snapshot = futures[i];
      print("📦 Query ${i + 1}: Found ${snapshot.docs.length} documents");

      for (var doc in snapshot.docs) {
        docIdsToDelete.add(doc.id);
      }
    }

    print("🔢 Total unique documents to delete: ${docIdsToDelete.length}");

    if (docIdsToDelete.isEmpty) {
      print("✅ No documents found for this region. Nothing to delete.");
      return;
    }


    const int batchSize = 500;
    final List<String> docIdsList = docIdsToDelete.toList();
    int totalDeleted = 0;

    for (int i = 0; i < docIdsList.length; i += batchSize) {
      final batch = db.batch();
      final end = (i + batchSize < docIdsList.length)
          ? i + batchSize
          : docIdsList.length;

      final currentChunk = docIdsList.sublist(i, end);

      for (String docId in currentChunk) {
        final docRef = stockTransferRef.doc(docId);
        batch.delete(docRef);
      }

      print("🗑️ Deleting batch ${(i ~/ batchSize) + 1} "
          "(${currentChunk.length} documents)...");

      await batch.commit();
      totalDeleted += currentChunk.length;

      print("✅ Batch ${(i ~/ batchSize) + 1} deleted successfully. "
          "Total deleted so far: $totalDeleted");
    }

    print("🎉 All done! Successfully deleted $totalDeleted documents "
        "from STOCK_TRANSFER for regionId: $regionId");
  } catch (e, stackTrace) {
    print("❌ Error while deleting STOCK_TRANSFER documents: $e");
    print("StackTrace: $stackTrace");
    rethrow;
  }
}

Future<void> deleteStockTransferByRegionAll(String regionId, String stockDocId) async {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // 1) Top-level main collection (പഴയത് പോലെ തന്നെ)
  final CollectionReference stockTransferRef = db.collection("STOCK_TRANSFER");

  // 2) STOCKS/{stockDocId}/STOCK_TRANSFER  (പുതിയത് - sub collection)
  final CollectionReference stockSubTransferRef =
  db.collection("STOCKS").doc(stockDocId).collection("STOCK_TRANSFER");

  print("🚀 Starting deletion for REGION_ID: $regionId, STOCK_DOC_ID: $stockDocId");

  try {
    final futures = await Future.wait([
      stockTransferRef
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_TYPE", whereIn: ["COUPON", "COUPON_TRANSFER"])
          .get(),
      stockSubTransferRef
          .where("REGION_ID", isEqualTo: regionId)
          .where("TRANSFER_TYPE", whereIn: ["COUPON", "COUPON_TRANSFER"])
          .get(),
    ]);

    // ⚠️ ശ്രദ്ധിക്കുക: doc.id മാത്രം വച്ചാൽ പോരാ, രണ്ട് വേറെ collection ആയതിനാൽ
    // reference (full path) വച്ച് വേണം track ചെയ്യാൻ. അല്ലെങ്കിൽ id ഒരേപോലിരുന്നാൽ
    // ഒരെണ്ണം skip ആയിപ്പോകും.
    final List<DocumentReference> docRefsToDelete = [];
    final Set<String> seenPaths = {};

    for (var i = 0; i < futures.length; i++) {
      final snapshot = futures[i];
      print("📦 Query ${i + 1}: Found ${snapshot.docs.length} documents");
      for (var doc in snapshot.docs) {
        final path = doc.reference.path;
        if (seenPaths.add(path)) {
          docRefsToDelete.add(doc.reference);
        }
      }
    }

    print("🔢 Total unique documents to delete: ${docRefsToDelete.length}");

    if (docRefsToDelete.isEmpty) {
      print("✅ No documents found for this region. Nothing to delete.");
      return;
    }

    const int batchSize = 500;
    int totalDeleted = 0;

    for (int i = 0; i < docRefsToDelete.length; i += batchSize) {
      final batch = db.batch();
      final end = (i + batchSize < docRefsToDelete.length)
          ? i + batchSize
          : docRefsToDelete.length;
      final currentChunk = docRefsToDelete.sublist(i, end);

      for (final ref in currentChunk) {
        batch.delete(ref);
      }

      print("🗑️ Deleting batch ${(i ~/ batchSize) + 1} (${currentChunk.length} documents)...");
      await batch.commit();
      totalDeleted += currentChunk.length;
      print("✅ Batch ${(i ~/ batchSize) + 1} deleted. Total: $totalDeleted");
    }

    print("🎉 All done! Deleted $totalDeleted documents for regionId: $regionId");
  } catch (e, stackTrace) {
    print("❌ Error while deleting: $e");
    print("StackTrace: $stackTrace");
    rethrow;
  }
}
Future<void> clearStockForCouponProducts(String stockDocId) async {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // STOCKS/{stockDocId}/PRODUCTS
  final CollectionReference productsRef =
  db.collection("STOCKS").doc(stockDocId).collection("PRODUCTS");

  print("🚀 Starting STOCK clear for STOCKS/$stockDocId/PRODUCTS");

  try {
    // TYPE == "COUPON" ഉള്ളതും, COUPON_ID field exist ചെയ്യുന്നതുമായ docs മാത്രം
    final snapshot = await productsRef
        .where("TYPE", isEqualTo: "COUPON")
        .where("COUPON_ID", isNotEqualTo: null) // field exist ചെയ്യുന്ന docs മാത്രം
        .get();

    print("📦 Found ${snapshot.docs.length} COUPON products with COUPON_ID");

    if (snapshot.docs.isEmpty) {
      print("✅ No matching PRODUCTS docs found. Nothing to update.");
      return;
    }

    const int batchSize = 500;
    final List<QueryDocumentSnapshot> docsList = snapshot.docs;
    int totalUpdated = 0;

    for (int i = 0; i < docsList.length; i += batchSize) {
      final batch = db.batch();
      final end = (i + batchSize < docsList.length)
          ? i + batchSize
          : docsList.length;

      final currentChunk = docsList.sublist(i, end);

      for (final doc in currentChunk) {
        batch.update(doc.reference, {
          "STOCK": 0,
          "TOTAL_STOCK": 0,
        });
      }

      print("🔄 Updating batch ${(i ~/ batchSize) + 1} "
          "(${currentChunk.length} documents)...");

      await batch.commit();
      totalUpdated += currentChunk.length;

      print("✅ Batch ${(i ~/ batchSize) + 1} updated. "
          "Total updated so far: $totalUpdated");
    }

    print("🎉 All done! STOCK & TOTAL_STOCK cleared for $totalUpdated "
        "PRODUCTS docs in STOCKS/$stockDocId");
  } catch (e, stackTrace) {
    print("❌ Error while clearing STOCK: $e");
    print("StackTrace: $stackTrace");
    rethrow;
  }
}
Future<void> clearStockForRoleProductsByRegion(String regionId) async {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final CollectionReference stocksRef = db.collection("STOCKS");

  print("🚀 Step 1: Finding STOCKS docs for REGION_ID: $regionId "
      "with TYPE in [Salesman, Driver, Sales Executive]");

  try {
    // STEP 1: STOCKS (top-level) ൽ REGION_ID + job role TYPE വച്ച് docs കണ്ടെത്തുക
    final stocksSnapshot = await stocksRef
        .where("REGION_ID", isEqualTo: regionId)
        // .where("TYPE", isEqualTo: "Cashier")
    .where("TYPE", whereIn: ["Cashier", "Driver", "Sales Executive"])
        .get();

    print("📦 Found ${stocksSnapshot.docs.length} STOCKS docs matching region + role");

    if (stocksSnapshot.docs.isEmpty) {
      print("✅ No matching STOCKS docs found. Nothing to update.");
      return;
    }

    final List<DocumentReference> productDocsToUpdate = [];

    // STEP 2: ഓരോ STOCKS doc ന്റെയും അകത്തുള്ള PRODUCTS subcollection ൽ കയറുക
    for (final stockDoc in stocksSnapshot.docs) {
      print("🔎 Checking STOCKS/${stockDoc.id}/PRODUCTS ...");

      final productsSnapshot = await stockDoc.reference
          .collection("PRODUCTS")
          .where("COUPON_ID", isNotEqualTo: null) // COUPON_ID exist ചെയ്യുന്ന docs മാത്രം
          .get();

      print("   📦 Found ${productsSnapshot.docs.length} PRODUCTS docs "
          "inside STOCKS/${stockDoc.id}");

      for (final productDoc in productsSnapshot.docs) {
        final data = productDoc.data() as Map<String, dynamic>;
        final currentStock = data["STOCK"];

        // ⚠️ STOCK already 0 ആണെങ്കിൽ ഈ doc skip ചെയ്യുക - എടുക്കണ്ട
        if (currentStock == null || currentStock == 0) {
          print("   ⏭️ Skipping ${productDoc.id} - STOCK already 0");
          continue;
        }

        productDocsToUpdate.add(productDoc.reference);
      }
    }

    print("🔢 Total PRODUCTS docs to update (STOCK > 0 only): "
        "${productDocsToUpdate.length}");

    if (productDocsToUpdate.isEmpty) {
      print("✅ No PRODUCTS docs with STOCK > 0 found. Nothing to update.");
      return;
    }

    // STEP 3: STOCK = 0, TOTAL_STOCK = 0 ആയി batch update
    const int batchSize = 500;
    int totalUpdated = 0;

    for (int i = 0; i < productDocsToUpdate.length; i += batchSize) {
      final batch = db.batch();
      final end = (i + batchSize < productDocsToUpdate.length)
          ? i + batchSize
          : productDocsToUpdate.length;

      final currentChunk = productDocsToUpdate.sublist(i, end);

      for (final ref in currentChunk) {
        batch.update(ref, {
          "STOCK": 0,
          "TOTAL_STOCK": 0,
        });
      }

      print("🔄 Updating batch ${(i ~/ batchSize) + 1} "
          "(${currentChunk.length} documents)...");

      await batch.commit();
      totalUpdated += currentChunk.length;

      print("✅ Batch ${(i ~/ batchSize) + 1} updated. "
          "Total updated so far: $totalUpdated");
    }

    print("🎉 All done! STOCK & TOTAL_STOCK cleared for $totalUpdated "
        "PRODUCTS docs under REGION_ID: $regionId");
  } catch (e, stackTrace) {
    print("❌ Error while clearing STOCK: $e");
    print("StackTrace: $stackTrace");
    rethrow;
  }
}
Future<void> deleteUserCouponData(String userId) async {
  try {
    final db = FirebaseFirestore.instance;
    print('');
    print('========================================');
    print('START DELETE');
    print('USER ID: $userId');
    print('========================================');


    // =====================================================
    // 1. DELETE BILLS
    // =====================================================

    print('');
    print('========== BILLS FETCH START ==========');

    final billsSnapshot = await db
        .collection('BILLS')
        .where('ADDED_BY_ID', isEqualTo: userId)
        .where('COUPON_BOOK', isEqualTo: 'YES')
        .get();

    print(
      'BILLS matching documents: '
          '${billsSnapshot.docs.length}',
    );

    for (final doc in billsSnapshot.docs) {
      print('BILLS FOUND: ${doc.id}');
    }

    for (final doc in billsSnapshot.docs) {
      await doc.reference.delete();

      print('BILLS DELETED: ${doc.id}');
    }

    print('========== BILLS DELETE COMPLETE ==========');


    // =====================================================
    // 2. DELETE TOP-LEVEL STOCK_TRANSFER - UNLOADING
    // =====================================================

    print('');
    print('========== TOP STOCK_TRANSFER UNLOADING ==========');

    final unloadingSnapshot = await db
        .collection('STOCK_TRANSFER')
        .where(
      'TRANSFER_TO_STAFF_ID',
      isEqualTo: userId,
    )
        .where(
      'TRANSFER_TYPE',
      isEqualTo: 'COUPON_TRANSFER',
    )
        .where(
      'TRANSFER_STATUS',
      isEqualTo: 'Approved',
    )
        .where(
      'TYPE',
      isEqualTo: 'UNLOADING',
    )
        .get();

    print(
      'TOP UNLOADING matching documents: '
          '${unloadingSnapshot.docs.length}',
    );

    for (final doc in unloadingSnapshot.docs) {
      print('TOP UNLOADING FOUND: ${doc.id}');
    }

    for (final doc in unloadingSnapshot.docs) {
      await doc.reference.delete();

      print('TOP UNLOADING DELETED: ${doc.id}');
    }

    print(
      '========== TOP UNLOADING DELETE COMPLETE ==========',
    );


    // =====================================================
    // 3. DELETE TOP-LEVEL STOCK_TRANSFER - LOADING
    // =====================================================

    print('');
    print('========== TOP STOCK_TRANSFER LOADING ==========');

    final loadingSnapshot = await db
        .collection('STOCK_TRANSFER')
        .where(
      'TRANSFER_TO_STAFF_ID',
      isEqualTo: userId,
    )
        .where(
      'TRANSFER_TYPE',
      isEqualTo: 'COUPON_TRANSFER',
    )
        .where(
      'TRANSFER_STATUS',
      isEqualTo: 'Approved',
    )
        .where(
      'TYPE',
      isEqualTo: 'LOADING',
    )
        .get();

    print(
      'TOP LOADING matching documents: '
          '${loadingSnapshot.docs.length}',
    );

    for (final doc in loadingSnapshot.docs) {
      print('TOP LOADING FOUND: ${doc.id}');
    }

    for (final doc in loadingSnapshot.docs) {
      await doc.reference.delete();

      print('TOP LOADING DELETED: ${doc.id}');
    }

    print(
      '========== TOP LOADING DELETE COMPLETE ==========',
    );


    // =====================================================
    // 4. DELETE STOCK_TRANSFER INSIDE STOCKS/{userId}
    //
    // IMPORTANT:
    // STOCKS MAIN DOCUMENT WILL NOT BE DELETED
    // PRODUCTS SUB-COLLECTION WILL NOT BE DELETED
    //
    // ONLY:
    // STOCKS/{userId}/STOCK_TRANSFER
    //
    // LOADING
    // UNLOADING
    // SALED
    // =====================================================

    print('');
    print('========================================');
    print('STOCKS SUB-COLLECTION DELETE START');
    print('STOCKS DOCUMENT: $userId');
    print('SUB-COLLECTION: STOCK_TRANSFER');
    print('========================================');


    // -----------------------------------------------------
    // 4A. STOCKS/{userId}/STOCK_TRANSFER - LOADING
    // -----------------------------------------------------

    print('');
    print(
      '========== STOCKS SUB STOCK_TRANSFER LOADING ==========',
    );

    final stocksLoadingSnapshot = await db
        .collection('STOCKS')
        .doc(userId)
        .collection('STOCK_TRANSFER')
        .where('TYPE', isEqualTo: 'LOADING')
        .get();

    print(
      'STOCKS SUB LOADING matching documents: '
          '${stocksLoadingSnapshot.docs.length}',
    );

    for (final doc in stocksLoadingSnapshot.docs) {
      print(
        'STOCKS SUB LOADING FOUND: ${doc.id}',
      );
    }

    for (final doc in stocksLoadingSnapshot.docs) {
      await doc.reference.delete();

      print(
        'STOCKS SUB LOADING DELETED: ${doc.id}',
      );
    }


    // -----------------------------------------------------
    // 4B. STOCKS/{userId}/STOCK_TRANSFER - UNLOADING
    // -----------------------------------------------------

    print('');
    print(
      '========== STOCKS SUB STOCK_TRANSFER UNLOADING ==========',
    );

    final stocksUnloadingSnapshot = await db
        .collection('STOCKS')
        .doc(userId)
        .collection('STOCK_TRANSFER')
        .where('TYPE', isEqualTo: 'UNLOADING')
        .get();

    print(
      'STOCKS SUB UNLOADING matching documents: '
          '${stocksUnloadingSnapshot.docs.length}',
    );

    for (final doc in stocksUnloadingSnapshot.docs) {
      print(
        'STOCKS SUB UNLOADING FOUND: ${doc.id}',
      );
    }

    for (final doc in stocksUnloadingSnapshot.docs) {
      await doc.reference.delete();

      print(
        'STOCKS SUB UNLOADING DELETED: ${doc.id}',
      );
    }


    // -----------------------------------------------------
    // 4C. STOCKS/{userId}/STOCK_TRANSFER - SALED
    // -----------------------------------------------------

    print('');
    print(
      '========== STOCKS SUB STOCK_TRANSFER SALED ==========',
    );

    final stocksSaledSnapshot = await db
        .collection('STOCKS')
        .doc(userId)
        .collection('STOCK_TRANSFER')
        .where('TYPE', isEqualTo: 'SALED')
        .get();

    print(
      'STOCKS SUB SALED matching documents: '
          '${stocksSaledSnapshot.docs.length}',
    );

    for (final doc in stocksSaledSnapshot.docs) {
      print(
        'STOCKS SUB SALED FOUND: ${doc.id}',
      );
    }

    for (final doc in stocksSaledSnapshot.docs) {
      await doc.reference.delete();

      print(
        'STOCKS SUB SALED DELETED: ${doc.id}',
      );
    }


    // =====================================================
    // COMPLETE
    // =====================================================

    print('');
    print('========================================');
    print('ALL REQUIRED DOCUMENTS DELETED');
    print('========================================');
    print('USER ID: $userId');
    print('');
    print('DELETED:');
    print('1. BILLS matching documents');
    print('2. TOP STOCK_TRANSFER - UNLOADING');
    print('3. TOP STOCK_TRANSFER - LOADING');
    print('4. STOCKS/{userId}/STOCK_TRANSFER - LOADING');
    print('5. STOCKS/{userId}/STOCK_TRANSFER - UNLOADING');
    print('6. STOCKS/{userId}/STOCK_TRANSFER - SALED');
    print('');
    print('KEPT:');
    print('- STOCKS main document');
    print('- STOCKS/{userId}/PRODUCTS');
    print('- STOCKS collection itself');
    print('========================================');

  } catch (e, stackTrace) {
    print('');
    print('========================================');
    print('❌ DELETE ERROR');
    print('ERROR: $e');
    print('STACK TRACE: $stackTrace');
    print('========================================');

    rethrow;
  }
}



Future<void> deleteYesterdayPendingDailyClosing() async {
  final firestore = FirebaseFirestore.instance;
  final collectionRef = firestore.collection('DAILY_CLOSING');

  // ഇന്നത്തെ തീയതി കണ്ടുപിടിച്ച് യെസ്റ്റർഡേയുടെ date മാത്രം എടുക്കുക (time ignore)
  final now = DateTime.now();
  final yesterday = now.subtract(const Duration(days: 1));
  final yesterdayDateStr = DateFormat('yyyy-MM-dd').format(yesterday); // ഉദാ: "2026-09-16"

  print('Deleting documents with STATUS=Pending and ADDED_DATE starting with: $yesterdayDateStr');

  // Query: STATUS == "Pending" AND ADDED_DATE starts with yesterday date
  // Firestore-ൽ string startsWith-ന് range query ഉപയോഗിക്കാം
  final query = collectionRef
      .where('STATUS', isEqualTo: 'Pending')
      .where('ADDED_DATE', isGreaterThanOrEqualTo: yesterdayDateStr)
      .where('ADDED_DATE', isLessThan: '$yesterdayDateStr\uf8ff'); // unicode high char for prefix match

  // Batch delete (max 500 per batch)
  const int batchSize = 450; // safety margin
  int totalDeleted = 0;

  while (true) {
    final snapshot = await query.limit(batchSize).get();

    if (snapshot.docs.isEmpty) {
      break; // കൂടുതൽ docs ഇല്ല
    }

    final batch = firestore.batch();

    for (final doc in snapshot.docs) {
      // Extra safety: date exact match confirm (time part ignore)
      final addedDate = doc.data()['ADDED_DATE'] as String? ?? '';
      if (addedDate.startsWith(yesterdayDateStr) &&
          doc.data()['STATUS'] == 'Pending') {
        batch.delete(doc.reference);
        totalDeleted++;
      }
    }

    await batch.commit();
    print('Batch committed. Deleted so far: $totalDeleted');
  }

  print('✅ Completed. Total documents deleted: $totalDeleted');
}

Future<void> clearAllSalesExecutiveAndRouteStocksAll() async {
  try {
    print("Starting clear stock for TYPE = Sales Executive & Route...");

    final db = FirebaseFirestore.instance;
    final stocksRef = db.collection('STOCKS');

    // TYPE "Sales Executive" OR "Route" ഉള്ള എല്ലാ docs കൊണ്ടുവരുക
    final query = stocksRef.where('TYPE', whereIn: ['Sales Executive', 'Route']);

    final snapshot = await query.get();

    if (snapshot.docs.isEmpty) {
      print("No matching STOCK documents found");
      return;
    }

    print("Found ${snapshot.docs.length} documents to clear");

    // Batch limit 500 ആയതുകൊണ്ട് chunk ആയി ചെയ്യുക
    const int batchLimit = 400;
    WriteBatch batch = db.batch();
    int operationCount = 0;
    int totalCleared = 0;

    for (final doc in snapshot.docs) {
      final documentId = doc.id;
      print("Clearing STOCK document ID: $documentId  | TYPE: ${doc.data()['TYPE']}");

      // Main STOCK document reset
      Map<String, dynamic> resetData = {
        'TOTAL_FILLED_STOCK': 0,
        'EMPTY_FIVE_GALLON_BOTTLE_STOCK': 0,
        'FILLED_FIVE_GALLON_BOTTLE_STOCK': 0,
      };

      batch.update(doc.reference, resetData);
      operationCount++;

      // PRODUCTS sub-collection clear
      await handleSubCollectionProductsByIdAll(doc.reference, batch);
      // handleSubCollectionProductsById-ൽ ഓരോ product-നും update ചെയ്യുന്നതുകൊണ്ട്
      // operationCount കൂട്ടേണ്ടി വരും → അതുകൊണ്ട് PRODUCTS കഴിഞ്ഞ് check ചെയ്യുക

      // Batch limit അടുത്താൽ commit ചെയ്ത് പുതിയ batch എടുക്കുക
      if (operationCount >= batchLimit) {
        await batch.commit();
        print("Batch committed. Cleared so far: $totalCleared");
        batch = db.batch();
        operationCount = 0;
      }

      totalCleared++;
    }

    // അവസാന ബാക്കി ഉണ്ടെങ്കിൽ commit
    if (operationCount > 0) {
      await batch.commit();
    }

    print('✅ All matching stocks reset to 0 successfully. Total documents: $totalCleared');

  } catch (e) {
    print('Error clearing stocks: $e');
    rethrow;
  }
}

// നിലവിലുള്ള function അതുപോലെ തന്നെ വെക്കുക (മാറ്റമില്ല)
Future<void> handleSubCollectionProductsByIdAll(
    DocumentReference parentDoc, WriteBatch batch) async {
  try {
    print("Checking PRODUCTS for document ID: ${parentDoc.id}");

    QuerySnapshot productsSnapshot =
    await parentDoc.collection('PRODUCTS').get();

    for (QueryDocumentSnapshot productDoc in productsSnapshot.docs) {
      print(
          "Clearing PRODUCT ID: ${productDoc.id} under STOCK ID: ${parentDoc.id}");

      Map<String, dynamic> productResetData = {
        'STOCK': 0,
        'TOTAL_STOCK': 0,
      };

      batch.update(productDoc.reference, productResetData);
    }
  } catch (e) {
    print('Sub collection error in PRODUCTS of ${parentDoc.id}: $e');
  }
}


Future<void> countStocksAndSubs() async {
  print('');
  print('==================================================');
  print('🚀 countStocksAndSubs() STARTED');
  print('==================================================');

  try {
    print('🔄 Step 1: Getting Firestore instance...');

    final db = FirebaseFirestore.instance;

    print('✅ Firestore instance created');
    print('🔄 Step 2: Fetching STOCKS collection...');

    final stocksSnap = await db.collection('STOCKS').get();
    final totalStocks = stocksSnap.size;
    print('✅ STOCKS collection fetched successfully');
    print('📦 STOCKS documents found: ${stocksSnap.size}');
    print('');

    if (stocksSnap.docs.isEmpty) {
      print('⚠️ WARNING: STOCKS collection is EMPTY');
      print('==================================================');
      print('🏁 countStocksAndSubs() FINISHED');
      print('==================================================');
      return;
    }

    int totalProducts = 0;
    int totalStockTransfer = 0;

    print('🔄 Step 3: Processing STOCKS documents...');
    print('');

    for (int i = 0; i < stocksSnap.docs.length; i++) {
      final stockDoc = stocksSnap.docs[i];

      print('--------------------------------------------------');
      print('📌 STOCK ${i + 1}/${stocksSnap.docs.length}');
      print('🆔 Document ID: ${stockDoc.id}');
      print('--------------------------------------------------');

      // ==============================
      // PRODUCTS
      // ==============================

      try {
        print('🔄 Fetching PRODUCTS...');

        final productsSnap =
        await stockDoc.reference.collection('PRODUCTS').get();

        final productCount = productsSnap.size;

        totalProducts += productCount;

        print('✅ PRODUCTS fetched');
        print('📦 PRODUCTS count: $productCount');
        print('📊 Running total PRODUCTS: $totalProducts');
      } catch (e, stackTrace) {
        print('❌ ERROR while fetching PRODUCTS');
        print('🆔 Stock ID: ${stockDoc.id}');
        print('💥 Error: $e');
        print('📚 StackTrace: $stackTrace');
      }

      print('');

      // ==============================
      // STOCK_TRANSFER
      // ==============================

      try {
        print('🔄 Fetching STOCK_TRANSFER...');

        final transferSnap =
        await stockDoc.reference.collection('STOCK_TRANSFER').get();

        final transferCount = transferSnap.size;

        totalStockTransfer += transferCount;

        print('✅ STOCK_TRANSFER fetched');
        print('📦 STOCK_TRANSFER count: $transferCount');
        print('📊 Running total STOCK_TRANSFER: $totalStockTransfer');
      } catch (e, stackTrace) {
        print('❌ ERROR while fetching STOCK_TRANSFER');
        print('🆔 Stock ID: ${stockDoc.id}');
        print('💥 Error: $e');
        print('📚 StackTrace: $stackTrace');
      }

      print('');
    }

    // ==============================
    // FINAL RESULT
    // ==============================

    print('');
    print('==================================================');
    print('🎯 FINAL RESULT');
    print('==================================================');
    print('🏢 STOCKS           = $totalStocks');
    print('📦 PRODUCTS         = $totalProducts');
    print('🔄 STOCK_TRANSFER   = $totalStockTransfer');
    print('==================================================');

    print('');
    print('✅ countStocksAndSubs() COMPLETED SUCCESSFULLY');
    print('==================================================');
  } catch (e, stackTrace) {
    print('');
    print('==================================================');
    print('❌ countStocksAndSubs() FAILED');
    print('==================================================');
    print('💥 ERROR: $e');
    print('');
    print('📚 STACK TRACE:');
    print(stackTrace);
    print('==================================================');
  }
}

/// STOCKS കളക്ഷനിലെ PRODUCTS സബ്കളക്ഷനിൽ കയറി
/// തെറ്റായ PRODUCT_ID ഉള്ള ഡ്യൂപ്ലിക്കേറ്റ് 'Tissue (5pcs)' കണ്ടെത്തുന്നതും ഡിലീറ്റ് ചെയ്യുന്നതുമായ ഫംഗ്ഷൻ
/// സൂപ്പർ ഫാസ്റ്റ് ആയി STOCKS-ലെ ഡ്യൂപ്ലിക്കേറ്റ് 'Tissue (5pcs)' കണ്ടെത്തുന്ന ഫംഗ്ഷൻ (1-2 Seconds)
Future<void> deleteDuplicateTissueFromStocks({bool dryRun = true}) async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final stopwatch = Stopwatch()..start();

  print("\n🚀 ==================== START ULTRA-FAST TISSUE AUDIT ====================");
  print("⚙️ MODE: ${dryRun ? '🔍 DRY RUN (പരിശോധന മാത്രം - ഡിലീറ്റ് ചെയ്യില്ല)' : '🔥 LIVE DELETE (ഡിലീറ്റ് ചെയ്യും)'}");

  const String targetProductName = "Tissue (5pcs)";
  const String realMasterProductId = "1747820280804";

  int totalRealPreserved = 0;
  int totalDuplicatesFound = 0;
  int totalDeleted = 0;

  List<Map<String, String>> duplicateList = [];

  try {
    Map<String, DocumentSnapshot> candidateDocs = {};

    try {
      print("⚡ Strategy 1: Running ultra-fast CollectionGroup query...");
      // ഒരൊറ്റ ക്വറിയിൽ ഫയർബേസിലെ മുഴുവൻ ടിഷ്യൂ ഡോക്യുമെന്റുകളും വലിച്ചെടുക്കുന്നു
      final results = await Future.wait([
        firestore
            .collectionGroup('PRODUCTS')
            .where('NAME', isEqualTo: targetProductName)
            .get(),
        firestore
            .collectionGroup('PRODUCTS')
            .where('PRODUCT_NAME', isEqualTo: targetProductName)
            .get(),
      ]);

      for (var snap in results) {
        for (var doc in snap.docs) {
          // STOCKS കളക്ഷന്റെ ഉള്ളിലുള്ളതാണെന്ന് മാത്രം ഉറപ്പുവരുത്തുന്നു
          if (doc.reference.path.startsWith('STOCKS/')) {
            candidateDocs[doc.reference.path] = doc;
          }
        }
      }
      print("⚡ CollectionGroup വിജയിച്ചു! ${candidateDocs.length} ഡോക്യുമെന്റുകൾ ${stopwatch.elapsedMilliseconds}ms-ൽ കിട്ടി.");
    } catch (cgErr) {
      print("⚠️ CollectionGroup Index ഇല്ലെങ്കിൽ പാരലൽ ബാച്ചിലേക്ക് മാറുന്നു...");
      candidateDocs.clear();

      // Strategy 2: 25 എണ്ണം വീതം ഒരേസമയം പാരലൽ ആയി ഫെച്ച് ചെയ്യുന്നു
      final stocksSnapshot = await firestore.collection('STOCKS').get();
      final stockDocs = stocksSnapshot.docs;
      print("📦 ${stockDocs.length} STOCKS ഒരേസമയം പാരലൽ ആയി ഫെച്ച് ചെയ്യുന്നു...");

      const int chunkSize = 25;
      for (int i = 0; i < stockDocs.length; i += chunkSize) {
        final chunk = stockDocs.skip(i).take(chunkSize).toList();
        final chunkFutures = chunk.map((sDoc) async {
          final res = await Future.wait([
            sDoc.reference.collection('PRODUCTS').where('NAME', isEqualTo: targetProductName).get(),
            sDoc.reference.collection('PRODUCTS').where('PRODUCT_NAME', isEqualTo: targetProductName).get(),
          ]);
          return [...res[0].docs, ...res[1].docs];
        });

        final chunkResults = await Future.wait(chunkFutures);
        for (var list in chunkResults) {
          for (var doc in list) {
            candidateDocs[doc.reference.path] = doc;
          }
        }
      }
    }

    print("🔍 ആകെ പരിശോധിക്കേണ്ട ടിഷ്യൂ ഡോക്യുമെന്റുകൾ: ${candidateDocs.length}\n");

    WriteBatch batch = firestore.batch();
    int batchCount = 0;

    for (var entry in candidateDocs.entries) {
      final doc = entry.value;
      final data = doc.data() as Map<String, dynamic>? ?? {};

      final String docName =
      (data['NAME'] ?? data['PRODUCT_NAME'] ?? '').toString().trim();
      final String docProductId =
      (data['PRODUCT_ID'] ?? doc.id).toString().trim();

      // Path-ൽ നിന്ന് Stock ID എടുക്കുന്നു (STOCKS/{stockId}/PRODUCTS/{docId})
      final pathSegments = doc.reference.path.split('/');
      final stockId = pathSegments.length >= 2 ? pathSegments[1] : '';

      // 🛑 സേഫ്റ്റി 1: പേര് 'Tissue (5pcs)' അല്ലെങ്കിൽ തൊടില്ല!
      if (docName != targetProductName) continue;

      // 🛑 സേഫ്റ്റി 2: റിയൽ ഐഡി '1747820280804' ആണെങ്കിൽ സൂക്ഷിക്കും (ഡിലീറ്റ് ചെയ്യില്ല)
      if (docProductId == realMasterProductId || doc.id == realMasterProductId) {
        totalRealPreserved++;
        print("   ✅ [REAL PRODUCT KEPT] Stock: $stockId | Doc ID: ${doc.id} | PROD_ID: $docProductId");
        continue;
      }

      // 🗑️ ഡ്യൂപ്ലിക്കേറ്റ് കണ്ടെത്തി! (പേര് Tissue ആണ്, പക്ഷെ ഐഡി തെറ്റാണ്)
      totalDuplicatesFound++;
      duplicateList.add({
        'stockId': stockId,
        'docId': doc.id,
        'wrongProductId': docProductId,
        'path': doc.reference.path,
      });

      print("   🗑️ [DUPLICATE FOUND]");
      print("      ├── Stock Doc ID : $stockId");
      print("      ├── Tissue Doc ID: ${doc.id}");
      print("      ├── Wrong PROD_ID: $docProductId");
      print("      └── Firestore Path: ${doc.reference.path}");

      // dryRun: false ആണെങ്കിൽ മാത്രം ഡിലീറ്റ് ചെയ്യും
      if (!dryRun) {
        batch.delete(doc.reference);
        batchCount++;
        totalDeleted++;

        if (batchCount >= 400) {
          print("   💾 Committing batch of $batchCount deletes...");
          await batch.commit();
          batch = firestore.batch();
          batchCount = 0;
        }
      }
    }

    if (!dryRun && batchCount > 0) {
      print("💾 Committing final batch of $batchCount deletes...");
      await batch.commit();
    }

    stopwatch.stop();
    print("\n🎉 ==================== AUDIT SUMMARY ====================");
    print("⏱️ എടുത്ത സമയം                   : ${(stopwatch.elapsedMilliseconds / 1000).toStringAsFixed(2)} Seconds");
    print("✅ സുരക്ഷിതമായി സൂക്ഷിച്ച റിയൽ ടിഷ്യൂ: $totalRealPreserved");
    print("🗑️ കണ്ടെത്തിയ ഡ്യൂപ്ലിക്കേറ്റുകൾ       : $totalDuplicatesFound");
    if (!dryRun) {
      print("🔥 വിജയകരമായി ഡിലീറ്റ് ചെയ്തത്      : $totalDeleted");
    }
    print("=========================================================\n");

    // അവസാനം എല്ലാ ഡ്യൂപ്ലിക്കേറ്റ് Doc ID-കളും മാനുവൽ റഫറൻസിനായി കാണിക്കുന്നു:
    if (duplicateList.isNotEmpty) {
      print("📋 ALL DUPLICATE DOC IDs FOR MANUAL REFERENCE:");
      for (var item in duplicateList) {
        print("${item['path']}  -->  Doc ID: ${item['docId']} (Wrong ID: ${item['wrongProductId']})");
      }
    }

  } catch (e, stack) {
    print("❌ Error: $e\n$stack");
  }
}