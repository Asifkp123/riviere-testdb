import 'dart:math';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../Modules/Admin(web)/controllers/admin_controllers.dart';
import 'loopCustomers.dart';

class LoopScreen extends StatefulWidget {
  const LoopScreen({super.key});

  @override
  State<LoopScreen> createState() => _LoopScreenState();
}

class _LoopScreenState extends State<LoopScreen> {
  @override


  late List<Map<String, dynamic>> enquiriesData;
  List<String> customerNames = [
    "Aiza Farooq", "Babar Kamran", "Chandni Riaz", "Daniyal Shahid", "Eshaal Ahmed",
    "Fahad Javed", "Gulnaz Akhtar", "Haris Siddiqui", "Iffat Zahoor", "Jibran Khalid",
    "Komal Naeem", "Luqman Hayat", "Mehreen Tariq", "Naveed Anjum", "Omair Baig",
    "Parisa Malik", "Qaiser Abbas", "Rafia Sohail", "Saad Mansoor", "Tahira Khalil",
    "Usman Ghani", "Vaneeza Ali", "Waqas Aziz", "Xara Fatima", "Yasir Rizvi",
    "Zara Imran", "Asif Kareem", "Bushra Nadeem", "Danisha Khan", "Fawad Rauf",
    "Geeti Ara", "Hadiqa Noor", "Ismail Farooqi", "Javeria Qureshi", "Kashif Mahmood",
    "Laila Mustafa", "Muneeb Hassan", "Nida Faisal", "Omar Jahangir", "Palwasha Amir",
    "Qamar Zaman", "Rumaisa Iqbal", "Shoaib Akhtar", "Tania Azhar", "Umar Farouk",
    "Varda Sheikh", "Wahaj Ahmed", "Xahir Naqvi", "Yusuf Masood", "Zainab Khalil"
  ];

  @override
  void initState() {
    super.initState();
    enquiriesData = generateBulkData(10); // Initialize here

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
        "ROUTE_NUMBER": "101",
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
        "BUILDING_NAME": ["Emirates Towers",
          "Princess Tower",
          "Cayan Tower",
          "The Opus",
          "DAMAC Heights",
          "Ocean Heights",
          "Elite Residence",
          "The Address Downtown",
          "Dubai Frame",
          "Sapphire Tower"][i % 5],
        "BUILDING_ID": [ "B1743056515790001_101",
          "B1743056515790102_102",
          "B1743056515790203_103",
          "B1743056515790304_104",
          "B1743056515790405_105",
          "B1743056515790506_106",
          "B1743056515790607_107",
          "B1743056515790708_108",
          "B1743056515790809_109",
          "B1743056515790910_110"][i % 5],
        "BUILDING_NUMBER": "$i" "01",
        "REQUIRED_BOTTLES": i % 5 + 1,  // Store as integer// Store as integer
        "FLOOR": (i % 2 + 1).toString(),
        "ROOM_NUMBER": "$i" "01",
        "ENQUIRY_STATUS": 'SAVED',
        "ROUTE_ID": 'SAVED',
        "FOLLOWUP_STATUS": 'NOT_VIEWED',
          "RECENTLY_ADDED": 'YES',
          "VACATION_STATUS": 'YES',
          "CUSTOMER_STATUS": 'ACTIVE',
        "CUSTOMER_PRICE": 6.5,
        "LOCATION": i % 2 == 0 ? "Downtown" : "Uptown",
        "REMARKS": i % 3 == 0 ? "Existing customer" : "New customer",
        "DELIVERY_DAY": "Thursday",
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
        '101', // Pass your current route
        'Dubai', // Pass your current region
        '1739871714485000', // Pass your current region ID
        'Fasil', // Pass the logged-in user's name
        '1740480391667', // Pass the logged-in user's ID
        '9846123123', // Pass the logged-in user's phone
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
  void deleteCustomers1() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    await firestore.collection('CUSTOMERS').where("CUSTOMER_ID", isGreaterThanOrEqualTo: "CT1744779292374").
    where("CUSTOMER_ID", isLessThanOrEqualTo: "CT1745056049949").get().then((value) async {
      if(value.docs.isNotEmpty){
        for(var element in value.docs){
          print('element docs count');
           await firestore.collection('CUSTOMERS').doc(element.id).delete();
          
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
      'STAFF_PHONE_NUMBER': '9048521267',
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
          print("dddddddddddddddddd");
          // customers_test
         await  firestore.collection("CUSTOMERS").doc(element.id).delete();
        }

      }

    });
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
        "ROUTE_NUMBER": "106",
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
        "ROUTE_NUMBER": "106",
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
          Center(
            child: ElevatedButton(
              style: const ButtonStyle(
                  backgroundColor:WidgetStatePropertyAll(Color(0xff2BC500))
              ),
              onPressed: (){
                // importCustomerData(context);
              },
              child: const Text('Import customer Data',style: TextStyle(
                  color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15
              ),),
            ),
          ),

        ],
      ),
    );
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
      "REGION": "Abu Dhabi",
      "REGION_ID": "R1739871723728000",
    };

    db.collection("COUPONS").add(couponsMap);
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
        productsMap["Mini Water Dispenser"] = {
          'NAME': "Mini Water Dispenser",
          'PRODUCT_ID': "1744692376653",
          'PRICE': 30,
          'QUANTITY': Random().nextInt(5) + 1,
          'PLAN': "Sale",
          'CATEGORY': "Accessories",
        };
      }

      if (Random().nextBool()) {
        productsMap["Manual Pump"] = {
          'NAME': "Manual Pump",
          'PRODUCT_ID': "1744692910461",
          'PRICE': 15.0,
          'QUANTITY': Random().nextInt(3) + 1,
          'PLAN': "Facility",
          'CATEGORY': "Accessories",
        };
      }
      if (Random().nextBool()) {
        productsMap["Hot & cool dispenser"] = {
          'NAME': "Hot & cool dispenser",
          'PRODUCT_ID': "1744692690298",
          'PRICE': 350,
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
      final customerRef = firestore.collection('CUSTOMERS').doc(enquiry['CUSTOMER_ID']);
print("2333333333333333 : ${depositQuantity+facilityQuantity}");
  // Add data to the batch
      batch.set(docRef, {
        ...updatedEnquiry, // Spread the updated enquiry data
        'ROUTE_NUMBER': currentRoute,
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
        'ROUTE_NUMBER': currentRoute,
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


