import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:developer' as developer;

/// A helper class to write a simulated stock calculation log to your real
/// Firestore database under the `STOCK_CALCULATION_LOGS` collection.
/// 
/// You can call `DriverDbTestHelper.writeDemoLogToDb()` from anywhere in your
/// Flutter app (for example, on a developer debug button press) to verify 
/// the connection and schema structure in your Firebase Console.
class DriverDbTestHelper {
  
  static Future<void> writeDemoLogToDb() async {
    final String logId = DateTime.now().millisecondsSinceEpoch.toString();
    
    // 1. Build a realistic mock log structure matching your specified schema
    final Map<String, dynamic> mockLog = {
      "LOG_ID": logId,
      "TRANSFER_ID": "ST_TEST_DEMO_999",
      "TIMESTAMP": FieldValue.serverTimestamp(),
      "USER_ID": "test_driver_id",
      "ROUTE_ID": "test_route_id",
      "STATUS": "SUCCESS",
      "STEP": "writeDemoLogToDb",
      "PARAMS": {
        "senderRouteId": "route_A",
        "transferToRouteId": "route_B",
        "routeNumber": "10",
        "transferToRouteNumber": "12",
        "regionId": "region_XYZ",
        "executiveId": "exec_456",
        "from": "driver"
      },
      "QUERY_DATA": {
        "LOADED_STOCK": [
          {
            "DOC_ID": "loaded_demo_doc",
            "FILLED_FIVE_GALLON_BOTTLE": 50,
            "EMPTY_FIVE_GALLON_BOTTLE": 10,
            "OTHER_PRODUCTS": [
              { "productId": "1747819277742", "quantity": 15 },
              { "productId": "prod_cola_500", "quantity": 5 }
            ]
          }
        ],
        "UNLOADED_STOCK": [
          {
            "DOC_ID": "unloaded_demo_doc",
            "FILLED_FIVE_GALLON_BOTTLE": 0,
            "EMPTY_FIVE_GALLON_BOTTLE": 45,
            "OTHER_PRODUCTS": [
              { "productId": "1747819277742", "quantity": 2 }
            ]
          }
        ],
        "SENT_STOCK": [
          {
            "DOC_ID": "sent_demo_doc",
            "FILLED_FIVE_GALLON_BOTTLE": 10,
            "EMPTY_FIVE_GALLON_BOTTLE": 5,
            "OTHER_PRODUCTS": []
          }
        ],
        "DAMAGE_STOCK": [
          {
            "DOC_ID": "damage_demo_doc",
            "FILLED_FIVE_GALLON_BOTTLE": 2,
            "EMPTY_FIVE_GALLON_BOTTLE": 1
          }
        ],
        "SALES": [
          {
            "DOC_ID": "sale_demo_doc",
            "FILLED_FIVE_GALLON_BOTTLE": 8,
            "RETURN_BOTTLES": 6,
            "FOC_BOTTLES": 2,
            "M_FOC_BOTTLES": 0,
            "EXTRA_APPROVED_FOC_COUNT": 1,
            "PRODUCTS": [
              { "productId": "prod_cola_500", "quantity": 4, "agreementType": "NEW" }
            ],
            "COUPONS": [
              { "couponName": "J Coupon- 28+Cooler", "quantity": 1 }
            ]
          }
        ],
        "SERVICE_RETURN": [
          {
            "DOC_ID": "srv_demo_doc",
            "OTHER_PRODUCTS": [
              { "productId": "prod_cola_500", "quantity": 1 }
            ]
          }
        ]
      },
      "BASIC_STOCK_BREAKDOWN": {
        "filled_gallon_bottle": {
          "LOADED": 50,
          "UNLOADED": 5,
          "SENT": 10,
          "DAMAGE": 2,
          "INITIAL_BALANCE": 33
        },
        "empty_gallon_bottle": {
          "LOADED": 10,
          "UNLOADED": 35,
          "SENT": 5,
          "DAMAGE": 1,
          "INITIAL_BALANCE": -31
        },
        "1747819277742": {
          "LOADED": 15,
          "UNLOADED": 2,
          "SENT": 0,
          "DAMAGE": 0,
          "INITIAL_BALANCE": 13
        },
        "prod_cola_500": {
          "LOADED": 5,
          "UNLOADED": 0,
          "SENT": 0,
          "DAMAGE": 0,
          "INITIAL_BALANCE": 5
        }
      },
      "CALCULATION_RESULT": {
        "FILLED_FIVE_GALLON_STOCK": 15,
        "EMPTY_FIVE_GALLON_STOCK": -21,
        "PRODUCT_STOCKS": {
          "1747819277742": 13,
          "prod_cola_500": 5
        }
      },
      "ERROR_MESSAGE": "",
      "STACK_TRACE": ""
    };

    try {
      print("📤 Attempting to write demo log to Firestore...");
      
      // 2. Write directly to the active Firestore project
      final docRef = await FirebaseFirestore.instance
          .collection("STOCK_CALCULATION_LOGS")
          .add(mockLog);

      print("╔══════════════════════════════════════════════════════════════╗");
      print("║       🎉 FIRESTORE DEMO WRITE COMPLETED SUCCESSFULLY!        ║");
      print("╚══════════════════════════════════════════════════════════════╝");
      print("   Collection Name : STOCK_CALCULATION_LOGS");
      print("   Created Doc ID  : ${docRef.id}");
      print("   Log ID Field    : $logId");
      print("────────────────────────────────────────────────────────────────");
      
      developer.log("Created STOCK_CALCULATION_LOGS doc ID: ${docRef.id}");
    } catch (e, stackTrace) {
      print("❌ Error writing demo log to Firestore: $e");
      print("Stack trace: $stackTrace");
    }
  }
}
