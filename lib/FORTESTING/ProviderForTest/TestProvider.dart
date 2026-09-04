import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Models/productModel.dart';
import '../../Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../loopCustomers.dart';

class ForTestProvider with ChangeNotifier {
  final db = FirebaseFirestore.instance;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  Future<void> importCustomerData2(BuildContext context) async {
    // Show loading dialog

    FileConverter converter = FileConverter();

// Convert any supported file type
    String? jsonResult = await converter.convertFile();


    if (jsonResult != null) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );
      try {
        List<dynamic> dataList = jsonDecode(jsonResult);
        int i = 1;
        for (var data in dataList) {
          i++;
          if (data is! Map<String, dynamic>) {
            print("Invalid data format, skipping");
            continue;
          }

          Map<String, dynamic> excelData = {};
          Map<String, dynamic> productsMap = {};
          String timestamp = (DateTime
              .now()
              .millisecondsSinceEpoch + i).toString();
          String? route = (data['ROUTE'] ?? '').toString();
          String? code = (data['CODE'] ?? '').toString();
          String? customerName = (data['CUST.NAME'] ?? '').toString();
          String? customerPhone = (data['MOBILE #'] ?? '').toString();
          String? buildingNumber = (data['BLD.NO'] ?? '').toString();
          String? floor = (data['FLR'] ?? '').toString();
          String? room = (data['ROOM#'] ?? '').toString();
          int? dsrBottle = (data['BT'] ?? 0);
          int? depositBottle = (data['BD'] ?? 0);
          int? facilityBottle = (data['BN'] ?? 0);

          int? minidispensorDeposit = (data['DD'] ?? 0);
          int? minidispensorFacility = (data['DN'] ?? 0);

          int? coolerDeposit = (data['CD'] ?? 0);
          int? coolerFacility = (data['CN'] ?? 0);

          int? pumbDeposit = (data['PD'] ?? 0);
          int? pumbFacility = (data['PN'] ?? 0);


          //       List<ProductModel>dispensorList=[];
          //       if(minidispensorDeposit!=0){
          //         dispensorList.add( ProductModel("1747819536664",'','Fresh Mini Water Dispenser',
          //             350,minidispensorDeposit!,false,'Sale','Accessories',0,0,'Dubai',
          //             TextEditingController.fromValue(0),
          //
          //
          //
          //
          //
          //
          //
          //
          //         ));
          //       }
          //       if(minidispensorFacility!=0){
          //         dispensorList.add( ProductModel("1747819536664",'','Fresh Mini Water Dispenser',
          //             350,minidispensorFacility!,false,'Facility','Accessories',0,0,'Dubai'));
          //       }
          //
          //       List<ProductModel>coolerList=[];
          //       if(coolerFacility!=0){
          //         coolerList.add( ProductModel("1747819277742",'','Fresh Hot & Cool Dispenser',
          //             30,coolerDeposit!,false,'Facility','Accessories',0,0,'Dubai'));
          //       }
          //       if(coolerDeposit!=0){
          //         coolerList.add( ProductModel("1747819277742",'','Fresh Hot & Cool Dispenser',
          //             30,coolerDeposit!,false,'Sale','Accessories',0,0,'Dubai'));
          //       }
          //       List<ProductModel>pumbList=[];
          //
          //       if(pumbDeposit!=0){
          //         pumbList.add( ProductModel("1747819407171",'',' Fresh Manual Pump',
          //             15,minidispensorFacility!,false,'Sale','Accessories',0,0,'Dubai'));
          //       }
          //
          //       if(pumbFacility!=0){
          //         pumbList.add( ProductModel("1747819407171",'',' Fresh Manual Pump',
          //             15,minidispensorFacility!,false,'Facility','Accessories',0,0,'Dubai'));
          //       }
          //
          //       List<ProductModel>productsList=dispensorList+coolerList+pumbList;
          //
          //       for (var item in productsList) {
          //         productsMap[item.productName] = {
          //           'PRODUCT_ID': item.productId,
          //           'NAME': item.productName,
          //           'PRICE': item.price,
          //           'IMAGE_URL': item.productImage,
          //           'QUANTITY': item.salesCount,
          //           'PLAN': item.plans,
          //           'CATEGORY': item.productCategory,
          //         };
          //       }
          //
          //
          //       String? location = (data['LOCAT.'] ?? '');
          //       String? buildingName =i % 2 == 0 ? "ABC" : "XYZ" ;
          //       String? buildingId =i % 2 == 0 ? "BgqoM5nnHoPTjP1d3B6rP" : "Bif8KdzxZB3QjIfk28Rtj" ;
          //       double totalFiveGallonPrice=depositBottle!*20+facilityBottle!*6.5;
          //
          //
          //
          //       excelData={
          //         "CUSTOMER_ID": "CT$timestamp",
          //         "CUSTOMER_NAME": customerName,
          //         "CUSTOMER_PHONE":customerPhone,
          //         "EMAIL": "user$i@example.com",
          //         "BACHELOR": i % 2 == 0 ? "YES" : "NO",
          //         "SECTION": i % 2 == 0 ? "Section A" : "Section B",
          //         "EXISTING_CUSTOMER": "NO",
          //         "SAME_AS_MOBILE": i % 2 == 0 ? "YES" : "NO",
          //         "DND_STATUS": i % 2 == 0 ? "YES" : "NO",
          //         'DSR_BOTTLES': dsrBottle,
          //         'BUILDING_NAME': buildingName,
          //         'BUILDING_ID': buildingId,
          //         "BUILDING_NUMBER":buildingNumber,
          //         "LOCATION": location,
          //         "REQUIRED_BOTTLES": dsrBottle,  // Store as integer// Store as integer
          //         "FLOOR": floor,
          //         "ROOM_NUMBER": room,
          //         "ROUTE_NUMBER":'101',
          //         "REGION":'Dubai',
          //         "REGION_ID":'1739871714485000',
          //         "FOLLOWUP_STATUS": 'NOT_VIEWED',
          //         "RECENTLY_ADDED": 'YES',
          //         "VACATION_STATUS": 'YES',
          //         "CUSTOMER_STATUS": 'ACTIVE',
          //         "CUSTOMER_PRICE": 6.5,
          //         "REMARKS": i % 3 == 0 ? "Existing customer" : "New customer",
          //         "DELIVERY_DAY": ["Monday", "Tuesday", "Wednesday", "Friday","Thursday", "Saturday","Sunday"][i % 5],
          //         "CUSTOMER_CATEGORY": ["Residence Customer", "Watchman", "Corporate Customer", "Shop"][i % 4], // Fixed index
          //      "FIVE_GALLON_BOTTLE":{
          //      "DEPOSIT":depositBottle,
          //      "FACILITY":facilityBottle,
          //      "TOTAL_PRICE":totalFiveGallonPrice,
          //       "TOTAL_COUNT":depositBottle+facilityBottle,
          //     "DEPOSIT_PRICE":20,
          //     "FACILITY_PRICE":6.5,
          // },
          //         "PRODUCTS":productsMap,
          //       };
          //
          //       db.collection("TEST_CUST").doc(timestamp).set(excelData);
          //
          //       print("code:   $code");
          //       print("route:   $route");
          //
          //     }
          //   } catch (e) {
          //     print("Error processing JSON data: $e");
          //   }
          // } else {
          //   print("File picking canceled.");
          // }

          // Dismiss loading dialog
          Navigator.of(context, rootNavigator: true).pop();
        }
      }catch (e) {
        print("Error importing customer data: $e");
        // Dismiss loading dialog
        Navigator.of(context, rootNavigator: true).pop();
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Error"),
            content: Text("Failed to import customer data: $e"),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("OK"),
              ),
            ],
          ),
        );
      }
    }}



  Future<void> importCustomerData(BuildContext context) async {
    FileConverter converter = FileConverter();
    CustomerCareWebMainProvider customerCarePro=Provider.of<CustomerCareWebMainProvider>(context,listen: false);
    String? jsonResult = await converter.convertFile();

    if (jsonResult != null) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      try {
        List<dynamic> dataList = jsonDecode(jsonResult);
        int i = 1;
        for (var data in dataList) {
          i++;
          if (data is! Map<String, dynamic>) {
            print("Invalid data format, skipping");
            continue;
          }

          Map<String, dynamic> excelData = {};
          Map<String, dynamic> productsMap = {};
          Map<String, String> buildingNameToIdMap = {};

          String timestamp = (DateTime.now().millisecondsSinceEpoch + i).toString();
          String? route = (data['ROUTE'] ?? '').toString();
          String? code = (data['CODE'] ?? '').toString();
          String? customerName = (data['CUST.NAME'] ?? '').toString();
          String? customerPhone = (data['MOBILE #'] ?? '').toString();
          String? buildingNumber = (data['BLD.NO'] ?? '').toString();
          String buildingName =(data['BUILDING'] ?? '').toString();
          String? floor = (data['FLR'] ?? '').toString();
          String? room = (data['ROOM#'] ?? '').toString();

          // int depositBottle = (data['BD'] ?? 0).toInt();
          // int facilityBottle = (data['BN'] ?? 0).toInt();
          // int dsrBottle = (data['BT'] ?? 0).toInt();
          //
          // int minidispensorDeposit = (data['DD'] ?? 0).toInt();
          // int minidispensorFacility = (data['DN'] ?? 0).toInt();
          // int coolerDeposit = (data['CD'] ?? 0).toInt();
          // int coolerFacility = (data['CN'] ?? 0).toInt();
          // int pumbDeposit = (data['PD'] ?? 0).toInt();
          // int pumbFacility = (data['PN'] ?? 0).toInt();


          int depositBottle = int.tryParse(data['BD'].toString()) ?? 0;
          int facilityBottle = int.tryParse(data['BN'].toString()) ?? 0;
          int dsrBottle = int.tryParse(data['BT'].toString()) ?? 0;

          int minidispensorDeposit = int.tryParse(data['DD'].toString()) ?? 0;
          int minidispensorFacility = int.tryParse(data['DN'].toString()) ?? 0;
          int coolerDeposit = int.tryParse(data['CD'].toString()) ?? 0;
          int coolerFacility = int.tryParse(data['CN'].toString()) ?? 0;
          int pumbDeposit = int.tryParse(data['PD'].toString()) ?? 0;
          int pumbFacility = int.tryParse(data['PN'].toString()) ?? 0;

          List<ProductModel> productsList = [];

          if (minidispensorDeposit != 0) {
            //   productsList.add(ProductModel(
            //     "1747819536664", '', 'Fresh Mini Water Dispenser',
            //     350, minidispensorDeposit, false, 'Sale', 'Accessories', 0, 0, 'Dubai',TextEditingController(text: '0'),TextEditingController(text: '0'),''));
            // }
            // if (minidispensorFacility != 0) {
            //   productsList.add(ProductModel(
            //     "1747819536664", '', 'Fresh Mini Water Dispenser',
            //     350, minidispensorFacility, false, 'Facility', 'Accessories', 0, 0, 'Dubai',TextEditingController(text: '0'),TextEditingController(text: '0'),''));
            // }

            // if (coolerDeposit != 0) {
            //   productsList.add(ProductModel(
            //     "1747819277742", '', 'Fresh Hot & Cool Dispenser',
            //     30, coolerDeposit, false, 'Sale', 'Accessories', 0, 0, 'Dubai',TextEditingController(text: '0'),TextEditingController(text: '0'),''));
            // }
            // if (coolerFacility != 0) {
            //   productsList.add(ProductModel(
            //     "1747819277742", '', 'Fresh Hot & Cool Dispenser',
            //     30, coolerFacility, false, 'Facility', 'Accessories', 0, 0, 'Dubai',TextEditingController(text: '0'),TextEditingController(text: '0'),''));
            // }

            // if (pumbDeposit != 0) {
            //   productsList.add(ProductModel(
            //     "1747819407171", '', ' Fresh Manual Pump',
            //     15, pumbDeposit, false, 'Sale', 'Accessories', 0, 0, 'Dubai',TextEditingController(text: '0'),TextEditingController(text: '0'),''));
            // }
            // if (pumbFacility != 0) {
            //   productsList.add(ProductModel(
            //     "1747819407171", '', ' Fresh Manual Pump',
            //     15, pumbFacility, false, 'Facility', 'Accessories', 0, 0, 'Dubai',TextEditingController(text: '0'),TextEditingController(text: '0'),''));
            // }

            for (var item in productsList) {
              productsMap[item.productName] = {
                'PRODUCT_ID': item.productId,
                'NAME': item.productName,
                'PRICE': item.price,
                'IMAGE_URL': item.productImage,
                'QUANTITY': item.salesCount,
                'PLAN': item.plans,
                'CATEGORY': item.productCategory,
              };
            }

            String? location = data['LOCAT.'] ?? '';
            String? salesman = data['SUPR'] ?? '';


            String buildingId = "";
            String section = "";
            String deliveryDayCode = data['DAY'] ?? ''; // e.g. 'MON'
            Map<String, String> dayNameMap = {
              'SUN': 'Sunday',
              'MON': 'Monday',
              'TUE': 'Tuesday',
              'WED': 'Wednesday',
              'THU': 'Thursday',
              'SAT': 'Saturday',
            };
            String fullDayName = dayNameMap[deliveryDayCode] ?? deliveryDayCode;
            double totalFiveGallonPrice = depositBottle * 20 +
                facilityBottle * 6.5;


            if (buildingName.isEmpty) {
              print("⚠️ Cannot proceed: building name is empty.");
            } else {
              if (buildingNameToIdMap.containsKey(buildingName)) {
                buildingId = buildingNameToIdMap[buildingName]!;
              } else {
                buildingId = 'BID${buildingNameToIdMap.length + 1}';
                buildingNameToIdMap[buildingName] = buildingId;
              }
              print(
                  "✅ building name: $buildingName, building id: $buildingId, section: $section");
            }

            section = (salesman == "Mansoor") ? "Section A" : "Section B";
            print(
                "building name : $buildingName, building id: $buildingId, section: $section");

            // if (salesman == "Mansoor") {
            //   List<Map<String, String>> naseemBuildings = [
            //     {"name": "ABC", "id": "BgqoM5nnHoPTjP1d3B6rP", },
            //     {"name": "DEF", "id": "BdqoP2nnHoPTjP1d3B6rY", },
            //     {"name": "GHI", "id": "BfqoX7nnHoPTjP1d3B6rZ", },
            //     {"name": "JKL", "id": "BzqoM4nnHoPTjP1d3B6rT", },
            //     {"name": "MNO", "id": "BxqoQ8nnHoPTjP1d3B6rW", },
            //   ];
            //
            //   var selected = naseemBuildings[i % 5];
            //   // buildingName = selected["name"]!;
            //   buildingId = selected["id"]!;
            //   section = "Section A";
            // }
            // else {
            //   List<Map<String, String>> buildingOptions = [
            //     {"name": "Sunset Residency", "id": "B001"},
            //     {"name": "Moonlight Towers", "id": "B002"},
            //     {"name": "Palm Heights", "id": "B003"},
            //     {"name": "Ocean View", "id": "B004"},
            //     {"name": "Golden Sands", "id": "B005"},
            //   ];
            //
            //   var selected = buildingOptions[i % 5];
            //   // buildingName = selected["name"]!;
            //   buildingId = selected["id"]!;
            //   section = "Section B";
            // }

            String correctedPhone = customerPhone.replaceAll(
                RegExp(r'[\s-]'), '');
            excelData = {
              "CUSTOMER_ID": "CT$timestamp",
              "CUSTOMER_NAME": customerName,
              "CUSTOMER_NAME_LOWERCASE": customerName.toLowerCase(),
              "CUSTOMER_PHONE": correctedPhone,
              "WHATSAPP_NUMBER": correctedPhone,
              "CUSTOMER_PHONE_NUMBERS": [correctedPhone],
              "EMAIL": "user$i@example.com",
              "BACHELOR": i % 2 == 0 ? "YES" : "NO",
              "SECTION": section,
              "EXISTING_CUSTOMER": "NO",
              "SAME_AS_MOBILE": i % 2 == 0 ? "YES" : "NO",
              "DND_STATUS": i % 2 == 0 ? "YES" : "NO",
              "DSR_BOTTLES": dsrBottle,
              "BUILDING_NAME": buildingName,
              "BUILDING_ID": buildingId,
              "BUILDING_NUMBER": buildingNumber,
              "LOCATION": location,
              "REQUIRED_BOTTLES": dsrBottle,
              "FLOOR": floor,
              "ROOM_NUMBER": room,
              "ROUTE_NUMBER": '007',
              "REGION": 'Dubai',
              "REGION_ID": '1739871714485000',
              "FOLLOWUP_STATUS": 'NOT_VIEWED',
              "RECENTLY_ADDED": 'YES',
              "VACATION_STATUS": 'YES',
              "CUSTOMER_STATUS": 'ACTIVE',
              "CUSTOMER_PRICE": 6.5,
              "REMARKS": i % 3 == 0 ? "Existing customer" : "New customer",
              // "DELIVERY_DAY": ["Monday", "Tuesday", "Wednesday", "Friday", "Thursday", "Saturday", "Sunday"][i % 5],
              "DELIVERY_DAY": fullDayName,
              "CUSTOMER_CATEGORY": [
                "Residence Customer",
                "Watchman",
                "Corporate Customer",
                "Shop"
              ][i % 4],
              "FIVE_GALLON_BOTTLE": {
                "DEPOSIT": depositBottle,
                "FACILITY": facilityBottle,
                "TOTAL_PRICE": totalFiveGallonPrice,
                "TOTAL_COUNT": depositBottle + facilityBottle,
                "DEPOSIT_PRICE": 20,
                "FACILITY_PRICE": 6.5,
              },
              "SEARCHABLE_FIELD": customerCarePro.generateTrigrams(
                  customerName,
                  correctedPhone,
                  '',
                  '',
                  buildingName,
                  'Dubai',
                  location!,
                  '',
                  '',
                  '',
                  '',
                  "CT$timestamp"),
              "PRODUCTS": productsMap,
              "LOOP_TYPE": "EXCEL",
              "LOOP_NUMBER": 6,
            };

            await db.collection("CUSTOMERS_AAA").doc("CT$timestamp").set(
                excelData);
            print("code:   $code");
            print("route:   $route");
          }}
      } catch (e) {
        print("Error processing JSON data: $e");
      } finally {
        Navigator.of(context, rootNavigator: true).pop(); // Dismiss dialog in both success/failure
      }
    } else {
      print("File picking canceled.");
    }
  }

  Future<void> updateCustomerPhoneNumbersWithMerge() async {
    final firestore = FirebaseFirestore.instance;

    try {
      // Fetch all customer documents
      final snapshot = await firestore.collection('CUSTOMERS').get();

      for (var doc in snapshot.docs) {
        final docRef = doc.reference;

        final customerPhone = doc.data().toString().contains('CUSTOMER_PHONE')
            ? doc.get('CUSTOMER_PHONE')
            : null;

        if (customerPhone != null && customerPhone.toString().isNotEmpty) {
          // Set the CUSTOMER_PHONE_NUMBERS array using merge to avoid overwriting other fields
          await docRef.set({
            'CUSTOMER_PHONE_NUMBERS': [customerPhone.toString()],
          }, SetOptions(merge: true));

          print('✅ Updatedddddddddddd ${doc.id}');
        } else {
          print('⏭️ Skipped ${doc.id} - CUSTOMER_PHONE missing');
        }
      }

      print('🎉 All customer documents updated with merge.');
    } catch (e) {
      print('❌ Error: $e');
    }
  }

  loopToChangeDeliveryDay(){
    final db = FirebaseFirestore.instance;
    db.collection("CUSTOMERS").where("LOOP_NUMBER", isEqualTo: 2).get().then((value) {
      for (var doc in value.docs) {
        Map<String, dynamic> data = doc.data();
        String? deliveryDay = data["DELIVERY_DAY"];
        if (deliveryDay != null && deliveryDay.isNotEmpty) {
          // Update the delivery day to a new value
          db.collection("CUSTOMERS").doc(doc.id).update({
            "DELIVERY_DAY": "Wednesday" // Change to your desired day
          }).then((_) {
            print("Updated delivery day for ${data['CUSTOMER_NAME']} to Wednesday");
          }).catchError((error) {
            print("Failed to update delivery day: $error");
          });
        }
      }
    }).catchError((error) {
      print("Failed to fetch customers: $error");
    });

  }


  loopToChangeCorporateCustomerStatus(){
    final db = FirebaseFirestore.instance;
    db.collection("CUSTOMERS").where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer').get().then((value) {
      for (var doc in value.docs) {
        Map<String, dynamic> data = doc.data();
        String? deliveryDay = data["DELIVERY_DAY"];
        if (deliveryDay != null && deliveryDay.isNotEmpty) {
          // Update the delivery day to a new value
          db.collection("CUSTOMERS").doc(doc.id).update({
            "CREDIT_CUSTOMER": "YES" // Change to your desired day
          }).then((_) {
            print("Updated delivery day for ${data['CUSTOMER_NAME']} to Wednesday");
          }).catchError((error) {
            print("Failed to update delivery day: $error");
          });
        }
      }
    }).catchError((error) {
      print("Failed to fetch customers: $error");
    });

  }


  void updateProductImagesInFirestore() async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Define your quantities (replace these with actual values)
    int minidispDeposit = 1;
    int minidispFacility = 1;
    int coolerDeposit = 1;
    int coolerFacility = 1;
    int pumpDeposit = 1;
    int pumpFacility = 1;

    // Step 1: Create the product list
    final List<Map<String, dynamic>> productsList = [];

    void addProduct(String id, String name, int price, int qty, String plan, String image) {
      if (qty > 0) {
        productsList.add({
          'productId': id,
          'productName': name,
          'price': price,
          'quantity': qty,
          'plan': plan,
          'category': 'Accessories',
          'region': 'Dubai',
          'imageUrl': image,
        });
      }
    }

    // Step 2: Add your products
    addProduct("1747819536664", 'Fresh Mini Water Dispenser', 350, minidispDeposit, 'Sale',
        'https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819515311.jpg?alt=media&token=715decf1-d0ec-4038-a6dd-673a149d23f5');
    addProduct("1747819536664", 'Fresh Mini Water Dispenser', 350, minidispFacility, 'Facility',
        'https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819515311.jpg?alt=media&token=715decf1-d0ec-4038-a6dd-673a149d23f5');
    addProduct("1747819277742", 'Fresh Hot & Cool Dispenser', 30, coolerDeposit, 'Sale',
        'https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819222917.jpg?alt=media&token=ed9f129b-b962-46e8-982f-f54da92995bd');
    addProduct("1747819277742", 'Fresh Hot & Cool Dispenser', 30, coolerFacility, 'Facility',
        'https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819222917.jpg?alt=media&token=ed9f129b-b962-46e8-982f-f54da92995bd');
    addProduct("1747819407171", 'Fresh Manual Pump', 15, pumpDeposit, 'Sale',
        'https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819378717.jpg?alt=media&token=78a1ebf7-77dc-4194-b4a3-0bfd7d338e0c');
    addProduct("1747819407171", 'Fresh Manual Pump', 15, pumpFacility, 'Facility',
        'https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1747819378717.jpg?alt=media&token=78a1ebf7-77dc-4194-b4a3-0bfd7d338e0c');

    // Step 3: Fetch all SERVICE_AGREEMENTS documents
    final QuerySnapshot snapshot = await firestore.collection('SERVICE_AGREEMENTS').get();

    for (var doc in snapshot.docs) {
      var productsData = doc.get('PRODUCTS');

      if (productsData is List) {
        List<dynamic> existingProducts = productsData;

        List<Map> updatedProducts = existingProducts.map((product) {
          final match = productsList.firstWhere(
                (p) =>
            p['productName'] == product['NAME'],
            orElse: () => {},
          );

          if (match.isNotEmpty) {
            return {
              ...product,
              'IMAGE_URL': match['imageUrl'],
            };
          }

          return Map<String, dynamic>.from(product);
        }).toList();

        await doc.reference.update({'PRODUCTS': updatedProducts});
        print('Updated ${doc.id}');
      } else {
        print('Skipping ${doc.id}, PRODUCTS is not a list.');
      }


      // Step 5: Update Firestore document


      print('Updated ${doc.id}');
    }

    print('All product images updated.');
  }


  /// loop fixed otp

  void importBulkFixedOtp(List<String> bulkData) {
    final Map<String, String> dataToUpload = {};

    for (var fullNumber in bulkData) {
      // Take last 6 digits as the value
      String lastSix = fullNumber.substring(fullNumber.length - 6);
      dataToUpload[fullNumber] = lastSix;
    }

    mRoot.child("FIXED_OTP").update(dataToUpload).then((_) {
      print("Bulk OTPs uploaded successfully.");
    }).catchError((error) {
      print("Failed to upload bulk OTPs: $error");
    });
  }


  Future<void> deleteDubaiSalesExecutives() async {
    final firestore = FirebaseFirestore.instance;

    try {
      final snapshot = await firestore
          .collection('STAFF_DETAILS')
      //     .where(
      //   'STAFF_REGION_ID',
      //   isEqualTo: '1739871714485000',
      // )

      // )
          .get();

      print('Found ${snapshot.docs.length}  Total Staffs');

      final batch = firestore.batch();
      int deleteCount = 0;

      for (final doc in snapshot.docs) {
        final data = doc.data();

        final employeeId = data['STAFF_EMPLOYEE_ID'];

        // Check empty string, null, or missing field
        final isEmployeeIdEmpty =
            employeeId == null ||
                employeeId.toString().trim().isEmpty;

        if (!isEmployeeIdEmpty) {
          continue;
        }

        print(
          '🗑️ Deleting: ${data['STAFF_NAME']} '
              '| Employee ID: "$employeeId" '
              '| Doc ID: ${doc.id}',
        );

        // Copy to deleted collection
        final deletedRef = firestore
            .collection('deleted_employ_id_staffs')
            .doc(doc.id);

        batch.set(deletedRef, {
          ...data,
          'DELETED_TIME': FieldValue.serverTimestamp(),
          'DELETED_FROM': 'STAFF_DETAILS',
          'DELETED_REASON':
          'Dubai Sales Executive with empty STAFF_EMPLOYEE_ID',
        });

        // Delete original
        batch.delete(doc.reference);

        deleteCount++;
      }

      if (deleteCount == 0) {
        print('✅ No staff found with empty STAFF_EMPLOYEE_ID.');
        return;
      }

      await batch.commit();

      print(
        '✅ Successfully moved and deleted $deleteCount staff.',
      );
    } catch (e, stackTrace) {
      print('❌ Error: $e');
      print(stackTrace);
    }
  }

}
